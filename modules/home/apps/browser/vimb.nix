{
  pkgs,
  ...
}:

let
  vimbWrapped = pkgs.symlinkJoin {
    name = "vimb-wrapped";
    paths = [ pkgs.vimb ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      wrapProgram $out/bin/vimb \
        --set GDK_BACKEND "wayland,x11" \
        --set GTK_THEME "Adwaita:dark" \
        --set ADW_DEBUG_COLOR_SCHEME "prefer-dark" \
        --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${pkgs.gst_all_1.gstreamer.out}/lib/gstreamer-1.0:${pkgs.gst_all_1.gst-plugins-base}/lib/gstreamer-1.0:${pkgs.gst_all_1.gst-plugins-good}/lib/gstreamer-1.0:${pkgs.gst_all_1.gst-plugins-bad}/lib/gstreamer-1.0:${pkgs.gst_all_1.gst-plugins-ugly}/lib/gstreamer-1.0:${pkgs.gst_all_1.gst-libav}/lib/gstreamer-1.0"
    '';
  };

  # Helper script to sync Cloudflare clearance cookies from Firefox into Vimb's cookies.db
  vimbSyncCookies = pkgs.writeShellScriptBin "vimb-sync-cookies" ''
    FF_DB=$(${pkgs.findutils}/bin/find ~/.config/mozilla/firefox/ -name "cookies.sqlite" 2>/dev/null | head -n 1)
    VIMB_DB="$HOME/.local/share/vimb/cookies.db"

    if [ -z "$FF_DB" ] || [ ! -f "$VIMB_DB" ]; then
      echo "Firefox or Vimb cookie DB not found."
      exit 1
    fi

    DOMAIN="''${1:-marvelreading}"

    ${pkgs.sqlite}/bin/sqlite3 "$VIMB_DB" <<SQL
    ATTACH DATABASE '$FF_DB' AS ff;
    DELETE FROM moz_cookies WHERE host LIKE '%$DOMAIN%';
    INSERT OR REPLACE INTO moz_cookies (name, value, host, path, expiry, lastAccessed, isSecure, isHttpOnly, sameSite)
    SELECT name, value, host, path, expiry, lastAccessed, isSecure, isHttpOnly, sameSite
    FROM ff.moz_cookies
    WHERE host LIKE '%$DOMAIN%';
    DETACH DATABASE ff;
    SQL
    echo "Synced cookies for '$DOMAIN' from Firefox to Vimb."
  '';
in
{
  config = {
    home.packages = with pkgs; [
      vimbWrapped
      vimbSyncCookies
      sqlite
      pinentry-gnome3
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
      gst_all_1.gst-plugins-ugly
      gst_all_1.gst-libav
    ];

    xdg.configFile."vimb/scripts.js".text = ''
      (function() {
          'use strict';

          // Skip all user scripts on Cloudflare Turnstile / challenge pages to prevent anti-tampering flags
          if (
              window.location.hostname.includes("cloudflare.com") ||
              /just a moment/i.test(document.title) ||
              /security check/i.test(document.title) ||
              document.querySelector('#challenge-running, #challenge-form, iframe[src*="challenges.cloudflare.com"]')
          ) {
              return;
          }

          if (window !== window.top) return;

          // 1. Cosmetic ad filters and dynamic Reddit promoted-post cleanup
          const adSelectors = [
              '.adsbox', '.ad-banner', '.adsbygoogle', 'amp-ad',
              'div[id^="div-gpt-ad"]', '.sponsored-post', '#sidebar-ads'
          ];
          const isReddit = window.location.hostname === 'reddit.com' ||
              window.location.hostname.endsWith('.reddit.com');
          const redditAdSelectors = [
              'sh-promoted-post',
              'sh-post[data-promoted="true"]',
              'sh-post[promoted="true"]',
              'article[data-ad="true"]',
              '.promotedlink',
              '.thing[data-promoted="true"]',
              'div[data-adclicklocation="ad_post"]',
              'aside[aria-label="Advertisements"]',

          ];
          const selectors = isReddit ? adSelectors.concat(redditAdSelectors) : adSelectors;

          const addStyle = () => {
              const root = document.documentElement;
              if (!root) return;

              if (!document.getElementById('vimb-ad-filter')) {
                  const style = document.createElement('style');
                  style.id = 'vimb-ad-filter';
                  style.textContent = selectors.join(', ') +
                      ' { display: none !important; height: 0 !important; visibility: hidden !important; }';
                  (document.head || root).appendChild(style);
              }

              if (!isReddit) return;

              const purgeAds = (node) => {
                  if (node instanceof Element && node.matches(redditAdSelectors.join(', '))) {
                      node.remove();
                  }
                  document.querySelectorAll(redditAdSelectors.join(', ')).forEach((ad) => ad.remove());
              };
              purgeAds(root);

              const observer = new MutationObserver((records) => {
                  records.forEach((record) => record.addedNodes.forEach(purgeAds));
              });
              observer.observe(root, { childList: true, subtree: true });
          };

          if (document.documentElement) {
              addStyle();
          } else {
              document.addEventListener('DOMContentLoaded', addStyle, { once: true });
          }

          // 2. Anti-Adblock Defuser Scriptlet
          window.canRunAds = true;
          window.isAdBlockActive = false;
          window.adsAreWithUs = true;

          if (!window.ga) { window.ga = function() {}; }

          Object.defineProperty(window, 'AdBlock', { value: false, writable: false });
          Object.defineProperty(window, 'snack', { value: { isAdBlockerPresent: function() { return false; } }, writable: false });

          // 3. YouTube Player Ad Skipper
          if (window.location.hostname.includes("youtube.com")) {
              function checkAndSkipAds() {
                  const skipButtons = [
                      '.ytp-ad-skip-button-modern',
                      '.ytp-skip-ad-button',
                      '.ytp-ad-skip-button',
                      'button[aria-label^="Skip ad"]'
                  ];

                  for (const selector of skipButtons) {
                      const button = document.querySelector(selector);
                      if (button && button.offsetParent !== null) {
                          button.click();
                      }
                  }

                  const video = document.querySelector('video');
                  if (video && document.querySelector('.ad-showing, .ad-interrupting')) {
                      if (video.duration && video.currentTime < video.duration - 0.5) {
                          video.currentTime = video.duration - 0.1;
                      }
                  }
              }

              setInterval(checkAndSkipAds, 1000);
          }

          // 4. Vimb Clickjack & Popup Blocker
          window.open = function(url) {
              console.warn('Vimb blocked an attempted popup to:', url);
              return {
                  focus: function() {},
                  blur: function() {},
                  close: function() {},
                  closed: true
              };
          };

          window.addEventListener('click', function(event) {
              let node = event.target;
              while (node && node !== document.body) {
                  if (node instanceof Element && node.tagName === 'A' &&
                      node.getAttribute('target') === '_blank') {
                      const style = window.getComputedStyle(node);
                      const zIndex = Number.parseInt(style.zIndex, 10);
                      const suspiciousLayer =
                          (style.position === 'fixed' || style.position === 'absolute') &&
                          (zIndex >= 100 || Number.parseFloat(style.opacity) === 0);

                      let destination;
                      try {
                          destination = new URL(node.getAttribute('href') || "", window.location.href);
                      } catch (_) {
                          return;
                      }

                      if (suspiciousLayer && /^https?:$/.test(destination.protocol) &&
                          destination.origin !== window.location.origin) {
                          event.preventDefault();
                          event.stopImmediatePropagation();
                          node.remove();
                          console.warn('Vimb blocked a clickjack overlay:', node);
                          return;
                      }
                  }
                  node = node.parentElement;
              }
          }, true);
      })();

    '';

    # Note: vimb/style.css is dynamically generated by Matugen directly into ~/.config/vimb/style.css

    # Vimb settings
    xdg.configFile."vimb/config".text = ''
      set home-page=https://google.com
      set download-path=~/Downloads/
      set stylesheet=true
      set javascript-can-open-windows-automatically=false

      # User-Agent spoofing to prevent Cloudflare/bot-detection flags
      set user-agent=Mozilla/5.0 (X11; Linux x86_64; rv:135.0) Gecko/20100101 Firefox/135.0

      # Enable modern web capabilities required for turnstile / captchas
      set html5-local-storage=on
      set webgl=on
      set accelerated-2d-canvas=on
      set hardware-acceleration-policy=always

      # Accept all cookies or only first-party + visited third-party
      set cookie-accept=always

      # Default Full-Content zoom level in percent. Default is 100.
      set default-zoom=140

      shortcut-default duck
      shortcut-add duck=https://duckduckgo.com/?q=$0
      shortcut-add y=http://www.youtube.com/results?search_query=$0

      shortcut-add rc=https://readallcomics.com
      shortcut-add marvel=https://comicbookreadingorders.com/marvel/marvel-master-reading-order-part-1
      shortcut-add cbh=https://www.comicbookherald.com/the-complete-marvel-reading-order-guide
      shortcut-add cmro=https://marvelreading.com/reading-order/main-616

      # Ensure scripts are re-enabled by default, and only turned off where intended
      autocmd LoadStarted * set scripts=on
      autocmd LoadStarted *readallcomics.com set scripts=off
      autocmd LoadStarted *marvelreading.com* set user-scripts=off

      nmap ,b :open https://raindrop.io/add?link=%
      nmap ,s :set scripts!<CR>
      # Fallback to open the current URL in Firefox if anti-bot challenges fail
      nnoremap <C-o> :sh! xdg-open '$VIMB_URI'<CR>

      # Load dynamic Matugen UI colors
      source ~/.config/vimb/theme-colors.conf
    '';
  };
}

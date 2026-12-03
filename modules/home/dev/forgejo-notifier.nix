{ pkgs, ... }:

let
  forgejoNotifier = pkgs.writers.writePython3Bin "forgejo-notifier" {
    flakeIgnore = [ "E501" ];
  } ''
    from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
    import json
    import subprocess
    import sys

    HOST = "127.0.0.1"
    PORT = 9876
    NOTIFY_SEND = "${pkgs.libnotify}/bin/notify-send"


    class ReusableThreadingHTTPServer(ThreadingHTTPServer):
        allow_reuse_address = True


    class WebhookHandler(BaseHTTPRequestHandler):
        def do_POST(self):
            content_length = int(self.headers.get("Content-Length", 0))
            body = self.rfile.read(content_length)
            event = self.headers.get("X-Forgejo-Event", "")

            try:
                payload = json.loads(body.decode("utf-8"))
            except Exception as exc:
                print(f"Error parsing webhook JSON: {exc}", file=sys.stderr)
                self.send_response(400)
                self.end_headers()
                return

            self.send_response(204)
            self.end_headers()

            if event == "ping":
                subprocess.Popen([
                    NOTIFY_SEND,
                    "-a", "Forgejo Mirror",
                    "-u", "low",
                    "Forgejo Webhook Connected",
                    "Test ping received by forgejo-notifier",
                ])
                return

            repo = payload.get("repository", {}).get("name", "Unknown Repo")
            commits = payload.get("commits") or []
            if not commits:
                return

            count = len(commits)
            summary_lines = [
                f'• {(c.get("message") or "").strip().splitlines()[0]}'
                for c in commits[:3]
                if (c.get("message") or "").strip()
            ]
            if count > 3:
                summary_lines.append(f"... and {count - 3} more")

            body_text = "\n".join(summary_lines) or f"{count} new commit(s)"
            plural = "s" if count > 1 else ""
            title = f"📦 {repo} updated ({count} new commit{plural})"

            subprocess.Popen([
                NOTIFY_SEND,
                "-a", "Forgejo Mirror",
                "-u", "normal",
                title,
                body_text,
            ])

        def log_message(self, format, *args):
            return


    if __name__ == "__main__":
        server = ReusableThreadingHTTPServer((HOST, PORT), WebhookHandler)
        server.serve_forever()
  '';
in
{
  home.packages = [ forgejoNotifier ];

  systemd.user.services.forgejo-notifier = {
    Unit = {
      Description = "Forgejo Mirror Desktop Notification Listener";
      PartOf = [ "graphical-session.target" ];
      After = [
        "graphical-session.target"
        "fnott.service"
      ];
      ConditionEnvironment = "WAYLAND_DISPLAY";
    };

    Service = {
      ExecStart = "${forgejoNotifier}/bin/forgejo-notifier";
      Restart = "on-failure";
      RestartSec = 2;
    };

    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}

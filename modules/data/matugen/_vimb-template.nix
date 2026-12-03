{ ... }:
''
  :root {
    --vimb-base00: {{colors.surface.default.hex}};
    --vimb-base01: {{colors.surface_container_low.default.hex}};
    --vimb-base02: {{colors.surface_container.default.hex}};
    --vimb-base03: {{colors.surface_container_high.default.hex}};
    --vimb-base04: {{colors.outline.default.hex}};
    --vimb-base05: {{colors.on_surface.default.hex}};
    --vimb-base08: {{colors.error.default.hex}};
    --vimb-base0A: {{colors.tertiary.default.hex}};
    --vimb-base0B: {{colors.primary.default.hex}};
    --vimb-base0C: {{colors.secondary.default.hex}};
    --vimb-base0D: {{colors.primary.default.hex}};
  }

  /* 1. Clear body background image */
  html, body {
      background: var(--vimb-base00) !important;
      background-color: var(--vimb-base00) !important;
      background-image: none !important;
      color: var(--vimb-base05) !important;
  }

  /* 2. Force containers, tables, and forum blocks to adopt base dark colors */
  div, main, article, section, header, footer, nav, aside,
  table, thead, tbody, tfoot, tr, td, th,
  ul, ol, li, dl, dt, dd {
      background-color: var(--vimb-base00) !important;
      background-image: none !important;
      color: var(--vimb-base05) !important;
      border-color: var(--vimb-base02) !important;
  }

  /* 3. Text and Headings */
  h1, h2, h3, h4, h5, h6 {
      color: var(--vimb-base0D) !important;
      background-color: transparent !important;
  }
  p, span, label {
      color: var(--vimb-base05) !important;
  }

  /* 4. Links */
  a, a * {
      color: var(--vimb-base0C) !important;
  }
  a:hover, a:focus, a:hover *, a:focus * {
      color: var(--vimb-base0A) !important;
  }
  a:visited, a:visited * {
      color: var(--vimb-base08) !important;
  }

  /* 5. Form controls and Code blocks */
  input, textarea, select, button, pre, code {
      background-color: var(--vimb-base01) !important;
      background-image: none !important;
      color: var(--vimb-base05) !important;
      border: 1px solid var(--vimb-base03) !important;
  }

  /* 6. Preserve media, comic covers, and badges */
  img, svg, video, canvas, picture,
  [class*="cover"], [class*="avatar"], [class*="badge"] {
      background-color: transparent !important;
  }

  /* Vimb Hint Badges (the number boxes) */
  span[vimbhint^='label'] {
      background-color: var(--vimb-base01) !important;
      color: var(--vimb-base05) !important;
      border: 1px solid var(--vimb-base03) !important;
      font-weight: bold !important;
      border-radius: 2px !important;
      padding: 1px 3px !important;
  }

  /* Focused Hint Badge (the active number box) */
  span[vimbhint='label focus'] {
      background-color: var(--vimb-base02) !important;
      color: var(--vimb-base0B) !important;
  }

  /* Vimb Hinted Elements (the highlighted links) */
  *[vimbhint^='hint'] {
      background-color: var(--vimb-base0B) !important;
      color: var(--vimb-base00) !important;
  }

  /* Vimb Focused Hint Element (the currently selected target) */
  *[vimbhint='hint focus'] {
      background-color: var(--vimb-base01) !important;
      color: var(--vimb-base0B) !important;
      outline: 2px solid var(--vimb-base0B) !important;
  }
''

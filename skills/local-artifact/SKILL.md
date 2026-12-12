---
name: local-artifact
description: Build a local self-contained HTML page (report, diagram, dashboard, explainer) in artifacts/ and open it in the browser. Use when a visual page would beat terminal text and nothing should be published or shared.
---

# Local artifact

Write a local file instead of using any hosted or published artifact tool.

- Write one self-contained `.html` file to `artifacts/<kebab-case-name>.html` in the workspace root (create the folder if needed and make sure it is git-ignored). Overwrite the same path to update.
- Inline all CSS and JS. If a library is needed, load a pinned version from cdnjs.cloudflare.com or cdn.jsdelivr.net/npm.
- Give it a `<title>` of two to four words, a viewport meta, and an explicit `body` background.
- Support light and dark with CSS variables on `:root` and `@media (prefers-color-scheme: dark)`.
- Keep it readable at phone width and without horizontal scroll.
- Diagrams: inline SVG, labelled, showing the real mechanism rather than decoration.
- Finish by opening the file (`open` on macOS, `xdg-open` on Linux) and give the full path. Do not publish or upload anything.
- If the user wants to share it, tell them the file is local and let them decide how to send it.

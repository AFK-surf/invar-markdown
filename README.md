# invar-markdown

Pure Pion CommonMark + GFM Markdown renderer for [Invar](https://github.com/AFK-surf/invar), powered by `pion-packages/markdown` and `pion-packages/highlight`.

## Features

- **Full GFM + CommonMark + CJK-friendly parsing**: headings (`H1`–`H6`), paragraphs, blockquotes (arbitrary nesting), nested ordered/unordered lists, GFM task lists (`[x]` / `[ ]`), syntax-highlighted fenced code blocks, streaming unclosed code fences (`incomplete = true`), horizontal rules, and rich inline runs (`**bold**`, `*italic*`, `***both***`, `~~strike~~`, `` `code` ``, `[links](url)`, images, hard breaks).
- **CSS-style block margin collapsing**: adjacent blocks collapse vertical margins via `max(prev.bottom, next.top)` with zero top/bottom bleed on the first/last block, supporting both chat and document heading scales.
- **True GFM tables**: measured column widths (`View::tracks`), header styling, 1pt row dividers, `Left` / `Center` / `Right` column alignment, horizontal scrolling (`Scroll::across()`) or `fit_tables` scaling, and Markdown/CSV serialization (`table_to_markdown`, `table_to_csv`).
- **Syntax highlighting & custom code slots**: built-in `highlight` integration with safe fallback for unknown languages, wrap/copy controls, and a `code_renderer` callback slot for custom languages (such as diagrams or charts).
- **Decoupled theming & typography**: `MdTheme::light()` and `MdTheme::dark()` semantic palettes plus `MdTypography` scaling and font-face overrides.
- **Reactive & JSX-ready**: fine-grained reactive `markdown_view`, pre-parsed `markdown_doc_view`, and `<MarkdownView />` JSX component.

## Quick Start

```pion
import "invar_markdown"
import "signals"
import "view"

fn render(root : view::View) -> Unit {
  let content = signals::signal("# Hello\n\nRendered with **invar-markdown**.")
  let dark = signals::signal(false)
  let _ = invar_markdown::MarkdownView(
    root,
    text_by=fn() { content.get() },
    theme_by=fn() { if dark.get() { invar_markdown::MdTheme::dark() } else { invar_markdown::MdTheme::light() } },
    on_link=fn(href) { println("open: " + href) },
    on_copy=fn(payload) { println("copied: " + payload) },
  )
}
```

A native app must allow the native code this library links through Invar in its own root `pion.toml` (a dependency's list does not count):

```toml
[native]
allow_deps = ["halt", "hostapi"]
```

## Development & Checks

```sh
bash scripts/check.sh
```

To render offscreen 3x Light & Dark showcase snapshots (macOS Metal or Linux GLES3):

```sh
MD_SHOTS_OUT=./out pionc run --locked examples/md_shots
```

## License

MIT

# kora_doorlock agent guide

`kora_doorlock` is a server-authoritative Kora door lock resource with an in-game creator, built on `kora_lib`. Layout: `fxmanifest.lua`, `config.lua`, `shared/schema.lua` (door validation) and `shared/access.lua` (pure access rules), `client/main.lua` (door system, prompt, keybind, lockpick) and `client/creator.lua` (creator UI), `server/main.lua` (authority, callbacks, commands, exports, persistence) and `server/tables.lua` (schema), `locales/`, `.workspace/test/` (offline Lua tests) and `.workspace/qa/` (kora_qa feature files).

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first (it has a documentation map). Layout: `index.md` (hub), `installation.md`, `how-to-use.md` (access checks, lockpicking, creator), `commands.md`, `api/` (`index.md`, `server.md` for server exports/hooks/policies, `client.md` for client exports; this replaces the old exports page), and topic pages (`configuration.md`, `doors.md`, `permissions.md`, `creator.md`, `events.md`, `database.md`, `compatibility.md`, `troubleshooting.md`). Update the page that owns the topic.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

Docs live in `.workspace/docs/`, kora_qa scenarios in `.workspace/qa/` (`qa_feature '.workspace/qa/*.feature'`), internal notes in `.workspace/notes/`. Release notes live in `.workspace/patchnotes.md` and `.workspace/CHANGELOG.md`; the server version check is `server/kora_versioncheck.lua`, and the optional FFT hooks are `client/fft_hooks.lua` and `server/fft_hooks_server.lua` where present.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).

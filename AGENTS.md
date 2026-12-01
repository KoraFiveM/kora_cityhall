# kora_cityhall agent guide

`kora_cityhall` is the Kora city services resource. Its clerk peds let players buy ID cards and licences and apply for jobs, and the server grants pending starter items. It provides `qb-cityhall`. Layout: `fxmanifest.lua`, `shared/config.lua` (Config), `client/client.lua` (peds, blips, target, NUI app), `server/server.lua` (purchases, job applications, starter items, `AddCityJob` export), `locales/`, `tests/` (Lua tests and kora_qa feature file), `.workspace/docs/`.

## Documentation

User-facing documentation lives in `.workspace/docs/` (Markdown, published via the Kora Docusaurus site, kora_docs_next). Read `.workspace/docs/index.md` first; it has the overview and a documentation map. Layout: `index.md` (hub), `installation.md` (install steps, dependencies), `how-to-use.md` (player flow, purchase/job/starter-item flows, architecture), `api/` (`index.md`, `exports.md` for `AddCityJob`, `configuration.md` for every `Config` option and locale keys), and topic pages `items.md`, `events.md`, `database.md`, `compatibility.md`, `troubleshooting.md`. The resource has no commands, so there is no `commands.md`. Update the page that owns the topic instead of adding duplicates.

When you add, change, or remove a feature, config option, command, export, event, item, permission, or database table/column, update the matching page in `.workspace/docs/` in the same change. Keep docs accurate to the code; do not document behaviour that does not exist.

Docs rules: plain Markdown with `title`/`sidebar_position` front matter (no `id`/`slug`), relative links only between docs pages, assets inside `.workspace/docs/`, fenced code blocks with a language, and no raw `<`, `>`, `{`, `}` outside code (pages are parsed as MDX). The release version comes from `fxmanifest.lua`'s `version` field.

Docs live in `.workspace/docs/`, kora_qa scenarios in `.workspace/qa/`, Lua tests in `.workspace/test/` (`bash .workspace/test/run.sh`). Release notes live in `.workspace/CHANGELOG.md` and `.workspace/patchnotes.md`; the version check is `server/kora_versioncheck.lua`.

## Shared contribution standards

Read [CONTRIBUTING.md](.github/CONTRIBUTING.md) before editing. Humans and agents follow
the same Kora standards and self-contained local Lua checks. Preserve the domain
constraints above and in module guides; record policy conflicts explicitly.

Copyright © 2026 Kora Framework (new contribution guidance).

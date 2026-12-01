> [!WARNING]
> **Kora Framework is in alpha and actively being developed.**
>
> This resource is a work in progress. Features may be incomplete or unstable,
> and APIs, configuration, and behavior may change. It is not ready for production use.
>
> **Help shape Kora:** try it out, share feedback, report bugs through this
> repository’s Issues, and contribute improvements through pull requests.

# kora_cityhall

City services for the Kora framework: City Hall clerks where players buy identity documents and licences and apply for government jobs.

## Features

- City Hall clerk peds (any number of `Config.Cityhalls`) opened through `kora_target`.
- Identity tab: buy configured licences/documents with cash; the server checks distance, carry capacity and funds and refunds if the item cannot be added.
- Job Center tab: apply for jobs from `Config.AvailableJobs` (grade 1 through `kora_multijob`).
- Starter items granted after the first-character outfit is confirmed.
- Runtime job registration with the server export `AddCityJob`.

## Requirements

- `kora_lib`
- `kora_core`
- `kora_target`
- `kora_multijob`
- `kora_inventory` for the licence items (shipped with Kora)

## Installation

1. Install with the [Kora installer](https://github.com/KoraFiveM/kora-installer) or the [txAdmin recipe](https://github.com/KoraFiveM/txAdminRecipe) (the normal path), or copy this folder into your `resources` directory.
2. Start order: `kora_lib`, `kora_core`, `kora_inventory`, `kora_target`, `kora_multijob`, then `kora_cityhall`.
3. Add `ensure kora_cityhall` to your `server.cfg` if you are not using the installer.

## Configuration

Edit `shared/config.lua`. Main options: `Config.Cityhalls`, `Config.AvailableJobs`, `Config.PurchaseDistance` (default `5.0`), `Config.RequireFreeWeight` (`true`), `Config.ConfirmActions` (`true`), `Config.GiveStarterItems` (`true`).

Full documentation: [.workspace/docs/](.workspace/docs/index.md).

## Compatibility

`kora_cityhall` `provide`s `qb-cityhall` for scripts that expect it:

- `qb-cityhall:server:requestId(item, hall)` is aliased to `purchaseID`.
- `qb-cityhall:server:ApplyJob(job, coords)` resolves the hall from the player's server-side position; client coords are ignored.
- `exports['qb-cityhall']:AddCityJob(job, { label, isManaged })` adds an applicable job at runtime.
- Client events `getIds`, `openCityhallMenu`, `openIdentityMenu`, `openJobMenu` open the nearest hall.
- `drivinglicense` is not provided.

## Credits

Derived from the QBCore `qb-cityhall` resource.

## Licence

GPL-3.0, see [LICENSE](LICENSE). Upstream notice:

    QBCore Framework
    Copyright (C) 2021 Joshua Eger

    This program is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with this program.  If not, see <https://www.gnu.org/licenses/>

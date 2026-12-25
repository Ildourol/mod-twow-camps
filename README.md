# Turtle Camps

Create persistent player camps and decorate them with curated props. Preview placements, adjust position, elevation and rotation, and manage camp visibility. Authorized GMs can also build in the open world.

## Install

1. Place this repository at `modules/mod-twow-camps` in your `tortoise-wow` source tree. Select static linkage with `-DMODULE_MOD_TWOW_CAMPS=static` in your normal server build.
2. Install [the configuration template](conf/mod-twow-camps.conf.dist) as `modules/mod-twow-camps.conf` beside your active world server configuration. Review its defaults before startup.
3. Back up the affected database. Apply the relevant [SQL files](data/sql) in filename order to the World database if you manage module SQL manually. If you use the core module updater, include this module and verify the migrations in the startup log. The module also creates/verifies its own tables at startup when `Camps.Enable = 1`; existing tables are never altered automatically during startup or reload.
4. Deploy the rebuilt world server and start it after completing the database and configuration setup.

## Use

Copy `addon/TurtleCamps` to the client’s `Interface/AddOns` directory and use `/tc` to open the editor. Review the player permissions, zone restrictions and prop limits in the configuration template.

The World SQL initializes the catalog and persistence tables. Remove placed scenery through the module before uninstalling if you want to clear it from the world. See the [license](LICENSE).

## Database and Configuration

- **World database**: `data/sql/world/20260911_01_camps.sql` is the only automatic migration file. Apply it to your `mangos` (world) database if you manage SQL manually, or let the core module updater apply it when enabled/allowed and the module SQL path is readable. At startup with `Camps.Enable = 1`, the module also runs idempotent `CREATE TABLE IF NOT EXISTS` checks for `camps_schema`, `camps_camp`, `camps_prop`, and `camps_catalog_override`, verifies the 21 required columns, and preserves existing data if columns are missing. It never runs `ALTER TABLE` automatically.
- **Configuration**: copy `conf/mod-twow-camps.conf.dist` to `modules/mod-twow-camps.conf` beside your active world server configuration. All `Camps.*` defaults in the template match the compiled fallbacks. `Camps.RequireInnoDB` defaults to `0` (allow with a console notice); set it to `1` to refuse to initialize the module (leaving it disabled) unless `gameobject`, `game_event_gameobject`, `gameobject_battleground`, `camps_camp`, and `camps_prop` are all InnoDB.

## Optional Utility SQL Scripts (`tools/`)

The files in [`tools/`](tools) are **optional operator utilities, not automatic migrations**. They are outside `data/sql/`, are never applied by the module or the core module updater, and do not run at startup. Run them manually against your **world** database only when the described situation applies.

- **`tools/prepare-transactional-tables.sql`** — **operator review only**. Converts the three native gameobject relation tables (`gameobject`, `game_event_gameobject`, `gameobject_battleground`) to `InnoDB` with `ROW_FORMAT=DYNAMIC` so they are transactional with the module's `camps_camp` and `camps_prop` tables and satisfy `Camps.RequireInnoDB = 1`. Back up first and schedule an offline maintenance window before running it: the script removes no rows, columns, or indexes, but converting existing tables to InnoDB can be expensive. Native `DeleteFromDB` also touches the two association tables, so they are included in the conversion.
- **`tools/diagnostics.sql`** — **read-only**. Safe to run against the world database at any time to inspect the `camps_schema` version, the storage engine of the five transactional tables, orphaned `camps_prop` rows whose `gameobject` (`kind=0`) or `creature` (`kind=1`) row is missing or has a mismatched `id`/`entry`, props pointing at a missing or mismatched camp, and per-account prop counts.

## Database Setup (VMaNGOS)

`Database.AutoUpdate.Enabled = 1` in `mangosd.conf` does **not** auto-import this module's SQL files unless the core module updater is enabled and configured to include `mod-twow-camps` with a readable module SQL path. Otherwise import `data/sql/world/*.sql` into your `mangos` (world) database manually before starting `mangosd`. The scripts under `tools/` are never imported automatically.

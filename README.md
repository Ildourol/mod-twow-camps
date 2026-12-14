# Turtle Camps

Create persistent player camps and decorate them with curated props. Preview placements, adjust position, elevation and rotation, and manage camp visibility. Authorized GMs can also build in the open world.

## Install

1. Place this repository at `modules/mod-twow-camps` in your `tortoise-wow` source tree. Select static linkage with `-DMODULE_MOD_TWOW_CAMPS=static` in your normal server build.
2. Install [the configuration template](conf/mod-twow-camps.conf.dist) as `modules/mod-twow-camps.conf` beside your active world server configuration. Review its defaults before startup.
3. Back up the affected database. Apply the relevant [SQL files](data/sql) in filename order to the World database if you manage module SQL manually. If you use the core module updater, include this module and verify the migrations in the startup log.
4. Deploy the rebuilt world server and start it after completing the database and configuration setup.

## Use

Copy `addon/TurtleCamps` to the client’s `Interface/AddOns` directory and use `/tc` to open the editor. Review the player permissions, zone restrictions and prop limits in the configuration template.

The World SQL initializes the catalog and persistence tables. Remove placed scenery through the module before uninstalling if you want to clear it from the world. See the [license](LICENSE).

## Database Setup (VMaNGOS)

`Database.AutoUpdate.Enabled = 1` in `mangosd.conf` does **not** auto-import this module's SQL files. Import `data/sql/world/*.sql` into your `mangos` (world) database manually before starting `mangosd`.

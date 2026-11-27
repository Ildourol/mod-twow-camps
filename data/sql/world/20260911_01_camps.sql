CREATE TABLE IF NOT EXISTS camps_schema (
    id TINYINT UNSIGNED NOT NULL PRIMARY KEY,
    version INT UNSIGNED NOT NULL
) ENGINE=InnoDB;
INSERT IGNORE INTO camps_schema (id,version) VALUES (1,1);

CREATE TABLE IF NOT EXISTS camps_camp (
    account INT UNSIGNED NOT NULL PRIMARY KEY,
    map INT UNSIGNED NOT NULL,
    x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL, o FLOAT NOT NULL,
    public_visit TINYINT UNSIGNED NOT NULL DEFAULT 0,
    radius FLOAT NOT NULL DEFAULT 40
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS camps_prop (
    guid INT UNSIGNED NOT NULL,
    kind TINYINT UNSIGNED NOT NULL,
    account INT UNSIGNED NOT NULL,
    camp INT UNSIGNED NOT NULL DEFAULT 0,
    entry INT UNSIGNED NOT NULL,
    PRIMARY KEY (guid, kind),
    KEY owner_index (account), KEY camp_index (camp)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS camps_catalog_override (
    entry INT UNSIGNED NOT NULL,
    kind TINYINT UNSIGNED NOT NULL,
    enabled TINYINT UNSIGNED NOT NULL DEFAULT 1,
    player_allowed TINYINT UNSIGNED NOT NULL DEFAULT 0,
    category VARCHAR(32) NOT NULL DEFAULT '',
    notes VARCHAR(255) NOT NULL DEFAULT '',
    PRIMARY KEY (entry, kind)
) ENGINE=InnoDB;

-- Curated Camp Buildings, Structures, Companions and Essentials
INSERT IGNORE INTO camps_catalog_override (entry, kind, enabled, player_allowed, category, notes) VALUES
-- Custom & Standard Buildings / Shelters (kind 0 = GameObject)
(1000001, 0, 1, 1, 'Shelter', 'Human Camp Tent'),
(1000236, 0, 1, 1, 'Shelter', 'Orc Camp Tent'),
(1000235, 0, 1, 1, 'Shelter', 'Horde Field Tent'),
(1000456, 0, 1, 1, 'Shelter', 'Night Elf Pavilion Tent'),
(1000457, 0, 1, 1, 'Shelter', 'Dwarven Expedition Tent'),
(2000480, 0, 1, 1, 'Shelter', 'Tauren Druid Tent'),
(2000481, 0, 1, 1, 'Shelter', 'Night Elf Camp Tent Large'),
(2000482, 0, 1, 1, 'Shelter', 'Night Elf Camp Tent Small'),
(1000008, 0, 1, 1, 'Buildings', 'Players House (Custom WMO)'),
(1000009, 0, 1, 1, 'Buildings', 'Alliance Tower (Custom WMO)'),
(1000011, 0, 1, 1, 'Buildings', 'Horde Tower (Custom WMO)'),
(90000, 0, 1, 1, 'Buildings', 'Big House'),
(2000188, 0, 1, 1, 'Buildings', 'Redridge Stable'),
(2000189, 0, 1, 1, 'Buildings', 'Redridge Lumbermill'),
(2000190, 0, 1, 1, 'Buildings', 'Redridge Barn'),
(2000191, 0, 1, 1, 'Buildings', 'Duskwood Barn'),
(2000193, 0, 1, 1, 'Buildings', 'Duskwood Stable'),
(2007428, 0, 1, 1, 'Buildings', 'Gnome Hut'),
(2007429, 0, 1, 1, 'Buildings', 'Gnome Hut Two Story'),
(2007434, 0, 1, 1, 'Buildings', 'Guard Tower'),
(300510, 0, 1, 1, 'Buildings', 'Ogre Guard Tower'),
(300511, 0, 1, 1, 'Buildings', 'Ogre Hut'),
(300512, 0, 1, 1, 'Buildings', 'Ogre Hut Huge'),
(300513, 0, 1, 1, 'Buildings', 'Ogre Hut Two Story'),
(300514, 0, 1, 1, 'Buildings', 'Ogre Hut Big'),
(1000032, 0, 1, 1, 'Nature', 'Stone Moonwell'),
(2000035, 0, 1, 1, 'Buildings', 'Redridge Small Dock'),
-- Furniture & Camp Equipment (kind 0 = GameObject)
(181305, 0, 1, 1, 'Furniture', 'Camp Table'),
(2413, 0, 1, 1, 'Furniture', 'Wooden Chair'),
(2489, 0, 1, 1, 'Furniture', 'Camp Chair'),
(10192, 0, 1, 1, 'Furniture', 'Rustic Wooden Chair'),
(1798, 0, 1, 1, 'Fire & Light', 'Cozy Campfire (Cooking Focus)'),
(1801, 0, 1, 1, 'Fire & Light', 'Warm Campfire'),
(181302, 0, 1, 1, 'Storage', 'Camp Crate'),
(1744, 0, 1, 1, 'Crafting', 'Camp Anvil'),
(1743, 0, 1, 1, 'Crafting', 'Camp Forge'),
-- Camp Companions, Mounts & Pets (kind 1 = Creature)
(284, 1, 1, 1, 'Beast', 'Brown Riding Horse'),
(385, 1, 1, 1, 'Critter', 'Camp Horse'),
(6368, 1, 1, 1, 'Critter', 'Camp Cat'),
(2620, 1, 1, 1, 'Critter', 'Prairie Dog Companion'),
(299, 1, 1, 1, 'Beast', 'Young Wolf Guard'),
(356, 1, 1, 1, 'Beast', 'Black Riding Wolf'),
(358, 1, 1, 1, 'Beast', 'Brown Riding Wolf'),
(50045, 1, 1, 1, 'Beast', 'Frostwolf Ghostpup (Pet)'),
(36505, 1, 1, 1, 'Critter', 'Crimson Sabercat Cub (Pet)'),
-- Camp Staff & Guards (kind 1 = Creature)
(68, 1, 1, 1, 'Humanoid', 'Stormwind Camp Guard'),
(261, 1, 1, 1, 'Humanoid', 'Camp Guard Thomas'),
(272, 1, 1, 1, 'Humanoid', 'Chef Grual (Camp Cook)'),
(343, 1, 1, 1, 'Humanoid', 'Chef Breanna (Camp Cook)'),
(295, 1, 1, 1, 'Humanoid', 'Innkeeper Farley (Camp Host)'),
(351, 1, 1, 1, 'Humanoid', 'Camp Peasant');

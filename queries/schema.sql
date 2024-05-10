CREATE DATABASE IF NOT EXISTS saru_mariadb;
USE saru_mariadb;

############################################
################## TABLES ##################
############################################

-- Player Table: This table stores information about each player.
-- Each player has :
    -- a unique id,
    -- name,
    -- role,
    -- banana count.
-- The player can be connected or not, and may have a discord_name.
-- Each player can have a cosmetic_id and scenario_id associated with them, which are foreign keys to the cosmetic and scenario tables.
-- Each player can also have a friend_id, which is a foreign key to the player table itself.
CREATE TABLE player (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,
    uuid VARCHAR(36) NOT NULL,
    ip VARCHAR(15) NOT NULL,

    # Player Information
    name VARCHAR(50) NOT NULL,
    role INT NOT NULL,
    banana INT NOT NULL,

    # Link system
    connected BOOLEAN NOT NULL,
    discord_name VARCHAR(50) NULL,

    # Specific features
    cosmetic_id INT NULL,
    scenario_id INT NULL,
    friend_id INT NULL,

    # Unique constraints
    UNIQUE (name),
    UNIQUE (discord_name),

    # Check constraints
    CHECK(role >= 0 AND role <= 10)
);

-- Ban Table: This table stores information about each ban.
-- Each ban has :
    -- a unique id,
    -- a player_id (the player who is banned),
    -- a mod_id (the moderator who issued the ban),
    -- a reason for the ban,
    -- an expiration_date for the ban.
-- The player_id and mod_id are foreign keys to the player table.
CREATE TABLE ban (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Ban information
    reason VARCHAR(255) NOT NULL,
    expiration_date DATE NOT NULL,

    # Check constraints
    CHECK (player_id != mod_id)
);

-- Mute Table: This table stores information about each mute.
-- Each mute has :
    -- a unique id,
    -- a player_id (the player who is muted),
    -- a mod_id (the moderator who issued the mute),
    -- a reason for the mute,
    -- an expiration_date for the mute.
-- The player_id and mod_id are foreign keys to the player table.
CREATE TABLE mute (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Mute information
    reason VARCHAR(255) NOT NULL,
    expiration_date DATE NOT NULL,

    # Check constraints
    CHECK (player_id != mod_id)
);

-- Report Table: This table stores information about each report.
-- Each report has :
    -- a unique id,
    -- a player_id (the player who is reported),
    -- a victim_id (the player who made the report),
    -- a reason for the report,
    -- the creation date of the report.
-- The player_id and victim_id are foreign keys to the player table.
CREATE TABLE report (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,
    victim_id INT NOT NULL,

    # Report information
    reason VARCHAR(255) NOT NULL,
    createdAt DATE NOT NULL,

    # Check constraints
    CHECK (player_id != victim_id)
);

-- Warn Table: This table stores information about each warn.
-- Each report has :
    -- a unique id,
    -- a player_id (the player who receive the warn),
    -- a mod_id (the moderator who made the warn),
    -- a reason for the report,
    -- the creation date of the report.
-- The player_id and mod_id are foreign keys to the player table.
CREATE TABLE warn
(
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Report Information
    reason VARCHAR(255) NOT NULL,
    createdAt DATE NOT NULL,

    # Check constraints
    CHECK (player_id != mod_id)
);

-- Penality Table: This table stores information about each penality.
-- Each penality has :
    -- a unique id,
    -- a player_id (the player who receive the penality),
    -- a reason for the penality,
    -- an expiration date for the penality.
-- The player_id is a foreign key to the player table.
CREATE TABLE penality (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,

    # Report Information
    reason VARCHAR(255) NOT NULL,
    expiration_date DATE NOT NULL
);

-- Friend Table: This table stores information about each friendship.
-- Each record in the table represents a friendship between two players, identified by player_id and friend_id.
-- Both player_id and friend_id are foreign keys to the player table.
CREATE TABLE friend (
    # Affected players
    player_id INT NOT NULL,
    friend_id INT NOT NULL,

    # Friendship information
    createdAt DATE NOT NULL,

    # Primary key
    PRIMARY KEY (player_id, friend_id),

    # Check constraints
    CHECK (player_id != friend_id)
);

-- Cosmetic Table: This table stores information about each cosmetic item.
-- Each cosmetic item has :
    -- a unique id,
    -- a player_id (the player who owns the item),
    -- a name,
    -- a price.
-- The player_id is a foreign key to the player table.
CREATE TABLE cosmetic (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,

    # Cosmetic information
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL,

    # Check constraints
    CHECK (price >= 0)
);

-- Scenario Table: This table stores information about each scenario.
-- Each scenario has :
    -- a unique id,
    -- a player_id (the player who owns the scenario),
    -- a name,
    -- a price.
-- The player_id is a foreign key to the player table.
CREATE TABLE scenario (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY,

    # Affected players
    player_id INT NOT NULL,

    # Scenario information
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL,

    # Check constraints
    CHECK (price >= 0)
);

############################################
############### FOREIGN KEYS ###############
############################################

-- The player table has two foreign keys, cosmetic_id and scenario_id.
-- The cosmetic_id references the id in the cosmetic table.
-- The scenario_id references the id in the scenario table.
-- This means that each player can have a cosmetic item and a scenario associated with them.
ALTER TABLE player
    ADD CONSTRAINT fk_cosmetic_id FOREIGN KEY (cosmetic_id) REFERENCES cosmetic(id),
    ADD CONSTRAINT fk_scenario_id FOREIGN KEY (scenario_id) REFERENCES scenario(id);

-- The ban table has two foreign keys, player_id and mod_id.
-- Both player_id and mod_id reference the id in the player table.
-- This means that each ban is associated with a player (who is banned) and a moderator (who issued the ban).
ALTER TABLE ban
    ADD CONSTRAINT fk_ban_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_ban_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

-- The mute table also has two foreign keys, player_id and mod_id.
-- Both player_id and mod_id reference the id in the player table.
-- This means that each mute is associated with a player (who is muted) and a moderator (who issued the mute).
ALTER TABLE mute
    ADD CONSTRAINT fk_mute_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_mute_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

-- The report table has two foreign keys, player_id and victim_id.
-- Both player_id and victim_id reference the id in the player table.
-- This means that each report is associated with a player (who made the report) and a victim (who is reported).
ALTER TABLE report
    ADD CONSTRAINT fk_report_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_report_victim_id FOREIGN KEY (victim_id) REFERENCES player(id);

-- The warn table has two foreign keys, player_id and mod_id.
-- Both player_id and mod_id is reference the id in the player table.
-- This mean that each warn is associated with a player (who is warned) and a mod (who made the warning).
ALTER TABLE warn
    ADD CONSTRAINT fk_warn_player_id FOREIGN KEY (player_id) REFERENCES player(id);
    ADD CONSTRAINT fk_warn_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

-- The penality has one foreign key, player_id.
-- The key player_id reference the id in the player table.
-- This mean that each penality is associated with a player (who got the penality).
ALTER TABLE penality
    ADD CONSTRAINT fk_penality_player_id FOREIGN KEY (player_id) REFERENCES player(id);

-- The friend table has two foreign keys, player_id and friend_id.
-- Both player_id and friend_id reference the id in the player table.
-- This means that each record in the friend table represents a friendship between two players.
ALTER TABLE friend
    ADD CONSTRAINT fk_friend_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_friend_id FOREIGN KEY (friend_id) REFERENCES player(id);

-- The cosmetic table has one foreign key, player_id.
-- The player_id references the id in the player table.
-- This means that each cosmetic item is associated with a player (who owns the item).
ALTER TABLE cosmetic
    ADD CONSTRAINT fk_cosmetic_player_id FOREIGN KEY (player_id) REFERENCES player(id);

-- The scenario table has one foreign key, player_id.
-- The player_id references the id in the player table.
-- This means that each scenario is associated with a player (who owns the scenario).
ALTER TABLE scenario
    ADD CONSTRAINT fk_player_id FOREIGN KEY (player_id) REFERENCES player(id);

############################################
################# TRIGGERS #################
############################################

CREATE TRIGGER check_ban_expirationDate
BEFORE INSERT
    ON ban FOR EACH ROW
BEGIN
    IF NEW.expiration_date < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert past dates';
    END IF;
END;

CREATE TRIGGER check_hierarchy_respect_onBan
BEFORE INSERT
    ON ban FOR EACH ROW
BEGIN
    DECLARE bannedPlayerRank INT;
    DECLARE banningModRank INT;

    SELECT role INTO bannedPlayerRank FROM player WHERE id = NEW.player_id;
    SELECT role INTO banningModRank FROM player WHERE id = NEW.mod_id;

    IF bannedPlayerRank IS NOT NULL AND banningModRank IS NOT NULL AND banningModRank <= bannedPlayerRank THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Banning player must have higher compared to the banned player';
    END IF;
END;

CREATE TRIGGER check_mute_expirationDate
BEFORE INSERT
    ON mute FOR EACH ROW
BEGIN
    IF NEW.expiration_date < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert past dates';
    END IF;
END;

CREATE TRIGGER check_hierarchy_respect_onMute
BEFORE INSERT
    ON mute FOR EACH ROW
BEGIN
    DECLARE mutedPlayerRank INT;
    DECLARE mutingModRank INT;

    SELECT role INTO mutedPlayerRank FROM player WHERE id = NEW.player_id;
    SELECT role INTO mutingModRank FROM player WHERE id = NEW.mod_id;

    IF mutedPlayerRank IS NOT NULL AND mutingModRank IS NOT NULL AND mutingModRank <= mutedPlayerRank THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Muting player must have higher compared to the banned player';
    END IF;
END;

CREATE TRIGGER check_report_date
BEFORE INSERT
    ON report FOR EACH ROW
BEGIN
    IF NEW.createdAt < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert past dates';
    END IF;
END;

CREATE TRIGGER check_warn_date
BEFORE INSERT
    ON warn FOR EACH ROW
BEGIN
    IF NEW.createdAt < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert past dates';
    END IF;
END;

CREATE TRIGGER check_penality_date
BEFORE INSERT
    ON penality FOR EACH ROW
BEGIN
    IF NEW.expiration_date < CURRENT_DATE THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert past dates';
    END IF;
END;

/**
 * Is it really necessary to check if a friendShip already exists since we have a unicity constraints on (player_id, friend_id) ??
 *
 * CREATE TRIGGER check_friendship_already_exists
 * BEFORE INSERT
 *     on friend FOR EACH ROW
 * BEGIN
 *     DECLARE friendshipCount INT;
 *
 *     SELECT COUNT(*) INTO friendshipCount
 *     FROM friend
 *     WHERE (player_id = NEW.player_id AND friend_id = NEW.friend_id)
 *         OR (player_id = NEW.player_id AND friend_id = NEW.player_id);
 *
 *     IF friendshipCount > 0 THEN
 *         SIGNAL SQLSTATE '45000'
 *         SET MESSAGE_TEXT = 'Frienship already exists';
 *     END IF;
 * END;
 */
CREATE DATABASE IF NOT EXISTS saru_db_mc;
USE saru_db_mc;

############################################
################## TABLES ##################
############################################

CREATE TABLE IF NOT EXISTS player (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    uuid VARCHAR(36) NOT NULL,

    # Player Information
    name VARCHAR(50) NOT NULL,
    role ENUM('Booster', 'Partner', 'VIP', 'MVP', 'Monkey', 'Helper', 'Moderator', 'Team', 'Admin') NULL,
    banana INT NULL DEFAULT 0,
    host INT NULL DEFAULT 1,

    # Unique constraints
    UNIQUE (name)
);

CREATE TABLE IF NOT EXISTS player_settings (
    # Identification
    player_id INT PRIMARY KEY NOT NULL,

    # Settings
    language ENUM('EN', 'FR') NULL DEFAULT 'FR',
    scoreboard BOOLEAN NULL DEFAULT TRUE,
    
    friend_request BOOLEAN NULL DEFAULT TRUE,
    friend_request_notification BOOLEAN NULL DEFAULT TRUE,
    
    private_message BOOLEAN NULL DEFAULT TRUE,
    private_message_sound BOOLEAN NULL DEFAULT TRUE,
    private_message_notification BOOLEAN NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS player_stats (
    # Identification
    player_id INT PRIMARY KEY NOT NULL,
    
    # Stats
    kills INT NULL DEFAULT 0,
    deaths INT NULL DEFAULT 0,
    
    wins INT NULL DEFAULT 0,
    games_played INT NULL DEFAULT 0
    
    # elo INT NULL DEFAULT 0,
    # peak_elo INT NULL DEFAULT 0,
    # division ENUM('BRONZE', 'SILVER', 'GOLD', 'PLATINUM', 'DIAMOND', 'MASTER', 'GRANDMASTER') NULL
);

CREATE TABLE IF NOT EXISTS player_friendship (
    # Affected players
    player_id INT NOT NULL,
    friend_id INT NOT NULL,
    
    # Friendship information
    createdAt TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
    
    # Primary key
    PRIMARY KEY (player_id, friend_id),
    
    # Check constraints
    CHECK(player_id != friend_id)
);


CREATE TABLE IF NOT EXISTS player_link (
	# Identification
    player_id INT PRIMARY KEY NOT NULL,

    # Linked information
    code VARCHAR(6) NULL, # 62^6 possibilities - 56,800,235,584
    status ENUM('N/A', 'PENDING', 'CONNECTED') NULL DEFAULT 'N/A',
	discord_id VARCHAR(25) NOT NULL,
	connected BOOLEAN NULL DEFAULT FALSE,

    # UC constraint
    UNIQUE(discord_id)
);

CREATE TABLE IF NOT EXISTS ban (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Ban information
    type ENUM('CHEAT', 'BAN WAVE', 'DISRESPECTFUL BEHAVIOUR') NOT NULL,
    reason VARCHAR(255) NULL DEFAULT 'No reason provided',
    expiration_date TIMESTAMP NOT NULL,

    # Check constraints
    CHECK (player_id != mod_id)
);

CREATE TABLE IF NOT EXISTS mute (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Mute information
    type ENUM(
        'FLOOD', 'SPAM', 'THREATS', 'FULL MAJ',
        'DISRESPECTFUL BEHAVIOUR', 'REVEAL YOURSELF'
    ) NOT NULL,
    reason VARCHAR(255) NULL DEFAULT 'No reason provided',
    expiration_date TIMESTAMP NOT NULL,

    # Check constraints
    CHECK (player_id != mod_id)
);

CREATE TABLE IF NOT EXISTS report (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Affected players
    player_id INT NOT NULL,
    victim_id INT NOT NULL,

    # Report information
    type ENUM(
        'TEXT ABUSE', 'VOICE ABUSE', 'OFFENSIVE NAME', 'THREATS', 'DISRESPECTFUL BEHAVIOUR',
        'CHEATING', 'ABUSING GLITCHES', 'BOTTING'
    ) NOT NULL,
    reason VARCHAR(255) NULL DEFAULT 'No reason provided',
    createdAt TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,

    # Check constraints
    CHECK (player_id != victim_id)
);

CREATE TABLE IF NOT EXISTS warn
(
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Affected players
    player_id INT NOT NULL,
    mod_id INT NOT NULL,

    # Report Information
    reason VARCHAR(255) NULL DEFAULT 'No reason provided',
    createdAt TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,

    # Check constraints
    CHECK (player_id != mod_id)
);

CREATE TABLE IF NOT EXISTS penalty (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Affected players
    player_id INT NOT NULL,

    # Report Information
    type ENUM (
        'DC AFTER FIGHT', 'DIG DOWN', 'TOWER', 'LEAVE GAME', 'AFK', 'REVEAL YOURSELF'
    ) NOT NULL,
    reason VARCHAR(255) NULL DEFAULT 'No reason provided',
    expiration_date TIMESTAMP NULL
);

CREATE TABLE IF NOT EXISTS cosmetic (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Cosmetic information
    name VARCHAR(50) NOT NULL,
    price INT NULL,

    # Special information
    type ENUM('HAT', 'PARTICLE', 'CAPE') NOT NULL,
    rarity ENUM(
        'COMMON', 'MEDIUM', 'RARE', 'EPIC', 'LEGENDARY',
        'SANTA', 'HALLOWEEN', 'ANNIVERSARY',
        'BETA', 'HOME_MADE'
    ) NULL DEFAULT 'COMMON',

    UNIQUE(name),

    # Check constraints
    CHECK (price >= 0)
);

CREATE TABLE IF NOT EXISTS player_cosmetic (
    player_id INT NOT NULL,
    cosmetic_id INT NOT NULL,

    PRIMARY KEY (player_id, cosmetic_id)
);

CREATE TABLE IF NOT EXISTS scenario (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Scenario information
    name VARCHAR(50) NOT NULL,
    price INT NULL,

    # Special information
    rarity ENUM(
        'COMMON', 'RARE', 'EPIC', 'LEGENDARY', 'EVENT'
    ) NULL DEFAULT 'COMMON',

    UNIQUE (name),

    # Check constraints
    CHECK (price >= 0)
);

CREATE TABLE IF NOT EXISTS player_scenario (
    # Identification
    player_id INT NOT NULL,
    scenario_id INT NOT NULL,

    PRIMARY KEY (player_id, scenario_id)
);

CREATE TABLE IF NOT EXISTS game (
    # Identification
    id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,

    # Game information
    name VARCHAR(50) NOT NULL,
    type ENUM('SOLO', 'DUO', 'UHC') NOT NULL,
    createdAt TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,

    # Docker information
    docker_id VARCHAR(64) NULL,
    docker_port INT NULL,

    # Game status
    status ENUM('WAITING', 'RUNNING', 'FINISHED') NULL DEFAULT 'WAITING'
);

############################################
############### FOREIGN KEYS ###############
############################################

ALTER TABLE player_settings
    ADD CONSTRAINT fk_settings_player_id FOREIGN KEY (player_id) REFERENCES player(id);

ALTER TABLE player_stats
    ADD CONSTRAINT fk_stats_player_id FOREIGN KEY (player_id) REFERENCES player(id);

ALTER TABLE player_link
    ADD CONSTRAINT fk_link_player_id FOREIGN KEY (player_id) REFERENCES player(id);

ALTER TABLE ban
    ADD CONSTRAINT fk_ban_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_ban_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

ALTER TABLE mute
    ADD CONSTRAINT fk_mute_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_mute_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

ALTER TABLE report
    ADD CONSTRAINT fk_report_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_report_victim_id FOREIGN KEY (victim_id) REFERENCES player(id);

ALTER TABLE warn
    ADD CONSTRAINT fk_warn_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_warn_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

ALTER TABLE penalty
    ADD CONSTRAINT fk_penalty_player_id FOREIGN KEY (player_id) REFERENCES player(id);

ALTER TABLE player_friendship
    ADD CONSTRAINT fk_player_friendship_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_player_friendship_friend_id FOREIGN KEY (friend_id) REFERENCES player(id);

ALTER TABLE player_cosmetic
    ADD CONSTRAINT fk_player_cosmetic_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_player_cosmetic_cosmetic_id FOREIGN KEY (cosmetic_id) REFERENCES cosmetic(id);

ALTER TABLE player_scenario
    ADD CONSTRAINT fk_player_scenario_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_player_scenario_scenario_id FOREIGN KEY (scenario_id) REFERENCES scenario(id);

############################################
################# INDEXES #################
############################################

	# need a rework

CREATE INDEX idx_player_name ON player(name);
CREATE INDEX idx_player_uuid ON player(uuid);
CREATE INDEX idx_player_role ON player(role);

CREATE INDEX idx_ban_player_id ON ban(player_id);
CREATE INDEX idx_ban_mod_id ON ban(mod_id);
CREATE INDEX idx_ban_expiration_date ON ban(expiration_date);

CREATE INDEX idx_mute_player_id ON mute(player_id);
CREATE INDEX idx_mute_mod_id ON mute(mod_id);
CREATE INDEX idx_mute_expiration_date ON mute(expiration_date);

CREATE INDEX idx_report_player_id ON report(player_id);
CREATE INDEX idx_report_victim_id ON report(victim_id);
CREATE INDEX idx_report_createdAt ON report(createdAt);

CREATE INDEX idx_player_friendship_player_id ON player_friendship(player_id);
CREATE INDEX idx_player_friendship_friend_id ON player_friendship(friend_id);
CREATE INDEX idx_player_friendship_createdAt ON player_friendship(createdAt);

CREATE INDEX idx_player_settings_player_id ON player_settings(player_id);
CREATE INDEX idx_player_stats_player_id ON player_stats(player_id);

CREATE INDEX idx_player_link_discord_id ON player_link(discord_id);
CREATE INDEX idx_player_link_status ON player_link(status);
CREATE INDEX idx_player_link_connected ON player_link(connected);
CREATE INDEX idx_player_link_code ON player_link(code);

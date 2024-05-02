## TABLES ##
CREATE TABLE player (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    rank INT NOT NULL,
    banana INT NOT NULL,

    connected BOOLEAN NOT NULL,
    discord_name VARCHAR(50) NULL,

    cosmetic_id INT NULL,
    scenario_id INT NULL,
    friend_id INT NULL,

    UNIQUE (name),
    UNIQUE (discord_name),

    CHECK(rank >= 0 AND rank <= 10)
);

CREATE TABLE ban (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    mod_id INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    expiration_date DATE NOT NULL
);

CREATE TABLE mute (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    mod_id INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    expiration_date DATE NOT NULL
);

CREATE TABLE report (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    victim_id INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    date DATE NOT NULL
);

CREATE TABLE friend (
    player_id INT NOT NULL,
    friend_id INT NOT NULL,

    PRIMARY KEY (player_id, friend_id),
    CHECK (player_id != friend_id)
);

CREATE TABLE cosmetic (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL,

    CHECK (price >= 0)
);

CREATE TABLE scenario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    player_id INT NOT NULL,
    name VARCHAR(50) NOT NULL,
    price INT NOT NULL,

    CHECK (price >= 0)
);

## FOREIGN KEYS ##
ALTER TABLE player
    ADD CONSTRAINT fk_cosmetic_id FOREIGN KEY (cosmetic_id) REFERENCES cosmetic(id),
    ADD CONSTRAINT fk_scenario_id FOREIGN KEY (scenario_id) REFERENCES scenario(id);

ALTER TABLE ban
    ADD CONSTRAINT fk_ban_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_ban_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

ALTER TABLE mute
    ADD CONSTRAINT fk_mute_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_mute_mod_id FOREIGN KEY (mod_id) REFERENCES player(id);

ALTER TABLE report
    ADD CONSTRAINT fk_report_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_report_victim_id FOREIGN KEY (victim_id) REFERENCES player(id);

ALTER TABLE friend
    ADD CONSTRAINT fk_friend_player_id FOREIGN KEY (player_id) REFERENCES player(id),
    ADD CONSTRAINT fk_friend_id FOREIGN KEY (friend_id) REFERENCES player(id);

ALTER TABLE cosmetic
    ADD CONSTRAINT fk_cosmetic_player_id FOREIGN KEY (player_id) REFERENCES player(id);

ALTER TABLE scenario
    ADD CONSTRAINT fk_player_id FOREIGN KEY (player_id) REFERENCES player(id);
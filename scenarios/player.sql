## CREATE PLAYER
START TRANSACTION;
INSERT INTO player (uuid, name) VALUES ('0xcafebabe', 'Player1');
SET @player_id = LAST_INSERT_ID();

INSERT INTO player_stats (player_id) VALUES (@player_id);
INSERT INTO player_link (player_id) VALUES (@player_id);

-- Example default setting; adjust or repeat as needed
-- INSERT INTO player_settings (player_id, setting_key, setting_value)
-- VALUES (@player_id, 'chat_visibility', true);

COMMIT;

## SELECT PLAYER ID
SELECT player_id FROM player WHERE player_id = @player_id;

## SUMMARY
SELECT
    p.uuid,
    p.name,
    COUNT(DISTINCT w.warn_id) AS warn_count,
    COUNT(DISTINCT r.report_id) AS report_count,
    COUNT(DISTINCT m.mute_id) AS mute_count,
    COUNT(DISTINCT b.ban_id) AS ban_count
FROM player p
LEFT JOIN warn w ON p.player_id = w.player_id
LEFT JOIN report r ON p.player_id = r.player_id
LEFT JOIN mute m ON p.player_id = m.player_id
LEFT JOIN ban b ON p.player_id = b.player_id
WHERE p.player_id = @player_id
GROUP BY p.player_id;

## SELECT LANGUAGE
SELECT lang FROM player WHERE player_id = @player_id;

## UPDATE LANGUAGE
UPDATE player SET lang = 'en' WHERE player_id = @player_id;

## SELECT ROLE
SELECT role FROM player WHERE player_id = @player_id;

## UPDATE ROLE
UPDATE player SET role = 'Admin' WHERE player_id = @player_id;

## SELECT BANANAS
SELECT banana FROM player WHERE player_id = @player_id;

## INCREASE BANANAS
UPDATE player SET banana = banana + 100 WHERE player_id = @player_id;

## DECREASE BANANAS
UPDATE player SET banana = banana - 50 WHERE player_id = @player_id;

## TRY TO MINUS ZERO BANANA NUMBER
UPDATE player SET banana = -1 WHERE player_id = @player_id;
    -- CHECK CONSTRAINT

## SELECT HOSTS
SELECT host FROM player WHERE player_id = @player_id;

## ADD HOSTS
UPDATE player SET host = host + 1 WHERE player_id = @player_id;

## USE HOSTS
UPDATE player SET host = host - 1 WHERE player_id = @player_id;

## TRY TO MINUS ZERO HOST NUMBER
UPDATE player SET host = -1 WHERE player_id = @player_id;

## SELECT FRIENDS
SELECT * FROM friendship WHERE player_id = @player_id;

## FRIEND REQUEST TO HIMSELF
INSERT INTO friend_request (sender_id, receiver_id) VALUES (@player_id, @player_id);
    -- CHECK CONSTRAINT

## FRIEND REQUEST TO Player2
### BUT FIRST LETS CREATE PLAYER2
SET @player1 = @player_id;

START TRANSACTION;
INSERT INTO player (uuid, name) VALUES ('0xcoucou', 'Player2');
SET @player2 = LAST_INSERT_ID();

INSERT INTO player_stats (player_id) VALUES (@player2);
INSERT INTO player_link (player_id) VALUES (@player2);

-- Example default setting; adjust or repeat as needed
-- INSERT INTO player_settings (player_id, setting_key, setting_value)
-- VALUES (@player_id, 'chat_visibility', true);

COMMIT;

SELECT player_id FROM player WHERE player_id = @player2;
SELECT * FROM player;

## SEND FRIEND REQUEST TO PLAYER2
INSERT INTO friend_request (sender_id, receiver_id) VALUES (@player1, @player2);

## SEE ALL FRIENDS REQUEST
SELECT * FROM friend_request WHERE sender_id = @player1 AND receiver_id = @player2;

## DENY FRIEND REQUEST
DELETE FROM friend_request WHERE sender_id = @player1 AND receiver_id = @player2;

## SEND FRIEND REQUEST TO PLAYER1
INSERT INTO friend_request (sender_id, receiver_id) VALUES (@player2, @player1);
SELECT * FROM friend_request WHERE sender_id = @player2 AND receiver_id = @player1;

## ACCEPT FRIEND REQUEST
START TRANSACTION;
INSERT INTO friendship (player_id, friend_id) VALUES (@player1, @player2);
INSERT INTO friendship (player_id, friend_id) VALUES (@player2, @player1);
DELETE FROM friend_request WHERE sender_id = @player1 AND receiver_id = @player1;
COMMIT;

## SEE FRIENDS OF PLAYER 1
SELECT * FROM friendship WHERE player_id = @player1;

## SEE FRIENDS OF PLAYER 2
SELECT * FROM friendship WHERE player_id = @player2;

## PLAYER1 WARN PLAYER2
INSERT INTO warn (player_id, staff_id, reason) VALUES (2, 1, 'fdp');
SELECT * FROM warn;

## PLAYER 1 WARN HIMSELF
INSERT INTO warn (player_id, staff_id, reason) VALUES (1, 1, 'Il abuse a spam');
    -- CHECK CONSTRAINT

## PLAYER2 REPORT PLAYER1
INSERT INTO report (player_id, victim_id, reason, created_at) VALUES (1, 2, 'Cheat', CURRENT_TIMESTAMP);
SELECT * FROM report;

## PLAYER 1 REPORT HIMSELF
INSERT INTO report (player_id, victim_id, reason) VALUES (1, 1, 'Il abuse a spam');
    -- CHECK CONSTRAINT

## PLAYER1 BAN PLAYER2
INSERT INTO ban (player_id, staff_id, reason, expiration_date) VALUES (2, 1, 'Il abuse frr', '2025-07-31 23:59:59');
SELECT * FROM ban;

## CHECK PLAYER2 BAN
SELECT * FROM ban WHERE player_id = 2 AND (expiration_date IS NULL OR expiration_date > CURRENT_TIMESTAMP);

## REMOVE BAN
UPDATE ban SET expiration_date = CURRENT_TIMESTAMP WHERE player_id = 2;

## PLAYER1 BAN HIMSELF
INSERT INTO ban (player_id, staff_id, reason, expiration_date) VALUES (1, 1, 'Il abuse frr', '2025-07-31 23:59:59');
    -- CHECK CONSTRAINT
SELECT * FROM ban;

## PLAYER1 MUTE PLAYER2
INSERT INTO mute (player_id, staff_id, reason, expiration_date) VALUES (2, 1, 'Il abuse a spam', '2025-07-31 23:59:59');
SELECT * FROM mute;

## CHECK PLAYER2 MUTE
SELECT * FROM mute WHERE player_id = 2 AND (expiration_date IS NULL OR expiration_date > CURRENT_TIMESTAMP);

## REMOVE MUTE
UPDATE mute SET expiration_date = CURRENT_TIMESTAMP WHERE player_id = 2;

## PLAYER1 MUTE HIMSELF
INSERT INTO mute (player_id, staff_id, reason, expiration_date) VALUES (1, 1, 'Il abuse a spam', '2025-07-31 23:59:59');
    -- CHECK CONSTRAINT
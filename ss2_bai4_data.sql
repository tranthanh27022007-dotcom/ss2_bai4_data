USE db_user;

ALTER TABLE user ADD COLUMN Phone_new VARCHAR(15);

UPDATE user
SET Phone_new = CAST(Phone AS CHAR)
WHERE Phone_new IS NULL;

ALTER TABLE user DROP COLUMN Phone;

ALTER TABLE user CHANGE Phone_new Phone VARCHAR(15);
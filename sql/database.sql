CREATE TABLE IF NOT EXISTS `daily_rewards` (
    `identifier` VARCHAR(60) NOT NULL,
    `last_claim` BIGINT NOT NULL DEFAULT 0,
    `current_day` TINYINT NOT NULL DEFAULT 0,
    `is_vip` BOOLEAN NOT NULL DEFAULT FALSE,    

    PRIMARY KEY (`identifier`)
);
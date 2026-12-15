-- bw_chat SQL – run once on your database
-- ─────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS `chat_ads` (
    `id`        INT(11)      NOT NULL AUTO_INCREMENT,
    `source`    INT(11)      NOT NULL,
    `type`      VARCHAR(10)  NOT NULL DEFAULT 'ad' COMMENT 'ad | bad',
    `message`   TEXT         NOT NULL,
    `adNumber`  VARCHAR(64)  NOT NULL DEFAULT '',
    `timestamp` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    INDEX `idx_type` (`type`),
    INDEX `idx_timestamp` (`timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- DROP TABLE IF EXISTS `users`;
-- DROP TABLE IF EXISTS `schools_and_universities`;
-- DROP TABLE IF EXISTS `companies`;
-- DROP TABLE IF EXISTS `follows`;
-- DROP TABLE IF EXISTS `schools_affiliations`;
-- DROP TABLE IF EXISTS `companies_affiliations`;

CREATE TABLE `users` (
    `id` INT AUTO_INCREMENT,
    `first_name` VARCHAR(32) NOT NULL,
    `last_name` VARCHAR(32) NOT NULL,
    `username` VARCHAR(64) NOT NULL UNIQUE,
    `password` VARCHAR(128) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `schools_and_universities` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(64) NOT NULL UNIQUE,
    `type` ENUM('Primary','Secondary','Higher Education') NOT NULL,
    `location` VARCHAR(64) NOT NULL,
    `founded_year` YEAR NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `companies` (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(64) NOT NULL UNIQUE,
    `industry` ENUM(`Technology`,`Education`,`Business`) NOT NULL,
    `location` VARCHAR(64) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE `follows` (
    `id` INT AUTO_INCREMENT,
    `follower_user_id` INT,
    `followed_user_id` INT,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`follower_user_id`) REFERENCES `users`(`id`),
    FOREIGN KEY(`followed_user_id`) REFERENCES `users`(`id`)
);

CREATE TABLE `schools_affiliations` (
    `id` INT AUTO_INCREMENT,
    `user_id` INT,
    `school_id` INT,
    `start_date` DATE NOT NULL,
    `end_date` DATE,
    `degree_type` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`),
    FOREIGN KEY(`school_id`) REFERENCES `schools`(`id`)
);

CREATE TABLE `companies_affiliations` (
    `id` INT AUTO_INCREMENT,
    `user_id` INT,
    `company_id` INT,
    `start_date` DATE NOT NULL,
    `end_date` DATE,
    `user_title` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`user_id`) REFERENCES `users`(`id`),
    FOREIGN KEY(`company_id`) REFERENCES `companies`(`id`)
);

-- ==========================================================================
-- Tom Troc : base de données complète (MySQL / MariaDB)
-- Un seul import crée la base, les tables et les données de départ (membres, livres, messages).
--
-- À importer une seule fois, sur une base "tomtroc" vide ou inexistante.
--
-- Import : phpMyAdmin > onglet "Importer", ou en ligne de commande :
--   mysql -u root < database/tomtroc.sql
-- ==========================================================================

CREATE DATABASE IF NOT EXISTS `tomtroc` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `tomtroc`;

-- --------------------------------------------------------------------------
-- 1. Membres
-- --------------------------------------------------------------------------
CREATE TABLE `users` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `username` VARCHAR(50) NOT NULL,
    `email` VARCHAR(255) NOT NULL,
    -- Hash du mot de passe créé par password_hash() : jamais le mot de passe en clair
    `password` VARCHAR(255) NOT NULL,
    -- Nom du fichier de la photo (dans public/uploads/avatars/) : vide tant que le membre n'a pas de photo
    `avatar` VARCHAR(255) NULL DEFAULT NULL,
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    -- Deux membres ne peuvent pas avoir le même pseudo, ni la même adresse email
    UNIQUE KEY `uq_users_username` (`username`),
    UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- 2. Livres : chaque livre appartient à un membre
-- --------------------------------------------------------------------------
CREATE TABLE `books` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `user_id` INT UNSIGNED NOT NULL,
    `title` VARCHAR(255) NOT NULL,
    `author` VARCHAR(255) NOT NULL,
    `description` TEXT NOT NULL,
    -- Nom du fichier de l'image (dans public/uploads/books/)
    `image` VARCHAR(255) NULL DEFAULT NULL,
    `status` ENUM('available', 'unavailable') NOT NULL DEFAULT 'available',
    `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (`id`),
    KEY `idx_books_user` (`user_id`),
    -- Impossible d'avoir un livre sans membre valide.
    -- ON DELETE CASCADE : si un membre est supprimé, ses livres le sont aussi.
    CONSTRAINT `fk_books_user`
        FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- 3. Messages entre membres
-- --------------------------------------------------------------------------
CREATE TABLE `messages` (
    `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `sender_id` INT UNSIGNED NOT NULL,
    `recipient_id` INT UNSIGNED NOT NULL,
    `content` TEXT NOT NULL,
    `sent_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    -- Vide tant que le destinataire n'a pas lu le message
    `read_at` DATETIME NULL DEFAULT NULL,
    PRIMARY KEY (`id`),
    KEY `idx_messages_sender` (`sender_id`),
    KEY `idx_messages_recipient` (`recipient_id`, `read_at`),
    -- ON DELETE CASCADE : si un membre est supprimé, ses messages le sont aussi
    CONSTRAINT `fk_messages_sender`
        FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT `fk_messages_recipient`
        FOREIGN KEY (`recipient_id`) REFERENCES `users` (`id`)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- --------------------------------------------------------------------------
-- 4. Membres inscrits (les vendeurs de la maquette), depuis un an comme sur la maquette
-- Chaque hash est différent, même quand le mot de passe est le même : PHP ajoute un "sel" aléatoire.
-- --------------------------------------------------------------------------
INSERT INTO `users` (`username`, `email`, `password`, `avatar`, `created_at`) VALUES
    ('Alexlecture', 'alexlecture@mail.com', '$2y$12$CJ.UpistrIah9n72P9zk6.TtQ8IeyxBY4/yQ9NNMtneU.1vTLefM.', 'avatar-alexlecture.png', DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Nathalire', 'nathalie@mail.com', '$2y$12$dDGg8idqFgveqQlNj9oy7.2F87CIBeN00.0RVBncsqivt4TFxEKhC', 'avatar-nathalire.png', DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Sas634', 'sas634@mail.com', '$2y$12$qrqlZ7T3RZYoDOUDWjuRL.Fd7FMU6GbenoMU4HKgX/JJcmZQfPhUS', 'avatar-Sas634.png', DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('CamilleClubLit', 'camille@mail.com', '$2y$12$6fSBxKjekQR49/C9Alrwf.UDi1ujGjT21cL2K5zj6V69ZSLDOLzGy', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Hugo1990_12', 'hugo@mail.com', '$2y$12$KxRDHiWhorbzh0GV9NeEheGSvvZIMBj79rVzEub.GA.8EUuWJ2TYS', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Juju1432', 'juju@mail.com', '$2y$12$B2j4eQhyRABRfhb3ouAELOmKSeqdgl2tvKHRbMeqzcbsbHnCvDNou', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Christiane75014', 'christiane@mail.com', '$2y$12$xDhgizYJwyD0hCY/sPyQHes8PnXKwum9/qhfdv57n1/ZhQ3IJKF8e', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Hamzalecture', 'hamza@mail.com', '$2y$12$bs8rnMOcrCAKQ/DR/WKMe.Nd1Q8Ksl0p9RImwHKu4xs8XByPdMZKO', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Lou&Ben50', 'louben@mail.com', '$2y$12$EirOiv.iKjPHU9h3AkoKeuJOM1x3X9ZUy3qw1LJEkbmAZJZunJ0yu', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Lolobzh', 'lolo@mail.com', '$2y$12$lg2vwVx/wXv1puEL1U4RSOg8NSKo6P.9cJDabU/RArU.tVrWyblwO', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('ML95', 'ml95@mail.com', '$2y$12$fEDJHvfC7g6YFgTuN309qOk73VHyZ.5D8zJPmkXIgPT2.njAJb76O', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Verogo33', 'vero@mail.com', '$2y$12$k69wXpxZwX7UGNJZJVqwf.0wAWQm7bI2gahPxQ50HSdibvZku7H2O', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('AnnikaBrahms', 'annika@mail.com', '$2y$12$bmnRxcYCZ15kwS6EA0gcDOZFu9r9FmvFz/REsePImnLdeG3zCpkUm', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Victoirefabr912', 'victoire@mail.com', '$2y$12$5yeN5/Cx0yS/cW/PKRGWBOftlLIsyRTS4mHtV.f/8wxWM6w0TgIdm', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR)),
    ('Lotrfanclub67', 'lotr@mail.com', '$2y$12$UHt2rh7FjNnehNguswvJUOynAQ1iYv6pv2gjF5z2lfPwH7eW1X69S', NULL, DATE_SUB(NOW(), INTERVAL 1 YEAR));

-- --------------------------------------------------------------------------
-- 5. Livres, avec leur propriétaire
-- --------------------------------------------------------------------------
INSERT INTO `books` (`user_id`, `title`, `author`, `description`, `image`, `status`) VALUES
(
    (SELECT `id` FROM `users` WHERE `username` = 'Lotrfanclub67'),
    'The Two Towers',
    'J.R.R. Tolkien',
    'Deuxième partie de la célèbre trilogie du Seigneur des Anneaux, suivant la séparation de la communauté et la quête vers le Mordor.',
    'livre-the-two-towers-j-r-r-tolkien.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Victoirefabr912'),
    'Company of One',
    'Paul Jarvis',
    'Un guide de stratégie d''entreprise expliquant pourquoi rester une petite structure dynamique peut être la meilleure décision pour réussir.',
    'livre-company-of-one-paul-jarvis.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'AnnikaBrahms'),
    'Narnia',
    'C.S. Lewis',
    'L''intégrale des récits fantastiques à travers le monde magique de Narnia, peuplé d''animaux doués de parole et de créatures mythologiques.',
    'livre-narnia-c-s-lewis.jpg',
    'unavailable'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Verogo33'),
    'The Subtle Art of Not Giving a Fuck',
    'Mark Manson',
    'Un livre de développement personnel à contre-courant qui propose une approche réaliste et directe pour se concentrer sur ce qui importe vraiment.',
    'livre-the-subtle-art-of-not-giving-a-fuck-mark-manson.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'ML95'),
    'A Book Full of Hope',
    'Rupi Kaur',
    'Un recueil poétique et inspirant explorant les thèmes de la guérison, de la résilience et de l''espoir au quotidien.',
    'livre-a-book-full-of-hope-rupi-kaur.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Sas634'),
    'Thinking, Fast and Slow',
    'Daniel Kahneman',
    'Une analyse approfondie des deux systèmes qui régissent notre façon de penser : l''intuitif et rapide, et le logique et lent.',
    'livre-thinking-fast-and-slow-daniel-kahneman.jpg',
    'unavailable'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Lolobzh'),
    'Psalms',
    'Alabaster',
    'Une édition artistique et contemporaine du livre des Psaumes, mêlant texte sacré et photographies épurées.',
    'livre-psalms-alabaster.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Lou&Ben50'),
    'Innovation',
    'Matt Ridley',
    'Une étude fascinante sur la manière dont les innovations émergent, se diffusent et façonnent le progrès humain.',
    'livre-innovation-matt-ridley.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Hugo1990_12'),
    'Hygge',
    'Meik Wiking',
    'Le guide officiel du bonheur à la danoise, dévoilant les secrets du réconfort, du bien-être et du partage.',
    'livre-hygge-meik-wiking.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Hamzalecture'),
    'Minimalist Graphics',
    'Julia Schonlau',
    'Un ouvrage inspirant compilant des créations graphiques modernes axées sur le minimalisme et la simplicité visuelle.',
    'livre-minimalist-graphics-julia-schonlau.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Christiane75014'),
    'Milwaukee Mission',
    'Elder Cooper Low',
    'Un livre souvenir institutionnel de mission retraçant l''expérience au sein de la mission de Milwaukee dans le Wisconsin.',
    'livre-milwaukee-mission-elder-cooper-low.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Juju1432'),
    'Delight',
    'Justin Rossow',
    'Une réflexion théologique et pratique sur le discipletude perçu comme une aventure relationnelle d''amour partagé.',
    'livre-delight-justin-rossow.jpg',
    'unavailable'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Hugo1990_12'),
    'Milk & Honey',
    'Rupi Kaur',
    'Un recueil de poésie et de prose sur la survie, la violence, l''abus, l''amour, la perte et la féminité.',
    'livre-milk-and-honey-rupi-kaur.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Alexlecture'),
    'Wabi Sabi',
    'Beth Kempton',
    'Un voyage littéraire inspirant sur l''art japonais de trouver la beauté dans l''imperfection et la simplicité.',
    'livre-wabi-sabi-beth-kempton.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'Nathalire'),
    'The Kinfolk Table',
    'Nathan Williams',
    'J''ai récemment plongé dans les pages de ''The Kinfolk Table'' et j''ai été enchanté par cette œuvre captivante. Ce livre va bien au-delà d''une simple collection de recettes ; il célèbre l''art de partager des moments authentiques autour de la table.\r\n\r\nLes photographies magnifiques et le ton chaleureux captivent dès le départ, transportant le lecteur dans un voyage à travers des recettes et des histoires qui mettent en avant la beauté de la simplicité et de la convivialité.\r\n\r\nChaque page est une invitation à ralentir, à savourer et à créer des souvenirs durables avec les êtres chers.\r\n\r\n''The Kinfolk Table'' incarne parfaitement l''esprit de la cuisine et de la camaraderie, et il est certain que ce livre trouvera une place spéciale dans le cœur de tout amoureux de la cuisine et des rencontres inspirantes.',
    'livre-the-kinfolk-table-nathan-williams.jpg',
    'available'
),
(
    (SELECT `id` FROM `users` WHERE `username` = 'CamilleClubLit'),
    'Esther',
    'Alabaster',
    'Un ouvrage captivant mis en avant dans la bibliothèque de la plateforme.',
    'livre-esther-alabaster.jpg',
    'available'
);

-- --------------------------------------------------------------------------
-- 6. Conversations (comme sur la maquette, vues depuis le compte Nathalire)
-- --------------------------------------------------------------------------
INSERT INTO `messages` (`sender_id`, `recipient_id`, `content`, `sent_at`, `read_at`)
SELECT s.`id`, r.`id`, 'Bonjour ! Votre exemplaire de The Kinfolk Table m''intéresse, est-il toujours disponible ?', NOW() - INTERVAL 3 DAY, NOW() - INTERVAL 3 DAY
FROM `users` s INNER JOIN `users` r ON r.`username` = 'Nathalire' WHERE s.`username` = 'Sas634';

INSERT INTO `messages` (`sender_id`, `recipient_id`, `content`, `sent_at`, `read_at`)
SELECT s.`id`, r.`id`, 'Bonjour Sas634, oui il est disponible. Que proposez-vous en échange ?', NOW() - INTERVAL 3 DAY + INTERVAL 5 MINUTE, NOW() - INTERVAL 2 DAY
FROM `users` s INNER JOIN `users` r ON r.`username` = 'Sas634' WHERE s.`username` = 'Nathalire';

INSERT INTO `messages` (`sender_id`, `recipient_id`, `content`, `sent_at`, `read_at`)
SELECT s.`id`, r.`id`, 'Salut Alexlecture, je viens de découvrir ta bibliothèque. Ton Wabi Sabi est-il encore à échanger ?', NOW() - INTERVAL 1 DAY, NOW() - INTERVAL 1 DAY
FROM `users` s INNER JOIN `users` r ON r.`username` = 'Alexlecture' WHERE s.`username` = 'Nathalire';

-- Ce message n'est pas lu : il apparaît dans le compteur de la Messagerie
INSERT INTO `messages` (`sender_id`, `recipient_id`, `content`, `sent_at`, `read_at`)
SELECT s.`id`, r.`id`, 'Oui, avec plaisir ! Je cherche The Kinfolk Table, ça te dit ?', NOW() - INTERVAL 2 HOUR, NULL
FROM `users` s INNER JOIN `users` r ON r.`username` = 'Nathalire' WHERE s.`username` = 'Alexlecture';

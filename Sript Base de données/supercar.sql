-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : jeu. 10 sep. 2026 à 06:09
-- Version du serveur : 8.4.7
-- Version de PHP : 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `supercar`
--

-- --------------------------------------------------------

--
-- Structure de la table `contact`
--

DROP TABLE IF EXISTS `contact`;
CREATE TABLE IF NOT EXISTS `contact` (
  `id_contact` int NOT NULL AUTO_INCREMENT,
  `message` varchar(2000) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sujet` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `demande_info` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_user` int NOT NULL,
  `date_envoi` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `lu` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_contact`),
  KEY `id_user` (`id_user`),
  KEY `idx_contact_lu` (`lu`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `contact`
--

INSERT INTO `contact` (`id_contact`, `message`, `sujet`, `demande_info`, `id_user`, `date_envoi`, `lu`) VALUES
(2, 'Bjr je veux des infos ', 'Demande de devis', 'Tribeca Mall', 4, '2026-04-18 10:15:00', 1),
(3, 'Bjr je veux des infos ', 'Demande de devis', 'Tribeca Mall', 4, '2026-04-18 10:22:00', 1),
(4, 'Hello !', 'Demande d infos', 'Tribeca Mall', 5, '2026-04-19 14:30:00', 1),
(5, 'Hello !', 'Demande d infos', 'Tribeca Mall', 5, '2026-04-19 14:35:00', 1),
(6, 'Hi', 'Demande d infos aussi', 'Tribeca Mall', 6, '2026-04-20 09:00:00', 0),
(7, 'coucou toi je suis mandresy', 'disponibilité', 'Tribeca Mall', 13, '2026-04-21 16:45:00', 0);

-- --------------------------------------------------------

--
-- Structure de la table `demande_d_essai`
--

DROP TABLE IF EXISTS `demande_d_essai`;
CREATE TABLE IF NOT EXISTS `demande_d_essai` (
  `ref_demande` int NOT NULL AUTO_INCREMENT,
  `date_souhaite` date DEFAULT NULL,
  `modele_souhaite` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `heure` time DEFAULT NULL,
  `id_user` int NOT NULL,
  `id_voiture` int NOT NULL,
  `statut` varchar(20) COLLATE utf8mb4_general_ci DEFAULT 'En cours',
  `date_demande` date DEFAULT NULL,
  PRIMARY KEY (`ref_demande`),
  KEY `id_user` (`id_user`),
  KEY `id_voiture` (`id_voiture`),
  KEY `idx_essai_statut_date` (`statut`,`date_souhaite`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `demande_d_essai`
--

INSERT INTO `demande_d_essai` (`ref_demande`, `date_souhaite`, `modele_souhaite`, `heure`, `id_user`, `id_voiture`, `statut`, `date_demande`) VALUES
(3, '2026-04-23', 'Range Rover Evoque', '09:00:00', 11, 7, 'Terminé', '2026-04-16'),
(4, '2026-04-30', 'A6 2020', '17:00:00', 11, 3, 'Terminé', '2026-04-23'),
(6, '2026-05-05', 'A6 2020', '16:00:00', 11, 3, 'Refusé', '2026-04-28'),
(7, '2026-05-08', 'A6 2020', '16:00:00', 11, 3, 'Terminé', '2026-05-01'),
(8, '2026-04-24', 'Range Rover Evoque', '09:00:00', 11, 7, 'Refusé', '2026-04-17');

--
-- Déclencheurs `demande_d_essai`
--
DROP TRIGGER IF EXISTS `apres_demande_essai`;
DELIMITER $$
CREATE TRIGGER `apres_demande_essai` AFTER INSERT ON `demande_d_essai` FOR EACH ROW BEGIN
    UPDATE voitures 
    SET status = 'indisponible' 
    WHERE id_voiture = NEW.id_voiture;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Structure de la table `historique_maintenance`
--

DROP TABLE IF EXISTS `historique_maintenance`;
CREATE TABLE IF NOT EXISTS `historique_maintenance` (
  `id_historique` int NOT NULL AUTO_INCREMENT,
  `id_voiture` int NOT NULL,
  `date_service` date NOT NULL,
  `titre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `details` text COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id_historique`),
  KEY `fk_maintenance_voiture` (`id_voiture`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `login`
--

DROP TABLE IF EXISTS `login`;
CREATE TABLE IF NOT EXISTS `login` (
  `id_login` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `mdp` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `id_user` int NOT NULL,
  PRIMARY KEY (`id_login`),
  UNIQUE KEY `id_user` (`id_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `login`
--

INSERT INTO `login` (`id_login`, `email`, `role`, `mdp`, `id_user`) VALUES
(4, 'crow@gmail.com', 'client', '$2y$10$YQuS1q8bkaLjD2AtQ4AK3uOrnHA9QAWyNoSOacqH1jQ/a5TEdsBn.', 9),
(6, 'annah@gmail.com', 'client', '$2y$10$yP7Ihhp1efCdOEQ8j6B7je28cw2mORmqU.04QX3j3KbMQg4BCcev.', 11),
(7, 'toavina@gmail.com', 'client', '$2y$10$Foi03Q5j/7kMh4AGUZZKcetqkxwn/.O1MSIG8IIAVYlr7v9sbGAhq', 12),
(8, 'Admin@supercar.mu', 'client', '$2y$10$iILtuv/05DSMsMiqJr3i6.nEXSsLmmJQHJc1kHlV.nB2XjMnjTCuO', 14),
(9, 'admin2@supercar.mu', 'admin', '$2y$10$4E/chL38DML5yEYlqhD3Au2hMNc47BWgOZfCcE47dnsHnuDntYZxG', 15),
(10, 'jeanbezyme@gmail.com', 'client', '$2y$10$s9WJCRzQc8xt9XXq2KQTReu.BcFyYFVNBrMxLxyFRsRBsVNR82wIm', 16);

-- --------------------------------------------------------

--
-- Structure de la table `service`
--

DROP TABLE IF EXISTS `service`;
CREATE TABLE IF NOT EXISTS `service` (
  `ref_service` int NOT NULL AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `image_service` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `points_cles` text NOT NULL,
  PRIMARY KEY (`ref_service`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;

--
-- Déchargement des données de la table `service`
--

INSERT INTO `service` (`ref_service`, `type`, `image_service`, `description`, `points_cles`) VALUES
(1, 'Inspection Complète', 'service-inspection.jpg', 'Chaque véhicule passe par une inspection rigoureuse', 'Moteur et transmission,Système de freinage,Électronique embarquée'),
(2, 'Maintenance & Reconditionnement', 'Maintenance.png', 'Maintenance de chaque véhicule avant la demande d\'essai', 'Check-up "Zéro Défaut",Remise à neuf mécanique,Préparation Esthétique'),
(3, 'Garantie Étendue', 'service-garantie.jpg', 'Jusqu\'à 2 ans de garantie sur toutes nos voitures d\'occasion', 'Couverture moteur,Assistance 24/7,Véhicule de remplacement'),
(4, 'Service de reprise', 'service-reprise.jpg', 'Reprise de votre véhicule actuel contre une offre avantageuse', 'Estimation gratuite,Processus simplifié,Paiement immédiat');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

DROP TABLE IF EXISTS `utilisateurs`;
CREATE TABLE IF NOT EXISTS `utilisateurs` (
  `id_user` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `prenom` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `date_inscription` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id_user`, `nom`, `prenom`, `email`) VALUES
(4, 'Louis Marc', 'Invité', 'marclove@gmail.com'),
(5, 'Kalina ', 'Lynn', 'Lylona@gmail.com'),
(6, 'Leo', 'Paul', 'leopp@gmail.com'),
(9, 'Lola', 'Crow', 'crow@gmail.com'),
(11, 'RAZAFINDRAMIANDRA', 'Annah', 'annah@gmail.com'),
(12, 'VATOSOA', 'Toavina', 'toavina@gmail.com'),
(13, 'Mael', 'Mandresy', 'mandresy@gmail.com'),
(14, 'SUPERCAR', 'ADMIN', 'Admin@supercar.mu'),
(15, 'Super', 'Admin2', 'admin2@supercar.mu'),
(16, 'Jean', 'Saint', 'jeanbezyme@gmail.com');

-- --------------------------------------------------------

--
-- Structure de la table `voitures`
--

DROP TABLE IF EXISTS `voitures`;
CREATE TABLE IF NOT EXISTS `voitures` (
  `id_voiture` int NOT NULL AUTO_INCREMENT,
  `nb_place` int DEFAULT NULL,
  `modele` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `annee` int DEFAULT NULL,
  `nbr_km` int DEFAULT NULL,
  `prix` decimal(10,2) DEFAULT NULL,
  `marque` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `status` varchar(50) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `transmission` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Automatique',
  `motorisation` varchar(100) COLLATE utf8mb4_general_ci DEFAULT '2.0L Turbo',
  `climatisation` varchar(50) COLLATE utf8mb4_general_ci DEFAULT 'Automatique',
  `securite` varchar(255) COLLATE utf8mb4_general_ci DEFAULT 'ABS, ESP, Airbags',
  PRIMARY KEY (`id_voiture`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `voitures`
--

INSERT INTO `voitures` (`id_voiture`, `nb_place`, `modele`, `annee`, `nbr_km`, `prix`, `marque`, `status`, `image`, `transmission`, `motorisation`, `climatisation`, `securite`) VALUES
(1, 5, 'GLC-SUV', 2025, 2000, 6000000.00, 'MERCEDES-BENZ', 'disponible', 'mercedes_benz_glc_suv.jpg', 'Automatique 9G-TRONIC', '2.0L Turbo Hybrid', 'Automatique Bi-zone', 'ABS, ESP, Airbags, Lane Assist, Blind Spot'),
(2, 5, 'Série 3 2021', 2021, 28000, 2200000.00, 'BMW', 'disponible', 'bmw_serie_3.jpeg', 'Automatique Steptronic', '2.0L Turbo Diesel', 'Automatique', 'ABS, ESP, Airbags, Contrôle de traction'),
(3, 5, 'A6 2020', 2020, 35000, 1950000.00, 'AUDI', 'indisponible', 'audi_a6.jpg', 'Automatique S tronic', '2.0L TFSI Turbo', 'Automatique Bi-zone', 'ABS, ESP, Airbags, Quattro AWD'),
(4, 5, 'Classe C Coupé', 2022, 12000, 1900000.00, 'MERCEDES-BENZ', 'disponible', 'mercedes_classC.jpg', 'Automatique 9G-TRONIC', '1.5L Turbo Hybrid', 'Automatique', 'ABS, ESP, Airbags, Attention Assist'),
(5, 5, 'X5 2021', 2021, 22000, 3500000.00, 'BMW', 'disponible', 'bmw_x5.jpg', 'Automatique Steptronic 8 vitesses', '3.0L Turbo Diesel', 'Automatique Tri-zone', 'ABS, ESP, Airbags, xDrive AWD, Camera 360°'),
(6, 5, 'Q7 2020', 2020, 40000, 2800000.00, 'AUDI', 'disponible', 'audi_q7.jpg', 'Automatique Tiptronic 8 vitesses', '3.0L TDI V6', 'Automatique Tri-zone', 'ABS, ESP, Airbags, Quattro AWD, Park Assist'),
(7, 5, 'Range Rover Evoque', 2022, 30000, 4200000.00, 'LAND ROVER', 'indisponible', 'range_rover.jpg', 'Automatique 9 vitesses', '2.0L Ingenium Turbo', 'Automatique Bi-zone', 'ABS, ESP, Airbags, Terrain Response, Camera arrière'),
(12, 2, 'Type 65', 2017, 2500, 7000000.00, 'DAYTONA', 'disponible', '1789016828_daytonna_65_profil.jpg', ' boîtes manuelles 5 vitesses', '5.0L Coyote', 'Non disponible', 'Harnais 5 points Simpson, Châssis tubulaire, Cage de sécurité');

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `contact`
--
ALTER TABLE `contact`
  ADD CONSTRAINT `contact_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `utilisateurs` (`id_user`);

--
-- Contraintes pour la table `demande_d_essai`
--
ALTER TABLE `demande_d_essai`
  ADD CONSTRAINT `demande_d_essai_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `utilisateurs` (`id_user`),
  ADD CONSTRAINT `demande_d_essai_ibfk_2` FOREIGN KEY (`id_voiture`) REFERENCES `voitures` (`id_voiture`);

--
-- Contraintes pour la table `historique_maintenance`
--
ALTER TABLE `historique_maintenance`
  ADD CONSTRAINT `fk_maintenance_voiture` FOREIGN KEY (`id_voiture`) REFERENCES `voitures` (`id_voiture`) ON DELETE CASCADE;

--
-- Contraintes pour la table `login`
--
ALTER TABLE `login`
  ADD CONSTRAINT `login_ibfk_1` FOREIGN KEY (`id_user`) REFERENCES `utilisateurs` (`id_user`);

--
-- Structure de la table `accueil_brands`
--

DROP TABLE IF EXISTS `accueil_brands`;
CREATE TABLE IF NOT EXISTS `accueil_brands` (
  `id_brand` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  PRIMARY KEY (`id_brand`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `accueil_brands`
--

INSERT INTO `accueil_brands` (`id_brand`, `nom`) VALUES
(1, 'Mercedes'),
(2, 'BMW'),
(3, 'Audi');

-- --------------------------------------------------------

--
-- Structure de la table `accueil_features`
--

DROP TABLE IF EXISTS `accueil_features`;
CREATE TABLE IF NOT EXISTS `accueil_features` (
  `id_feature` int NOT NULL AUTO_INCREMENT,
  `icon` varchar(50) NOT NULL,
  `titre` varchar(100) NOT NULL,
  `description` text NOT NULL,
  PRIMARY KEY (`id_feature`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `accueil_features`
--

INSERT INTO `accueil_features` (`id_feature`, `icon`, `titre`, `description`) VALUES
(1, 'verified', 'Inspection Complète', 'Tous nos véhicules passent par une inspection rigoureuse de 150 points'),
(2, 'security', 'Garantie Étendue', 'Jusqu\'à 2 ans de garantie sur toutes nos voitures d\'occasion'),
(3, 'credit_card', 'Paiement', 'Paiement sécurisé et flexible');

-- --------------------------------------------------------

--
-- Structure de la table `accueil_slides`
--

DROP TABLE IF EXISTS `accueil_slides`;
CREATE TABLE IF NOT EXISTS `accueil_slides` (
  `id_slide` int NOT NULL AUTO_INCREMENT,
  `image` varchar(255) NOT NULL,
  `titre` varchar(255) NOT NULL,
  `sous_titre` text NOT NULL,
  `btn_text` varchar(100) NOT NULL,
  `btn_link` varchar(255) NOT NULL,
  PRIMARY KEY (`id_slide`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `accueil_slides`
--

INSERT INTO `accueil_slides` (`id_slide`, `image`, `titre`, `sous_titre`, `btn_text`, `btn_link`) VALUES
(1, 'Mercedes-Benz-S-Class.jpg', 'MERCEDES D\'OCCASION', 'Découvrez notre sélection exclusive de Mercedes d\'occasion inspectées et garanties', 'Voir la collection', 'Voitures.php?marque=MERCEDES-BENZ'),
(2, 'bmw carrousel.jpg', 'BMW D\'OCCASION', 'Performance et élégance réunies dans nos modèles BMW d\'occasion', 'Voir la collection', 'Voitures.php?marque=BMW'),
(3, 'audi_carrousel.jpeg', 'AUDI D\'OCCASION', 'Innovation et technologie au meilleur prix avec nos Audi d\'occasion', 'Voir la collection', 'Voitures.php?marque=AUDI');

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
-- --------------------------------------------------------
--
-- Structure de la table `contact_page_contenu`
-- (contenu éditable de la page Contact — absente de l'export initial)
--
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `contact_page_contenu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `page_titre` varchar(255) NOT NULL DEFAULT 'CONTACTEZ-NOUS',
  `form_titre` varchar(255) NOT NULL DEFAULT 'NOUS CONTACTER',
  `showroom_image` varchar(255) NOT NULL DEFAULT 'https://sfile.chatglm.cn/images-ppt/d0b0737833b9.jpg',
  `showroom_titre` varchar(255) NOT NULL DEFAULT 'NOTRE SHOWROOM',
  `showroom_texte` varchar(500) NOT NULL DEFAULT 'Notre emplacement est stratégique pour vous servir',
  `alert_icone` varchar(50) NOT NULL DEFAULT 'info',
  `alert_label` varchar(100) NOT NULL DEFAULT 'Information:',
  `alert_texte` varchar(500) NOT NULL DEFAULT 'Nos horaires d''été prolongés jusqu''à 18h du lundi au vendredi!',
  `telephone_icone` varchar(50) NOT NULL DEFAULT 'phone',
  `label_telephone` varchar(100) NOT NULL DEFAULT 'Téléphone',
  `telephone_texte` varchar(100) NOT NULL DEFAULT '+230 207 1234',
  `email_icone` varchar(50) NOT NULL DEFAULT 'email',
  `label_email` varchar(100) NOT NULL DEFAULT 'Email',
  `email_texte` varchar(100) NOT NULL DEFAULT 'contact@supercar.mu',
  `horaires_icone` varchar(50) NOT NULL DEFAULT 'schedule',
  `label_horaires` varchar(100) NOT NULL DEFAULT 'Horaires',
  `horaires_texte` varchar(255) NOT NULL DEFAULT 'Lun-Ven: 8h30-18h | Sam: 9h-17h',
  `benefits_icone` varchar(50) NOT NULL DEFAULT 'stars',
  `benefits_titre` varchar(255) NOT NULL DEFAULT 'POURQUOI NOUS CONTACTER?',
  `footer_adresse` varchar(255) NOT NULL DEFAULT 'Adresse: Trianon, Mauritius, 72261',
  `footer_copyright` varchar(255) NOT NULL DEFAULT '© 2027 SuperCAR - Projet Educatif - Tous droits réservés.',
  `date_modification` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `contact_page_contenu` (`id`, `page_titre`, `form_titre`, `showroom_image`, `showroom_titre`, `showroom_texte`, `alert_icone`, `alert_label`, `alert_texte`, `telephone_icone`, `label_telephone`, `telephone_texte`, `email_icone`, `label_email`, `email_texte`, `horaires_icone`, `label_horaires`, `horaires_texte`, `benefits_icone`, `benefits_titre`, `footer_adresse`, `footer_copyright`) VALUES
(1, 'CONTACTEZ', 'NOUS CONTACTER', '../images/showroom_1790235842.jpg', 'NOTRE SHOWROOM', 'Notre emplacement est stratégique pour vous servir', 'info', 'Information:', 'Nos horaires d\'été prolongés jusqu\'à 18h du lundi au vendredi!', 'phone', 'Téléphone', '+230 207 1234', 'email', 'Email', 'contact@supercar.mu', 'schedule', 'Horaires', 'Lun-Ven: 8h30-18h | Sam: 9h-17h', 'stars', 'POURQUOI NOUS CONTACTER?', 'Adresse: Trianon, Mauritius, 72261', '© 2027 SuperCAR - Projet Educatif - Tous droits réservés.');

-- --------------------------------------------------------
--
-- Structure de la table `contact_avantages`
-- (bloc « Pourquoi nous contacter ? » — absente de l'export initial)
--
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `contact_avantages` (
  `id_avantage` int NOT NULL AUTO_INCREMENT,
  `icone` varchar(50) NOT NULL DEFAULT 'check_circle',
  `texte` varchar(255) NOT NULL,
  `ordre` int NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_avantage`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `contact_avantages` (`id_avantage`, `icone`, `texte`, `ordre`) VALUES
(1, 'check_circle', 'Expertise voitures d\'occasion', 1),
(2, 'check_circle', 'Garantie 2 ans', 2),
(3, 'check_circle', 'Inspection garantie', 3),
(4, 'check_circle', 'Financement sur mesure', 4);

-- --------------------------------------------------------
--
-- Structure de la table `logs_audit` (journal d'audit)
--
-- --------------------------------------------------------

CREATE TABLE IF NOT EXISTS `logs_audit` (
  `id_log` INT NOT NULL AUTO_INCREMENT,
  `action` ENUM('ajout','modification','suppression') NOT NULL,
  `table_cible` VARCHAR(64) NOT NULL,
  `id_enregistrement` VARCHAR(32) NOT NULL,
  `libelle` VARCHAR(255) NOT NULL DEFAULT '',
  `acteur` VARCHAR(150) NOT NULL DEFAULT 'Système',
  `id_acteur` INT NULL DEFAULT NULL,
  `donnees_avant` JSON NULL DEFAULT NULL,
  `donnees_apres` JSON NULL DEFAULT NULL,
  `date_action` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_log`),
  KEY `idx_audit_date` (`date_action`),
  KEY `idx_audit_table` (`table_cible`),
  KEY `idx_audit_action` (`action`),
  KEY `idx_audit_acteur` (`acteur`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
--
-- Déclencheurs d'audit (journalisation des ajouts,
-- modifications et suppressions : table + acteur + date)
--
-- --------------------------------------------------------

-- Suppression des anciens déclencheurs d'audit
DROP TRIGGER IF EXISTS `audit_voitures_ins`;
DROP TRIGGER IF EXISTS `audit_voitures_upd`;
DROP TRIGGER IF EXISTS `audit_voitures_del`;
DROP TRIGGER IF EXISTS `audit_service_ins`;
DROP TRIGGER IF EXISTS `audit_service_upd`;
DROP TRIGGER IF EXISTS `audit_service_del`;
DROP TRIGGER IF EXISTS `audit_historique_maintenance_ins`;
DROP TRIGGER IF EXISTS `audit_historique_maintenance_upd`;
DROP TRIGGER IF EXISTS `audit_historique_maintenance_del`;
DROP TRIGGER IF EXISTS `audit_demande_d_essai_ins`;
DROP TRIGGER IF EXISTS `audit_demande_d_essai_upd`;
DROP TRIGGER IF EXISTS `audit_demande_d_essai_del`;
DROP TRIGGER IF EXISTS `audit_contact_ins`;
DROP TRIGGER IF EXISTS `audit_contact_upd`;
DROP TRIGGER IF EXISTS `audit_contact_del`;
DROP TRIGGER IF EXISTS `audit_utilisateurs_ins`;
DROP TRIGGER IF EXISTS `audit_utilisateurs_upd`;
DROP TRIGGER IF EXISTS `audit_utilisateurs_del`;
DROP TRIGGER IF EXISTS `audit_login_ins`;
DROP TRIGGER IF EXISTS `audit_login_upd`;
DROP TRIGGER IF EXISTS `audit_login_del`;
DROP TRIGGER IF EXISTS `audit_accueil_slides_ins`;
DROP TRIGGER IF EXISTS `audit_accueil_slides_upd`;
DROP TRIGGER IF EXISTS `audit_accueil_slides_del`;
DROP TRIGGER IF EXISTS `audit_accueil_brands_ins`;
DROP TRIGGER IF EXISTS `audit_accueil_brands_upd`;
DROP TRIGGER IF EXISTS `audit_accueil_brands_del`;
DROP TRIGGER IF EXISTS `audit_accueil_features_ins`;
DROP TRIGGER IF EXISTS `audit_accueil_features_upd`;
DROP TRIGGER IF EXISTS `audit_accueil_features_del`;
DROP TRIGGER IF EXISTS `audit_contact_avantages_ins`;
DROP TRIGGER IF EXISTS `audit_contact_avantages_upd`;
DROP TRIGGER IF EXISTS `audit_contact_avantages_del`;
DROP TRIGGER IF EXISTS `audit_contact_page_contenu_ins`;
DROP TRIGGER IF EXISTS `audit_contact_page_contenu_upd`;
DROP TRIGGER IF EXISTS `audit_contact_page_contenu_del`;

DELIMITER $$

-- voitures
CREATE TRIGGER `audit_voitures_ins`
AFTER INSERT ON `voitures` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'voitures',
         CAST(NEW.`id_voiture` AS CHAR),
         COALESCE(CONCAT(NEW.marque, ' ', NEW.modele, ' (id #', NEW.id_voiture, ')'), CONCAT('(id #', NEW.`id_voiture`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_voiture', NEW.`id_voiture`, 'nb_place', NEW.`nb_place`, 'modele', NEW.`modele`, 'annee', NEW.`annee`, 'nbr_km', NEW.`nbr_km`, 'prix', NEW.`prix`, 'marque', NEW.`marque`, 'status', NEW.`status`, 'image', NEW.`image`, 'transmission', NEW.`transmission`, 'motorisation', NEW.`motorisation`, 'climatisation', NEW.`climatisation`, 'securite', NEW.`securite`));
END$$
CREATE TRIGGER `audit_voitures_upd`
AFTER UPDATE ON `voitures` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'voitures',
         CAST(NEW.`id_voiture` AS CHAR),
         COALESCE(CONCAT(NEW.marque, ' ', NEW.modele, ' (id #', NEW.id_voiture, ')'), CONCAT('(id #', NEW.`id_voiture`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_voiture', OLD.`id_voiture`, 'nb_place', OLD.`nb_place`, 'modele', OLD.`modele`, 'annee', OLD.`annee`, 'nbr_km', OLD.`nbr_km`, 'prix', OLD.`prix`, 'marque', OLD.`marque`, 'status', OLD.`status`, 'image', OLD.`image`, 'transmission', OLD.`transmission`, 'motorisation', OLD.`motorisation`, 'climatisation', OLD.`climatisation`, 'securite', OLD.`securite`),
         JSON_OBJECT('id_voiture', NEW.`id_voiture`, 'nb_place', NEW.`nb_place`, 'modele', NEW.`modele`, 'annee', NEW.`annee`, 'nbr_km', NEW.`nbr_km`, 'prix', NEW.`prix`, 'marque', NEW.`marque`, 'status', NEW.`status`, 'image', NEW.`image`, 'transmission', NEW.`transmission`, 'motorisation', NEW.`motorisation`, 'climatisation', NEW.`climatisation`, 'securite', NEW.`securite`));
END$$
CREATE TRIGGER `audit_voitures_del`
AFTER DELETE ON `voitures` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'voitures',
         CAST(OLD.`id_voiture` AS CHAR),
         COALESCE(CONCAT(OLD.marque, ' ', OLD.modele, ' (id #', OLD.id_voiture, ')'), CONCAT('(id #', OLD.`id_voiture`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_voiture', OLD.`id_voiture`, 'nb_place', OLD.`nb_place`, 'modele', OLD.`modele`, 'annee', OLD.`annee`, 'nbr_km', OLD.`nbr_km`, 'prix', OLD.`prix`, 'marque', OLD.`marque`, 'status', OLD.`status`, 'image', OLD.`image`, 'transmission', OLD.`transmission`, 'motorisation', OLD.`motorisation`, 'climatisation', OLD.`climatisation`, 'securite', OLD.`securite`));
END$$

-- service
CREATE TRIGGER `audit_service_ins`
AFTER INSERT ON `service` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'service',
         CAST(NEW.`ref_service` AS CHAR),
         COALESCE(CONCAT(NEW.type, ' (ref #', NEW.ref_service, ')'), CONCAT('(id #', NEW.`ref_service`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('ref_service', NEW.`ref_service`, 'type', NEW.`type`, 'image_service', NEW.`image_service`, 'description', NEW.`description`, 'points_cles', NEW.`points_cles`));
END$$
CREATE TRIGGER `audit_service_upd`
AFTER UPDATE ON `service` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'service',
         CAST(NEW.`ref_service` AS CHAR),
         COALESCE(CONCAT(NEW.type, ' (ref #', NEW.ref_service, ')'), CONCAT('(id #', NEW.`ref_service`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('ref_service', OLD.`ref_service`, 'type', OLD.`type`, 'image_service', OLD.`image_service`, 'description', OLD.`description`, 'points_cles', OLD.`points_cles`),
         JSON_OBJECT('ref_service', NEW.`ref_service`, 'type', NEW.`type`, 'image_service', NEW.`image_service`, 'description', NEW.`description`, 'points_cles', NEW.`points_cles`));
END$$
CREATE TRIGGER `audit_service_del`
AFTER DELETE ON `service` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'service',
         CAST(OLD.`ref_service` AS CHAR),
         COALESCE(CONCAT(OLD.type, ' (ref #', OLD.ref_service, ')'), CONCAT('(id #', OLD.`ref_service`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('ref_service', OLD.`ref_service`, 'type', OLD.`type`, 'image_service', OLD.`image_service`, 'description', OLD.`description`, 'points_cles', OLD.`points_cles`));
END$$

-- historique_maintenance
CREATE TRIGGER `audit_historique_maintenance_ins`
AFTER INSERT ON `historique_maintenance` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'historique_maintenance',
         CAST(NEW.`id_historique` AS CHAR),
         COALESCE(CONCAT(NEW.titre, ' (id #', NEW.id_historique, ')'), CONCAT('(id #', NEW.`id_historique`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_historique', NEW.`id_historique`, 'id_voiture', NEW.`id_voiture`, 'date_service', NEW.`date_service`, 'titre', NEW.`titre`, 'details', NEW.`details`));
END$$
CREATE TRIGGER `audit_historique_maintenance_upd`
AFTER UPDATE ON `historique_maintenance` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'historique_maintenance',
         CAST(NEW.`id_historique` AS CHAR),
         COALESCE(CONCAT(NEW.titre, ' (id #', NEW.id_historique, ')'), CONCAT('(id #', NEW.`id_historique`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_historique', OLD.`id_historique`, 'id_voiture', OLD.`id_voiture`, 'date_service', OLD.`date_service`, 'titre', OLD.`titre`, 'details', OLD.`details`),
         JSON_OBJECT('id_historique', NEW.`id_historique`, 'id_voiture', NEW.`id_voiture`, 'date_service', NEW.`date_service`, 'titre', NEW.`titre`, 'details', NEW.`details`));
END$$
CREATE TRIGGER `audit_historique_maintenance_del`
AFTER DELETE ON `historique_maintenance` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'historique_maintenance',
         CAST(OLD.`id_historique` AS CHAR),
         COALESCE(CONCAT(OLD.titre, ' (id #', OLD.id_historique, ')'), CONCAT('(id #', OLD.`id_historique`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_historique', OLD.`id_historique`, 'id_voiture', OLD.`id_voiture`, 'date_service', OLD.`date_service`, 'titre', OLD.`titre`, 'details', OLD.`details`));
END$$

-- demande_d_essai
CREATE TRIGGER `audit_demande_d_essai_ins`
AFTER INSERT ON `demande_d_essai` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'demande_d_essai',
         CAST(NEW.`ref_demande` AS CHAR),
         COALESCE(CONCAT(NEW.modele_souhaite, ' - essai n ', NEW.ref_demande), CONCAT('(id #', NEW.`ref_demande`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('ref_demande', NEW.`ref_demande`, 'date_souhaite', NEW.`date_souhaite`, 'modele_souhaite', NEW.`modele_souhaite`, 'heure', NEW.`heure`, 'date_demande', NEW.`date_demande`, 'id_user', NEW.`id_user`, 'id_voiture', NEW.`id_voiture`, 'statut', NEW.`statut`));
END$$
CREATE TRIGGER `audit_demande_d_essai_upd`
AFTER UPDATE ON `demande_d_essai` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'demande_d_essai',
         CAST(NEW.`ref_demande` AS CHAR),
         COALESCE(CONCAT(NEW.modele_souhaite, ' - essai n ', NEW.ref_demande), CONCAT('(id #', NEW.`ref_demande`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('ref_demande', OLD.`ref_demande`, 'date_souhaite', OLD.`date_souhaite`, 'modele_souhaite', OLD.`modele_souhaite`, 'heure', OLD.`heure`, 'date_demande', OLD.`date_demande`, 'id_user', OLD.`id_user`, 'id_voiture', OLD.`id_voiture`, 'statut', OLD.`statut`),
         JSON_OBJECT('ref_demande', NEW.`ref_demande`, 'date_souhaite', NEW.`date_souhaite`, 'modele_souhaite', NEW.`modele_souhaite`, 'heure', NEW.`heure`, 'date_demande', NEW.`date_demande`, 'id_user', NEW.`id_user`, 'id_voiture', NEW.`id_voiture`, 'statut', NEW.`statut`));
END$$
CREATE TRIGGER `audit_demande_d_essai_del`
AFTER DELETE ON `demande_d_essai` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'demande_d_essai',
         CAST(OLD.`ref_demande` AS CHAR),
         COALESCE(CONCAT(OLD.modele_souhaite, ' - essai n ', OLD.ref_demande), CONCAT('(id #', OLD.`ref_demande`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('ref_demande', OLD.`ref_demande`, 'date_souhaite', OLD.`date_souhaite`, 'modele_souhaite', OLD.`modele_souhaite`, 'heure', OLD.`heure`, 'date_demande', OLD.`date_demande`, 'id_user', OLD.`id_user`, 'id_voiture', OLD.`id_voiture`, 'statut', OLD.`statut`));
END$$

-- contact
CREATE TRIGGER `audit_contact_ins`
AFTER INSERT ON `contact` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'contact',
         CAST(NEW.`id_contact` AS CHAR),
         COALESCE(CONCAT('Message : ', COALESCE(NULLIF(NEW.sujet, ''), '(sans sujet)'), ' (id #', NEW.id_contact, ')'), CONCAT('(id #', NEW.`id_contact`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_contact', NEW.`id_contact`, 'message', NEW.`message`, 'sujet', NEW.`sujet`, 'demande_info', NEW.`demande_info`, 'id_user', NEW.`id_user`, 'date_envoi', NEW.`date_envoi`, 'lu', NEW.`lu`));
END$$
CREATE TRIGGER `audit_contact_upd`
AFTER UPDATE ON `contact` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'contact',
         CAST(NEW.`id_contact` AS CHAR),
         COALESCE(CONCAT('Message : ', COALESCE(NULLIF(NEW.sujet, ''), '(sans sujet)'), ' (id #', NEW.id_contact, ')'), CONCAT('(id #', NEW.`id_contact`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_contact', OLD.`id_contact`, 'message', OLD.`message`, 'sujet', OLD.`sujet`, 'demande_info', OLD.`demande_info`, 'id_user', OLD.`id_user`, 'date_envoi', OLD.`date_envoi`, 'lu', OLD.`lu`),
         JSON_OBJECT('id_contact', NEW.`id_contact`, 'message', NEW.`message`, 'sujet', NEW.`sujet`, 'demande_info', NEW.`demande_info`, 'id_user', NEW.`id_user`, 'date_envoi', NEW.`date_envoi`, 'lu', NEW.`lu`));
END$$
CREATE TRIGGER `audit_contact_del`
AFTER DELETE ON `contact` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'contact',
         CAST(OLD.`id_contact` AS CHAR),
         COALESCE(CONCAT('Message : ', COALESCE(NULLIF(OLD.sujet, ''), '(sans sujet)'), ' (id #', OLD.id_contact, ')'), CONCAT('(id #', OLD.`id_contact`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_contact', OLD.`id_contact`, 'message', OLD.`message`, 'sujet', OLD.`sujet`, 'demande_info', OLD.`demande_info`, 'id_user', OLD.`id_user`, 'date_envoi', OLD.`date_envoi`, 'lu', OLD.`lu`));
END$$

-- utilisateurs
CREATE TRIGGER `audit_utilisateurs_ins`
AFTER INSERT ON `utilisateurs` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'utilisateurs',
         CAST(NEW.`id_user` AS CHAR),
         COALESCE(CONCAT(NEW.prenom, ' ', NEW.nom, ' (id #', NEW.id_user, ')'), CONCAT('(id #', NEW.`id_user`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_user', NEW.`id_user`, 'nom', NEW.`nom`, 'prenom', NEW.`prenom`, 'email', NEW.`email`, 'date_inscription', NEW.`date_inscription`));
END$$
CREATE TRIGGER `audit_utilisateurs_upd`
AFTER UPDATE ON `utilisateurs` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'utilisateurs',
         CAST(NEW.`id_user` AS CHAR),
         COALESCE(CONCAT(NEW.prenom, ' ', NEW.nom, ' (id #', NEW.id_user, ')'), CONCAT('(id #', NEW.`id_user`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_user', OLD.`id_user`, 'nom', OLD.`nom`, 'prenom', OLD.`prenom`, 'email', OLD.`email`, 'date_inscription', OLD.`date_inscription`),
         JSON_OBJECT('id_user', NEW.`id_user`, 'nom', NEW.`nom`, 'prenom', NEW.`prenom`, 'email', NEW.`email`, 'date_inscription', NEW.`date_inscription`));
END$$
CREATE TRIGGER `audit_utilisateurs_del`
AFTER DELETE ON `utilisateurs` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'utilisateurs',
         CAST(OLD.`id_user` AS CHAR),
         COALESCE(CONCAT(OLD.prenom, ' ', OLD.nom, ' (id #', OLD.id_user, ')'), CONCAT('(id #', OLD.`id_user`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_user', OLD.`id_user`, 'nom', OLD.`nom`, 'prenom', OLD.`prenom`, 'email', OLD.`email`, 'date_inscription', OLD.`date_inscription`));
END$$

-- login
CREATE TRIGGER `audit_login_ins`
AFTER INSERT ON `login` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'login',
         CAST(NEW.`id_login` AS CHAR),
         COALESCE(CONCAT(NEW.email, ' (id #', NEW.id_login, ')'), CONCAT('(id #', NEW.`id_login`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_login', NEW.`id_login`, 'email', NEW.`email`, 'role', NEW.`role`, 'id_user', NEW.`id_user`));
END$$
CREATE TRIGGER `audit_login_upd`
AFTER UPDATE ON `login` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'login',
         CAST(NEW.`id_login` AS CHAR),
         COALESCE(CONCAT(NEW.email, ' (id #', NEW.id_login, ')'), CONCAT('(id #', NEW.`id_login`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_login', OLD.`id_login`, 'email', OLD.`email`, 'role', OLD.`role`, 'id_user', OLD.`id_user`),
         JSON_OBJECT('id_login', NEW.`id_login`, 'email', NEW.`email`, 'role', NEW.`role`, 'id_user', NEW.`id_user`));
END$$
CREATE TRIGGER `audit_login_del`
AFTER DELETE ON `login` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'login',
         CAST(OLD.`id_login` AS CHAR),
         COALESCE(CONCAT(OLD.email, ' (id #', OLD.id_login, ')'), CONCAT('(id #', OLD.`id_login`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_login', OLD.`id_login`, 'email', OLD.`email`, 'role', OLD.`role`, 'id_user', OLD.`id_user`));
END$$

-- accueil_slides
CREATE TRIGGER `audit_accueil_slides_ins`
AFTER INSERT ON `accueil_slides` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'accueil_slides',
         CAST(NEW.`id_slide` AS CHAR),
         COALESCE(CONCAT('Slide : ', NEW.titre, ' (id #', NEW.id_slide, ')'), CONCAT('(id #', NEW.`id_slide`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_slide', NEW.`id_slide`, 'image', NEW.`image`, 'titre', NEW.`titre`, 'sous_titre', NEW.`sous_titre`, 'btn_text', NEW.`btn_text`, 'btn_link', NEW.`btn_link`));
END$$
CREATE TRIGGER `audit_accueil_slides_upd`
AFTER UPDATE ON `accueil_slides` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'accueil_slides',
         CAST(NEW.`id_slide` AS CHAR),
         COALESCE(CONCAT('Slide : ', NEW.titre, ' (id #', NEW.id_slide, ')'), CONCAT('(id #', NEW.`id_slide`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_slide', OLD.`id_slide`, 'image', OLD.`image`, 'titre', OLD.`titre`, 'sous_titre', OLD.`sous_titre`, 'btn_text', OLD.`btn_text`, 'btn_link', OLD.`btn_link`),
         JSON_OBJECT('id_slide', NEW.`id_slide`, 'image', NEW.`image`, 'titre', NEW.`titre`, 'sous_titre', NEW.`sous_titre`, 'btn_text', NEW.`btn_text`, 'btn_link', NEW.`btn_link`));
END$$
CREATE TRIGGER `audit_accueil_slides_del`
AFTER DELETE ON `accueil_slides` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'accueil_slides',
         CAST(OLD.`id_slide` AS CHAR),
         COALESCE(CONCAT('Slide : ', OLD.titre, ' (id #', OLD.id_slide, ')'), CONCAT('(id #', OLD.`id_slide`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_slide', OLD.`id_slide`, 'image', OLD.`image`, 'titre', OLD.`titre`, 'sous_titre', OLD.`sous_titre`, 'btn_text', OLD.`btn_text`, 'btn_link', OLD.`btn_link`));
END$$

-- accueil_brands
CREATE TRIGGER `audit_accueil_brands_ins`
AFTER INSERT ON `accueil_brands` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'accueil_brands',
         CAST(NEW.`id_brand` AS CHAR),
         COALESCE(CONCAT('Marque : ', NEW.nom, ' (id #', NEW.id_brand, ')'), CONCAT('(id #', NEW.`id_brand`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_brand', NEW.`id_brand`, 'nom', NEW.`nom`));
END$$
CREATE TRIGGER `audit_accueil_brands_upd`
AFTER UPDATE ON `accueil_brands` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'accueil_brands',
         CAST(NEW.`id_brand` AS CHAR),
         COALESCE(CONCAT('Marque : ', NEW.nom, ' (id #', NEW.id_brand, ')'), CONCAT('(id #', NEW.`id_brand`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_brand', OLD.`id_brand`, 'nom', OLD.`nom`),
         JSON_OBJECT('id_brand', NEW.`id_brand`, 'nom', NEW.`nom`));
END$$
CREATE TRIGGER `audit_accueil_brands_del`
AFTER DELETE ON `accueil_brands` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'accueil_brands',
         CAST(OLD.`id_brand` AS CHAR),
         COALESCE(CONCAT('Marque : ', OLD.nom, ' (id #', OLD.id_brand, ')'), CONCAT('(id #', OLD.`id_brand`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_brand', OLD.`id_brand`, 'nom', OLD.`nom`));
END$$

-- accueil_features
CREATE TRIGGER `audit_accueil_features_ins`
AFTER INSERT ON `accueil_features` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'accueil_features',
         CAST(NEW.`id_feature` AS CHAR),
         COALESCE(CONCAT('Fonction : ', NEW.titre, ' (id #', NEW.id_feature, ')'), CONCAT('(id #', NEW.`id_feature`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_feature', NEW.`id_feature`, 'icon', NEW.`icon`, 'titre', NEW.`titre`, 'description', NEW.`description`));
END$$
CREATE TRIGGER `audit_accueil_features_upd`
AFTER UPDATE ON `accueil_features` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'accueil_features',
         CAST(NEW.`id_feature` AS CHAR),
         COALESCE(CONCAT('Fonction : ', NEW.titre, ' (id #', NEW.id_feature, ')'), CONCAT('(id #', NEW.`id_feature`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_feature', OLD.`id_feature`, 'icon', OLD.`icon`, 'titre', OLD.`titre`, 'description', OLD.`description`),
         JSON_OBJECT('id_feature', NEW.`id_feature`, 'icon', NEW.`icon`, 'titre', NEW.`titre`, 'description', NEW.`description`));
END$$
CREATE TRIGGER `audit_accueil_features_del`
AFTER DELETE ON `accueil_features` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'accueil_features',
         CAST(OLD.`id_feature` AS CHAR),
         COALESCE(CONCAT('Fonction : ', OLD.titre, ' (id #', OLD.id_feature, ')'), CONCAT('(id #', OLD.`id_feature`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_feature', OLD.`id_feature`, 'icon', OLD.`icon`, 'titre', OLD.`titre`, 'description', OLD.`description`));
END$$

-- contact_avantages
CREATE TRIGGER `audit_contact_avantages_ins`
AFTER INSERT ON `contact_avantages` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'contact_avantages',
         CAST(NEW.`id_avantage` AS CHAR),
         COALESCE(CONCAT('Avantage : ', NEW.texte, ' (id #', NEW.id_avantage, ')'), CONCAT('(id #', NEW.`id_avantage`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id_avantage', NEW.`id_avantage`, 'icone', NEW.`icone`, 'texte', NEW.`texte`, 'ordre', NEW.`ordre`));
END$$
CREATE TRIGGER `audit_contact_avantages_upd`
AFTER UPDATE ON `contact_avantages` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'contact_avantages',
         CAST(NEW.`id_avantage` AS CHAR),
         COALESCE(CONCAT('Avantage : ', NEW.texte, ' (id #', NEW.id_avantage, ')'), CONCAT('(id #', NEW.`id_avantage`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_avantage', OLD.`id_avantage`, 'icone', OLD.`icone`, 'texte', OLD.`texte`, 'ordre', OLD.`ordre`),
         JSON_OBJECT('id_avantage', NEW.`id_avantage`, 'icone', NEW.`icone`, 'texte', NEW.`texte`, 'ordre', NEW.`ordre`));
END$$
CREATE TRIGGER `audit_contact_avantages_del`
AFTER DELETE ON `contact_avantages` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'contact_avantages',
         CAST(OLD.`id_avantage` AS CHAR),
         COALESCE(CONCAT('Avantage : ', OLD.texte, ' (id #', OLD.id_avantage, ')'), CONCAT('(id #', OLD.`id_avantage`, ')')),
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id_avantage', OLD.`id_avantage`, 'icone', OLD.`icone`, 'texte', OLD.`texte`, 'ordre', OLD.`ordre`));
END$$

-- contact_page_contenu
CREATE TRIGGER `audit_contact_page_contenu_ins`
AFTER INSERT ON `contact_page_contenu` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('ajout',
         'contact_page_contenu',
         CAST(NEW.`id` AS CHAR),
         'Contenu de la page Contact',
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         NULL,
         JSON_OBJECT('id', NEW.`id`, 'page_titre', NEW.`page_titre`, 'form_titre', NEW.`form_titre`, 'showroom_image', NEW.`showroom_image`, 'showroom_titre', NEW.`showroom_titre`, 'showroom_texte', NEW.`showroom_texte`, 'alert_icone', NEW.`alert_icone`, 'alert_label', NEW.`alert_label`, 'alert_texte', NEW.`alert_texte`, 'telephone_icone', NEW.`telephone_icone`, 'label_telephone', NEW.`label_telephone`, 'telephone_texte', NEW.`telephone_texte`, 'email_icone', NEW.`email_icone`, 'label_email', NEW.`label_email`, 'email_texte', NEW.`email_texte`, 'horaires_icone', NEW.`horaires_icone`, 'label_horaires', NEW.`label_horaires`, 'horaires_texte', NEW.`horaires_texte`, 'benefits_icone', NEW.`benefits_icone`, 'benefits_titre', NEW.`benefits_titre`, 'footer_adresse', NEW.`footer_adresse`, 'footer_copyright', NEW.`footer_copyright`, 'date_modification', NEW.`date_modification`));
END$$
CREATE TRIGGER `audit_contact_page_contenu_upd`
AFTER UPDATE ON `contact_page_contenu` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`, `donnees_apres`)
  VALUES ('modification',
         'contact_page_contenu',
         CAST(NEW.`id` AS CHAR),
         'Contenu de la page Contact',
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id', OLD.`id`, 'page_titre', OLD.`page_titre`, 'form_titre', OLD.`form_titre`, 'showroom_image', OLD.`showroom_image`, 'showroom_titre', OLD.`showroom_titre`, 'showroom_texte', OLD.`showroom_texte`, 'alert_icone', OLD.`alert_icone`, 'alert_label', OLD.`alert_label`, 'alert_texte', OLD.`alert_texte`, 'telephone_icone', OLD.`telephone_icone`, 'label_telephone', OLD.`label_telephone`, 'telephone_texte', OLD.`telephone_texte`, 'email_icone', OLD.`email_icone`, 'label_email', OLD.`label_email`, 'email_texte', OLD.`email_texte`, 'horaires_icone', OLD.`horaires_icone`, 'label_horaires', OLD.`label_horaires`, 'horaires_texte', OLD.`horaires_texte`, 'benefits_icone', OLD.`benefits_icone`, 'benefits_titre', OLD.`benefits_titre`, 'footer_adresse', OLD.`footer_adresse`, 'footer_copyright', OLD.`footer_copyright`, 'date_modification', OLD.`date_modification`),
         JSON_OBJECT('id', NEW.`id`, 'page_titre', NEW.`page_titre`, 'form_titre', NEW.`form_titre`, 'showroom_image', NEW.`showroom_image`, 'showroom_titre', NEW.`showroom_titre`, 'showroom_texte', NEW.`showroom_texte`, 'alert_icone', NEW.`alert_icone`, 'alert_label', NEW.`alert_label`, 'alert_texte', NEW.`alert_texte`, 'telephone_icone', NEW.`telephone_icone`, 'label_telephone', NEW.`label_telephone`, 'telephone_texte', NEW.`telephone_texte`, 'email_icone', NEW.`email_icone`, 'label_email', NEW.`label_email`, 'email_texte', NEW.`email_texte`, 'horaires_icone', NEW.`horaires_icone`, 'label_horaires', NEW.`label_horaires`, 'horaires_texte', NEW.`horaires_texte`, 'benefits_icone', NEW.`benefits_icone`, 'benefits_titre', NEW.`benefits_titre`, 'footer_adresse', NEW.`footer_adresse`, 'footer_copyright', NEW.`footer_copyright`, 'date_modification', NEW.`date_modification`));
END$$
CREATE TRIGGER `audit_contact_page_contenu_del`
AFTER DELETE ON `contact_page_contenu` FOR EACH ROW
BEGIN
  INSERT INTO `logs_audit` (`action`, `table_cible`, `id_enregistrement`, `libelle`, `acteur`, `id_acteur`, `donnees_avant`)
  VALUES ('suppression',
         'contact_page_contenu',
         CAST(OLD.`id` AS CHAR),
         'Contenu de la page Contact',
         COALESCE(NULLIF(@audit_acteur, ''), 'Système'),
         @audit_acteur_id,
         JSON_OBJECT('id', OLD.`id`, 'page_titre', OLD.`page_titre`, 'form_titre', OLD.`form_titre`, 'showroom_image', OLD.`showroom_image`, 'showroom_titre', OLD.`showroom_titre`, 'showroom_texte', OLD.`showroom_texte`, 'alert_icone', OLD.`alert_icone`, 'alert_label', OLD.`alert_label`, 'alert_texte', OLD.`alert_texte`, 'telephone_icone', OLD.`telephone_icone`, 'label_telephone', OLD.`label_telephone`, 'telephone_texte', OLD.`telephone_texte`, 'email_icone', OLD.`email_icone`, 'label_email', OLD.`label_email`, 'email_texte', OLD.`email_texte`, 'horaires_icone', OLD.`horaires_icone`, 'label_horaires', OLD.`label_horaires`, 'horaires_texte', OLD.`horaires_texte`, 'benefits_icone', OLD.`benefits_icone`, 'benefits_titre', OLD.`benefits_titre`, 'footer_adresse', OLD.`footer_adresse`, 'footer_copyright', OLD.`footer_copyright`, 'date_modification', OLD.`date_modification`));
END$$

DELIMITER ;

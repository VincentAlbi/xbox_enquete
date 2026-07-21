-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : mar. 21 juil. 2026 à 07:27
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
-- Base de données : `xbox_enquete`
--

-- --------------------------------------------------------

--
-- Structure de la table `admin`
--

DROP TABLE IF EXISTS `admin`;
CREATE TABLE IF NOT EXISTS `admin` (
  `id_admin` int NOT NULL AUTO_INCREMENT,
  `login` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mdp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_admin`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `choix`
--

DROP TABLE IF EXISTS `choix`;
CREATE TABLE IF NOT EXISTS `choix` (
  `id_choix` int NOT NULL AUTO_INCREMENT,
  `id_question` int NOT NULL,
  `texte_choix` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_choix`),
  KEY `id_question` (`id_question`)
) ENGINE=MyISAM AUTO_INCREMENT=175 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `choix`
--

INSERT INTO `choix` (`id_choix`, `id_question`, `texte_choix`) VALUES
(1, 1, 'Compétitif'),
(2, 1, 'Nomade'),
(3, 1, 'Casual'),
(4, 1, 'Hardcore gamer'),
(5, 2, '0-5h'),
(6, 2, '5-10h'),
(7, 2, '10-20h'),
(8, 2, '20-40h'),
(9, 2, '40h+'),
(10, 3, 'Xbox'),
(11, 3, 'PlayStation'),
(12, 3, 'Nintendo Switch'),
(13, 3, 'PC'),
(14, 3, 'Mobile'),
(15, 4, 'Oui'),
(16, 4, 'Non'),
(17, 5, 'Aucune'),
(18, 5, 'Xbox One'),
(19, 5, 'Xbox One X'),
(20, 5, 'Xbox Series S'),
(21, 5, 'Xbox Series X'),
(22, 6, 'Oui'),
(23, 6, 'Non'),
(24, 7, 'Aucun'),
(25, 7, 'Game Pass Console'),
(26, 7, 'Game Pass PC'),
(27, 7, 'Game Pass Ultimate'),
(28, 7, 'Game Pass Core'),
(29, 8, 'Très satisfait'),
(30, 8, 'Satisfait'),
(31, 8, 'Peu satisfait'),
(32, 8, 'Pas satisfait'),
(33, 9, 'Oui'),
(34, 9, 'Non'),
(35, 9, 'Peut-être'),
(36, 10, 'Oui'),
(37, 10, 'Non'),
(38, 10, 'Sans opinion'),
(39, 11, 'Jamais'),
(40, 11, 'Parfois'),
(41, 11, 'Souvent'),
(42, 11, 'Très souvent'),
(43, 12, 'Oui'),
(44, 12, 'Non'),
(45, 12, 'Peut-être'),
(46, 13, 'Oui'),
(47, 13, 'Non'),
(48, 14, 'Très satisfait'),
(49, 14, 'Satisfait'),
(50, 14, 'Peu satisfait'),
(51, 14, 'Pas satisfait'),
(52, 15, 'Oui'),
(53, 15, 'Non'),
(54, 15, 'Peut-être'),
(55, 16, 'Oui'),
(56, 16, 'Non'),
(57, 16, 'Parfois'),
(58, 17, 'Très important'),
(59, 17, 'Important'),
(60, 17, 'Peu important'),
(61, 17, 'Pas important'),
(62, 18, 'Oui'),
(63, 18, 'Non'),
(64, 18, 'Sans opinion'),
(65, 19, 'FPS'),
(66, 19, 'RPG'),
(67, 19, 'Jeux narratifs'),
(68, 19, 'Jeux compétitifs'),
(69, 19, 'Jeux familiaux'),
(70, 19, 'Jeux indépendants'),
(71, 19, 'Jeux AAA'),
(72, 20, 'Oui'),
(73, 20, 'Non'),
(74, 20, 'Parfois'),
(75, 21, 'Oui'),
(76, 21, 'Non'),
(77, 21, 'Parfois'),
(78, 22, 'Solo'),
(79, 22, 'Multijoueur'),
(80, 22, 'Les deux'),
(81, 23, 'Très important'),
(82, 23, 'Important'),
(83, 23, 'Peu important'),
(84, 23, 'Pas important'),
(85, 24, 'Très important'),
(86, 24, 'Important'),
(87, 24, 'Peu important'),
(88, 24, 'Pas important'),
(89, 25, 'Oui'),
(90, 25, 'Non'),
(91, 25, 'Parfois'),
(92, 26, 'Oui'),
(93, 26, 'Non'),
(94, 26, 'Parfois'),
(95, 27, 'Oui'),
(96, 27, 'Non'),
(97, 27, 'Parfois'),
(98, 28, 'Oui'),
(99, 28, 'Non'),
(100, 28, 'Parfois'),
(101, 29, 'Oui'),
(102, 29, 'Non'),
(103, 29, 'Parfois'),
(104, 30, 'Oui'),
(105, 30, 'Non'),
(106, 30, 'Trop cher'),
(107, 30, 'Bon rapport qualité/prix'),
(108, 31, 'Oui'),
(109, 31, 'Non'),
(110, 31, 'Sans opinion'),
(111, 32, 'Oui'),
(112, 32, 'Non'),
(113, 32, 'Sans opinion'),
(114, 33, 'Oui'),
(115, 33, 'Non'),
(116, 33, 'Sans opinion'),
(117, 34, 'Oui'),
(118, 34, 'Non'),
(119, 34, 'Sans opinion'),
(120, 35, 'Oui'),
(121, 35, 'Non'),
(122, 35, 'Peut-être'),
(123, 36, 'Oui'),
(124, 36, 'Non'),
(125, 36, 'Peut-être'),
(126, 37, 'Oui'),
(127, 37, 'Non'),
(128, 37, 'Peut-être'),
(129, 38, 'Oui'),
(130, 38, 'Non'),
(131, 38, 'Sans opinion'),
(132, 39, 'Oui'),
(133, 39, 'Non'),
(134, 39, 'Sans opinion'),
(135, 40, 'Oui'),
(136, 40, 'Non'),
(137, 40, 'Sans opinion'),
(138, 41, 'Oui'),
(139, 41, 'Non'),
(140, 41, 'Sans opinion'),
(141, 42, 'Oui'),
(142, 42, 'Non'),
(143, 42, 'Sans opinion'),
(144, 43, 'Oui'),
(145, 43, 'Non'),
(146, 43, 'Peut-être'),
(147, 44, 'Oui'),
(148, 44, 'Non'),
(149, 44, 'Peut-être'),
(150, 45, 'Oui'),
(151, 45, 'Non'),
(152, 45, 'Peut-être'),
(153, 46, 'Oui'),
(154, 46, 'Non'),
(155, 46, 'Peut-être'),
(156, 47, 'Très satisfait'),
(157, 47, 'Satisfait'),
(158, 47, 'Peu satisfait'),
(159, 47, 'Pas satisfait'),
(160, 48, 'Oui'),
(161, 48, 'Non'),
(162, 48, 'Peut-être'),
(163, 49, 'Plus d\'exclusivités'),
(164, 49, 'Plus de jeux AAA'),
(165, 49, 'Plus de jeux indépendants'),
(166, 49, 'Plus de cloud gaming'),
(167, 49, 'Plus de hardware'),
(168, 49, 'Plus de jeux mobiles'),
(169, 50, 'Plus d\'exclusivités'),
(170, 50, 'Plus de studios internes'),
(171, 50, 'Plus de cloud gaming'),
(172, 50, 'Plus de consoles portables'),
(173, 50, 'Plus de jeux familiaux'),
(174, 50, 'Plus de jeux compétitifs');

-- --------------------------------------------------------

--
-- Structure de la table `connexion`
--

DROP TABLE IF EXISTS `connexion`;
CREATE TABLE IF NOT EXISTS `connexion` (
  `id_connexion` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mdp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_utilisateur` int NOT NULL,
  PRIMARY KEY (`id_connexion`),
  UNIQUE KEY `email` (`email`),
  KEY `id_utilisateur` (`id_utilisateur`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `question`
--

DROP TABLE IF EXISTS `question`;
CREATE TABLE IF NOT EXISTS `question` (
  `id_question` int NOT NULL AUTO_INCREMENT,
  `texte_question` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_question`)
) ENGINE=MyISAM AUTO_INCREMENT=51 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `question`
--

INSERT INTO `question` (`id_question`, `texte_question`) VALUES
(1, 'Quel type de joueur êtes-vous ?'),
(2, 'Combien d\'heures jouez-vous par semaine ?'),
(3, 'Sur quelles plateformes jouez-vous le plus souvent ?'),
(4, 'Possédez-vous actuellement une console Xbox ?'),
(5, 'Quelle génération Xbox possédez-vous ?'),
(6, 'Utilisez-vous le Xbox Game Pass ?'),
(7, 'Quelle formule Game Pass utilisez-vous ?'),
(8, 'Êtes-vous satisfait du catalogue Game Pass ?'),
(9, 'Seriez-vous intéressé par une console Xbox portable ?'),
(10, 'Pensez-vous que Xbox devrait sortir une console hybride comme la Nintendo Switch ?'),
(11, 'Jouez-vous souvent en mobilité (train, bus, déplacements) ?'),
(12, 'Le cloud gaming vous intéresse-t-il ?'),
(13, 'Avez-vous déjà utilisé Xbox Cloud Gaming ?'),
(14, 'Êtes-vous satisfait des performances du cloud gaming ?'),
(15, 'Pensez-vous que les consoles physiques vont disparaître ?'),
(16, 'Achetez-vous encore des jeux en version physique ?'),
(17, 'Les exclusivités Xbox sont-elles importantes pour vous ?'),
(18, 'Pensez-vous que Xbox manque d\'exclusivités fortes ?'),
(19, 'Quel type de jeux attendez-vous le plus de Xbox ?'),
(20, 'Les jeux indépendants sont-ils importants pour vous ?'),
(21, 'Les jeux AAA sont-ils importants pour vous ?'),
(22, 'Jouez-vous principalement en solo ou en multijoueur ?'),
(23, 'Le multijoueur compétitif est-il important pour vous ?'),
(24, 'Le multijoueur coopératif est-il important pour vous ?'),
(25, 'La performance (FPS, résolution) est-elle un critère essentiel pour vous ?'),
(26, 'La portabilité est-elle un critère essentiel pour vous ?'),
(27, 'La simplicité d\'utilisation est-elle un critère essentiel pour vous ?'),
(28, 'Le prix des consoles est-il un frein pour vous ?'),
(29, 'Le prix des jeux est-il un frein pour vous ?'),
(30, 'Le prix du Game Pass est-il adapté selon vous ?'),
(31, 'Xbox devrait-elle proposer plus de jeux familiaux ?'),
(32, 'Xbox devrait-elle proposer plus de jeux compétitifs ?'),
(33, 'Xbox devrait-elle proposer plus de jeux narratifs ?'),
(34, 'Xbox devrait-elle proposer plus de jeux mobiles ?'),
(35, 'Seriez-vous intéressé par un Game Pass dédié aux jeux mobiles ?'),
(36, 'Seriez-vous intéressé par un Game Pass familial ?'),
(37, 'Seriez-vous intéressé par un Game Pass moins cher mais limité ?'),
(38, 'Pensez-vous que Xbox devrait investir davantage dans le cloud gaming ?'),
(39, 'Pensez-vous que Xbox devrait investir davantage dans les exclusivités ?'),
(40, 'Pensez-vous que Xbox devrait investir davantage dans les studios internes ?'),
(41, 'Pensez-vous que Xbox devrait collaborer avec Nintendo ?'),
(42, 'Pensez-vous que Xbox devrait collaborer avec PlayStation ?'),
(43, 'Seriez-vous intéressé par une Xbox 100% dématérialisée ?'),
(44, 'Seriez-vous intéressé par une Xbox orientée uniquement cloud ?'),
(45, 'Seriez-vous intéressé par une Xbox très compacte ?'),
(46, 'Seriez-vous intéressé par une Xbox haut de gamme très puissante ?'),
(47, 'Quel est votre niveau de satisfaction global envers Xbox ?'),
(48, 'Recommanderiez-vous Xbox à vos amis ?'),
(49, 'Quelle évolution attendez-vous le plus de la marque Xbox ?'),
(50, 'Quel avenir souhaitez-vous pour la marque Xbox ?');

-- --------------------------------------------------------

--
-- Structure de la table `reponse`
--

DROP TABLE IF EXISTS `reponse`;
CREATE TABLE IF NOT EXISTS `reponse` (
  `id_reponse` int NOT NULL AUTO_INCREMENT,
  `id_utilisateur` int NOT NULL,
  `id_question` int NOT NULL,
  `id_choix` int NOT NULL,
  PRIMARY KEY (`id_reponse`),
  KEY `id_utilisateur` (`id_utilisateur`),
  KEY `id_question` (`id_question`),
  KEY `id_choix` (`id_choix`)
) ENGINE=MyISAM AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `reponse`
--

INSERT INTO `reponse` (`id_reponse`, `id_utilisateur`, `id_question`, `id_choix`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 7),
(3, 1, 3, 11),
(4, 1, 4, 16),
(5, 1, 5, 20),
(6, 1, 6, 23),
(7, 1, 7, 27),
(8, 1, 8, 29),
(9, 1, 9, 33),
(10, 1, 10, 37),
(11, 1, 11, 42),
(12, 1, 12, 45),
(13, 1, 13, 46),
(14, 1, 14, 50),
(15, 1, 15, 52),
(16, 1, 16, 56),
(17, 1, 17, 60),
(18, 1, 18, 62),
(19, 1, 19, 67),
(20, 1, 20, 73),
(21, 1, 21, 77),
(22, 1, 22, 80),
(23, 1, 23, 83),
(24, 1, 24, 85),
(25, 1, 25, 91),
(26, 1, 26, 94),
(27, 1, 27, 95),
(28, 1, 28, 98),
(29, 1, 29, 101),
(30, 1, 30, 106),
(31, 1, 31, 109),
(32, 1, 32, 112),
(33, 1, 33, 116),
(34, 1, 34, 117),
(35, 1, 35, 120),
(36, 1, 36, 125),
(37, 1, 37, 127),
(38, 1, 38, 129),
(39, 1, 39, 134),
(40, 1, 40, 136),
(41, 1, 41, 138),
(42, 1, 42, 141),
(43, 1, 43, 145),
(44, 1, 44, 148),
(45, 1, 45, 152),
(46, 1, 46, 155),
(47, 1, 47, 158),
(48, 1, 48, 161),
(49, 1, 49, 164),
(50, 1, 50, 171),
(51, 2, 1, 4),
(52, 2, 2, 9),
(53, 2, 3, 13),
(54, 2, 4, 15),
(55, 2, 5, 19),
(56, 2, 6, 22),
(57, 2, 7, 25),
(58, 2, 8, 30),
(59, 2, 9, 34),
(60, 2, 10, 37),
(61, 2, 11, 40),
(62, 2, 12, 44),
(63, 2, 13, 47),
(64, 2, 14, 48),
(65, 2, 15, 53),
(66, 2, 16, 57),
(67, 2, 17, 58),
(68, 2, 18, 64),
(69, 2, 19, 66),
(70, 2, 20, 74),
(71, 2, 21, 75),
(72, 2, 22, 79),
(73, 2, 23, 82),
(74, 2, 24, 87),
(75, 2, 25, 89),
(76, 2, 26, 93),
(77, 2, 27, 96),
(78, 2, 28, 100),
(79, 2, 29, 101),
(80, 2, 30, 105),
(81, 2, 31, 110),
(82, 2, 32, 113),
(83, 2, 33, 116),
(84, 2, 34, 119),
(85, 2, 35, 122),
(86, 2, 36, 125),
(87, 2, 37, 126),
(88, 2, 38, 131),
(89, 2, 39, 133),
(90, 2, 40, 135),
(91, 2, 41, 139),
(92, 2, 42, 143),
(93, 2, 43, 144),
(94, 2, 44, 149),
(95, 2, 45, 150),
(96, 2, 46, 154),
(97, 2, 47, 159),
(98, 2, 48, 161),
(99, 2, 49, 167),
(100, 2, 50, 174),
(101, 2, 1, 4),
(102, 2, 2, 9),
(103, 2, 3, 13),
(104, 2, 4, 15),
(105, 2, 5, 19),
(106, 2, 6, 22),
(107, 2, 7, 25),
(108, 2, 8, 30),
(109, 2, 9, 34),
(110, 2, 10, 37),
(111, 2, 11, 40),
(112, 2, 12, 44),
(113, 2, 13, 47),
(114, 2, 14, 48),
(115, 2, 15, 53),
(116, 2, 16, 57),
(117, 2, 17, 58),
(118, 2, 18, 64),
(119, 2, 19, 66),
(120, 2, 20, 74),
(121, 2, 21, 75),
(122, 2, 22, 79),
(123, 2, 23, 82),
(124, 2, 24, 87),
(125, 2, 25, 89),
(126, 2, 26, 93),
(127, 2, 27, 96),
(128, 2, 28, 100),
(129, 2, 29, 101),
(130, 2, 30, 105),
(131, 2, 31, 110),
(132, 2, 32, 113),
(133, 2, 33, 116),
(134, 2, 34, 119),
(135, 2, 35, 122),
(136, 2, 36, 125),
(137, 2, 37, 126),
(138, 2, 38, 131),
(139, 2, 39, 133),
(140, 2, 40, 135),
(141, 2, 41, 139),
(142, 2, 42, 143),
(143, 2, 43, 144),
(144, 2, 44, 149),
(145, 2, 45, 150),
(146, 2, 46, 154),
(147, 2, 47, 159),
(148, 2, 48, 161),
(149, 2, 49, 167),
(150, 2, 50, 174);

-- --------------------------------------------------------

--
-- Structure de la table `utilisateur`
--

DROP TABLE IF EXISTS `utilisateur`;
CREATE TABLE IF NOT EXISTS `utilisateur` (
  `id_utilisateur` int NOT NULL AUTO_INCREMENT,
  `pseudo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mail` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mdp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `age` int DEFAULT NULL,
  `type_joueur` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_utilisateur`),
  UNIQUE KEY `mail` (`mail`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `utilisateur`
--

INSERT INTO `utilisateur` (`id_utilisateur`, `pseudo`, `mail`, `mdp`, `age`, `type_joueur`) VALUES
(1, 'VINCENTVINCENT', 'vincentalbiges@gmail.com', '$2y$10$o99qmbypkyZ7GUgFmiqp3.MtwcREA2nv9MFN06K4kuTySBg51McK6', 25, 'casual'),
(2, 'victoria', 'victoria@gmail.com', '$2y$10$pSQC/eodaPOUH.T9HenbKeeTU4w2bt5rmsDqYLbyV5MP5wJvPDkZe', 44, 'casual'),
(3, 'JULIANDERSON', 'juliaanderson@outlook.com', '$2y$10$YUM9fH1ac.DYOxgczrGOL.anFCTsxYCRYH8QZlrq3UuVlzpbllSlS', 22, 'hardcore'),
(4, 'jujufitcat345', 'JUJU@gmail.com', '$2y$10$0FzRTTnpYrML9LOqX2AB/OCLhFZOEeq2moxBMtKkvUjzv3KqBPPiS', 34, 'nomade');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

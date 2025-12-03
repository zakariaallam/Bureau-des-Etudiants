CREATE TABLE `Evenement` (
  `Id` int PRIMARY KEY AUTO_INCREMENT ,
  `Nom` varchar(200) NOT NULL,
  `Description` varchar(256) ,
  `Lieu` varchar(200) ,
  `Budget` DECIMAL ,
  `Date_heur` date 
);

-- --------------------------------------------------------

--
-- Table structure for table `Member`
--

CREATE TABLE `Member` (
  `Id` int PRIMARY KEY AUTO_INCREMENT ,
  `Nom` varchar(200) ,
  `Email` varchar(256) NOT NULL,
  `Role` varchar(200) ,
  `Date_heur` date 
);

-- --------------------------------------------------------

--
-- Table structure for table `Participant`
--

CREATE TABLE `Participant` (
  `Id` int PRIMARY KEY AUTO_INCREMENT ,
  `FirstName` varchar(200) ,
  `LastName` varchar(200) ,
  `Email` varchar(256) NOT NULL,
  `Actif` varchar(100) 
);

-- --------------------------------------------------------

--
-- Table structure for table `Sponsore`
--

CREATE TABLE `Sponsore` (
  `Id` int PRIMARY KEY AUTO_INCREMENT ,
  `Nom` varchar(200) ,
  `Contact` varchar(256) ,
  `Montant` double ,
);
-- --------------------------------------------------------

--
-- Table structure for table `Evenement_participant`
--

CREATE TABLE `Evenement_participant` (
  `Id_participant` int ,
  `Id_evenement` int ,
  FOREIGN key (`Id_evenement`) REFERENCES `Evenement`(`Id`),
  FOREIGN key (`Id_participant`) REFERENCES `Participant`(`Id`)
);

-- --------------------------------------------------------

--
-- Table structure for table `Member_evenement`
--

CREATE TABLE `Member_evenement` (
  `Id_member` int NOT NULL,
  `Id_evenement` int NOT NULL,
  FOREIGN key (`Id_member`) REFERENCES `Member`(`Id`),
  FOREIGN key (`Id_evenement`) REFERENCES `Evenement`(`Id`)
);

-- --------------------------------------------------------

--
-- Table structure for table `sponsore_participant`
--

CREATE TABLE `sponsore_participant` (
  (`Id_sponsore`,`Id_evenement`)
  FOREIGN key (`Id_sponsore`) REFERENCES `Sponsore`(`Id`),
  FOREIGN key (`Id_evenement`) REFERENCES `Evenement`(`Id`)
);


-- insert in to table evenment 

INSERT INTO `Evenement` (`Nom`,`Description`,`Lieu`,`Budget`,`Date_heur`) VALUES ("X"," shgsf eyet hddg","quartie dakhla",10000,"2015-11-29");


-- insert in to table Member 

INSERT INTO `Member` (`Nom`,`Email`,`Role`,`Date_heur`) VALUES ("X","X@gmail.com","responsable","2015-11-29");

-- insert in to table evenment 

INSERT INTO `Participant` (`Firstname`,`Lastname`,`Email`,`Actif`) VALUES ("X","Z","X@gamil.com","invité");

-- insert in to table evenment 

INSERT INTO `Sponsore` (`Nom`,`Contact`,`Montant`) VALUES ("X","",16600);


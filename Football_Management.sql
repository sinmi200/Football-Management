DROP DATABASE IF EXISTS Football_Management ;

CREATE DATABASE IF NOT EXISTS Football_Management;

USE Football_Management;

CREATE TABLE Clubs
(club_id CHAR(3) PRIMARY KEY,
 club_name VARCHAR(100) NOT NULL UNIQUE,
 location VARCHAR(100),
 city VARCHAR(100),
 postcode VARCHAR(100));

CREATE TABLE Players
(player_id CHAR(3) PRIMARY KEY  NOT NULL,
 player_name VARCHAR(100) NOT NULL,
 player_birth DATE,
 nationality VARCHAR(100),
 club_id CHAR(3),
FOREIGN KEY (club_id) REFERENCES Clubs(club_id)
 );
  
CREATE TABLE Positions
(position_name VARCHAR (100) PRIMARY KEY,
position_description VARCHAR (1000) NOT NULL);


CREATE TABLE Competitions
(competition_id CHAR(3) PRIMARY KEY,
 competition_name VARCHAR(100) NOT NULL);

CREATE TABLE ClubCompetitions
(club_id CHAR(3),
 competition_id CHAR(3),
 PRIMARY KEY (club_id, competition_id),
 FOREIGN KEY (club_id) REFERENCES Clubs(club_id),
 FOREIGN KEY (competition_id) REFERENCES Competitions(competition_id));

CREATE TABLE PlayerPositions
(player_id CHAR(3),
 position_name VARCHAR(100),
 PRIMARY KEY (player_id, position_name),
 FOREIGN KEY (player_id) REFERENCES Players(player_id),
 FOREIGN KEY (position_name) REFERENCES Positions(position_name)
);

CREATE TABLE Matches 
(match_id CHAR(3) PRIMARY KEY,
 home_club_id CHAR(3) NOT NULL,
 away_club_id CHAR(3) NOT NULL,
 competition_id CHAR(3),
 match_date DATE,
 home_score INT,
 away_score INT,
 FOREIGN KEY (home_club_id) REFERENCES Clubs(club_id),
 FOREIGN KEY (away_club_id) REFERENCES Clubs(club_id),
 FOREIGN KEY (competition_id) REFERENCES Competitions(competition_id),
 CHECK (home_club_id <> away_club_id),
 CHECK (home_score IS NULL OR home_score >= 0),
CHECK (away_score IS NULL OR away_score >= 0));



CREATE DATABASE StreamSphereDB;
GO

USE StreamSphereDB;
GO

CREATE TABLE Genre(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
        CONSTRAINT UK_Genre_Name UNIQUE
);
GO

CREATE TABLE Director(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE Actor(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
);
GO

CREATE TABLE Rating(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Rate NVARCHAR(10) NOT NULL
        CONSTRAINT UK_Rating_Rate UNIQUE
);
GO

CREATE TABLE Series(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
        CONSTRAINT UK_Series_Name UNIQUE,
    ReleaseDate DATE NOT NULL,
    RatingID INT,
    GenreID INT,
    DirectorID INT,

    CONSTRAINT FK_Series_Rating
        FOREIGN KEY (RatingID) REFERENCES Rating(ID),

    CONSTRAINT FK_Series_Genre
        FOREIGN KEY (GenreID) REFERENCES Genre(ID),

    CONSTRAINT FK_Series_Director
        FOREIGN KEY (DirectorID) REFERENCES Director(ID)
);
GO

CREATE TABLE Episode(
    ID INT PRIMARY KEY IDENTITY(1,1),
    SeasonNumber INT NOT NULL,
    Name NVARCHAR(50) NOT NULL,
    Number INT NOT NULL,
    ReleaseDate DATE NOT NULL,
    SeriesID INT NOT NULL,

    CONSTRAINT FK_Episode_Series
        FOREIGN KEY (SeriesID) REFERENCES Series(ID),

    CONSTRAINT UK_Episode_Number
        UNIQUE (SeriesID, SeasonNumber, Number)
);
GO

CREATE TABLE Movie(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Name NVARCHAR(50) NOT NULL
        CONSTRAINT UK_Movie_Name UNIQUE,
    ReleaseDate DATE NOT NULL,
    RatingID INT,
    DirectorID INT,
    GenreID INT,

    CONSTRAINT FK_Movie_Rating
        FOREIGN KEY (RatingID) REFERENCES Rating(ID),

    CONSTRAINT FK_Movie_Director
        FOREIGN KEY (DirectorID) REFERENCES Director(ID),

    CONSTRAINT FK_Movie_Genre
        FOREIGN KEY (GenreID) REFERENCES Genre(ID)
);
GO

CREATE TABLE Cast(
    ID INT PRIMARY KEY IDENTITY(1,1),
    MovieID INT NULL,
    ActorID INT NOT NULL,
    SeriesID INT NULL,
    Role NVARCHAR(100) NOT NULL,

    CONSTRAINT FK_Cast_Movie
        FOREIGN KEY (MovieID) REFERENCES Movie(ID),

    CONSTRAINT FK_Cast_Actor
        FOREIGN KEY (ActorID) REFERENCES Actor(ID),

    CONSTRAINT FK_Cast_Series
        FOREIGN KEY (SeriesID) REFERENCES Series(ID),

    CONSTRAINT CK_Cast_Title CHECK (
        (MovieID IS NOT NULL AND SeriesID IS NULL)
        OR
        (MovieID IS NULL AND SeriesID IS NOT NULL)
    ),

    CONSTRAINT UK_Cast
        UNIQUE (MovieID, ActorID, SeriesID, Role)
);
GO



USE StreamSphereDB;
GO

-- =====================================
-- 1. INSERT GENRES
-- =====================================

INSERT INTO Genre (GenreName)
VALUES
(N'Action'),
(N'Science Fiction'),
(N'Drama');
GO

-- =====================================
-- 2. INSERT DIRECTORS
-- =====================================

INSERT INTO Director (Name)
VALUES
(N'Joss Whedon'),
(N'Christopher Nolan');
GO

-- =====================================
-- 3. INSERT ACTORS
-- =====================================

INSERT INTO Actor (Name)
VALUES
-- The Avengers
(N'Robert Downey Jr.'),
(N'Chris Evans'),
(N'Mark Ruffalo'),
(N'Chris Hemsworth'),
(N'Scarlett Johansson'),

-- Inception
(N'Leonardo DiCaprio'),
(N'Joseph Gordon-Levitt'),
(N'Elliot Page'),
(N'Tom Hardy'),
(N'Ken Watanabe'),

-- The Dark Knight
(N'Christian Bale'),
(N'Heath Ledger'),
(N'Aaron Eckhart'),
(N'Michael Caine'),
(N'Gary Oldman');
GO

-- =====================================
-- 4. INSERT RATINGS
-- =====================================

INSERT INTO Rating (Rate)
VALUES
(N'G'),
(N'P'),
(N'1'),
(N'2'),
(N'3');
GO

-- =====================================
-- 5. INSERT MOVIES
-- =====================================

INSERT INTO Movie (Name, ReleaseDate, RatingID, DirectorID, GenreID)
VALUES
(N'The Avengers',    '20120504', 3, 1, 1),
(N'Inception',       '20100716', 4, 2, 2),
(N'The Dark Knight', '20080718', 4, 2, 1);
GO

-- =====================================
-- 6. INSERT SERIES
-- =====================================

INSERT INTO Series (Name, ReleaseDate, GenreID)
VALUES
(N'Orbit Station', '20260101', 2);
GO

-- =====================================
-- 7. INSERT EPISODES
-- =====================================

INSERT INTO Episode (SeasonNumber, Name, [Number], ReleaseDate, SeriesID)
VALUES
(1, N'First Signal', 1, '20260101', 1),
(1, N'Lost Orbit',   2, '20260108', 1);
GO

-- =====================================
-- 8. INSERT CAST MEMBERS
-- =====================================

INSERT INTO Cast (MovieID, ActorID, SeriesID, [Role])
VALUES
-- The Avengers
(1, 1, NULL, N'Tony Stark / Iron Man'),
(1, 2, NULL, N'Steve Rogers / Captain America'),
(1, 3, NULL, N'Bruce Banner / Hulk'),
(1, 4, NULL, N'Thor'),
(1, 5, NULL, N'Natasha Romanoff / Black Widow'),

-- Inception
(2, 6,  NULL, N'Dom Cobb'),
(2, 7,  NULL, N'Arthur'),
(2, 8,  NULL, N'Ariadne'),
(2, 9,  NULL, N'Eames'),
(2, 10, NULL, N'Saito'),

-- The Dark Knight
(3, 11, NULL, N'Bruce Wayne / Batman'),
(3, 12, NULL, N'Joker'),
(3, 13, NULL, N'Harvey Dent'),
(3, 14, NULL, N'Alfred Pennyworth'),
(3, 15, NULL, N'James Gordon');
GO
USE Bokhandel

CREATE TABLE Författare (
	ID INT PRIMARY KEY NOT NULL,
	Förnamn NVARCHAR(50) NOT NULL,
	Efternamn NVARCHAR(50) NOT NULL,
	Födelsedatum DATE
	FörlagID -- add this?
);
insert into Författare (ID, Förnamn, Efternamn, Födelsedatum) values (1, 'Nuó', 'Kempe', '10/2/1998');
insert into Författare (ID, Förnamn, Efternamn, Födelsedatum) values (2, 'Estée', 'Belk', '5/21/1985');
insert into Författare (ID, Förnamn, Efternamn, Födelsedatum) values (3, 'Naéva', 'Martill', '8/18/1974');
insert into Författare (ID, Förnamn, Efternamn, Födelsedatum) values (4, 'Torbjörn', 'Lattimer', '11/7/1969');
insert into Författare (ID, Förnamn, Efternamn, Födelsedatum) values (5, 'Léa', 'Fayers', '7/30/1981');

CREATE TABLE Böcker (
	ISBN13 VARCHAR(20) PRIMARY KEY NOT NULL,
	Titel NVARCHAR(50) NOT NULL,
	Språk NVARCHAR(50),
	Utgivningsår DATE,
	Pris MONEY NOT NULL,
	FörfattareID INT FOREIGN KEY REFERENCES Författare(ID)
	FörlagID -- fix this
);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-91-001-0790-5', 'Black Scorpion, The', 'Swedish', '1995-04', 179.99, 1);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-91-001-9563-3', 'Father and Son (Otets i syn)', 'Swedish', '1999-03', 199.99, 4);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-1-0908-2148-4', 'St. Trinian''s', 'English', '2005-11', 199.99, 5);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-2-1111-2788-6', 'Silence of the Sea, The (Le silence de la mer)', 'French', '1997-09', 249.99, 3);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-1-0908-0110-1', 'Four Rooms', 'English', '2008-04', 249.99, 5);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-1-0908-3004-7', 'This Thing With Sarah', 'English', '2014-03', 249.99, 2);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-91-297-5682-2', 'Thing', 'Swedish', '2022-05', 199.99, 1);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-2-1111-5745-9', 'Videodrome', 'French', '1993-08', 249.99, 3);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-91-297-5831-3', 'Traveler, The', 'Swedish', '1996-05', 199.99, 4);
insert into Böcker (ISBN13, Titel, Språk, Utgivningsår, Pris) values ('978-91-297-9570-3', 'Disconnect', 'Swedish', '1997-02', 249.99, 1);

CREATE TABLE Butiker (
	ID INT PRIMARY KEY IDENTITY NOT NULL,
	Butiksnamn NVARCHAR(50) NOT NULL,
	Adress NVARCHAR(50),
	Stad NVARCHAR(50)
);
insert into Butiker (ID, Butiksnamn, Adress, Stad) values (1, 'Bra böcker', 'Möllevångstorget 3', 'Malmö');
insert into Butiker (ID, Butiksnamn, Adress, Stad) values (2, 'Sci-fi bokhandeln', 'Femte Långgatan 42', 'Göteborg');
insert into Butiker (ID, Butiksnamn, Adress, Stad) values (3, 'Mellan raderna', 'Järnvägsallén 11', 'Umeå');

CREATE TABLE LagerSaldo (
	ButikID INT FOREIGN KEY REFERENCES Butiker(ID) NOT NULL,
	ISBN VARCHAR(20) FOREIGN KEY REFERENCES Böcker(ISBN13) NOT NULL,
	Antal INT,
	PRIMARY KEY (ButikID, ISBN)
);
insert into LagerSaldo (ButikID, ISBN, Antal) values (1, '978-1-0908-2148-4', 14);
insert into LagerSaldo (ButikID, ISBN, Antal) values (1, '978-2-1111-2788-6', 77);
insert into LagerSaldo (ButikID, ISBN, Antal) values (1, '978-1-0908-3004-7', 51);
insert into LagerSaldo (ButikID, ISBN, Antal) values (2, '978-91-001-0790-5', 89);
insert into LagerSaldo (ButikID, ISBN, Antal) values (2, '978-91-297-5682-2', 88);
insert into LagerSaldo (ButikID, ISBN, Antal) values (2, '978-2-1111-5745-9', 91);
insert into LagerSaldo (ButikID, ISBN, Antal) values (2, '978-91-297-9570-3', 10);
insert into LagerSaldo (ButikID, ISBN, Antal) values (3, '978-91-001-9563-3', 99);
insert into LagerSaldo (ButikID, ISBN, Antal) values (3, '978-1-0908-0110-1', 15);
insert into LagerSaldo (ButikID, ISBN, Antal) values (3, '978-91-297-5831-3', 28);

create table Förlag (
	ISBN_ID INT PRIMARY KEY,
	Namn NVARCHAR(50) NOT NULL,
	Land NVARCHAR(50),
);
insert into Förlag (ISBN_ID, Namn, Land) values (001, 'Norstedts', 'Sweden');
insert into Förlag (ISBN_ID, Namn, Land) values (297, 'Rabén & Sjögren', 'Sweden');
insert into Förlag (ISBN_ID, Namn, Land) values (1111, 'Éditions Gallimard', 'France');
insert into Förlag (ISBN_ID, Namn, Land) values (0908, 'Random House', 'United States');
--insert into Förlag (ISBN_ID, Namn, Land) values (5266, 'Bloomsbury', 'United Kingdom'); not used right now
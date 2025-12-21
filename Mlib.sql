-- 1. Удаление таблиц
DROP TABLE IF EXISTS Playlist_Tracks CASCADE;
DROP TABLE IF EXISTS Playlists CASCADE;
DROP TABLE IF EXISTS Tracks CASCADE;
DROP TABLE IF EXISTS Albums CASCADE;
DROP TABLE IF EXISTS Artists CASCADE;
DROP TABLE IF EXISTS Genres CASCADE;

-- 2. Создание таблиц
CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(150) UNIQUE NOT NULL,
    country VARCHAR(100),
    biography TEXT
);

CREATE TABLE Albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    artist_id INTEGER NOT NULL REFERENCES Artists(artist_id) ON DELETE CASCADE,
    release_year INTEGER
);

CREATE TABLE Tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    album_id INTEGER NOT NULL REFERENCES Albums(album_id) ON DELETE CASCADE,
    genre_id INTEGER NOT NULL REFERENCES Genres(genre_id),
    duration_seconds INTEGER
);

CREATE TABLE Playlists (
    playlist_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT
);

CREATE TABLE Playlist_Tracks (
    playlist_id INTEGER REFERENCES Playlists(playlist_id) ON DELETE CASCADE,
    track_id INTEGER REFERENCES Tracks(track_id) ON DELETE CASCADE,
    PRIMARY KEY (playlist_id, track_id)
);

-- 3. Наполнение данными
INSERT INTO Genres (name, description) VALUES 
('Rock', 'Classic rock'), ('Pop', 'Modern pop'), ('Alternative', 'Alt rock'), ('Jazz', 'Jazz music'), ('Nu-Metal', 'Metal with rap');

INSERT INTO Artists (name, country, biography) VALUES 
('Queen', 'UK', 'Legendary rock band'),
('Radiohead', 'UK', 'Alternative pioneers'),
('The Weeknd', 'Canada', 'R&B/Pop star'),
('Arctic Monkeys', 'UK', 'Indie rock'),
('Linkin Park', 'USA', 'Nu-metal icons');

INSERT INTO Albums (title, artist_id, release_year) VALUES 
('A Night at the Opera', 1, 1975),
('OK Computer', 2, 1997),
('After Hours', 3, 2020),
('AM', 4, 2013),
('Hybrid Theory', 5, 2000);

INSERT INTO Tracks (title, album_id, genre_id, duration_seconds) VALUES 
('Bohemian Rhapsody', 1, 1, 354), ('Love of My Life', 1, 1, 213),
('Paranoid Android', 2, 3, 383), ('Karma Police', 2, 3, 261),
('Blinding Lights', 3, 2, 200), ('Save Your Tears', 3, 2, 215), ('After Hours', 3, 2, 362),
('Do I Wanna Know?', 4, 1, 272), ('R U Mine?', 4, 1, 201), ('Snap Out of It', 4, 1, 194),
('In the End', 5, 5, 216), ('Crawling', 5, 5, 209), ('One Step Closer', 5, 5, 157);

INSERT INTO Playlists (title, description) VALUES ('My Super Mix', 'Best songs of the decade');
INSERT INTO Playlist_Tracks (playlist_id, track_id) VALUES (1,1), (1,3), (1,5), (1,8), (1,11);
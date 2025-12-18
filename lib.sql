-- 1. УДАЛЯЕМ ВСЁ СТАРОЕ (в обратном порядке из-за связей)
-- CASCADE удаляет также все связи, которые зависят от этих таблиц
DROP TABLE IF EXISTS Tracks CASCADE;
DROP TABLE IF EXISTS Albums CASCADE;
DROP TABLE IF EXISTS Artists CASCADE;
DROP TABLE IF EXISTS Genres CASCADE;

-- 2. СОЗДАЕМ ТАБЛИЦЫ ЗАНОВО
CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

CREATE TABLE Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(150) UNIQUE NOT NULL,
    country VARCHAR(100)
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

-- 3. ЗАПОЛНЯЕМ ОБНОВЛЕННЫМИ ДАННЫМИ
INSERT INTO Genres (name, description) VALUES
('Rock', 'Музыка с сильным ритмом.'),
('Pop', 'Популярная музыка.'),
('Classical', 'Академическая музыка.'),
('Jazz', 'Джаз и импровизация.'),
('Alternative Rock', 'Альтернативный рок.');

INSERT INTO Artists (name, country) VALUES
('Queen', 'United Kingdom'),
('Ed Sheeran', 'United Kingdom'),
('Mozart', 'Austria'),
('Chet Baker', 'USA'),
('Deftones', 'USA'),
('Radiohead', 'United Kingdom');

INSERT INTO Albums (title, artist_id, release_year) VALUES
('A Night at the Opera', 1, 1975),
('Divide', 2, 2017),
('The Marriage of Figaro', 3, 1786),
('Chet Baker Sings', 4, 1954),
('White Pony', 5, 2000),
('OK Computer', 6, 1997);

INSERT INTO Tracks (title, album_id, genre_id, duration_seconds) VALUES
('Bohemian Rhapsody', 1, 1, 354),
('Perfect', 2, 2, 263),
('Requiem', 3, 3, 300),
('My Funny Valentine', 4, 4, 138),
('Change (In the House of Flies)', 5, 5, 300),
('Paranoid Android', 6, 5, 383);
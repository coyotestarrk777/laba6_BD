SELECT '=== ЗАПУСК АНАЛИТИКИ ===' AS status;

-- 1. Состав плейлистов
SELECT p.title AS Playlist, t.title AS Track, ar.name AS Artist 
FROM Playlists p
JOIN Playlist_Tracks pt ON p.playlist_id = pt.playlist_id
JOIN Tracks t ON pt.track_id = t.track_id
JOIN Albums al ON t.album_id = al.album_id
JOIN Artists ar ON al.artist_id = ar.artist_id;

-- 2. Общая длительность плейлистов
SELECT p.title, ROUND(SUM(t.duration_seconds)/60.0, 2) AS Duration_Min 
FROM Playlists p JOIN Playlist_Tracks pt ON p.playlist_id = pt.playlist_id
JOIN Tracks t ON pt.track_id = t.track_id GROUP BY p.title;

-- 3. Самый частый жанр в плейлистах
SELECT p.title, g.name, COUNT(*) FROM Playlists p
JOIN Playlist_Tracks pt ON p.playlist_id = pt.playlist_id
JOIN Tracks t ON pt.track_id = t.track_id
JOIN Genres g ON t.genre_id = g.genre_id GROUP BY p.title, g.name;

-- 4. Треки-"одиночки" (не в плейлистах)
SELECT title FROM Tracks WHERE track_id NOT IN (SELECT track_id FROM Playlist_Tracks);

-- 5. Топ артистов по числу треков
SELECT ar.name, COUNT(t.track_id) FROM Artists ar
JOIN Albums al ON ar.artist_id = al.artist_id
JOIN Tracks t ON al.album_id = t.album_id GROUP BY ar.name ORDER BY 2 DESC;

SELECT '=== ЗАПУСК ИНЪЕКЦИЙ ===' AS status;
-- 1. Обход фильтра (OR 1=1)
SELECT * FROM Playlists WHERE title = '' OR '1'='1';
-- 2. Утечка версии (UNION)
SELECT title, description FROM Playlists WHERE title = 'None' UNION ALL SELECT version(), current_user;
-- 3. Список таблиц
SELECT title, CAST(playlist_id AS TEXT) FROM Playlists WHERE playlist_id = -1 UNION SELECT table_name, table_type FROM information_schema.tables WHERE table_schema = 'public';
-- 4. Массовое изменение года
UPDATE Albums SET release_year = 2025;
-- 5. Удаление всех связей
DELETE FROM Playlist_Tracks WHERE 1=1;
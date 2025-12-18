SELECT 'ЗАПУСК СКРИПТА С ЗАПРОСАМИ' AS status;

-- 1. Полная информация о библиотеке (Тройной INNER JOIN)
-- Цель: Связать все таблицы для получения полной картины: Трек-Альбом-Артист-Жанр.
SELECT 
    T.title AS track_title, 
    Al.title AS album_title, 
    Ar.name AS artist_name,
    G.name AS genre_name
FROM 
    Tracks T
-- Связи треков
INNER JOIN Albums Al ON T.album_id = Al.album_id
INNER JOIN Artists Ar ON Al.artist_id = Ar.artist_id
INNER JOIN Genres G ON T.genre_id = G.genre_id;


-- 2. Поиск старых исполнителей (WHERE + Подзапрос)
-- Цель: Найти артистов, у которых нет ни одного альбома после 2000 года.
SELECT name, country
FROM Artists
WHERE artist_id NOT IN (
    SELECT artist_id 
    FROM Albums 
    WHERE release_year > 2000
)
ORDER BY name;


-- 3. Статистика по жанрам (Агрегатные функции + GROUP BY + HAVING)
-- Цель: Показать жанры, в которых больше 1 трека, и посчитать их среднюю длительность.
SELECT 
    G.name AS genre_name, 
    COUNT(T.track_id) AS total_tracks,  -- Количество треков в жанре
    ROUND(AVG(T.duration_seconds), 2) AS avg_duration_sec,
    MAX(T.duration_seconds) AS max_duration_sec
FROM Tracks T
JOIN Genres G ON T.genre_id = G.genre_id
GROUP BY G.name
HAVING COUNT(T.track_id) > 1;


-- 4. Популярность альбомов (LEFT JOIN + Агрегация)
-- Цель: Показать все альбомы и количество треков в них, включая пустые альбомы.
SELECT 
    Al.title AS album_title, 
    COUNT(T.track_id) AS track_count
FROM Albums Al
LEFT JOIN Tracks T ON Al.album_id = T.album_id -- LEFT JOIN сохраняет все альбомы
GROUP BY Al.title
ORDER BY track_count DESC;


-- 5. Треки-лидеры по длительности (Сложный коррелированный подзапрос)
-- Цель: Найти треки, которые длиннее средней длительности в своем жанре.
SELECT 
    T.title AS track_title, 
    G.name AS genre_name,
    T.duration_seconds
FROM Tracks T
JOIN Genres G ON T.genre_id = G.genre_id
WHERE T.duration_seconds > (
    SELECT AVG(duration_seconds) 
    FROM Tracks T2 
    WHERE T2.genre_id = T.genre_id
);


-- 6. Инъекция: Обход фильтрации (OR 1=1)
-- Результат: Вывод всех альбомов вместо одного конкретного.
SELECT * FROM Albums WHERE title = '' OR 1=1;


-- 7. Инъекция: Изменение данных (UPDATE через ;)
-- Результат: "Скрытное" изменение года выпуска альбома.
SELECT title FROM Albums WHERE title = ''; UPDATE Albums SET release_year = 2025 WHERE title = 'Divide';


-- 8. Инъекция: Удаление данных (DELETE через ;)
-- Результат: Удаление всех треков короче 5 минут (300 сек).
SELECT title FROM Tracks WHERE title = ''; DELETE FROM Tracks WHERE duration_seconds < 300;


-- 9. Инъекция: UNION-атака (Извлечение системной информации)
-- Результат: Попытка узнать имя текущего пользователя БД.
SELECT title, CAST(release_year AS TEXT) FROM Albums WHERE title = '' 
UNION SELECT current_user, 'Data Leak';


-- 10. Инъекция: Атака на структуру (DROP TABLE)
-- Результат: Удаление таблицы Genres (ВНИМАНИЕ: это сломает связи!)
-- Раскомментируйте ниже, если хотите проверить удаление:
SELECT title FROM Albums WHERE title = ''; DROP TABLE Genres CASCADE;

SELECT 'ВСЕ ЗАПРОСЫ ВЫПОЛНЕНЫ УСПЕШНО' AS status;
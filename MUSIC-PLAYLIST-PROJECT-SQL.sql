DROP TABLE IF EXISTS playlist_songs CASCADE;
DROP TABLE IF EXISTS playlists CASCADE;
DROP TABLE IF EXISTS songs CASCADE;
DROP TABLE IF EXISTS albums CASCADE;
DROP TABLE IF EXISTS artists CASCADE;

CREATE TABLE artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    genre VARCHAR(50)
);


CREATE TABLE albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist_id INT REFERENCES artists(artist_id) ON DELETE CASCADE,
    release_year INT
);
SELECT * from albums;

CREATE TABLE songs (
    song_id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    album_id INT REFERENCES albums(album_id) ON DELETE CASCADE,
    duration_seconds INT,
    release_date DATE
);
SELECT * from songs;

CREATE TABLE playlists (
    playlist_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);
SELECT * from playlists;

CREATE TABLE playlist_songs (
    playlist_id INT REFERENCES playlists(playlist_id) ON DELETE CASCADE,
    song_id INT REFERENCES songs(song_id) ON DELETE CASCADE,
    PRIMARY KEY (playlist_id, song_id)
);
SELECT * from playlist_songs;

INSERT INTO artists (name, genre) VALUES
('Young Stunners', 'Hip-Hop/Rap'),
('Hassan Raheem', 'Indie/Pop');

INSERT INTO albums (title, artist_id, release_year) VALUES
('Rebirth', 1, 2021),
('Bayan', 1, 2019),
('Maybe Its Love', 2, 2022),
('Joona', 2, 2021);

INSERT INTO songs (title, album_id, duration_seconds, release_date) VALUES
('Afsanay', 1, 290, '2021-08-14'), 
('Gumaan', 1, 250, '2021-07-01'),
('Dont Mind', 2, 320, '2019-06-15'),
('Wishes', 3, 218, '2023-09-23'),
('Wife You', 3, 256, '2023-09-23'),
('Joona', 4, 180, '2021-06-20'),
('Aisay Kaisay', 4, 210, '2021-12-10');

INSERT INTO playlists (name) VALUES ('Desi Vibes');

INSERT INTO playlist_songs (playlist_id, song_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6);

SELECT s.title AS song, al.title AS album
FROM songs s
JOIN albums al ON s.album_id = al.album_id
JOIN artists ar ON al.artist_id = ar.artist_id
WHERE ar.name = 'Hassan Raheem';

SELECT p.name AS playlist, s.title AS song, ar.name AS artist
FROM playlists p
JOIN playlist_songs ps ON p.playlist_id = ps.playlist_id
JOIN songs s ON ps.song_id = s.song_id
JOIN albums al ON s.album_id = al.album_id
JOIN artists ar ON al.artist_id = ar.artist_id
WHERE p.name = 'Desi Vibes';

CREATE OR REPLACE VIEW playlist_details AS
SELECT p.name AS playlist, s.title AS song, ar.name AS artist, al.title AS album
FROM playlists p
JOIN playlist_songs ps ON p.playlist_id = ps.playlist_id
JOIN songs s ON ps.song_id = s.song_id
JOIN albums al ON s.album_id = al.album_id
JOIN artists ar ON al.artist_id = ar.artist_id;

SELECT * FROM playlist_details WHERE playlist = 'Desi Vibes';

-- TRUNCATE songs RESTART IDENTITY CASCADE;

-- INSERT INTO songs (title, album_id, duration_seconds, release_date) VALUES
-- ('Afsanay', 1, 290, '2021-08-14'), 
-- ('Gumaan', 1, 250, '2021-07-01'),
-- ('Dont Mind', 2, 320, '2019-06-15'),
-- ('Wishes', 3, 218, '2023-09-23'),
-- ('Wife You', 3, 256, '2023-09-23'),
-- ('Joona', 4, 180, '2021-06-20'),
-- ('Aisay Kaisay', 4, 210, '2021-12-10');

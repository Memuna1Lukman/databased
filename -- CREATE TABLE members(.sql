DROP TABLE IF EXISTS books_read;
DROP TABLE IF EXISTS members;
CREATE TABLE IF NOT EXISTS members(
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    join_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
INSERT INTO members(username,full_name,is_active) VALUES

    ('Muna','Memunatu Lukman',True),
    ('AstroLab', 'Joseph Ayebia',True),
    ('Mauve', 'Mauvis Tetteh',True),
    ('Ram', 'Ramla Abubakr',False),
    ('Bint','Bintu Abdul',True),
    ('Root','Ruth Williams',False);


-- UPDATE members SET fav_food = 'Rice'
-- WHERE is_active = 'True';

-- UPDATE members SET fav_food = 'Soup'
-- WHERE is_active = 'False';


-- SELECT * FROM members;

CREATE TABLE IF NOT EXISTS books_read(
    id SERIAL PRIMARY KEY,
    member_id INTEGER,
       CONSTRAINT kmembers
        FOREIGN KEY(member_id)
        REFERENCES members(id),
    title VARCHAR(50),
    author VARCHAR(100),
    read_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    rating FLOAT

);
INSERT INTO books_read(member_id,title,author,rating) VALUES
(2,'The Devil son','Kofi Aidoo',5.0),
(4,'Unity','Conti',4.0),
(1,'The Generous hunter','Yaa Asantewaa',3.0),
(3,'Atomic habits','Lukman Abdul-somed',2.0),
(5,'How to train your dragon', 'Bintu Abdullah',1.0);

-- SELECT * FROM books_read;


-- filtering
-- 1a
SELECT books_read.title,books_read.author,books_read.rating,books_read.read_date
FROM books_read
WHERE books_read.rating >= 4;

SELECT m.username,m.full_name,m.join_date
from members m
WHERE m.join_date < '2026-04-30';


--2. sorting
-- 2a
SELECT b.title,b.author,b.rating,b.member_id
from books_read b
order by b.rating DESC, b.read_date DESC
LIMIT 5;


-- 2b

select m.username,m.full_name,m.join_date
from members m
ORDER BY m.is_active = True 
LIMIT 5


-- 3. subquery practice
SELECT books_read.title,books_read.author,books_read.rating,books_read.read_date
FROM books_read
WHERE books_read.id in (select id from members where members.username = 'Muna')
-- result
-- The Devil son	Kofi Aidoo	5	2026-03-15 10:47:42.032106

--4. update and using the returning *
-- 4a
UPDATE books_read
    set rating = 5
WHERE books_read.id = 2
RETURNING *;


-- 4b
UPDATE members
    set is_active = False
WHERE members.username = 'AstroLab'
RETURNING *;


-- deleting


delete from books_read
WHERE books_read.rating = (select MIN(rating) from books_read)



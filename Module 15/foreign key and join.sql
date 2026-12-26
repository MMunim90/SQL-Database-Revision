--  member table

CREATE TABLE members (
  id SERIAL PRIMARY KEY,
  username VARCHAR(25) NOT NULL
);


INSERT INTO members (username)
VALUES
('munim'),
('rahim'),
('karim'),
('sadia'),
('tanvir'),
('nabila'),
('fahim'),
('ayesha'),
('sakib'),
('nusrat');


-- post table

CREATE TABLE posts (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  member_id INT references members(id)
);

drop table posts;

INSERT INTO posts (title, member_id)
VALUES
('Introduction to PostgreSQL', 1),
('Learning SQL Joins', 1),
('Understanding Primary Keys', 2),
('What is Foreign Key?', 2),
('Getting Started with Python', 3),
('Introduction to JavaScript', 4),
('Understanding Data Structures', 5),
('Learning React Fundamentals', 6),
('Top 10 Programming Tips', 7),
('Introduction to FastAPI', 8),
('Understanding Database Relationships', 1),
('How to Write Better Code', 3),
('Learning Backend Development', 9),
('Introduction to REST APIs', 10),
('Mastering SQL Queries', 5);


-- join

select title, username from posts
  join members on posts.member_id = members.id;


select * from posts
  join members on posts.member_id = members.id;


select posts.id, title, username from posts
  join members on posts.member_id = members.id;


select p.id, title, username from posts as p
  join members as m on p.member_id = m.id;


INSERT INTO posts (title)
VALUES
('Introduction to PostgreSQL');

select p.id, title, username from posts as p
 inner join members as m on p.member_id = m.id;


select * from members as m
  join posts as p on p.member_id = m.id;


select * from posts as p
   left join members as m on p.member_id = m.id;


INSERT INTO members (username)
VALUES
('Mahabub');


select * from posts as p
   right join members as m on p.member_id = m.id;


select * from posts as p
   full join members as m on p.member_id = m.id;
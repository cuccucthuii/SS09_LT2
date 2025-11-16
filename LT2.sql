CREATE TABLE Users (
                       user_id SERIAL PRIMARY KEY,
                       email VARCHAR(255) UNIQUE NOT NULL,
                       username VARCHAR(100) UNIQUE NOT NULL
);

INSERT INTO Users (email, username)
VALUES
    ('khoa@example.com', 'khoadev'),
    ('anhnguyen@example.com', 'anhnguyen'),
    ('minhthu@example.com', 'minhthu123'),
    ('quangtran@example.com', 'quangtr'),
    ('hoang@example.com', 'hoangit');

create index idx_users_email on Users using hash(email);

explain analyse select * from Users
where email = 'khoa@example.com';
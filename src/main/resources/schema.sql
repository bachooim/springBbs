--DROP TABLE article CASCADE CONSTRAINTS;
--DROP TABLE authority CASCADE CONSTRAINTS;
--DROP TABLE member CASCADE CONSTRAINTS;
--
--CREATE TABLE member (
--                        id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--                        name VARCHAR2(128) NOT NULL,
--                        email VARCHAR2(256) NOT NULL UNIQUE,
--                        password VARCHAR2(256)
--);
--
--CREATE TABLE authority (
--                           id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--                           authority VARCHAR2(256),
--                           member_id NUMBER,
--                           FOREIGN KEY (member_id) REFERENCES member(id)
--);
--
--CREATE TABLE article (
--                         id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
--                         title VARCHAR2(256),
--                         description VARCHAR2(4000),
--                         created TIMESTAMP,
--                         updated TIMESTAMP,
--                         member_id NUMBER,
--                         FOREIGN KEY (member_id) REFERENCES member(id)
--);

DROP TABLE IF EXISTS article;
DROP TABLE IF EXISTS authority;
DROP TABLE IF EXISTS member;

CREATE TABLE IF NOT EXISTS member (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(128) NOT NULL,
    email VARCHAR(256) NOT NULL UNIQUE,
    password VARCHAR(256)
);

CREATE TABLE IF NOT EXISTS authority (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    authority VARCHAR(256),
    member_id INTEGER,
    FOREIGN KEY(member_id) REFERENCES member(id)
);

CREATE TABLE IF NOT EXISTS article (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(256),
    description VARCHAR(4096),
    created TIMESTAMP,
    updated TIMESTAMP,
    member_id INTEGER,
    FOREIGN KEY(member_id) REFERENCES member(id)
);
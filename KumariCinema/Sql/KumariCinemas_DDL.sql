-- ================================================================
-- KumariCinemas Database Schema - DDL Script
-- Oracle SQL Developer
-- Structure Only (No Data)
-- ================================================================


-- ================================================================
-- DROP EXISTING OBJECTS (Uncomment when re-running)
-- ================================================================

/*
DROP TABLE Tickets CASCADE CONSTRAINTS;
DROP TABLE Shows CASCADE CONSTRAINTS;
DROP TABLE TheaterCityHalls CASCADE CONSTRAINTS;
DROP TABLE Showtimes CASCADE CONSTRAINTS;
DROP TABLE Cities CASCADE CONSTRAINTS;
DROP TABLE Theaters CASCADE CONSTRAINTS;
DROP TABLE Movies CASCADE CONSTRAINTS;
DROP TABLE Users CASCADE CONSTRAINTS;

DROP SEQUENCE seq_user_id;
DROP SEQUENCE seq_movie_id;
DROP SEQUENCE seq_theater_id;
DROP SEQUENCE seq_city_id;
DROP SEQUENCE seq_showtime_id;
DROP SEQUENCE seq_theatercityhall_id;
DROP SEQUENCE seq_show_id;
DROP SEQUENCE seq_ticket_id;
*/


-- ================================================================
-- SEQUENCES
-- ================================================================

CREATE SEQUENCE seq_user_id        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_movie_id       START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_theater_id     START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_city_id        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_showtime_id    START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_theatercityhall_id START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_show_id        START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE seq_ticket_id      START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;


-- ================================================================
-- SETUP TABLES
-- (Reference/master data - minimum 5 rows each when populating)
-- ================================================================


-- 1. Users
-- Registered users who can book or buy tickets
-- ================================================================
CREATE TABLE Users (
    UserId          NUMBER          PRIMARY KEY,
    Username        VARCHAR2(100)   NOT NULL,
    Email           VARCHAR2(150)   NOT NULL,
    Phone           VARCHAR2(20),
    Password        VARCHAR2(255)   NOT NULL,
    Address         VARCHAR2(255),
    CreatedAt       DATE            DEFAULT SYSDATE,
    CONSTRAINT uq_users_email UNIQUE (Email)
);


-- 2. Movies
-- Movie catalogue with basic movie information
-- ================================================================
CREATE TABLE Movies (
    MovieId         NUMBER          PRIMARY KEY,
    Title           VARCHAR2(200)   NOT NULL,
    Duration        NUMBER,                         -- Duration in minutes (can be NULL e.g. n/a)
    Language        VARCHAR2(50)    NOT NULL,
    Genre           VARCHAR2(100)   NOT NULL,
    ReleaseDate     DATE            NOT NULL
);


-- 3. Theaters
-- Cinema chain / theater brands (e.g. KumariCinemas)
-- ================================================================
CREATE TABLE Theaters (
    TheaterId       NUMBER          PRIMARY KEY,
    TheaterName     VARCHAR2(150)   NOT NULL,
    ContactNumber   VARCHAR2(20),
    Email           VARCHAR2(150)
);


-- 4. Cities
-- Locations where theaters operate
-- ================================================================
CREATE TABLE Cities (
    CityId          NUMBER          PRIMARY KEY,
    CityName        VARCHAR2(100)   NOT NULL,
    CONSTRAINT uq_cities_name UNIQUE (CityName)
);


-- 5. Showtimes
-- Time-slots for screenings (Morning, Day, Evening)
-- ================================================================
CREATE TABLE Showtimes (
    ShowtimeId      NUMBER          PRIMARY KEY,
    ShowtimeName    VARCHAR2(50)    NOT NULL,
    CONSTRAINT uq_showtimes_name UNIQUE (ShowtimeName)
);


-- ================================================================
-- CONFIGURATION TABLES
-- (Linking/mapping data - minimum 10 rows each when populating)
-- ================================================================


-- 6. TheaterCityHalls
-- A specific hall within a theater at a specific city
-- e.g. KumariCinemas -> Pokhara Cineplex -> Hall 1 (Capacity 326)
-- ================================================================
CREATE TABLE TheaterCityHalls (
    TheaterCityHallId   NUMBER          PRIMARY KEY,
    TheaterId           NUMBER          NOT NULL,
    CityId              NUMBER          NOT NULL,
    HallName            VARCHAR2(100)   NOT NULL,
    HallCapacity        NUMBER          NOT NULL,
    CONSTRAINT fk_tch_theater   FOREIGN KEY (TheaterId)
        REFERENCES Theaters (TheaterId),
    CONSTRAINT fk_tch_city      FOREIGN KEY (CityId)
        REFERENCES Cities (CityId),
    CONSTRAINT chk_hall_capacity CHECK (HallCapacity > 0)
);


-- 7. Shows
-- A specific screening: a movie in a hall at a showtime on a date
-- TicketPrice can vary for holidays and new release weeks
-- ================================================================
CREATE TABLE Shows (
    ShowId              NUMBER          PRIMARY KEY,
    MovieId             NUMBER          NOT NULL,
    TheaterCityHallId   NUMBER          NOT NULL,
    ShowtimeId          NUMBER          NOT NULL,
    ShowDate            DATE            NOT NULL,
    TicketPrice         NUMBER(10,2)    NOT NULL,
    IsHolidayPricing    CHAR(1)         DEFAULT 'N',
    CONSTRAINT fk_show_movie    FOREIGN KEY (MovieId)
        REFERENCES Movies (MovieId),
    CONSTRAINT fk_show_tch      FOREIGN KEY (TheaterCityHallId)
        REFERENCES TheaterCityHalls (TheaterCityHallId),
    CONSTRAINT fk_show_showtime FOREIGN KEY (ShowtimeId)
        REFERENCES Showtimes (ShowtimeId),
    CONSTRAINT chk_ticket_price     CHECK (TicketPrice > 0),
    CONSTRAINT chk_holiday_pricing  CHECK (IsHolidayPricing IN ('Y', 'N')),
    CONSTRAINT uq_show_unique       UNIQUE (MovieId, TheaterCityHallId, ShowtimeId, ShowDate)
);


-- ================================================================
-- TRANSACTION TABLES
-- (Operational data - minimum 10 rows each when populating)
-- ================================================================


-- 8. Tickets
-- A ticket booked or bought by a user for a specific show
-- BookingStatus: 'Booked'    -> reserved, not yet paid
--                'Bought'    -> paid and confirmed
--                'Cancelled' -> auto-cancelled if not bought within
--                               1 hour before showtime, or user-cancelled
-- ================================================================
CREATE TABLE Tickets (
    TicketId        NUMBER          PRIMARY KEY,
    UserId          NUMBER          NOT NULL,
    ShowId          NUMBER          NOT NULL,
    SeatNumber      VARCHAR2(10),
    BookingStatus   VARCHAR2(20)    DEFAULT 'Booked',
    BookingDate     DATE            DEFAULT SYSDATE,
    PaymentDate     DATE,
    CONSTRAINT fk_ticket_user   FOREIGN KEY (UserId)
        REFERENCES Users (UserId),
    CONSTRAINT fk_ticket_show   FOREIGN KEY (ShowId)
        REFERENCES Shows (ShowId),
    CONSTRAINT chk_booking_status CHECK (BookingStatus IN ('Booked', 'Bought', 'Cancelled'))
);


-- ================================================================
-- TRIGGERS (Auto-increment Primary Keys via Sequences)
-- ================================================================

CREATE OR REPLACE TRIGGER trg_users_bi
BEFORE INSERT ON Users
FOR EACH ROW
BEGIN
    IF :NEW.UserId IS NULL THEN
        :NEW.UserId := seq_user_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_movies_bi
BEFORE INSERT ON Movies
FOR EACH ROW
BEGIN
    IF :NEW.MovieId IS NULL THEN
        :NEW.MovieId := seq_movie_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_theaters_bi
BEFORE INSERT ON Theaters
FOR EACH ROW
BEGIN
    IF :NEW.TheaterId IS NULL THEN
        :NEW.TheaterId := seq_theater_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_cities_bi
BEFORE INSERT ON Cities
FOR EACH ROW
BEGIN
    IF :NEW.CityId IS NULL THEN
        :NEW.CityId := seq_city_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_showtimes_bi
BEFORE INSERT ON Showtimes
FOR EACH ROW
BEGIN
    IF :NEW.ShowtimeId IS NULL THEN
        :NEW.ShowtimeId := seq_showtime_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_theatercityhalls_bi
BEFORE INSERT ON TheaterCityHalls
FOR EACH ROW
BEGIN
    IF :NEW.TheaterCityHallId IS NULL THEN
        :NEW.TheaterCityHallId := seq_theatercityhall_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_shows_bi
BEFORE INSERT ON Shows
FOR EACH ROW
BEGIN
    IF :NEW.ShowId IS NULL THEN
        :NEW.ShowId := seq_show_id.NEXTVAL;
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_tickets_bi
BEFORE INSERT ON Tickets
FOR EACH ROW
BEGIN
    IF :NEW.TicketId IS NULL THEN
        :NEW.TicketId := seq_ticket_id.NEXTVAL;
    END IF;
END;
/


-- ================================================================
-- INDEXES (Performance optimization for common queries)
-- ================================================================

-- Tickets: frequently queried by user and show
CREATE INDEX idx_tickets_user_id    ON Tickets (UserId);
CREATE INDEX idx_tickets_show_id    ON Tickets (ShowId);
CREATE INDEX idx_tickets_status     ON Tickets (BookingStatus);
CREATE INDEX idx_tickets_booking_date ON Tickets (BookingDate);

-- Shows: frequently queried by movie, hall, and date
CREATE INDEX idx_shows_movie_id     ON Shows (MovieId);
CREATE INDEX idx_shows_tch_id       ON Shows (TheaterCityHallId);
CREATE INDEX idx_shows_showdate     ON Shows (ShowDate);

-- TheaterCityHalls: queried by theater and city
CREATE INDEX idx_tch_theater_id     ON TheaterCityHalls (TheaterId);
CREATE INDEX idx_tch_city_id        ON TheaterCityHalls (CityId);


-- ================================================================
-- END OF DDL SCRIPT
-- ================================================================

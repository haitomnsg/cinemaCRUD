-- ================================================================
-- KumariCinemas Database - Data Population Script (DML)
-- Oracle SQL Developer
-- Minimum 5 rows for SETUP tables, 10 rows for CONFIG/TRANSACTION
-- ================================================================


-- ================================================================
-- 1. SETUP TABLES
-- ================================================================


-- ----------------------------------------------------------------
-- 1.1 Users (5+ rows)
-- ----------------------------------------------------------------
INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Pratibha Gurung', 'pratibha.gurung@email.com', '9841000001', 'Pass@123', 'Pokhara', TO_DATE('2025-06-01','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Rajesh Hamal', 'rajesh.hamal@email.com', '9841000002', 'Pass@123', 'Kathmandu', TO_DATE('2025-06-10','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Sita Sharma', 'sita.sharma@email.com', '9841000003', 'Pass@123', 'Biratnagar', TO_DATE('2025-07-15','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Anil Thapa', 'anil.thapa@email.com', '9841000004', 'Pass@123', 'Lalitpur', TO_DATE('2025-08-20','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Binita Rai', 'binita.rai@email.com', '9841000005', 'Pass@123', 'Bhaktapur', TO_DATE('2025-09-05','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Dipesh KC', 'dipesh.kc@email.com', '9841000006', 'Pass@123', 'Pokhara', TO_DATE('2025-09-18','YYYY-MM-DD'));

INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt)
VALUES (seq_user_id.NEXTVAL, 'Manisha Koirala', 'manisha.koirala@email.com', '9841000007', 'Pass@123', 'Kathmandu', TO_DATE('2025-10-01','YYYY-MM-DD'));


-- ----------------------------------------------------------------
-- 1.2 Movies (5+ rows)
-- ----------------------------------------------------------------
INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Avatar: Fire and Ash', NULL, 'English', 'Fiction', TO_DATE('2025-12-19','YYYY-MM-DD'));

INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Pashupati Prasad 2', 120, 'Nepali', 'Comedy', TO_DATE('2025-11-15','YYYY-MM-DD'));

INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Pushpa 3: The Rampage', 165, 'Hindi', 'Action', TO_DATE('2025-12-25','YYYY-MM-DD'));

INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Interstellar Remastered', 169, 'English', 'Sci-Fi', TO_DATE('2025-10-10','YYYY-MM-DD'));

INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Kabbadi 5', 135, 'Nepali', 'Drama', TO_DATE('2025-11-01','YYYY-MM-DD'));

INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate)
VALUES (seq_movie_id.NEXTVAL, 'Dune: Part Three', 155, 'English', 'Sci-Fi', TO_DATE('2026-01-10','YYYY-MM-DD'));


-- ----------------------------------------------------------------
-- 1.3 Theaters (5+ rows)
-- ----------------------------------------------------------------
INSERT INTO Theaters (TheaterId, TheaterName, ContactNumber, Email)
VALUES (seq_theater_id.NEXTVAL, 'KumariCinemas', '014500001', 'info@kumaricinemas.com');

INSERT INTO Theaters (TheaterId, TheaterName, ContactNumber, Email)
VALUES (seq_theater_id.NEXTVAL, 'Labim Mall Cinemas', '014500002', 'info@labimmall.com');

INSERT INTO Theaters (TheaterId, TheaterName, ContactNumber, Email)
VALUES (seq_theater_id.NEXTVAL, 'QFX Cinemas', '014500003', 'info@qfx.com');

INSERT INTO Theaters (TheaterId, TheaterName, ContactNumber, Email)
VALUES (seq_theater_id.NEXTVAL, 'Big Movies', '014500004', 'info@bigmovies.com');

INSERT INTO Theaters (TheaterId, TheaterName, ContactNumber, Email)
VALUES (seq_theater_id.NEXTVAL, 'Cine De Chef', '014500005', 'info@cinedechef.com');


-- ----------------------------------------------------------------
-- 1.4 Cities (5+ rows)
-- ----------------------------------------------------------------
INSERT INTO Cities (CityId, CityName) VALUES (seq_city_id.NEXTVAL, 'Pokhara');
INSERT INTO Cities (CityId, CityName) VALUES (seq_city_id.NEXTVAL, 'Kathmandu');
INSERT INTO Cities (CityId, CityName) VALUES (seq_city_id.NEXTVAL, 'Biratnagar');
INSERT INTO Cities (CityId, CityName) VALUES (seq_city_id.NEXTVAL, 'Lalitpur');
INSERT INTO Cities (CityId, CityName) VALUES (seq_city_id.NEXTVAL, 'Bhaktapur');


-- ----------------------------------------------------------------
-- 1.5 Showtimes (5+ rows)
-- ----------------------------------------------------------------
INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, 'Morning');
INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, 'Day');
INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, 'Evening');
INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, 'Night');
INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, 'Matinee');


-- ================================================================
-- 2. CONFIGURATION TABLES
-- ================================================================


-- ----------------------------------------------------------------
-- 2.1 TheaterCityHalls (10+ rows)
-- Uses TheaterId and CityId from above inserts
-- ----------------------------------------------------------------

-- KumariCinemas (TheaterId=1) - Pokhara Cineplex halls
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 1, 1, 'Pokhara Cineplex Hall 1', 326);

INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 1, 1, 'Pokhara Cineplex Hall 2', 231);

INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 1, 1, 'Pokhara Cineplex Hall 3', 180);

-- KumariCinemas (TheaterId=1) - Biratnagar hall
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 1, 3, 'Kumari Cinemas Biratnagar Hall 1', 200);

-- Labim Mall Cinemas (TheaterId=2) - Kathmandu halls
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 2, 2, 'Labim Mall Hall 1', 182);

INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 2, 2, 'Labim Mall Hall 2', 180);

INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 2, 2, 'Labim Mall Hall 3', 183);

-- QFX Cinemas (TheaterId=3) - Lalitpur
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 3, 4, 'QFX Labim Hall A', 250);

-- Big Movies (TheaterId=4) - Bhaktapur
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 4, 5, 'Big Movies Bhaktapur Hall 1', 150);

-- Cine De Chef (TheaterId=5) - Kathmandu
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 5, 2, 'Cine De Chef Kathmandu', 100);

-- QFX Cinemas (TheaterId=3) - Pokhara
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 3, 1, 'QFX Pokhara Hall 1', 210);

-- Big Movies (TheaterId=4) - Kathmandu
INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity)
VALUES (seq_theatercityhall_id.NEXTVAL, 4, 2, 'Big Movies Kathmandu Hall 1', 300);


-- ----------------------------------------------------------------
-- 2.2 Shows (10+ rows)
-- Combinations of Movie, Hall, Showtime, Date, Price
-- ----------------------------------------------------------------

-- Avatar: Fire and Ash (MovieId=1) at Pokhara Cineplex Hall 1 (TCH=1)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 1, 1, TO_DATE('2025-12-21','YYYY-MM-DD'), 390, 'N');

INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 1, 2, TO_DATE('2025-12-21','YYYY-MM-DD'), 390, 'N');

INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 1, 3, TO_DATE('2025-12-21','YYYY-MM-DD'), 390, 'N');

-- Avatar at Labim Mall Hall 1 (TCH=5)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 5, 1, TO_DATE('2025-12-21','YYYY-MM-DD'), 420, 'N');

INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 5, 3, TO_DATE('2025-12-21','YYYY-MM-DD'), 420, 'N');

-- Avatar at Kumari Cinemas Biratnagar (TCH=4)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 4, 2, TO_DATE('2025-12-21','YYYY-MM-DD'), 200, 'N');

-- Pashupati Prasad 2 (MovieId=2) at QFX Labim Hall A (TCH=8)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 2, 8, 1, TO_DATE('2025-11-20','YYYY-MM-DD'), 350, 'N');

INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 2, 8, 3, TO_DATE('2025-11-20','YYYY-MM-DD'), 350, 'N');

-- Pushpa 3 (MovieId=3) at Big Movies Bhaktapur (TCH=9) - Holiday pricing
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 3, 9, 3, TO_DATE('2025-12-25','YYYY-MM-DD'), 500, 'Y');

-- Interstellar Remastered (MovieId=4) at Cine De Chef (TCH=10)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 4, 10, 4, TO_DATE('2025-10-15','YYYY-MM-DD'), 600, 'N');

-- Kabbadi 5 (MovieId=5) at QFX Pokhara (TCH=11)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 5, 11, 2, TO_DATE('2025-11-08','YYYY-MM-DD'), 300, 'N');

-- Dune: Part Three (MovieId=6) at Big Movies Kathmandu (TCH=12)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 6, 12, 3, TO_DATE('2026-01-15','YYYY-MM-DD'), 450, 'N');

-- Pushpa 3 (MovieId=3) at Labim Mall Hall 2 (TCH=6)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 3, 6, 1, TO_DATE('2025-12-26','YYYY-MM-DD'), 380, 'N');

-- Kabbadi 5 (MovieId=5) at Pokhara Cineplex Hall 2 (TCH=2)
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 5, 2, 3, TO_DATE('2025-11-10','YYYY-MM-DD'), 320, 'N');

-- Avatar (MovieId=1) at Pokhara Cineplex Hall 1 - Holiday pricing
INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing)
VALUES (seq_show_id.NEXTVAL, 1, 1, 1, TO_DATE('2025-12-25','YYYY-MM-DD'), 500, 'Y');


-- ================================================================
-- 3. TRANSACTION TABLES
-- ================================================================


-- ----------------------------------------------------------------
-- 3.1 Tickets (10+ rows)
-- BookingStatus: Booked / Bought / Cancelled
-- ----------------------------------------------------------------

-- User 1 (Pratibha) buys tickets for Avatar Morning show at Pokhara (ShowId=1)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 1, 1, 'A1', 'Bought', TO_DATE('2025-12-19','YYYY-MM-DD'), TO_DATE('2025-12-19','YYYY-MM-DD'));

INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 1, 1, 'A2', 'Bought', TO_DATE('2025-12-19','YYYY-MM-DD'), TO_DATE('2025-12-19','YYYY-MM-DD'));

-- User 2 (Rajesh) books ticket for Avatar Day show at Pokhara (ShowId=2) - still booked
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 2, 2, 'B5', 'Booked', TO_DATE('2025-12-20','YYYY-MM-DD'), NULL);

-- User 2 (Rajesh) buys ticket for Avatar Evening at Pokhara (ShowId=3)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 2, 3, 'C10', 'Bought', TO_DATE('2025-12-20','YYYY-MM-DD'), TO_DATE('2025-12-20','YYYY-MM-DD'));

-- User 3 (Sita) buys ticket for Avatar Morning at Labim Mall (ShowId=4)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 3, 4, 'D3', 'Bought', TO_DATE('2025-12-20','YYYY-MM-DD'), TO_DATE('2025-12-20','YYYY-MM-DD'));

-- User 4 (Anil) cancelled ticket for Avatar at Biratnagar (ShowId=6)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 4, 6, 'E7', 'Cancelled', TO_DATE('2025-12-18','YYYY-MM-DD'), NULL);

-- User 5 (Binita) buys ticket for Pashupati Prasad 2 Morning (ShowId=7)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 5, 7, 'F1', 'Bought', TO_DATE('2025-11-18','YYYY-MM-DD'), TO_DATE('2025-11-18','YYYY-MM-DD'));

-- User 6 (Dipesh) buys ticket for Pushpa 3 at Bhaktapur (ShowId=9)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 6, 9, 'G2', 'Bought', TO_DATE('2025-12-24','YYYY-MM-DD'), TO_DATE('2025-12-24','YYYY-MM-DD'));

-- User 7 (Manisha) buys ticket for Interstellar at Cine De Chef (ShowId=10)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 7, 10, 'H4', 'Bought', TO_DATE('2025-10-12','YYYY-MM-DD'), TO_DATE('2025-10-12','YYYY-MM-DD'));

-- User 1 (Pratibha) buys ticket for Kabbadi 5 at QFX Pokhara (ShowId=11)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 1, 11, 'A8', 'Bought', TO_DATE('2025-11-06','YYYY-MM-DD'), TO_DATE('2025-11-06','YYYY-MM-DD'));

-- User 3 (Sita) books ticket for Dune at Big Movies Kathmandu (ShowId=12) - still booked
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 3, 12, 'B12', 'Booked', TO_DATE('2026-01-10','YYYY-MM-DD'), NULL);

-- User 5 (Binita) buys ticket for Pushpa 3 at Labim Mall (ShowId=13)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 5, 13, 'C5', 'Bought', TO_DATE('2025-12-25','YYYY-MM-DD'), TO_DATE('2025-12-25','YYYY-MM-DD'));

-- User 6 (Dipesh) cancelled booking for Kabbadi 5 at Pokhara Hall 2 (ShowId=14)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 6, 14, 'D9', 'Cancelled', TO_DATE('2025-11-09','YYYY-MM-DD'), NULL);

-- User 4 (Anil) buys ticket for Avatar Holiday show (ShowId=15)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 4, 15, 'A1', 'Bought', TO_DATE('2025-12-23','YYYY-MM-DD'), TO_DATE('2025-12-23','YYYY-MM-DD'));

-- User 7 (Manisha) buys ticket for Pashupati Prasad 2 Evening (ShowId=8)
INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate)
VALUES (seq_ticket_id.NEXTVAL, 7, 8, 'E3', 'Bought', TO_DATE('2025-11-19','YYYY-MM-DD'), TO_DATE('2025-11-19','YYYY-MM-DD'));


-- ================================================================
-- COMMIT
-- ================================================================
COMMIT;


-- ================================================================
-- VERIFICATION QUERIES (SELECT statements for all tables)
-- ================================================================

SELECT * FROM Users;
SELECT * FROM Movies;
SELECT * FROM Theaters;
SELECT * FROM Cities;
SELECT * FROM Showtimes;
SELECT * FROM TheaterCityHalls;
SELECT * FROM Shows;
SELECT * FROM Tickets;


-- ================================================================
-- END OF DML SCRIPT
-- ================================================================

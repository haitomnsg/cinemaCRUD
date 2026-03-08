# KumariCinemas - Project Details

## Table of Contents

- [Part 1: Viva Preparation Guide](#part-1-viva-preparation-guide)
  - [1.1 Project Overview - How to Introduce](#11-project-overview---how-to-introduce)
  - [1.2 Database Design - What to Explain](#12-database-design---what-to-explain)
  - [1.3 Application Architecture - How the Program Was Built](#13-application-architecture---how-the-program-was-built)
  - [1.4 Key Code Files - What to Show and Explain](#14-key-code-files---what-to-show-and-explain)
  - [1.5 Overall Workflow - How Everything Connects](#15-overall-workflow---how-everything-connects)
  - [1.6 Common Viva Questions & Answers](#16-common-viva-questions--answers)
- [Part 2: Business Rules](#part-2-business-rules)
- [Part 2.1: Assumptions](#part-21-assumptions)
- [Part 3: Case Study](#part-3-case-study)

---

# Part 1: Viva Preparation Guide

## 1.1 Project Overview - How to Introduce

> **Opening statement you can use:**
> "KumariCinemas is a web-based movie ticketing management system built using ASP.NET WebForms with C# on the backend, Oracle Database for data storage, and Bootstrap 5 for the frontend UI. It allows cinema administrators to manage users, movies, theaters, halls, showtimes, shows, and tickets through a centralized dashboard-based interface."

### Key Points to Mention

- **Project Name:** KumariCinemas Movie Ticketing System
- **Purpose:** Centralized cinema management for a cinema chain operating across multiple cities in Nepal
- **Technology Stack:**
  - **Frontend:** ASP.NET WebForms (.aspx pages), Bootstrap 5.2.3, Bootstrap Icons, jQuery 3.7.0
  - **Backend:** C# (.NET Framework 4.8), ASP.NET WebForms code-behind (.aspx.cs files)
  - **Database:** Oracle Database (Oracle.ManagedDataAccess 21.12.0)
  - **IDE:** Visual Studio, Oracle SQL Developer
- **Architecture Pattern:** 2-tier (Web application directly connecting to Oracle Database through a helper class)
- **Total Pages:** 9 functional web pages + 1 master layout page
  - 5 Basic CRUD forms (Users, Movies, Theater Halls, Showtimes, Tickets)
  - 3 Complex report forms (User Tickets, Hall Movies, Occupancy Report)
  - 1 Dashboard homepage

---

## 1.2 Database Design - What to Explain

### How to Explain the Database

> "The database was designed following a normalized approach up to 3NF. I started from the case study's flat table structure, identified repeating groups, partial dependencies, and transitive dependencies, and decomposed them into 8 fully normalized tables."

### The 8 Tables (Explain in This Order)

#### Setup/Master Tables (minimum 5 rows each)

| # | Table | Purpose | Key Columns | Sample Row Count |
|---|-------|---------|-------------|-----------------|
| 1 | **Users** | Registered users who book/buy tickets | UserId (PK), Username, Email (UNIQUE), Phone, Password, Address, CreatedAt | 7 users |
| 2 | **Movies** | Movie catalogue | MovieId (PK), Title, Duration (nullable), Language, Genre, ReleaseDate | 6 movies |
| 3 | **Theaters** | Cinema chain/brands | TheaterId (PK), TheaterName, ContactNumber, Email | 5 theaters |
| 4 | **Cities** | Locations where theaters operate | CityId (PK), CityName (UNIQUE) | 5 cities |
| 5 | **Showtimes** | Time slots for screenings | ShowtimeId (PK), ShowtimeName (UNIQUE) | 5 showtimes |

#### Configuration/Linking Tables (minimum 10 rows each)

| # | Table | Purpose | Key Columns | Sample Row Count |
|---|-------|---------|-------------|-----------------|
| 6 | **TheaterCityHalls** | A specific hall in a theater at a city | TheaterCityHallId (PK), TheaterId (FK), CityId (FK), HallName, HallCapacity | 12 halls |
| 7 | **Shows** | A specific screening event | ShowId (PK), MovieId (FK), TheaterCityHallId (FK), ShowtimeId (FK), ShowDate, TicketPrice, IsHolidayPricing | 15 shows |

#### Transaction Tables (minimum 10 rows each)

| # | Table | Purpose | Key Columns | Sample Row Count |
|---|-------|---------|-------------|-----------------|
| 8 | **Tickets** | Booked/bought/cancelled tickets | TicketId (PK), UserId (FK), ShowId (FK), SeatNumber, BookingStatus, BookingDate, PaymentDate | 15 tickets |

### Relationships to Explain

```
Users ──(1:M)──> Tickets
                    │
Shows ──(1:M)───────┘
  │
  ├──(M:1)──> Movies
  ├──(M:1)──> TheaterCityHalls ──(M:1)──> Theaters
  │                             ──(M:1)──> Cities
  └──(M:1)──> Showtimes
```

- **One User** can have **many Tickets**
- **One Show** can have **many Tickets** (many people attend the same show)
- **One Movie** can have **many Shows** (same movie shown at different halls/times)
- **One TheaterCityHall** can have **many Shows** (same hall hosts different movies)
- **One Theater** can have **many TheaterCityHalls** (a theater chain has halls across cities)
- **One City** can have **many TheaterCityHalls** (a city has multiple halls)
- **One Showtime** can have **many Shows** (Morning slot used by many shows)

### Database Objects to Mention

1. **8 Sequences** (one per table) - Auto-generate primary key values (e.g., `seq_user_id`, `seq_movie_id`, etc.)
2. **8 BEFORE INSERT Triggers** - Automatically assign the next sequence value if the primary key is NULL during INSERT
3. **Indexes** - Created on frequently queried columns for performance:
   - `idx_tickets_user_id`, `idx_tickets_show_id`, `idx_tickets_status`, `idx_tickets_booking_date`
   - `idx_shows_movie_id`, `idx_shows_tch_id`, `idx_shows_showdate`
   - `idx_tch_theater_id`, `idx_tch_city_id`
4. **CHECK Constraints:**
   - `HallCapacity > 0` on TheaterCityHalls
   - `TicketPrice > 0` on Shows
   - `IsHolidayPricing IN ('Y', 'N')` on Shows
   - `BookingStatus IN ('Booked', 'Bought', 'Cancelled')` on Tickets
5. **UNIQUE Constraints:**
   - Email in Users
   - CityName in Cities
   - ShowtimeName in Showtimes
   - Composite unique on Shows: `(MovieId, TheaterCityHallId, ShowtimeId, ShowDate)` - prevents duplicate screenings
6. **DCL (Data Control Language):**
   - User created: `kumariUser` with password `kumari123`
   - Granted: `CONNECT`, `RESOURCE` roles
   - Quota: Unlimited on USERS tablespace

### SQL Scripts Location

| Script | File | Purpose |
|--------|------|---------|
| DDL | `KumariCinema/Sql/KumariCinemas_DDL.sql` | CREATE TABLE, sequences, triggers, indexes |
| DML | `KumariCinema/Sql/KumariCinemas_DML.sql` | INSERT statements for sample data |
| DCL | `KumariCinema/Sql/KumariCinemas_DCL.sql` | CREATE USER, GRANT permissions |

---

## 1.3 Application Architecture - How the Program Was Built

### How to Explain the Architecture

> "The application follows ASP.NET WebForms architecture. Each page has three files: the `.aspx` file for the UI markup, the `.aspx.cs` code-behind file for the C# server-side logic, and the `.aspx.designer.cs` auto-generated file for control declarations. All pages share a common layout through `Site.Master` which provides the sidebar navigation, header, and footer."

### Project Structure

```
KumariCinema/
├── Site.Master                    ← Master page (shared layout: sidebar, header, footer)
├── Site.Master.cs                 ← Master page code-behind
├── Global.asax.cs                 ← Application startup (route + bundle config)
├── Web.config                     ← Configuration (Oracle connection string)
├── App_Code/
│   └── OracleHelper.cs            ← Static database helper class
├── App_Start/
│   ├── RouteConfig.cs             ← Friendly URL routing
│   └── BundleConfig.cs            ← CSS/JS bundling
├── Content/
│   ├── bootstrap.css              ← Bootstrap 5 styles
│   └── Site.css                   ← Custom styles (soft minimal theme)
├── Scripts/                       ← jQuery, Bootstrap JS, WebForms scripts
├── Sql/                           ← Database scripts (DDL, DML, DCL)
│
├── Default.aspx / .cs             ← Dashboard homepage
├── UserDetails.aspx / .cs         ← Users CRUD
├── MovieDetails.aspx / .cs        ← Movies CRUD
├── ShowtimeDetails.aspx / .cs     ← Showtimes CRUD
├── TheaterCityHallDetails.aspx/.cs← Theater Halls CRUD
├── TicketDetails.aspx / .cs       ← Tickets CRUD
├── UserTicket.aspx / .cs          ← Complex: User ticket history (6 months)
├── TheaterCityHallMovie.aspx/.cs  ← Complex: Hall movie schedule
└── OccupancyPerformer.aspx / .cs  ← Complex: Top 3 halls by occupancy %
```

### OracleHelper.cs - The Database Layer (IMPORTANT - explain this first)

> "I created a static helper class called `OracleHelper` that centralizes all database communication. Every page uses this class instead of writing database connection code repeatedly."

**Location:** `App_Code/OracleHelper.cs`

**3 Key Methods:**

| Method | Purpose | Returns |
|--------|---------|---------|
| `ExecuteQuery(sql, params)` | Runs SELECT queries | `DataTable` (rows of data) |
| `ExecuteNonQuery(sql, params)` | Runs INSERT/UPDATE/DELETE | `int` (rows affected) |
| `ExecuteScalar(sql, params)` | Runs queries returning single value | `object` (single value) |

**How it works:**
1. Reads connection string from `Web.config` (`OracleConnection`)
2. Creates an `OracleConnection` using `Oracle.ManagedDataAccess.Client`
3. Sets `BindByName = true` (allows named parameters like `:UserId`)
4. Uses `using` statements for proper resource disposal (no connection leaks)
5. Fills a `DataTable` using `OracleDataAdapter` for queries

**Example usage in code:**
```csharp
// SELECT - returns DataTable
DataTable dt = OracleHelper.ExecuteQuery("SELECT * FROM Users WHERE UserId = :Id",
    new OracleParameter(":Id", 1));

// INSERT - returns rows affected
OracleHelper.ExecuteNonQuery("INSERT INTO Users (...) VALUES (...)",
    new OracleParameter(":Username", "Pratibha"));

// COUNT - returns single value
object count = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Users");
```

### Site.Master - The Layout

> "I used a Master Page pattern. `Site.Master` defines the common layout that all pages inherit. It has a sidebar with navigation links, a top header bar, and a footer. Each page inserts its content into the `MainContent` ContentPlaceHolder."

**Sidebar Navigation Structure:**
- **Dashboard:** Home
- **Basic Forms:** Users, Movies, Theater Halls, Showtimes, Tickets
- **Complex Reports:** User Tickets, Hall Movies, Occupancy Report

### Routing (Friendly URLs)

> "The application uses ASP.NET Friendly URLs. So instead of `UserDetails.aspx`, the URL shows as just `/UserDetails`. This is configured in `RouteConfig.cs` during `Application_Start` in `Global.asax.cs`."

---

## 1.4 Key Code Files - What to Show and Explain

### Page 1: Default.aspx (Dashboard)

**What it does:** Displays an admin dashboard with 7 stat cards and a recent tickets table.

**Key code to explain (`Default.aspx.cs`):**
- Uses `ExecuteScalar` to get single counts:
  ```csharp
  OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Users");
  OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Tickets WHERE BookingStatus = 'Bought'");
  ```
- Revenue calculation query (JOIN between Tickets and Shows):
  ```sql
  SELECT NVL(SUM(s.TicketPrice), 0) FROM Tickets t
  JOIN Shows s ON t.ShowId = s.ShowId
  WHERE t.BookingStatus = 'Bought'
  ```
- Recent tickets using `ROWNUM <= 10` (Oracle's way of LIMIT):
  ```sql
  SELECT * FROM (
      SELECT t.TicketId, u.Username, m.Title AS MovieTitle, ...
      FROM Tickets t
      JOIN Users u ON t.UserId = u.UserId
      JOIN Shows s ON t.ShowId = s.ShowId
      JOIN Movies m ON s.MovieId = m.MovieId
      JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
      ORDER BY t.BookingDate DESC
  ) WHERE ROWNUM <= 10
  ```

**Frontend features:** 7 stat cards (Total Users, Total Movies, Total Tickets, Total Halls, Total Revenue, Bought Tickets, Booked Tickets), recent tickets GridView.

---

### Page 2: UserDetails.aspx (Basic CRUD)

**What it does:** Full CRUD (Create, Read, Update, Delete) for the Users table.

**Key code to explain (`UserDetails.aspx.cs`):**
- **BindGrid():** `SELECT UserId, Username, Email, Phone, Address, CreatedAt FROM Users ORDER BY UserId`
- **INSERT:** Uses `seq_user_id.NEXTVAL` for auto-ID, `SYSDATE` for creation date
- **UPDATE:** Updates Username, Email, Phone, Address by UserId
- **DELETE:** `DELETE FROM Users WHERE UserId = :UserId`
- **Inline editing:** Uses GridView's `RowEditing`, `RowUpdating`, `RowCancelingEdit` events with `TemplateField` controls (TextBox in EditItemTemplate)
- **Form-based add:** Panel with TextBox controls, shown/hidden via button click

**ASP.NET Features Used:**
- `GridView` with `DataKeys`, pagination, and template fields
- `RequiredFieldValidator` for password field (enabled only during insert)
- Parameterized queries (`:Username`, `:Email`) to prevent SQL injection

---

### Page 3: MovieDetails.aspx (Basic CRUD)

**What it does:** CRUD for Movies table with nullable Duration handling.

**Key code to explain (`MovieDetails.aspx.cs`):**
- **Nullable Duration handling:**
  ```csharp
  if (string.IsNullOrEmpty(txtDuration.Text))
      pDuration = new OracleParameter(":Duration", OracleDbType.Int32) { Value = DBNull.Value };
  else
      pDuration = new OracleParameter(":Duration", Convert.ToInt32(txtDuration.Text));
  ```
- **Date conversion for Oracle:** `TO_DATE(:ReleaseDate, 'YYYY-MM-DD')`

---

### Page 4: ShowtimeDetails.aspx (Basic CRUD)

**What it does:** Simple CRUD for Showtimes (Morning, Day, Evening, Night, Matinee).

**Key code:** Straightforward INSERT/UPDATE/DELETE with single field `ShowtimeName`.

---

### Page 5: TheaterCityHallDetails.aspx (Basic CRUD)

**What it does:** CRUD for theater halls with dropdown-based theater and city selection.

**Key code to explain (`TheaterCityHallDetails.aspx.cs`):**
- **JOIN query for display:**
  ```sql
  SELECT tch.TheaterCityHallId, t.TheaterName, c.CityName, tch.HallName, tch.HallCapacity
  FROM TheaterCityHalls tch
  JOIN Theaters t ON tch.TheaterId = t.TheaterId
  JOIN Cities c ON tch.CityId = c.CityId
  ```
- **Foreign Key Dropdowns:** DropDownLists populated with Theaters and Cities data, both in the add form and inline edit mode
- **Inline edit dropdown population:** During `RowEditing`, dropdowns are dynamically populated and pre-selected with current values

---

### Page 6: TicketDetails.aspx (Basic CRUD)

**What it does:** CRUD for tickets with User and Show dropdowns, booking status management.

**Key code to explain (`TicketDetails.aspx.cs`):**
- **Complex dropdown for Shows** (concatenates movie title + hall + showtime + date + price):
  ```sql
  SELECT s.ShowId,
         m.Title || ' - ' || tch.HallName || ' - ' || st.ShowtimeName
         || ' (' || TO_CHAR(s.ShowDate,'DD-Mon-YYYY') || ') Rs.' || s.TicketPrice AS ShowInfo
  FROM Shows s
  JOIN Movies m ON s.MovieId = m.MovieId
  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
  ```
- **Nullable PaymentDate:** Set to `DBNull.Value` when not provided (Booked/Cancelled tickets have no payment date)
- **Automatic PaymentDate on status change:** When status changes to 'Bought' during inline edit, PaymentDate is auto-set to `DateTime.Now`
- **Booking Status dropdown:** Constrained to 'Booked', 'Bought', 'Cancelled'

---

### Page 7: UserTicket.aspx (Complex Report)

**What it does:** Shows all tickets bought by a selected user in the last 6 months.

**Key code to explain (`UserTicket.aspx.cs`):**
- **User dropdown** with display format: `Username (Email)`
- **6-month filter using Oracle's ADD_MONTHS function:**
  ```sql
  SELECT t.TicketId, m.Title AS MovieTitle, tch.HallName, st.ShowtimeName,
         s.ShowDate, t.SeatNumber, t.BookingStatus, s.TicketPrice,
         t.BookingDate, t.PaymentDate
  FROM Tickets t
  JOIN Shows s ON t.ShowId = s.ShowId
  JOIN Movies m ON s.MovieId = m.MovieId
  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
  WHERE t.UserId = :UserId
    AND t.BookingDate >= ADD_MONTHS(SYSDATE, -6)
  ORDER BY t.BookingDate DESC
  ```
- **User info cards** showing username, email, address
- **Ticket count label** showing total tickets found

**Oracle function to mention:** `ADD_MONTHS(SYSDATE, -6)` subtracts 6 months from the current system date.

---

### Page 8: TheaterCityHallMovie.aspx (Complex Report)

**What it does:** Shows the movie schedule for a selected theater hall.

**Key code to explain (`TheaterCityHallMovie.aspx.cs`):**
- **Hall dropdown** with display: `HallName (TheaterName - CityName)`
- **Hall details card:** Shows HallName, TheaterName, CityName, HallCapacity
- **Movie schedule query:**
  ```sql
  SELECT s.ShowId, m.Title AS MovieTitle,
         CASE WHEN m.Duration IS NOT NULL THEN m.Duration || ' min' ELSE 'N/A' END AS Duration,
         m.Language, m.Genre, st.ShowtimeName,
         s.ShowDate, s.TicketPrice, s.IsHolidayPricing
  FROM Shows s
  JOIN Movies m ON s.MovieId = m.MovieId
  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
  WHERE s.TheaterCityHallId = :HallId
  ORDER BY s.ShowDate DESC, st.ShowtimeId
  ```

**Oracle feature to mention:** `CASE WHEN ... THEN ... ELSE ... END` for handling nullable Duration display.

---

### Page 9: OccupancyPerformer.aspx (Complex Report - MOST IMPORTANT)

**What it does:** For a selected movie, shows the top 3 theater halls with the highest seat occupancy percentage. Only paid (Bought) tickets count.

**Key code to explain (`OccupancyPerformer.aspx.cs`):**
- **The occupancy query (this is the most complex query in the project):**
  ```sql
  SELECT * FROM (
      SELECT tch.HallName, t.TheaterName, c.CityName, tch.HallCapacity,
             COUNT(DISTINCT sh.ShowId) AS TotalShows,
             COUNT(DISTINCT sh.ShowId) * tch.HallCapacity AS TotalSeatCapacity,
             COUNT(tk.TicketId) AS PaidTickets,
             ROUND(COUNT(tk.TicketId) * 100.0
                   / (COUNT(DISTINCT sh.ShowId) * tch.HallCapacity), 2) AS OccupancyPct
      FROM Shows sh
      JOIN TheaterCityHalls tch ON sh.TheaterCityHallId = tch.TheaterCityHallId
      JOIN Theaters t ON tch.TheaterId = t.TheaterId
      JOIN Cities c ON tch.CityId = c.CityId
      LEFT JOIN Tickets tk ON tk.ShowId = sh.ShowId AND tk.BookingStatus = 'Bought'
      WHERE sh.MovieId = :MovieId
      GROUP BY tch.TheaterCityHallId, tch.HallName, t.TheaterName, c.CityName, tch.HallCapacity
      ORDER BY OccupancyPct DESC
  ) WHERE ROWNUM <= 3
  ```

**How the occupancy calculation works (explain step by step):**
1. **TotalShows** = Number of distinct shows for this movie at this hall
2. **TotalSeatCapacity** = TotalShows × HallCapacity (total possible seats across all shows)
3. **PaidTickets** = Count of tickets with `BookingStatus = 'Bought'` (only paid tickets count)
4. **OccupancyPct** = (PaidTickets / TotalSeatCapacity) × 100, rounded to 2 decimals
5. **TOP 3** = `ROWNUM <= 3` after ordering by OccupancyPct DESC (Oracle's way of LIMIT 3)
6. **LEFT JOIN** on Tickets ensures halls with 0 paid tickets still appear (with 0% occupancy)

**UI features:** Movie info card, progress bars showing occupancy %, and the actual SQL query displayed on page.

---

## 1.5 Overall Workflow - How Everything Connects

### End-to-End Flow

```
1. SETUP DATA (Admin enters master data)
   ┌──────────────────────────────────────────────┐
   │  Create Users (UserDetails page)             │
   │  Create Movies (MovieDetails page)           │
   │  Theaters & Cities exist in DB (via DML)     │
   │  Create Showtimes (ShowtimeDetails page)     │
   └──────────────────────────────────────────────┘
                       │
                       ▼
2. CONFIGURE HALLS (Admin links theaters to cities)
   ┌──────────────────────────────────────────────┐
   │  Create TheaterCityHalls (TheaterCityHall    │
   │  Details page) - pick Theater + City,        │
   │  give hall name and capacity                 │
   └──────────────────────────────────────────────┘
                       │
                       ▼
3. CREATE SHOWS (Admin schedules screenings)
   ┌──────────────────────────────────────────────┐
   │  Shows link: Movie + Hall + Showtime + Date  │
   │  Set TicketPrice and IsHolidayPricing        │
   │  (Shows are created via DML/direct DB)       │
   └──────────────────────────────────────────────┘
                       │
                       ▼
4. BOOK/BUY TICKETS (Admin manages tickets)
   ┌──────────────────────────────────────────────┐
   │  Create Tickets (TicketDetails page)         │
   │  Select User + Show + Seat + Status          │
   │  Status: Booked → Bought → or Cancelled      │
   └──────────────────────────────────────────────┘
                       │
                       ▼
5. VIEW REPORTS (Admin analyzes data)
   ┌──────────────────────────────────────────────┐
   │  Dashboard: Stats overview + recent tickets  │
   │  User Tickets: Per-user ticket history       │
   │  Hall Movies: Per-hall movie schedule         │
   │  Occupancy: Top 3 halls by movie             │
   └──────────────────────────────────────────────┘
```

### Data Flow for a Ticket Booking

```
User selects "Add Ticket" on TicketDetails page
        │
        ▼
Dropdowns populated from DB:
  - Users dropdown ← SELECT from Users
  - Shows dropdown ← JOIN of Shows + Movies + Halls + Showtimes
        │
        ▼
Admin fills: User, Show, SeatNumber, Status, BookingDate
        │
        ▼
btnSave_Click fires → builds parameterized INSERT:
  INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber,
                       BookingStatus, BookingDate, PaymentDate)
  VALUES (seq_ticket_id.NEXTVAL, :UserId, :ShowId, ...)
        │
        ▼
OracleHelper.ExecuteNonQuery(sql, parameters)
  → Opens OracleConnection
  → Executes INSERT
  → Connection auto-disposed
        │
        ▼
BindGrid() called → Refreshes GridView with updated data
        │
        ▼
Dashboard stats auto-update on next visit
```

### Request Lifecycle (For Any Page)

```
Browser Request (e.g., /UserDetails)
        │
        ▼
ASP.NET Routing (FriendlyUrls) → Maps to UserDetails.aspx
        │
        ▼
Site.Master renders layout (sidebar + header + footer)
        │
        ▼
UserDetails.aspx renders inside ContentPlaceHolder
        │
        ▼
Page_Load fires → if (!IsPostBack) → BindGrid()
        │
        ▼
OracleHelper.ExecuteQuery("SELECT ... FROM Users")
  → Connects to Oracle DB
  → Returns DataTable
        │
        ▼
GridView.DataSource = dt; GridView.DataBind();
        │
        ▼
HTML rendered and sent to browser
```

---

## 1.6 Common Viva Questions & Answers

### Q1: Why did you choose Oracle Database instead of SQL Server or MySQL?
**A:** The coursework specifically required Oracle SQL Developer for database design and management. Oracle provides enterprise-level features like sequences, triggers, and PL/SQL which are suitable for a production cinema system.

### Q2: What is the purpose of OracleHelper.cs?
**A:** It is a static utility class that centralizes all database operations. It prevents repetitive code by providing three reusable methods: `ExecuteQuery` (for SELECT), `ExecuteNonQuery` (for INSERT/UPDATE/DELETE), and `ExecuteScalar` (for single values like COUNT). It also handles connection management using `using` statements to prevent connection leaks.

### Q3: How do you prevent SQL injection?
**A:** All queries use parameterized queries with `OracleParameter` objects (e.g., `:UserId`, `:Username`). User input is never concatenated directly into SQL strings. The `BindByName = true` setting allows named parameters.

### Q4: Why use sequences and triggers instead of auto-increment?
**A:** Oracle does not have an auto-increment feature like MySQL's `AUTO_INCREMENT`. Instead, Oracle uses **sequences** (counter objects) combined with **BEFORE INSERT triggers** that automatically assign the next sequence value when a row is inserted with a NULL primary key.

### Q5: How does the occupancy calculation work?
**A:** The occupancy percentage is calculated as: `(PaidTickets / TotalSeatCapacity) × 100`. TotalSeatCapacity = number of shows × hall capacity. Only tickets with `BookingStatus = 'Bought'` are counted. The query uses `ROWNUM <= 3` to return only the top 3 halls.

### Q6: What is the difference between Booked, Bought, and Cancelled tickets?
**A:** 
- **Booked** = Reserved but not yet paid (PaymentDate is NULL)
- **Bought** = Paid and confirmed (PaymentDate is set)
- **Cancelled** = Either auto-cancelled (if not bought 1 hour before showtime) or user-cancelled

### Q7: How does the Master Page work?
**A:** `Site.Master` defines the common layout (sidebar, header, footer). Every content page references it with `<%@ Page MasterPageFile="~/Site.Master" %>`. The content page places its HTML inside `<asp:Content ContentPlaceHolderID="MainContent">`, which gets injected into the master page's `<asp:ContentPlaceHolder>`.

### Q8: What is `IsPostBack` and why do you check it?
**A:** `IsPostBack` is `false` on the first page load and `true` on subsequent form submissions (button clicks, etc.). We check `if (!IsPostBack)` in `Page_Load` to load data only once on initial load, preventing data from being reloaded and overwriting user input during postbacks.

### Q9: How does inline editing work in GridView?
**A:** GridView uses `TemplateField` with `ItemTemplate` (display mode) and `EditItemTemplate` (edit mode). When the Edit button is clicked, `RowEditing` fires, setting `EditIndex` to that row. The GridView re-binds, showing textboxes/dropdowns for that row. On Update, `RowUpdating` fires, extracting values from controls and executing an UPDATE query.

### Q10: What Oracle-specific functions did you use?
**A:**
- `SYSDATE` - current date/time
- `ADD_MONTHS(SYSDATE, -6)` - subtract 6 months (UserTicket report)
- `TO_DATE('2025-12-21','YYYY-MM-DD')` - string to date conversion
- `TO_CHAR(date, 'DD-Mon-YYYY')` - date to string formatting
- `NVL(value, default)` - handle NULL values (used in revenue calculation)
- `ROUND(value, 2)` - round to 2 decimal places
- `ROWNUM` - limit result rows (Oracle's version of LIMIT)
- `||` - string concatenation operator

---

# Part 2: Business Rules

## 2.1 User Management Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-01 | Every user must have a unique email address | `UNIQUE` constraint on `Users.Email` |
| BR-02 | Username, Email, and Password are mandatory for registration | `NOT NULL` constraints on these columns |
| BR-03 | Phone and Address are optional | These columns allow NULL values |
| BR-04 | Every user gets a creation timestamp when registered | `DEFAULT SYSDATE` on `Users.CreatedAt` |
| BR-05 | A user's UserId is auto-generated | Sequence `seq_user_id` + trigger `trg_users_bi` |

## 2.2 Movie Management Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-06 | Every movie must have a title, language, genre, and release date | `NOT NULL` constraints |
| BR-07 | Movie duration can be unknown/not applicable | `Duration` column allows NULL (e.g., Avatar: Fire and Ash has NULL duration) |
| BR-08 | MovieId is auto-generated | Sequence `seq_movie_id` + trigger `trg_movies_bi` |

## 2.3 Theater & City Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-09 | Each city name must be unique in the system | `UNIQUE` constraint on `Cities.CityName` |
| BR-10 | A theater can operate in multiple cities | TheaterCityHalls links TheaterId to CityId (M:M resolved) |
| BR-11 | A city can have halls from multiple theater chains | Same TheaterCityHalls linking table |

## 2.4 Theater Hall Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-12 | Every hall must belong to exactly one theater and one city | `NOT NULL` foreign keys: TheaterId, CityId |
| BR-13 | Hall capacity must be a positive number | `CHECK (HallCapacity > 0)` constraint |
| BR-14 | Each hall has a specific name and seating capacity | `HallName` and `HallCapacity` are required |

## 2.5 Showtime Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-15 | Each showtime slot name must be unique | `UNIQUE` constraint on `Showtimes.ShowtimeName` |
| BR-16 | Predefined time slots are: Morning, Day, Evening, Night, Matinee | Inserted as master data via DML |

## 2.6 Show (Screening) Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-17 | A show is a unique combination of movie + hall + showtime + date | `UNIQUE` constraint on `(MovieId, TheaterCityHallId, ShowtimeId, ShowDate)` |
| BR-18 | Ticket price must be a positive number | `CHECK (TicketPrice > 0)` constraint |
| BR-19 | Holiday pricing is indicated by a flag (Y/N) | `IsHolidayPricing CHAR(1) DEFAULT 'N'` with `CHECK IN ('Y','N')` |
| BR-20 | Theaters may charge different prices on public holidays and new movie release weeks | `IsHolidayPricing` flag + higher `TicketPrice` for holiday shows (e.g., Rs.500 vs Rs.390) |
| BR-21 | The same movie can be shown at different halls, times, and dates | Multiple Show rows can reference the same MovieId |

## 2.7 Ticket Management Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-22 | A ticket links one user to one show with a specific seat | Foreign keys: `UserId`, `ShowId` + `SeatNumber` |
| BR-23 | Ticket status must be one of: Booked, Bought, or Cancelled | `CHECK (BookingStatus IN ('Booked', 'Bought', 'Cancelled'))` |
| BR-24 | Default booking status is 'Booked' (reserved, not yet paid) | `DEFAULT 'Booked'` on `BookingStatus` |
| BR-25 | Booking date is automatically set to current date | `DEFAULT SYSDATE` on `BookingDate` |
| BR-26 | Payment date is NULL for unpaid (Booked) and cancelled tickets | `PaymentDate` allows NULL; set only when status = 'Bought' |
| BR-27 | If a booked ticket is not bought within 1 hour before showtime, it is automatically cancelled | Business rule documented in schema (cancellation policy - would be implemented via scheduled job/procedure in production) |
| BR-28 | A user can book or buy one or many tickets | One-to-many relationship: Users → Tickets |
| BR-29 | Only 'Bought' tickets count toward revenue and occupancy calculations | Dashboard revenue: `WHERE BookingStatus = 'Bought'`; Occupancy: `WHERE BookingStatus = 'Bought'` |

## 2.8 Reporting Rules

| Rule # | Business Rule | Implementation |
|--------|--------------|----------------|
| BR-30 | User ticket history shows only the last 6 months | `WHERE BookingDate >= ADD_MONTHS(SYSDATE, -6)` |
| BR-31 | Occupancy report shows only the top 3 performing halls per movie | `WHERE ROWNUM <= 3` after ORDER BY OccupancyPct DESC |
| BR-32 | Occupancy percentage = (Paid Tickets / Total Seat Capacity) × 100 | Calculated in SQL: `ROUND(COUNT(tk.TicketId) * 100.0 / (COUNT(DISTINCT sh.ShowId) * tch.HallCapacity), 2)` |
| BR-33 | Dashboard shows live statistics: total users, movies, tickets, halls, revenue | Real-time COUNT/SUM queries on each page load |

---

# Part 2.1: Assumptions

The following assumptions were made during the design and development of the KumariCinemas Movie Ticketing System:

1. A booking (with status 'Booked') is automatically cancelled if the payment is not confirmed within 1 hour before the show time. The reserved seat is then freed for other users.
2. Once a payment is successfully completed (status changed to 'Bought'), the booking cannot be cancelled before 1 hour of the show time.
3. Each show can only be scheduled for a future date; past-dated shows are not created through the application.
4. The system automatically tracks booking status transitions (Booked → Bought → Cancelled) and sets the PaymentDate when a ticket is marked as 'Bought'.
5. Each user has a unique email address, and no two users can register with the same email.
6. A single user can book or buy multiple tickets for different shows, but each ticket corresponds to exactly one seat in one show.
7. Seat numbers are assigned manually by the admin during ticket creation; the system does not enforce automatic seat allocation or validate seat availability against hall capacity.
8. A hall belongs to exactly one theater in exactly one city; the same physical hall cannot be shared across multiple theaters or cities.
9. Ticket pricing is set per show and may vary based on location, holiday status, and movie release week. The system uses the `IsHolidayPricing` flag to indicate special pricing.
10. The occupancy percentage calculation considers only tickets with 'Bought' status; 'Booked' and 'Cancelled' tickets are excluded from occupancy and revenue metrics.
11. Movie duration may be unknown at the time of entry (e.g., for upcoming releases), so the Duration field is nullable.
12. The system is designed for admin use only; end-users (moviegoers) do not directly interact with the application to book tickets.
13. All theaters, cities, and showtimes are pre-configured as master data before shows and tickets can be created.
14. The dashboard statistics are computed in real-time on each page load and are not cached or pre-aggregated.
15. The connection string and database credentials are stored in the `Web.config` file, and the application connects to a single centralized Oracle database instance for all branches.

---

# Part 3: Case Study

## 3.1 Background

KumariCinemas is a cinema chain attempting to establish operations across multiple cities in Nepal. The organization faces several challenges:

- **Location management:** Multiple theater locations across different cities (Pokhara, Kathmandu, Biratnagar, Lalitpur, Bhaktapur) each with varying numbers of halls and seating capacities
- **Hall management:** Different halls with different capacities (ranging from 100 to 326 seats), requiring efficient seat tracking
- **High operational costs:** Manual ticket management, communication gaps between branches, and lack of centralized oversight
- **Poor customer experience:** Existing movie halls in Nepal suffer from disorganized booking processes, lack of real-time availability, and inconsistent pricing

KumariCinemas wants to build a **centralized web-based system** that will:
1. Improve ticket management efficiency
2. Resolve communication issues across branches
3. Implement automation for repetitive tasks
4. Provide a revolutionizing movie-watching experience for users

## 3.2 Problem Statement

The existing cinema management process in Nepal suffers from:

1. **No centralized database:** Each theater branch manages its own records independently, leading to data inconsistency
2. **Manual ticket tracking:** Paper-based or spreadsheet-based ticket management causes errors, duplicate bookings, and lost revenue
3. **No occupancy analytics:** Theater managers cannot easily identify which halls perform best for specific movies
4. **Pricing inconsistencies:** Holiday pricing and new-release-week pricing are handled manually, leading to errors
5. **No user history tracking:** Difficult to track which users bought which tickets and when
6. **Scalability issues:** As the cinema chain grows to new cities, the manual system cannot scale

## 3.3 Proposed Solution

A web-based movie ticketing management system with the following components:

### System Architecture

```
┌─────────────────────────────────────────────────────┐
│                   Web Browser                        │
│              (Bootstrap 5 Responsive UI)             │
└────────────────────┬────────────────────────────────┘
                     │ HTTP Requests
                     ▼
┌─────────────────────────────────────────────────────┐
│              ASP.NET WebForms (.NET 4.8)             │
│  ┌──────────────────────────────────────────────┐   │
│  │  Site.Master (Layout)                         │   │
│  │  ┌─────────┐ ┌──────────┐ ┌──────────────┐  │   │
│  │  │ Basic   │ │ Complex  │ │  Dashboard   │  │   │
│  │  │ CRUD    │ │ Reports  │ │  (Default)   │  │   │
│  │  │ Pages   │ │ Pages    │ │              │  │   │
│  │  └────┬────┘ └────┬─────┘ └──────┬───────┘  │   │
│  └───────┼───────────┼──────────────┼───────────┘   │
│          └───────────┼──────────────┘               │
│                      ▼                               │
│  ┌──────────────────────────────────────────────┐   │
│  │         OracleHelper.cs (Data Access Layer)   │   │
│  │  ExecuteQuery | ExecuteNonQuery | ExecuteScalar│  │
│  └──────────────────┬───────────────────────────┘   │
└─────────────────────┼───────────────────────────────┘
                      │ Oracle.ManagedDataAccess
                      ▼
┌─────────────────────────────────────────────────────┐
│              Oracle Database                         │
│  ┌────────┐ ┌────────┐ ┌────────────────────────┐   │
│  │ Setup  │ │ Config │ │ Transaction            │   │
│  │ Tables │ │ Tables │ │ Tables                 │   │
│  │        │ │        │ │                        │   │
│  │ Users  │ │Theater │ │ Tickets                │   │
│  │ Movies │ │CityHall│ │                        │   │
│  │Theaters│ │ Shows  │ │                        │   │
│  │ Cities │ │        │ │                        │   │
│  │Showtime│ │        │ │                        │   │
│  └────────┘ └────────┘ └────────────────────────┘   │
│  + 8 Sequences + 8 Triggers + 11 Indexes            │
└─────────────────────────────────────────────────────┘
```

### Key Features Implemented

| Feature | Description | Page |
|---------|-------------|------|
| **Admin Dashboard** | Real-time stats: users, movies, tickets, halls, revenue + recent tickets list | Default.aspx |
| **User Management** | Add, view, edit, delete users with unique email validation | UserDetails.aspx |
| **Movie Catalogue** | Manage movies with title, duration, language, genre, release date | MovieDetails.aspx |
| **Hall Management** | Manage theater halls with theater/city dropdowns and capacity | TheaterCityHallDetails.aspx |
| **Showtime Slots** | Manage screening time slots (Morning, Day, Evening, Night, Matinee) | ShowtimeDetails.aspx |
| **Ticket Management** | Book/buy/cancel tickets with user and show selection, status tracking | TicketDetails.aspx |
| **User Ticket History** | View any user's ticket history for the past 6 months | UserTicket.aspx |
| **Hall Movie Schedule** | View what movies are showing at any specific hall | TheaterCityHallMovie.aspx |
| **Occupancy Analytics** | Top 3 best-performing halls for any movie by seat occupancy % | OccupancyPerformer.aspx |

## 3.4 Sample Data Overview

### Theaters Operating in Nepal

| Theater | Cities | Halls |
|---------|--------|-------|
| KumariCinemas | Pokhara (3 halls), Biratnagar (1 hall) | 4 halls |
| Labim Mall Cinemas | Kathmandu (3 halls) | 3 halls |
| QFX Cinemas | Lalitpur (1 hall), Pokhara (1 hall) | 2 halls |
| Big Movies | Bhaktapur (1 hall), Kathmandu (1 hall) | 2 halls |
| Cine De Chef | Kathmandu (1 hall) | 1 hall |

### Movies in the System

| Movie | Language | Genre | Duration | Release Date |
|-------|----------|-------|----------|-------------|
| Avatar: Fire and Ash | English | Fiction | N/A | Dec 19, 2025 |
| Pashupati Prasad 2 | Nepali | Comedy | 120 min | Nov 15, 2025 |
| Pushpa 3: The Rampage | Hindi | Action | 165 min | Dec 25, 2025 |
| Interstellar Remastered | English | Sci-Fi | 169 min | Oct 10, 2025 |
| Kabbadi 5 | Nepali | Drama | 135 min | Nov 01, 2025 |
| Dune: Part Three | English | Sci-Fi | 155 min | Jan 10, 2026 |

### Ticket Pricing Model

| Scenario | Example | Price |
|----------|---------|-------|
| Regular pricing (Pokhara) | Avatar at Pokhara Cineplex Hall 1 | Rs. 390 |
| Regular pricing (Kathmandu) | Avatar at Labim Mall Hall 1 | Rs. 420 |
| Budget pricing (Biratnagar) | Avatar at Kumari Cinemas Biratnagar | Rs. 200 |
| Holiday pricing (Christmas) | Avatar on Dec 25 at Pokhara | Rs. 500 |
| Holiday pricing (Pushpa 3 release) | Pushpa 3 on Dec 25 at Bhaktapur | Rs. 500 |
| Premium (Cine De Chef) | Interstellar at Cine De Chef | Rs. 600 |

### Users in the System

| User | City | Sample Tickets |
|------|------|---------------|
| Pratibha Gurung | Pokhara | Avatar (Bought), Kabbadi 5 (Bought) |
| Rajesh Hamal | Kathmandu | Avatar (Booked + Bought) |
| Sita Sharma | Biratnagar | Avatar (Bought), Dune (Booked) |
| Anil Thapa | Lalitpur | Avatar Biratnagar (Cancelled), Avatar Holiday (Bought) |
| Binita Rai | Bhaktapur | Pashupati Prasad 2 (Bought), Pushpa 3 (Bought) |
| Dipesh KC | Pokhara | Pushpa 3 (Bought), Kabbadi 5 (Cancelled) |
| Manisha Koirala | Kathmandu | Interstellar (Bought), Pashupati Prasad 2 (Bought) |

## 3.5 Ticket Lifecycle

```
┌──────────┐     User pays      ┌──────────┐
│  BOOKED  │ ──────────────────> │  BOUGHT  │
│ (Reserved│     PaymentDate     │ (Paid &  │
│  not paid)     is set          │ Confirmed)
└────┬─────┘                     └──────────┘
     │
     │ Not paid within 1 hour
     │ before showtime, OR
     │ user cancels manually
     │
     ▼
┌──────────┐
│CANCELLED │
│(Seat freed│
│ for others)
└──────────┘
```

- **Booked** → PaymentDate = NULL, seat is reserved
- **Bought** → PaymentDate = date of payment, seat is confirmed, counts toward revenue and occupancy
- **Cancelled** → PaymentDate = NULL, seat is released back

## 3.6 Technical Decisions and Justifications

| Decision | Justification |
|----------|--------------|
| ASP.NET WebForms over MVC | Required by coursework; WebForms provides rapid development with drag-drop controls and built-in event model |
| Oracle over SQL Server | Required by coursework; Oracle provides enterprise-grade features and is widely used in Nepal's banking/enterprise sector |
| Static OracleHelper class | Centralizes DB access, reduces code duplication, ensures consistent connection handling |
| Parameterized queries everywhere | Prevents SQL injection attacks — all user input goes through OracleParameter |
| Sequences + Triggers for IDs | Oracle's standard approach for auto-incrementing PKs; triggers make it transparent to application code |
| GridView with TemplateFields | Allows both display and inline editing in the same control; supports DropDownLists for foreign keys |
| Bootstrap 5 for UI | Responsive design, modern look, extensive component library; loaded locally (no CDN dependency) |
| LEFT JOIN in occupancy query | Ensures halls with zero paid tickets still appear in results (with 0% occupancy) |
| ROWNUM for limiting results | Oracle-specific syntax for returning top N rows (equivalent to LIMIT in MySQL) |
| ADD_MONTHS for date arithmetic | Oracle's built-in function for month-based date calculations; more reliable than manual date subtraction |

## 3.7 Normalization Summary

### Starting Point (UNF - Unnormalized Form)
The case study provided a flat table mixing user info, movie info, theater info, hall info, showtime info, and ticket info all in one row.

### 1NF (First Normal Form)
- Removed repeating groups (multiple halls, multiple showtimes per movie row)
- Each cell contains atomic values
- Primary keys identified

### 2NF (Second Normal Form)
- Removed partial dependencies
- Attributes that depend on only part of a composite key were moved to separate tables
- Example: Movie title depends only on MovieId, not on the full composite key

### 3NF (Third Normal Form)
- Removed transitive dependencies
- Example: CityName depends on CityId, which depends on TheaterCityHallId → City separated into its own table
- Example: TheaterName depends on TheaterId → Theater separated from TheaterCityHalls

### Final Result: 8 Normalized Tables
1. Users, 2. Movies, 3. Theaters, 4. Cities, 5. Showtimes (Setup)
6. TheaterCityHalls, 7. Shows (Configuration)
8. Tickets (Transaction)

## 3.8 Tools and Techniques Used

1. **Oracle SQL Developer Data Modeler** — Used for designing the ER diagram and generating DDL scripts
2. **Oracle SQL Developer** — Used for running DDL, DML, and DCL scripts; testing queries
3. **Visual Studio** — IDE for developing the ASP.NET WebForms application with C#
4. **Bootstrap 5** — Frontend CSS framework for responsive UI design with cards, grids, badges, and progress bars
5. **Oracle.ManagedDataAccess (ODP.NET)** — .NET driver for connecting C# application to Oracle Database; managed driver (no Oracle Client installation needed)

---

*End of Document*

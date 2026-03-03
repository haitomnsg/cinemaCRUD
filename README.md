# KumariCinemas – Movie Ticketing System

A web-based movie ticketing and cinema management system built with **ASP.NET WebForms (C#)** and **Oracle Database**. The application allows managing users, movies, theater halls, showtimes, and ticket bookings through an intuitive dashboard interface.

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Database Setup](#database-setup)
- [Configuring the Connection String](#configuring-the-connection-string)
- [Running the Application](#running-the-application)
- [Pages & Functionality](#pages--functionality)

---

## Overview

KumariCinemas is a cinema chain management prototype that handles:

- **User registration** and management
- **Movie catalog** maintenance
- **Theater / City / Hall** configuration with seating capacities
- **Showtime scheduling** and show management
- **Ticket booking** with status tracking (Booked / Bought / Cancelled)
- **Reporting** – user ticket history, hall movie schedules, and occupancy analysis

---

## Features

- Full **CRUD operations** on all entities (Users, Movies, Showtimes, Theater Halls, Tickets)
- **Dashboard homepage** with live statistics (total users, movies, revenue, ticket counts)
- **Inline GridView editing** with add/edit/delete support
- **Complex reports**:
  - User tickets in the last 6 months
  - Movies & showtimes at a specific theater hall
  - Top 3 halls by seat occupancy percentage for a given movie
- Responsive **sidebar navigation** with soft minimal UI design
- Bootstrap 5 styling with Bootstrap Icons

---

## Technologies Used

| Layer         | Technology                                      |
|---------------|------------------------------------------------|
| Framework     | ASP.NET WebForms (.NET Framework 4.8)          |
| Language      | C#                                              |
| Database      | Oracle Database (XE / Express Edition)         |
| DB Driver     | Oracle.ManagedDataAccess 21.12.0 (NuGet)       |
| Frontend CSS  | Bootstrap 5.2.3, custom CSS (soft minimal UI)  |
| Icons         | Bootstrap Icons (CDN)                           |
| Fonts         | Google Fonts – Inter                            |
| JavaScript    | jQuery 3.7.0                                    |
| IDE           | Visual Studio 2022 / 2026                      |

---

## Project Structure

```
KumariCinema/                       ← Solution root
│
├── KumariCinema.slnx               ← Visual Studio solution file
├── ProjectIdea.md                   ← Coursework brief / case study
├── README.md                        ← This file
│
├── KumariCinema/                    ← ASP.NET WebForms project
│   ├── Web.config                   ← App config (connection string lives here)
│   ├── Global.asax / .cs            ← Application lifecycle events
│   ├── Site.Master / .cs            ← Master page (sidebar layout, nav links)
│   ├── Content/
│   │   ├── Site.css                 ← Custom theme (soft minimal UI)
│   │   └── bootstrap*.css           ← Bootstrap 5 stylesheets
│   ├── Scripts/
│   │   ├── bootstrap.bundle.js      ← Bootstrap JS
│   │   └── jquery-3.7.0.js          ← jQuery
│   ├── App_Code/
│   │   └── OracleHelper.cs          ← Static DB helper (ExecuteQuery, ExecuteNonQuery, ExecuteScalar)
│   ├── App_Start/
│   │   ├── BundleConfig.cs          ← CSS/JS bundling
│   │   └── RouteConfig.cs           ← Friendly URL routing
│   ├── Sql/
│   │   ├── KumariCinemas_DDL.sql    ← CREATE TABLE, sequences, triggers
│   │   └── KumariCinemas_DML.sql    ← INSERT sample data
│   │
│   ├── Default.aspx / .cs / .designer.cs          ← Dashboard (stats, quick actions, recent tickets)
│   │
│   ├── ── Basic CRUD Forms ──
│   ├── UserDetails.aspx / .cs / .designer.cs       ← Users management
│   ├── MovieDetails.aspx / .cs / .designer.cs      ← Movies management
│   ├── ShowtimeDetails.aspx / .cs / .designer.cs   ← Showtimes management
│   ├── TheaterCityHallDetails.aspx / .cs / .designer.cs ← Theater Halls management
│   ├── TicketDetails.aspx / .cs / .designer.cs     ← Tickets management
│   │
│   ├── ── Complex Report Forms ──
│   ├── UserTicket.aspx / .cs / .designer.cs        ← User tickets (last 6 months)
│   ├── TheaterCityHallMovie.aspx / .cs / .designer.cs ← Movies at a hall
│   └── OccupancyPerformer.aspx / .cs / .designer.cs   ← Top 3 halls by occupancy %
│
└── packages/                        ← NuGet packages (auto-restored)
    ├── Oracle.ManagedDataAccess.21.12.0/
    ├── bootstrap.5.2.3/
    ├── jQuery.3.7.0/
    └── ...
```

---

## Prerequisites

1. **Visual Studio 2022 or later** with the *ASP.NET and web development* workload installed.
2. **Oracle Database** – Oracle XE (Express Edition) is sufficient.
   - Download: https://www.oracle.com/database/technologies/xe-downloads.html
3. **.NET Framework 4.8** (included with Visual Studio).

---

## Database Setup

1. **Start Oracle Database** and ensure the listener is running on port `1521`.

2. **Open SQL\*Plus, SQL Developer, or any Oracle client** and connect as `SYSTEM` (or your preferred schema user).

3. **Run the DDL script** to create tables, sequences, and triggers:

   ```sql
   -- File: KumariCinema/Sql/KumariCinemas_DDL.sql
   @KumariCinemas_DDL.sql
   ```

   This creates 8 tables:
   | Table | Description |
   |-------|-------------|
   | `Users` | Registered users |
   | `Movies` | Movie catalog |
   | `Theaters` | Theater companies |
   | `Cities` | City list |
   | `TheaterCityHalls` | Halls (links theater + city + hall details) |
   | `Showtimes` | Named time slots (Morning, Afternoon, etc.) |
   | `Shows` | Scheduled screenings (movie + hall + showtime + date + price) |
   | `Tickets` | Booked / bought tickets |

4. **Run the DML script** to insert sample data:

   ```sql
   -- File: KumariCinema/Sql/KumariCinemas_DML.sql
   @KumariCinemas_DML.sql
   ```

---

## Configuring the Connection String

The database connection is defined in `KumariCinema/Web.config`:

```xml
<connectionStrings>
  <add name="OracleConnection"
       connectionString="Data Source=(DESCRIPTION=(ADDRESS=(PROTOCOL=TCP)(HOST=localhost)(PORT=1521))(CONNECT_DATA=(SERVICE_NAME=XE)));User Id=SYSTEM;Password=12345;"
       providerName="Oracle.ManagedDataAccess.Client" />
</connectionStrings>
```

**Update the following values to match your environment:**

| Parameter      | Default     | Description                          |
|---------------|-------------|--------------------------------------|
| `HOST`        | `localhost` | Oracle server hostname or IP         |
| `PORT`        | `1521`      | Oracle listener port                 |
| `SERVICE_NAME`| `XE`        | Oracle service name (XE for Express) |
| `User Id`     | `SYSTEM`    | Database username                    |
| `Password`    | `12345`     | Database password                    |

> **Tip:** If you created a separate schema user instead of `SYSTEM`, update `User Id` and `Password` accordingly and ensure that user has `SELECT`, `INSERT`, `UPDATE`, `DELETE` privileges on all 8 tables.

---

## Running the Application

1. **Open the solution** – double-click `KumariCinema.slnx` (or open it from Visual Studio → *File → Open → Project/Solution*).

2. **Restore NuGet packages** – Visual Studio should do this automatically. If not, right-click the solution in Solution Explorer → *Restore NuGet Packages*.

3. **Build the solution** – press `Ctrl + Shift + B` or go to *Build → Build Solution*. Ensure there are no errors.

4. **Run the application** – press `F5` (debug) or `Ctrl + F5` (without debugging). The app will launch in your default browser via IIS Express.

5. **Navigate the app:**
   - The **Dashboard** (homepage) shows live statistics and quick-action links.
   - Use the **sidebar** to navigate between Basic Forms (CRUD) and Complex Reports.

---

## Pages & Functionality

### Dashboard (`Default.aspx`)
- Displays 7 stat cards: Total Users, Movies, Tickets Sold, Halls, Revenue, Confirmed Tickets, Pending Tickets.
- 6 quick-action cards linking to each management form.
- Recent Tickets table (last 10 tickets).

### Basic CRUD Forms

| Page | Entity | Operations |
|------|--------|------------|
| `UserDetails.aspx` | Users | Add, edit (inline), delete, paginated grid |
| `MovieDetails.aspx` | Movies | Add, edit (inline), delete, paginated grid |
| `ShowtimeDetails.aspx` | Showtimes | Add, edit (inline), delete |
| `TheaterCityHallDetails.aspx` | Theater Halls | Add with theater/city dropdowns, edit, delete |
| `TicketDetails.aspx` | Tickets | Add with user/show dropdowns, status badges, edit, delete |

### Complex Reports

| Page | Report | Description |
|------|--------|-------------|
| `UserTicket.aspx` | User Tickets | Shows all tickets for a selected user within the last 6 months, with user info cards |
| `TheaterCityHallMovie.aspx` | Hall Movies | Lists all movies and showtimes scheduled at a selected theater hall |
| `OccupancyPerformer.aspx` | Occupancy Performer | Displays the top 3 theater halls by seat occupancy percentage for a selected movie, with visual progress bars |

---

## Database Helper

All database operations go through `App_Code/OracleHelper.cs`, a static utility class with three methods:

| Method | Returns | Purpose |
|--------|---------|---------|
| `ExecuteQuery(sql, params)` | `DataTable` | SELECT queries |
| `ExecuteNonQuery(sql, params)` | `int` | INSERT / UPDATE / DELETE |
| `ExecuteScalar(sql, params)` | `object` | Single-value queries (COUNT, SUM, etc.) |

All methods read the connection string from `Web.config` using the key `OracleConnection`.

---

## License

This project is developed as part of academic coursework (Module CC6012NI – Data and Web Development).

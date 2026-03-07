# KumariCinemas — User Manual

---

**KumariCinemas — Movie Ticketing Management System**  
**Version:** 1.0 | **Date:** March 2026

---

## Table of Contents

1. [Getting Started](#1-getting-started)
2. [Dashboard](#2-dashboard)
3. [Managing Users](#3-managing-users)
4. [Managing Movies](#4-managing-movies)
5. [Managing Showtimes](#5-managing-showtimes)
6. [Managing Theater Halls](#6-managing-theater-halls)
7. [Managing Tickets](#7-managing-tickets)
8. [Report: User Tickets](#8-report-user-tickets)
9. [Report: Hall Movie Schedule](#9-report-hall-movie-schedule)
10. [Report: Occupancy Performer](#10-report-occupancy-performer)

---

<div style="page-break-after: always;"></div>

## 1. Getting Started

### 1.1 Navigation

The application has a **sidebar** on the left side with all the pages organized into three groups:

| Group              | Pages                                                    |
|-------------------|----------------------------------------------------------|
| **Dashboard**     | Home                                                     |
| **Basic Forms**   | Users, Movies, Theater Halls, Showtimes, Tickets         |
| **Complex Reports** | User Tickets, Hall Movies, Occupancy Report           |

Click any item in the sidebar to navigate to that page. You can collapse or expand the sidebar by clicking the **☰** icon at the top-left corner.

> *[Screenshot: Sidebar navigation with all sections visible]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

### 1.2 Icons Used in the System

| Icon | Meaning |
|------|---------|
| **+ Add** button | Create a new record |
| ✏️ Pencil | Edit a record |
| 🗑️ Trash | Delete a record |
| ✔️ Check | Save changes |
| ✖️ Cross | Cancel editing |

Fields marked with a red **\*** are required and must be filled before saving.

**Ticket status badges:**
- **Bought** (green) — paid and confirmed
- **Booked** (yellow) — reserved but not yet paid
- **Cancelled** (red) — cancelled

---

<div style="page-break-after: always;"></div>

## 2. Dashboard

The **Dashboard** is the home page you see when you open the application.

### What you'll see:

**Statistics Cards** — Seven cards showing a quick summary:

- Total Users
- Movies
- Tickets Sold
- Theater Halls
- Total Revenue (Rs.)
- Confirmed Tickets
- Pending Bookings

> *[Screenshot: Dashboard statistics cards]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

**Quick Action Cards** — Six shortcut buttons to jump directly to any management page (Users, Movies, Halls, Showtimes, Tickets, Reports).

> *[Screenshot: Quick action cards]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

**Recent Tickets** — A table showing the 10 most recently booked tickets.

> *[Screenshot: Recent tickets table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

<div style="page-break-after: always;"></div>

## 3. Managing Users

**Go to:** Sidebar → **Users**

### View Users

All registered users are shown in a table with columns: ID, Username, Email, Phone, Address, and Created date.

> *[Screenshot: Users list table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Add a User

1. Click **"+ Add User"** at the top-right.
2. Fill in the form:
   - Username (required)
   - Email (required)
   - Phone
   - Password (required)
   - Address
3. Click **"Save User"**.

> *[Screenshot: Add User form]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Edit a User

1. Click the **pencil icon** on the row you want to change.
2. The row becomes editable — modify the fields you need.
3. Click the **check icon** to save, or the **cross icon** to cancel.

> *[Screenshot: User row in edit mode]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Delete a User

Click the **trash icon** on the row to delete that user.

---

<div style="page-break-after: always;"></div>

## 4. Managing Movies

**Go to:** Sidebar → **Movies**

### View Movies

All movies are displayed in a table showing: ID, Title, Duration (minutes), Language, Genre, and Release Date.

> *[Screenshot: Movies list table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Add a Movie

1. Click **"+ Add Movie"**.
2. Fill in:
   - Title (required)
   - Duration in minutes (optional)
   - Language (required)
   - Genre (required)
   - Release Date (required)
3. Click **"Save Movie"**.

> *[Screenshot: Add Movie form]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Edit / Delete

- **Edit:** Pencil icon → modify → check icon to save.
- **Delete:** Trash icon to remove.

---

<div style="page-break-after: always;"></div>

## 5. Managing Showtimes

**Go to:** Sidebar → **Showtimes**

Showtimes are named time slots like "Morning", "Afternoon", "Evening", or "Night".

### View Showtimes

A simple table with: ID and Showtime Name.

> *[Screenshot: Showtimes table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Add a Showtime

1. Click **"+ Add Showtime"**.
2. Enter the **Showtime Name** (required).
3. Click **"Save Showtime"**.

> *[Screenshot: Add Showtime form]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Edit / Delete

Same pencil and trash icons as other pages.

---

<div style="page-break-after: always;"></div>

## 6. Managing Theater Halls

**Go to:** Sidebar → **Theater Halls**

Theater Halls link a hall (with its capacity) to a specific theater and city.

### View Halls

Table columns: ID, Theater, City, Hall Name, Capacity.

> *[Screenshot: Theater Halls table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Add a Hall

1. Click **"+ Add Hall"**.
2. Select a **Theater** from the dropdown.
3. Select a **City** from the dropdown.
4. Enter the **Hall Name** (required).
5. Enter the **Hall Capacity** (required).
6. Click **"Save Hall"**.

> *[Screenshot: Add Hall form with dropdowns]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Edit / Delete

When editing, Theater and City become dropdown selectors so you can change them.

> *[Screenshot: Hall row in edit mode]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

<div style="page-break-after: always;"></div>

## 7. Managing Tickets

**Go to:** Sidebar → **Tickets**

### View Tickets

Table columns: ID, User, Show (Movie - Hall - Showtime), Seat, Status (color badge), Booked On, Paid On.

> *[Screenshot: Tickets table with status badges]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Add a Ticket

1. Click **"+ Add Ticket"**.
2. Select a **User** from the dropdown.
3. Select a **Show** from the dropdown (displays as "Movie - Hall - Showtime (Date) Rs.Price").
4. Enter a **Seat Number** (optional).
5. Choose the **Booking Status** — Booked, Bought, or Cancelled.
6. Set **Booking Date** and **Payment Date** if needed.
7. Click **"Save Ticket"**.

> *[Screenshot: Add Ticket form]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

### Edit / Delete

When editing, User, Show, and Status become dropdown selectors. Seat becomes an editable text field.

> *[Screenshot: Ticket row in edit mode]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

<div style="page-break-after: always;"></div>

## 8. Report: User Tickets

**Go to:** Sidebar → **User Tickets**

This report shows all tickets booked by a specific user in the **last 6 months**.

### How to use:

1. Select a **User** from the dropdown.
2. Click **"Show Tickets"**.

### What you'll see:

- **Info cards** showing the user's name, email, address, and total ticket count.
- **Tickets table** with columns: Ticket ID, Movie, Hall, Showtime, Show Date, Seat, Status, Price, Booked On, Paid On.

> *[Screenshot: User Ticket Report with info cards and tickets table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

<div style="page-break-after: always;"></div>

## 9. Report: Hall Movie Schedule

**Go to:** Sidebar → **Hall Movies**

This report shows all movies and showtimes scheduled at a specific theater hall.

### How to use:

1. Select a **Theater Hall** from the dropdown (shown as "HallName (Theater - City)").
2. Click **"Show Movies"**.

### What you'll see:

- **Info cards** showing the hall name, theater, city, and seat capacity.
- **Schedule table** with columns: Show ID, Movie Title, Duration, Language, Genre, Showtime, Show Date, Price, Holiday Pricing (Yes/No badge).

> *[Screenshot: Hall Movie Schedule with info cards and schedule table]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

<div style="page-break-after: always;"></div>

## 10. Report: Occupancy Performer

**Go to:** Sidebar → **Occupancy Report**

This report finds the **top 3 theater halls** with the highest seat occupancy for a selected movie. Only paid (Bought) tickets count towards occupancy.

### How to use:

1. Select a **Movie** from the dropdown.
2. Click **"Show Top 3 Halls"**.

### What you'll see:

- **Info cards** showing the movie title, language, and genre.
- **Results table** with columns: Rank (#1, #2, #3), Hall Name, Theater, City, Hall Capacity, Total Shows, Total Seat Capacity, Paid Tickets, and Occupancy % (shown as a visual progress bar).

> *[Screenshot: Occupancy Report with progress bars]*

&nbsp;

&nbsp;

&nbsp;

&nbsp;

&nbsp;

---

*End of User Manual — KumariCinemas v1.0*

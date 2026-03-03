<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="KumariCinema._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2>Dashboard</h2>
            <span class="breadcrumb-text">Welcome to Kumari Cinemas Management System</span>
        </div>
    </div>

    <!-- Stats Row -->
    <div class="row g-4 mb-4">
        <div class="col-md-3 col-sm-6">
            <div class="stat-card primary">
                <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
                <div class="stat-value"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
                <div class="stat-label">Total Users</div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card success">
                <div class="stat-icon"><i class="bi bi-camera-reels-fill"></i></div>
                <div class="stat-value"><asp:Label ID="lblTotalMovies" runat="server" Text="0" /></div>
                <div class="stat-label">Movies</div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card warning">
                <div class="stat-icon"><i class="bi bi-ticket-perforated-fill"></i></div>
                <div class="stat-value"><asp:Label ID="lblTotalTickets" runat="server" Text="0" /></div>
                <div class="stat-label">Tickets Sold</div>
            </div>
        </div>
        <div class="col-md-3 col-sm-6">
            <div class="stat-card info">
                <div class="stat-icon"><i class="bi bi-building"></i></div>
                <div class="stat-value"><asp:Label ID="lblTotalHalls" runat="server" Text="0" /></div>
                <div class="stat-label">Theater Halls</div>
            </div>
        </div>
    </div>

    <!-- Second Stats Row -->
    <div class="row g-4 mb-4">
        <div class="col-md-4 col-sm-6">
            <div class="stat-card danger">
                <div class="stat-icon"><i class="bi bi-cash-stack"></i></div>
                <div class="stat-value">Rs. <asp:Label ID="lblTotalRevenue" runat="server" Text="0" /></div>
                <div class="stat-label">Total Revenue</div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="stat-card success">
                <div class="stat-icon"><i class="bi bi-check-circle-fill"></i></div>
                <div class="stat-value"><asp:Label ID="lblBoughtTickets" runat="server" Text="0" /></div>
                <div class="stat-label">Confirmed Tickets</div>
            </div>
        </div>
        <div class="col-md-4 col-sm-6">
            <div class="stat-card warning">
                <div class="stat-icon"><i class="bi bi-clock-history"></i></div>
                <div class="stat-value"><asp:Label ID="lblBookedTickets" runat="server" Text="0" /></div>
                <div class="stat-label">Pending Bookings</div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <h5 class="section-title" style="margin-top:12px;"><i class="bi bi-lightning-fill" style="color:var(--accent);"></i> Quick Actions</h5>
    <div class="row g-4 mb-4">
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="UserDetails">
                <div class="action-icon" style="background:rgba(99,102,241,0.1);color:var(--primary);"><i class="bi bi-person-plus"></i></div>
                <div class="action-title">Users</div>
                <div class="action-desc">Manage users</div>
            </a>
        </div>
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="MovieDetails">
                <div class="action-icon" style="background:rgba(16,185,129,0.1);color:var(--success);"><i class="bi bi-film"></i></div>
                <div class="action-title">Movies</div>
                <div class="action-desc">Manage movies</div>
            </a>
        </div>
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="TheaterCityHallDetails">
                <div class="action-icon" style="background:rgba(245,158,11,0.1);color:var(--warning);"><i class="bi bi-building"></i></div>
                <div class="action-title">Halls</div>
                <div class="action-desc">Manage halls</div>
            </a>
        </div>
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="ShowtimeDetails">
                <div class="action-icon" style="background:rgba(59,130,246,0.1);color:var(--info);"><i class="bi bi-clock"></i></div>
                <div class="action-title">Showtimes</div>
                <div class="action-desc">Manage times</div>
            </a>
        </div>
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="TicketDetails">
                <div class="action-icon" style="background:rgba(239,68,68,0.1);color:var(--danger);"><i class="bi bi-ticket-perforated"></i></div>
                <div class="action-title">Tickets</div>
                <div class="action-desc">Manage tickets</div>
            </a>
        </div>
        <div class="col-md-2 col-sm-4 col-6">
            <a class="quick-action-card" href="OccupancyPerformer">
                <div class="action-icon" style="background:rgba(139,92,246,0.1);color:#8b5cf6;"><i class="bi bi-graph-up-arrow"></i></div>
                <div class="action-title">Reports</div>
                <div class="action-desc">View analytics</div>
            </a>
        </div>
    </div>

    <!-- Recent Tickets -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-clock-history"></i> Recent Tickets</div>
        <div class="grid-container">
            <asp:GridView ID="gvRecentTickets" runat="server" AutoGenerateColumns="false"
                CssClass="table" GridLines="None" EmptyDataText="No recent tickets found.">
                <Columns>
                    <asp:BoundField DataField="TICKETID" HeaderText="ID" />
                    <asp:BoundField DataField="USERNAME" HeaderText="User" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Movie" />
                    <asp:BoundField DataField="HALLNAME" HeaderText="Hall" />
                    <asp:BoundField DataField="SEATNUMBER" HeaderText="Seat" />
                    <asp:BoundField DataField="BOOKINGSTATUS" HeaderText="Status" />
                    <asp:BoundField DataField="BOOKINGDATE" HeaderText="Booked On" DataFormatString="{0:dd-MMM-yyyy}" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>

<%@ Page Title="Theater Hall Movies" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="KumariCinema.TheaterCityHallMovie" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-collection-play" style="color:var(--success);"></i> Theater Hall Movie Schedule</h2>
            <span class="breadcrumb-text">Home / Complex Reports / Hall Movies &amp; Showtimes</span>
        </div>
    </div>

    <!-- Filter Panel -->
    <div class="filter-panel">
        <div class="filter-title"><i class="bi bi-funnel"></i> Filter by Theater Hall</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-5">
                <label class="form-label">Select Theater City Hall</label>
                <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select">
                </asp:DropDownList>
            </div>
            <div class="col-md-3">
                <asp:Button ID="btnFilter" runat="server" Text="Show Movies" CssClass="btn btn-primary" OnClick="btnFilter_Click" />
            </div>
        </div>
    </div>

    <!-- Hall Info -->
    <asp:Panel ID="pnlHallInfo" runat="server" Visible="false">
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="bi bi-building"></i></div>
                    <div class="stat-value" style="font-size:16px;"><asp:Label ID="lblHallName" runat="server" /></div>
                    <div class="stat-label">Hall Name</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="bi bi-bank"></i></div>
                    <div class="stat-value" style="font-size:16px;"><asp:Label ID="lblTheaterName" runat="server" /></div>
                    <div class="stat-label">Theater</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card info">
                    <div class="stat-icon"><i class="bi bi-geo-alt-fill"></i></div>
                    <div class="stat-value" style="font-size:18px;"><asp:Label ID="lblCity" runat="server" /></div>
                    <div class="stat-label">City</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card warning">
                    <div class="stat-icon"><i class="bi bi-people-fill"></i></div>
                    <div class="stat-value"><asp:Label ID="lblCapacity" runat="server" /></div>
                    <div class="stat-label">Seat Capacity</div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Results Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> Movies &amp; Showtimes at this Hall</div>
        <div class="grid-container">
            <asp:GridView ID="gvHallMovies" runat="server" AutoGenerateColumns="false" 
                GridLines="None" EmptyDataText="No movies/shows found for the selected hall."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvHallMovies_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="SHOWID" HeaderText="Show ID" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Movie Title" />
                    <asp:BoundField DataField="DURATION" HeaderText="Duration" />
                    <asp:BoundField DataField="LANGUAGE" HeaderText="Language" />
                    <asp:BoundField DataField="GENRE" HeaderText="Genre" />
                    <asp:BoundField DataField="SHOWTIMENAME" HeaderText="Showtime" />
                    <asp:BoundField DataField="SHOWDATE" HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="TICKETPRICE" HeaderText="Price (Rs.)" DataFormatString="{0:N2}" />
                    <asp:TemplateField HeaderText="Holiday Pricing">
                        <ItemTemplate>
                            <span class='<%# Eval("ISHOLIDAYPRICING").ToString() == "Y" ? "badge-status badge-cancelled" : "badge-status badge-bought" %>'>
                                <%# Eval("ISHOLIDAYPRICING").ToString() == "Y" ? "Yes" : "No" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <PagerStyle CssClass="d-flex justify-content-center p-2" />
            </asp:GridView>
        </div>
    </div>

</asp:Content>

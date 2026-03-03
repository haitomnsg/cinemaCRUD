<%@ Page Title="User Tickets" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="KumariCinema.UserTicket" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-person-badge" style="color:var(--primary);"></i> User Ticket Report</h2>
            <span class="breadcrumb-text">Home / Complex Reports / User Tickets (Last 6 Months)</span>
        </div>
    </div>

    <!-- Filter Panel -->
    <div class="filter-panel">
        <div class="filter-title"><i class="bi bi-funnel"></i> Filter by User</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-4">
                <label class="form-label">Select User</label>
                <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-select">
                </asp:DropDownList>
            </div>
            <div class="col-md-3">
                <asp:Button ID="btnFilter" runat="server" Text="Show Tickets" CssClass="btn btn-primary" OnClick="btnFilter_Click" />
            </div>
        </div>
    </div>

    <!-- User Info -->
    <asp:Panel ID="pnlUserInfo" runat="server" Visible="false">
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="bi bi-person-fill"></i></div>
                    <div class="stat-value" style="font-size:18px;"><asp:Label ID="lblUserName" runat="server" /></div>
                    <div class="stat-label">User</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card info">
                    <div class="stat-icon"><i class="bi bi-envelope-fill"></i></div>
                    <div class="stat-value" style="font-size:14px;"><asp:Label ID="lblUserEmail" runat="server" /></div>
                    <div class="stat-label">Email</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="bi bi-geo-alt-fill"></i></div>
                    <div class="stat-value" style="font-size:18px;"><asp:Label ID="lblUserAddress" runat="server" /></div>
                    <div class="stat-label">Address</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card warning">
                    <div class="stat-icon"><i class="bi bi-ticket-perforated-fill"></i></div>
                    <div class="stat-value"><asp:Label ID="lblTicketCount" runat="server" /></div>
                    <div class="stat-label">Tickets (6 months)</div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Results Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> Tickets in Last 6 Months</div>
        <div class="grid-container">
            <asp:GridView ID="gvUserTickets" runat="server" AutoGenerateColumns="false" 
                GridLines="None" EmptyDataText="No tickets found for the selected user in the last 6 months."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvUserTickets_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="TICKETID" HeaderText="Ticket ID" />
                    <asp:BoundField DataField="MOVIETITLE" HeaderText="Movie" />
                    <asp:BoundField DataField="HALLNAME" HeaderText="Hall" />
                    <asp:BoundField DataField="SHOWTIMENAME" HeaderText="Showtime" />
                    <asp:BoundField DataField="SHOWDATE" HeaderText="Show Date" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="SEATNUMBER" HeaderText="Seat" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge-status badge-" + Eval("BOOKINGSTATUS").ToString().ToLower() %>'>
                                <%# Eval("BOOKINGSTATUS") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TICKETPRICE" HeaderText="Price (Rs.)" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="BOOKINGDATE" HeaderText="Booked On" DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="PAYMENTDATE" HeaderText="Paid On" DataFormatString="{0:dd-MMM-yyyy}" />
                </Columns>
                <PagerStyle CssClass="d-flex justify-content-center p-2" />
            </asp:GridView>
        </div>
    </div>

</asp:Content>

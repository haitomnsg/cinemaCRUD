<%@ Page Title="Occupancy Performer" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OccupancyPerformer.aspx.cs" Inherits="KumariCinema.OccupancyPerformer" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-graph-up" style="color:#8b5cf6;"></i> Movie Occupancy Performer</h2>
            <span class="breadcrumb-text">Home / Complex Reports / Top 3 Halls by Seat Occupancy</span>
        </div>
    </div>

    <!-- Filter Panel -->
    <div class="filter-panel">
        <div class="filter-title"><i class="bi bi-funnel"></i> Select Movie</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-5">
                <label class="form-label">Movie</label>
                <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select">
                </asp:DropDownList>
            </div>
            <div class="col-md-3">
                <asp:Button ID="btnFilter" runat="server" Text="Show Top 3 Halls" CssClass="btn btn-primary" OnClick="btnFilter_Click" />
            </div>
        </div>
    </div>

    <!-- Movie Info -->
    <asp:Panel ID="pnlMovieInfo" runat="server" Visible="false">
        <div class="row g-4 mb-4">
            <div class="col-md-4">
                <div class="stat-card primary">
                    <div class="stat-icon"><i class="bi bi-film"></i></div>
                    <div class="stat-value" style="font-size:16px;"><asp:Label ID="lblMovieTitle" runat="server" /></div>
                    <div class="stat-label">Movie Title</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card success">
                    <div class="stat-icon"><i class="bi bi-translate"></i></div>
                    <div class="stat-value" style="font-size:18px;"><asp:Label ID="lblLanguage" runat="server" /></div>
                    <div class="stat-label">Language</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stat-card warning">
                    <div class="stat-icon"><i class="bi bi-tags-fill"></i></div>
                    <div class="stat-value" style="font-size:18px;"><asp:Label ID="lblGenre" runat="server" /></div>
                    <div class="stat-label">Genre</div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- SQL Query Used -->
    <asp:Panel ID="pnlQuery" runat="server" Visible="false">
        <div class="form-card" style="margin-bottom:24px;">
            <div class="form-title"><i class="bi bi-code-slash"></i> SQL Query Used</div>
            <pre style="background:var(--bg);padding:16px;border-radius:var(--radius-sm);font-size:12px;overflow-x:auto;color:var(--text);"><asp:Label ID="lblQuery" runat="server" /></pre>
        </div>
    </asp:Panel>

    <!-- Results Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-trophy"></i> Top 3 Theater Halls by Occupancy Percentage</div>
        <p style="font-size:12px;color:var(--text-muted);margin:-8px 0 16px 0;">
            <i class="bi bi-info-circle"></i> Only paid (Bought) tickets are counted as seat occupancy.
        </p>
        <div class="grid-container">
            <asp:GridView ID="gvOccupancy" runat="server" AutoGenerateColumns="false" 
                GridLines="None" EmptyDataText="No occupancy data found for the selected movie.">
                <Columns>
                    <asp:TemplateField HeaderText="Rank">
                        <ItemTemplate>
                            <span style="font-weight:700;font-size:16px;color:var(--primary);">
                                #<%# Container.DataItemIndex + 1 %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="HALLNAME" HeaderText="Hall Name" />
                    <asp:BoundField DataField="THEATERNAME" HeaderText="Theater" />
                    <asp:BoundField DataField="CITYNAME" HeaderText="City" />
                    <asp:BoundField DataField="HALLCAPACITY" HeaderText="Hall Capacity" />
                    <asp:BoundField DataField="TOTALSHOWS" HeaderText="Total Shows" />
                    <asp:BoundField DataField="TOTALSEATCAPACITY" HeaderText="Total Seat Capacity" />
                    <asp:BoundField DataField="PAIDTICKETS" HeaderText="Paid Tickets" />
                    <asp:TemplateField HeaderText="Occupancy %">
                        <ItemTemplate>
                            <div style="display:flex;align-items:center;gap:8px;">
                                <div style="flex:1;background:var(--border);border-radius:10px;height:8px;overflow:hidden;min-width:80px;">
                                    <div style='background:var(--primary);height:100%;border-radius:10px;width:<%# Eval("OCCUPANCYPCT") %>%;'></div>
                                </div>
                                <span style="font-weight:600;font-size:13px;"><%# Eval("OCCUPANCYPCT", "{0:N2}") %>%</span>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>

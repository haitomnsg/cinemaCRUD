<%@ Page Title="Show Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowDetails.aspx.cs" Inherits="KumariCinema.ShowDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-calendar-event" style="color:var(--primary);"></i> Show Scheduling</h2>
            <span class="breadcrumb-text">Home / Basic Forms / Shows</span>
        </div>
        <asp:Button ID="btnShowAdd" runat="server" Text="+ Schedule Show" CssClass="btn btn-primary" OnClick="btnShowAdd_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

    <!-- Add Form -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false">
        <div class="form-card">
            <div class="form-title">
                <i class="bi bi-calendar-event"></i>
                <asp:Label ID="lblFormTitle" runat="server" Text="Schedule New Show" />
            </div>
            <asp:HiddenField ID="hfId" runat="server" />
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">Movie <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlMovie" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Theater Hall <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlHall" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Showtime <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlShowtime" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Show Date <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtShowDate" runat="server" CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="rfvShowDate" runat="server" ControlToValidate="txtShowDate"
                        ErrorMessage="Show date is required" ForeColor="Red" Display="Dynamic" ValidationGroup="ShowForm"
                        style="font-size:12px;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Ticket Price <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtTicketPrice" runat="server" CssClass="form-control" placeholder="e.g. 350.00" />
                    <asp:RequiredFieldValidator ID="rfvTicketPrice" runat="server" ControlToValidate="txtTicketPrice"
                        ErrorMessage="Ticket price is required" ForeColor="Red" Display="Dynamic" ValidationGroup="ShowForm"
                        style="font-size:12px;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Holiday Pricing</label>
                    <asp:DropDownList ID="ddlHolidayPricing" runat="server" CssClass="form-select">
                        <asp:ListItem Text="No" Value="N" />
                        <asp:ListItem Text="Yes" Value="Y" />
                    </asp:DropDownList>
                </div>
                <div class="col-12" style="margin-top:12px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save Show" CssClass="btn btn-primary" OnClick="btnSave_Click" ValidationGroup="ShowForm" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> All Scheduled Shows</div>
        <div class="grid-container">
            <asp:GridView ID="gvShows" runat="server" AutoGenerateColumns="false"
                DataKeyNames="SHOWID" GridLines="None"
                OnRowEditing="gvShows_RowEditing" OnRowCancelingEdit="gvShows_RowCancelingEdit"
                OnRowUpdating="gvShows_RowUpdating" OnRowDeleting="gvShows_RowDeleting"
                EmptyDataText="No shows scheduled."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvShows_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="SHOWID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Movie">
                        <ItemTemplate>
                            <asp:Label ID="lblMovie" runat="server" Text='<%# Eval("TITLE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditMovie" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Theater Hall">
                        <ItemTemplate>
                            <asp:Label ID="lblHall" runat="server" Text='<%# Eval("HALLNAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditHall" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Showtime">
                        <ItemTemplate>
                            <asp:Label ID="lblShowtime" runat="server" Text='<%# Eval("SHOWTIMENAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditShowtime" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Show Date">
                        <ItemTemplate>
                            <asp:Label ID="lblShowDate" runat="server" Text='<%# Convert.ToDateTime(Eval("SHOWDATE")).ToString("yyyy-MM-dd") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditShowDate" runat="server" Text='<%# Convert.ToDateTime(Eval("SHOWDATE")).ToString("yyyy-MM-dd") %>' CssClass="form-control" TextMode="Date" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Price">
                        <ItemTemplate>
                            <asp:Label ID="lblPrice" runat="server" Text='<%# Eval("TICKETPRICE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Eval("TICKETPRICE") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Holiday">
                        <ItemTemplate>
                            <asp:Label ID="lblHoliday" runat="server" Text='<%# Eval("ISHOLIDAYPRICING").ToString() == "Y" ? "Yes" : "No" %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditHoliday" runat="server" CssClass="form-select">
                                <asp:ListItem Text="No" Value="N" />
                                <asp:ListItem Text="Yes" Value="Y" />
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true"
                        EditText="<i class='bi bi-pencil'></i>" UpdateText="<i class='bi bi-check-lg'></i>"
                        CancelText="<i class='bi bi-x-lg'></i>" DeleteText="<i class='bi bi-trash'></i>"
                        ControlStyle-CssClass="btn btn-sm btn-outline-secondary" />
                </Columns>
                <PagerStyle CssClass="d-flex justify-content-center p-2" />
            </asp:GridView>
        </div>
    </div>

</asp:Content>

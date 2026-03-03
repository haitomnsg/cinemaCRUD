<%@ Page Title="Ticket Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TicketDetails.aspx.cs" Inherits="KumariCinema.TicketDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-ticket-perforated" style="color:var(--danger);"></i> Ticket Management</h2>
            <span class="breadcrumb-text">Home / Basic Forms / Tickets</span>
        </div>
        <asp:Button ID="btnShowAdd" runat="server" Text="+ Add Ticket" CssClass="btn btn-primary" OnClick="btnShowAdd_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

    <!-- Add Form -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false">
        <div class="form-card">
            <div class="form-title">
                <i class="bi bi-ticket-perforated"></i>
                <asp:Label ID="lblFormTitle" runat="server" Text="Add New Ticket" />
            </div>
            <asp:HiddenField ID="hfId" runat="server" />
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">User <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlUser" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Show <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlShow" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Seat Number</label>
                    <asp:TextBox ID="txtSeatNumber" runat="server" CssClass="form-control" placeholder="e.g. A1" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Booking Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Booked" Value="Booked" />
                        <asp:ListItem Text="Bought" Value="Bought" />
                        <asp:ListItem Text="Cancelled" Value="Cancelled" />
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Booking Date</label>
                    <asp:TextBox ID="txtBookingDate" runat="server" CssClass="form-control" TextMode="Date" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Payment Date</label>
                    <asp:TextBox ID="txtPaymentDate" runat="server" CssClass="form-control" TextMode="Date" />
                </div>
                <div class="col-12" style="margin-top:12px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save Ticket" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> All Tickets</div>
        <div class="grid-container">
            <asp:GridView ID="gvTickets" runat="server" AutoGenerateColumns="false" 
                DataKeyNames="TICKETID" GridLines="None"
                OnRowEditing="gvTickets_RowEditing" OnRowCancelingEdit="gvTickets_RowCancelingEdit"
                OnRowUpdating="gvTickets_RowUpdating" OnRowDeleting="gvTickets_RowDeleting"
                EmptyDataText="No tickets found."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvTickets_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="TICKETID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="User">
                        <ItemTemplate>
                            <asp:Label ID="lblUser" runat="server" Text='<%# Eval("USERNAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditUser" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Show (Movie - Hall - Time)">
                        <ItemTemplate>
                            <asp:Label ID="lblShow" runat="server" Text='<%# Eval("SHOWINFO") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditShow" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Seat">
                        <ItemTemplate>
                            <asp:Label ID="lblSeat" runat="server" Text='<%# Eval("SEATNUMBER") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditSeat" runat="server" Text='<%# Eval("SEATNUMBER") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "badge-status badge-" + Eval("BOOKINGSTATUS").ToString().ToLower() %>'>
                                <%# Eval("BOOKINGSTATUS") %>
                            </span>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditStatus" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Booked" Value="Booked" />
                                <asp:ListItem Text="Bought" Value="Bought" />
                                <asp:ListItem Text="Cancelled" Value="Cancelled" />
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="BOOKINGDATE" HeaderText="Booked On" DataFormatString="{0:dd-MMM-yyyy}" ReadOnly="true" />
                    <asp:BoundField DataField="PAYMENTDATE" HeaderText="Paid On" DataFormatString="{0:dd-MMM-yyyy}" ReadOnly="true" />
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

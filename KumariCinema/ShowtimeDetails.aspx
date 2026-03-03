<%@ Page Title="Showtime Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ShowtimeDetails.aspx.cs" Inherits="KumariCinema.ShowtimeDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-clock" style="color:var(--info);"></i> Showtime Management</h2>
            <span class="breadcrumb-text">Home / Basic Forms / Showtimes</span>
        </div>
        <asp:Button ID="btnShowAdd" runat="server" Text="+ Add Showtime" CssClass="btn btn-primary" OnClick="btnShowAdd_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

    <!-- Add Form -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false">
        <div class="form-card">
            <div class="form-title">
                <i class="bi bi-clock"></i>
                <asp:Label ID="lblFormTitle" runat="server" Text="Add New Showtime" />
            </div>
            <asp:HiddenField ID="hfId" runat="server" />
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Showtime Name <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtShowtimeName" runat="server" CssClass="form-control" placeholder="e.g. Morning" />
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtShowtimeName" 
                        ErrorMessage="Showtime name is required" ForeColor="Red" Display="Dynamic" ValidationGroup="ShowtimeForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-12" style="margin-top:12px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save Showtime" CssClass="btn btn-primary" OnClick="btnSave_Click" ValidationGroup="ShowtimeForm" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> All Showtimes</div>
        <div class="grid-container">
            <asp:GridView ID="gvShowtimes" runat="server" AutoGenerateColumns="false" 
                DataKeyNames="SHOWTIMEID" GridLines="None"
                OnRowEditing="gvShowtimes_RowEditing" OnRowCancelingEdit="gvShowtimes_RowCancelingEdit"
                OnRowUpdating="gvShowtimes_RowUpdating" OnRowDeleting="gvShowtimes_RowDeleting"
                EmptyDataText="No showtimes found.">
                <Columns>
                    <asp:BoundField DataField="SHOWTIMEID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Showtime Name">
                        <ItemTemplate>
                            <asp:Label ID="lblName" runat="server" Text='<%# Eval("SHOWTIMENAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditName" runat="server" Text='<%# Eval("SHOWTIMENAME") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:CommandField ShowEditButton="true" ShowDeleteButton="true" 
                        EditText="<i class='bi bi-pencil'></i>" UpdateText="<i class='bi bi-check-lg'></i>" 
                        CancelText="<i class='bi bi-x-lg'></i>" DeleteText="<i class='bi bi-trash'></i>"
                        ControlStyle-CssClass="btn btn-sm btn-outline-secondary" />
                </Columns>
            </asp:GridView>
        </div>
    </div>

</asp:Content>

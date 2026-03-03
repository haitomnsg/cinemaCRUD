<%@ Page Title="Theater City Hall Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="TheaterCityHallDetails.aspx.cs" Inherits="KumariCinema.TheaterCityHallDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-building" style="color:var(--warning);"></i> Theater City Hall Management</h2>
            <span class="breadcrumb-text">Home / Basic Forms / Theater Halls</span>
        </div>
        <asp:Button ID="btnShowAdd" runat="server" Text="+ Add Hall" CssClass="btn btn-primary" OnClick="btnShowAdd_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

    <!-- Add Form -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false">
        <div class="form-card">
            <div class="form-title">
                <i class="bi bi-building"></i>
                <asp:Label ID="lblFormTitle" runat="server" Text="Add New Hall" />
            </div>
            <asp:HiddenField ID="hfId" runat="server" />
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">Theater <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlTheater" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">City <span style="color:var(--danger);">*</span></label>
                    <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select">
                    </asp:DropDownList>
                </div>
                <div class="col-md-4">
                    <label class="form-label">Hall Name <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtHallName" runat="server" CssClass="form-control" placeholder="e.g. Hall 1" />
                    <asp:RequiredFieldValidator ID="rfvHallName" runat="server" ControlToValidate="txtHallName" 
                        ErrorMessage="Hall name is required" ForeColor="Red" Display="Dynamic" ValidationGroup="HallForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Hall Capacity <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtHallCapacity" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 200" />
                    <asp:RequiredFieldValidator ID="rfvCapacity" runat="server" ControlToValidate="txtHallCapacity" 
                        ErrorMessage="Capacity is required" ForeColor="Red" Display="Dynamic" ValidationGroup="HallForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-12" style="margin-top:12px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save Hall" CssClass="btn btn-primary" OnClick="btnSave_Click" ValidationGroup="HallForm" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> All Theater City Halls</div>
        <div class="grid-container">
            <asp:GridView ID="gvHalls" runat="server" AutoGenerateColumns="false" 
                DataKeyNames="THEATERCITYHALLID" GridLines="None"
                OnRowEditing="gvHalls_RowEditing" OnRowCancelingEdit="gvHalls_RowCancelingEdit"
                OnRowUpdating="gvHalls_RowUpdating" OnRowDeleting="gvHalls_RowDeleting"
                EmptyDataText="No halls found."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvHalls_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="THEATERCITYHALLID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Theater">
                        <ItemTemplate>
                            <asp:Label ID="lblTheater" runat="server" Text='<%# Eval("THEATERNAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditTheater" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="City">
                        <ItemTemplate>
                            <asp:Label ID="lblCity" runat="server" Text='<%# Eval("CITYNAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlEditCity" runat="server" CssClass="form-select" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Hall Name">
                        <ItemTemplate>
                            <asp:Label ID="lblHallName" runat="server" Text='<%# Eval("HALLNAME") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditHallName" runat="server" Text='<%# Eval("HALLNAME") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Capacity">
                        <ItemTemplate>
                            <asp:Label ID="lblCapacity" runat="server" Text='<%# Eval("HALLCAPACITY") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditCapacity" runat="server" Text='<%# Eval("HALLCAPACITY") %>' CssClass="form-control" TextMode="Number" />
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

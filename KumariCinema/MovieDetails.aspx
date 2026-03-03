<%@ Page Title="Movie Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MovieDetails.aspx.cs" Inherits="KumariCinema.MovieDetails" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="page-title-bar">
        <div>
            <h2><i class="bi bi-camera-reels" style="color:var(--success);"></i> Movie Management</h2>
            <span class="breadcrumb-text">Home / Basic Forms / Movies</span>
        </div>
        <asp:Button ID="btnShowAdd" runat="server" Text="+ Add Movie" CssClass="btn btn-primary" OnClick="btnShowAdd_Click" />
    </div>

    <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert d-block"></asp:Label>

    <!-- Add/Edit Form -->
    <asp:Panel ID="pnlForm" runat="server" Visible="false">
        <div class="form-card">
            <div class="form-title">
                <i class="bi bi-film"></i>
                <asp:Label ID="lblFormTitle" runat="server" Text="Add New Movie" />
            </div>
            <asp:HiddenField ID="hfMovieId" runat="server" />
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label">Title <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Movie title" />
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                        ErrorMessage="Title is required" ForeColor="Red" Display="Dynamic" ValidationGroup="MovieForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-md-3">
                    <label class="form-label">Duration (min)</label>
                    <asp:TextBox ID="txtDuration" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 120" />
                </div>
                <div class="col-md-3">
                    <label class="form-label">Language <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtLanguage" runat="server" CssClass="form-control" placeholder="e.g. English" />
                    <asp:RequiredFieldValidator ID="rfvLanguage" runat="server" ControlToValidate="txtLanguage" 
                        ErrorMessage="Language is required" ForeColor="Red" Display="Dynamic" ValidationGroup="MovieForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Genre <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtGenre" runat="server" CssClass="form-control" placeholder="e.g. Action" />
                    <asp:RequiredFieldValidator ID="rfvGenre" runat="server" ControlToValidate="txtGenre" 
                        ErrorMessage="Genre is required" ForeColor="Red" Display="Dynamic" ValidationGroup="MovieForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-md-4">
                    <label class="form-label">Release Date <span style="color:var(--danger);">*</span></label>
                    <asp:TextBox ID="txtReleaseDate" runat="server" CssClass="form-control" TextMode="Date" />
                    <asp:RequiredFieldValidator ID="rfvReleaseDate" runat="server" ControlToValidate="txtReleaseDate" 
                        ErrorMessage="Release date is required" ForeColor="Red" Display="Dynamic" ValidationGroup="MovieForm" 
                        style="font-size:12px;" />
                </div>
                <div class="col-12" style="margin-top:12px;">
                    <asp:Button ID="btnSave" runat="server" Text="Save Movie" CssClass="btn btn-primary" OnClick="btnSave_Click" ValidationGroup="MovieForm" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-outline-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- Movies Grid -->
    <div class="form-card">
        <div class="form-title"><i class="bi bi-table"></i> All Movies</div>
        <div class="grid-container">
            <asp:GridView ID="gvMovies" runat="server" AutoGenerateColumns="false" 
                DataKeyNames="MOVIEID" GridLines="None"
                OnRowEditing="gvMovies_RowEditing" OnRowCancelingEdit="gvMovies_RowCancelingEdit"
                OnRowUpdating="gvMovies_RowUpdating" OnRowDeleting="gvMovies_RowDeleting"
                EmptyDataText="No movies found. Click 'Add Movie' to create one."
                AllowPaging="true" PageSize="10" OnPageIndexChanging="gvMovies_PageIndexChanging">
                <Columns>
                    <asp:BoundField DataField="MOVIEID" HeaderText="ID" ReadOnly="true" />
                    <asp:TemplateField HeaderText="Title">
                        <ItemTemplate>
                            <asp:Label ID="lblTitle" runat="server" Text='<%# Eval("TITLE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditTitle" runat="server" Text='<%# Eval("TITLE") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Duration">
                        <ItemTemplate>
                            <asp:Label ID="lblDuration" runat="server" Text='<%# Eval("DURATION") != DBNull.Value ? Eval("DURATION") + " min" : "N/A" %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditDuration" runat="server" Text='<%# Eval("DURATION") %>' CssClass="form-control" TextMode="Number" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Language">
                        <ItemTemplate>
                            <asp:Label ID="lblLanguage" runat="server" Text='<%# Eval("LANGUAGE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditLanguage" runat="server" Text='<%# Eval("LANGUAGE") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Genre">
                        <ItemTemplate>
                            <asp:Label ID="lblGenre" runat="server" Text='<%# Eval("GENRE") %>' />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEditGenre" runat="server" Text='<%# Eval("GENRE") %>' CssClass="form-control" />
                        </EditItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="RELEASEDATE" HeaderText="Release Date" DataFormatString="{0:dd-MMM-yyyy}" ReadOnly="true" />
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

using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class UserDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void BindGrid()
        {
            DataTable dt = OracleHelper.ExecuteQuery("SELECT UserId, Username, Email, Phone, Address, CreatedAt FROM Users ORDER BY UserId");
            gvUsers.DataSource = dt;
            gvUsers.DataBind();
        }

        private void ShowMessage(string message, bool isError)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = isError ? "alert alert-danger d-block" : "alert alert-success d-block";
            lblMessage.Visible = true;
        }

        protected void btnShowAdd_Click(object sender, EventArgs e)
        {
            pnlForm.Visible = true;
            lblFormTitle.Text = "Add New User";
            hfUserId.Value = "";
            txtUsername.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            txtPassword.Text = "";
            txtAddress.Text = "";
            rfvPassword.Enabled = true;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            pnlForm.Visible = false;
            lblMessage.Visible = false;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(hfUserId.Value))
                {
                    // INSERT
                    string sql = @"INSERT INTO Users (UserId, Username, Email, Phone, Password, Address, CreatedAt) 
                                   VALUES (seq_user_id.NEXTVAL, :Username, :Email, :Phone, :Password, :Address, SYSDATE)";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":Username", txtUsername.Text.Trim()),
                        new OracleParameter(":Email", txtEmail.Text.Trim()),
                        new OracleParameter(":Phone", txtPhone.Text.Trim()),
                        new OracleParameter(":Password", txtPassword.Text.Trim()),
                        new OracleParameter(":Address", txtAddress.Text.Trim()));
                    ShowMessage("User added successfully!", false);
                }
                else
                {
                    // UPDATE
                    string sql = @"UPDATE Users SET Username = :Username, Email = :Email, Phone = :Phone, 
                                   Address = :Address WHERE UserId = :UserId";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":Username", txtUsername.Text.Trim()),
                        new OracleParameter(":Email", txtEmail.Text.Trim()),
                        new OracleParameter(":Phone", txtPhone.Text.Trim()),
                        new OracleParameter(":Address", txtAddress.Text.Trim()),
                        new OracleParameter(":UserId", Convert.ToInt32(hfUserId.Value)));
                    ShowMessage("User updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1;
            BindGrid();
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
                string username = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditUsername")).Text.Trim();
                string email = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditEmail")).Text.Trim();
                string phone = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditPhone")).Text.Trim();
                string address = ((TextBox)gvUsers.Rows[e.RowIndex].FindControl("txtEditAddress")).Text.Trim();

                string sql = @"UPDATE Users SET Username = :Username, Email = :Email, Phone = :Phone, 
                               Address = :Address WHERE UserId = :UserId";
                OracleHelper.ExecuteNonQuery(sql,
                    new OracleParameter(":Username", username),
                    new OracleParameter(":Email", email),
                    new OracleParameter(":Phone", phone),
                    new OracleParameter(":Address", address),
                    new OracleParameter(":UserId", userId));

                gvUsers.EditIndex = -1;
                BindGrid();
                ShowMessage("User updated successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvUsers_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM Users WHERE UserId = :UserId",
                    new OracleParameter(":UserId", userId));
                BindGrid();
                ShowMessage("User deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvUsers_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUsers.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}

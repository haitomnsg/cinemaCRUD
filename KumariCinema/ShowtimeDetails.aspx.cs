using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class ShowtimeDetails : Page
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
            DataTable dt = OracleHelper.ExecuteQuery("SELECT ShowtimeId, ShowtimeName FROM Showtimes ORDER BY ShowtimeId");
            gvShowtimes.DataSource = dt;
            gvShowtimes.DataBind();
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
            lblFormTitle.Text = "Add New Showtime";
            hfId.Value = "";
            txtShowtimeName.Text = "";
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
                if (string.IsNullOrEmpty(hfId.Value))
                {
                    string sql = "INSERT INTO Showtimes (ShowtimeId, ShowtimeName) VALUES (seq_showtime_id.NEXTVAL, :ShowtimeName)";
                    OracleHelper.ExecuteNonQuery(sql, new OracleParameter(":ShowtimeName", txtShowtimeName.Text.Trim()));
                    ShowMessage("Showtime added successfully!", false);
                }
                else
                {
                    string sql = "UPDATE Showtimes SET ShowtimeName = :ShowtimeName WHERE ShowtimeId = :Id";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":ShowtimeName", txtShowtimeName.Text.Trim()),
                        new OracleParameter(":Id", Convert.ToInt32(hfId.Value)));
                    ShowMessage("Showtime updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvShowtimes_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvShowtimes.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvShowtimes_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvShowtimes.EditIndex = -1;
            BindGrid();
        }

        protected void gvShowtimes_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvShowtimes.DataKeys[e.RowIndex].Value);
                string name = ((TextBox)gvShowtimes.Rows[e.RowIndex].FindControl("txtEditName")).Text.Trim();

                OracleHelper.ExecuteNonQuery("UPDATE Showtimes SET ShowtimeName = :ShowtimeName WHERE ShowtimeId = :Id",
                    new OracleParameter(":ShowtimeName", name),
                    new OracleParameter(":Id", id));

                gvShowtimes.EditIndex = -1;
                BindGrid();
                ShowMessage("Showtime updated successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvShowtimes_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvShowtimes.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM Showtimes WHERE ShowtimeId = :Id",
                    new OracleParameter(":Id", id));
                BindGrid();
                ShowMessage("Showtime deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }
    }
}

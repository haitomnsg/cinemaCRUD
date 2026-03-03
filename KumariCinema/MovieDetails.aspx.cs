using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class MovieDetails : Page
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
            DataTable dt = OracleHelper.ExecuteQuery("SELECT MovieId, Title, Duration, Language, Genre, ReleaseDate FROM Movies ORDER BY MovieId");
            gvMovies.DataSource = dt;
            gvMovies.DataBind();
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
            lblFormTitle.Text = "Add New Movie";
            hfMovieId.Value = "";
            txtTitle.Text = "";
            txtDuration.Text = "";
            txtLanguage.Text = "";
            txtGenre.Text = "";
            txtReleaseDate.Text = "";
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
                OracleParameter pDuration;
                if (string.IsNullOrEmpty(txtDuration.Text))
                    pDuration = new OracleParameter(":Duration", OracleDbType.Int32) { Value = DBNull.Value };
                else
                    pDuration = new OracleParameter(":Duration", Convert.ToInt32(txtDuration.Text));

                if (string.IsNullOrEmpty(hfMovieId.Value))
                {
                    string sql = @"INSERT INTO Movies (MovieId, Title, Duration, Language, Genre, ReleaseDate) 
                                   VALUES (seq_movie_id.NEXTVAL, :Title, :Duration, :Language, :Genre, TO_DATE(:ReleaseDate, 'YYYY-MM-DD'))";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":Title", txtTitle.Text.Trim()),
                        pDuration,
                        new OracleParameter(":Language", txtLanguage.Text.Trim()),
                        new OracleParameter(":Genre", txtGenre.Text.Trim()),
                        new OracleParameter(":ReleaseDate", txtReleaseDate.Text));
                    ShowMessage("Movie added successfully!", false);
                }
                else
                {
                    string sql = @"UPDATE Movies SET Title = :Title, Duration = :Duration, Language = :Language, 
                                   Genre = :Genre, ReleaseDate = TO_DATE(:ReleaseDate, 'YYYY-MM-DD') WHERE MovieId = :MovieId";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":Title", txtTitle.Text.Trim()),
                        pDuration,
                        new OracleParameter(":Language", txtLanguage.Text.Trim()),
                        new OracleParameter(":Genre", txtGenre.Text.Trim()),
                        new OracleParameter(":ReleaseDate", txtReleaseDate.Text),
                        new OracleParameter(":MovieId", Convert.ToInt32(hfMovieId.Value)));
                    ShowMessage("Movie updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvMovies_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvMovies.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void gvMovies_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvMovies.EditIndex = -1;
            BindGrid();
        }

        protected void gvMovies_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int movieId = Convert.ToInt32(gvMovies.DataKeys[e.RowIndex].Value);
                string title = ((TextBox)gvMovies.Rows[e.RowIndex].FindControl("txtEditTitle")).Text.Trim();
                string durationText = ((TextBox)gvMovies.Rows[e.RowIndex].FindControl("txtEditDuration")).Text.Trim();
                string language = ((TextBox)gvMovies.Rows[e.RowIndex].FindControl("txtEditLanguage")).Text.Trim();
                string genre = ((TextBox)gvMovies.Rows[e.RowIndex].FindControl("txtEditGenre")).Text.Trim();

                OracleParameter pDuration;
                if (string.IsNullOrEmpty(durationText))
                    pDuration = new OracleParameter(":Duration", OracleDbType.Int32) { Value = DBNull.Value };
                else
                    pDuration = new OracleParameter(":Duration", Convert.ToInt32(durationText));

                string sql = @"UPDATE Movies SET Title = :Title, Duration = :Duration, Language = :Language, 
                               Genre = :Genre WHERE MovieId = :MovieId";
                OracleHelper.ExecuteNonQuery(sql,
                    new OracleParameter(":Title", title),
                    pDuration,
                    new OracleParameter(":Language", language),
                    new OracleParameter(":Genre", genre),
                    new OracleParameter(":MovieId", movieId));

                gvMovies.EditIndex = -1;
                BindGrid();
                ShowMessage("Movie updated successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvMovies_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int movieId = Convert.ToInt32(gvMovies.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM Movies WHERE MovieId = :MovieId",
                    new OracleParameter(":MovieId", movieId));
                BindGrid();
                ShowMessage("Movie deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvMovies_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvMovies.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}

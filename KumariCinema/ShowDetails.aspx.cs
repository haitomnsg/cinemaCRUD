using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class ShowDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
                LoadDropdowns();
            }
        }

        private void LoadDropdowns()
        {
            // Movies
            DataTable dtMovies = OracleHelper.ExecuteQuery("SELECT MovieId, Title FROM Movies ORDER BY Title");
            ddlMovie.DataSource = dtMovies;
            ddlMovie.DataTextField = "TITLE";
            ddlMovie.DataValueField = "MOVIEID";
            ddlMovie.DataBind();
            ddlMovie.Items.Insert(0, new ListItem("-- Select Movie --", ""));

            // Theater Halls
            DataTable dtHalls = OracleHelper.ExecuteQuery(
                @"SELECT tch.TheaterCityHallId, t.TheaterName || ' - ' || c.CityName || ' - ' || tch.HallName AS HallDisplay
                  FROM TheaterCityHalls tch
                  JOIN Theaters t ON tch.TheaterId = t.TheaterId
                  JOIN Cities c ON tch.CityId = c.CityId
                  ORDER BY t.TheaterName, c.CityName, tch.HallName");
            ddlHall.DataSource = dtHalls;
            ddlHall.DataTextField = "HALLDISPLAY";
            ddlHall.DataValueField = "THEATERCITYHALLID";
            ddlHall.DataBind();
            ddlHall.Items.Insert(0, new ListItem("-- Select Hall --", ""));

            // Showtimes
            DataTable dtShowtimes = OracleHelper.ExecuteQuery("SELECT ShowtimeId, ShowtimeName FROM Showtimes ORDER BY ShowtimeId");
            ddlShowtime.DataSource = dtShowtimes;
            ddlShowtime.DataTextField = "SHOWTIMENAME";
            ddlShowtime.DataValueField = "SHOWTIMEID";
            ddlShowtime.DataBind();
            ddlShowtime.Items.Insert(0, new ListItem("-- Select Showtime --", ""));
        }

        private void BindGrid()
        {
            DataTable dt = OracleHelper.ExecuteQuery(
                @"SELECT s.ShowId, m.Title, tch.HallName, st.ShowtimeName, s.ShowDate, 
                         s.TicketPrice, s.IsHolidayPricing, s.MovieId, s.TheaterCityHallId, s.ShowtimeId
                  FROM Shows s
                  JOIN Movies m ON s.MovieId = m.MovieId
                  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                  ORDER BY s.ShowDate DESC, st.ShowtimeId");
            gvShows.DataSource = dt;
            gvShows.DataBind();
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
            lblFormTitle.Text = "Schedule New Show";
            hfId.Value = "";
            txtShowDate.Text = "";
            txtTicketPrice.Text = "";
            ddlHolidayPricing.SelectedValue = "N";
            LoadDropdowns();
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
                    string sql = @"INSERT INTO Shows (ShowId, MovieId, TheaterCityHallId, ShowtimeId, ShowDate, TicketPrice, IsHolidayPricing) 
                                   VALUES (seq_show_id.NEXTVAL, :MovieId, :TheaterCityHallId, :ShowtimeId, :ShowDate, :TicketPrice, :IsHolidayPricing)";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":MovieId", Convert.ToInt32(ddlMovie.SelectedValue)),
                        new OracleParameter(":TheaterCityHallId", Convert.ToInt32(ddlHall.SelectedValue)),
                        new OracleParameter(":ShowtimeId", Convert.ToInt32(ddlShowtime.SelectedValue)),
                        new OracleParameter(":ShowDate", Convert.ToDateTime(txtShowDate.Text)),
                        new OracleParameter(":TicketPrice", Convert.ToDecimal(txtTicketPrice.Text)),
                        new OracleParameter(":IsHolidayPricing", ddlHolidayPricing.SelectedValue));
                    ShowMessage("Show scheduled successfully!", false);
                }
                else
                {
                    string sql = @"UPDATE Shows SET MovieId = :MovieId, TheaterCityHallId = :TheaterCityHallId, 
                                   ShowtimeId = :ShowtimeId, ShowDate = :ShowDate, TicketPrice = :TicketPrice, 
                                   IsHolidayPricing = :IsHolidayPricing WHERE ShowId = :Id";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":MovieId", Convert.ToInt32(ddlMovie.SelectedValue)),
                        new OracleParameter(":TheaterCityHallId", Convert.ToInt32(ddlHall.SelectedValue)),
                        new OracleParameter(":ShowtimeId", Convert.ToInt32(ddlShowtime.SelectedValue)),
                        new OracleParameter(":ShowDate", Convert.ToDateTime(txtShowDate.Text)),
                        new OracleParameter(":TicketPrice", Convert.ToDecimal(txtTicketPrice.Text)),
                        new OracleParameter(":IsHolidayPricing", ddlHolidayPricing.SelectedValue),
                        new OracleParameter(":Id", Convert.ToInt32(hfId.Value)));
                    ShowMessage("Show updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (OracleException ox) when (ox.Number == 1)
            {
                ShowMessage("A show already exists for this movie, hall, time slot, and date.", true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvShows_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvShows.EditIndex = e.NewEditIndex;
            BindGrid();

            GridViewRow row = gvShows.Rows[e.NewEditIndex];
            DropDownList ddlEditMovie = (DropDownList)row.FindControl("ddlEditMovie");
            DropDownList ddlEditHall = (DropDownList)row.FindControl("ddlEditHall");
            DropDownList ddlEditShowtime = (DropDownList)row.FindControl("ddlEditShowtime");
            DropDownList ddlEditHoliday = (DropDownList)row.FindControl("ddlEditHoliday");

            // Populate movie dropdown
            DataTable dtMovies = OracleHelper.ExecuteQuery("SELECT MovieId, Title FROM Movies ORDER BY Title");
            ddlEditMovie.DataSource = dtMovies;
            ddlEditMovie.DataTextField = "TITLE";
            ddlEditMovie.DataValueField = "MOVIEID";
            ddlEditMovie.DataBind();

            // Populate hall dropdown
            DataTable dtHalls = OracleHelper.ExecuteQuery(
                @"SELECT tch.TheaterCityHallId, t.TheaterName || ' - ' || c.CityName || ' - ' || tch.HallName AS HallDisplay
                  FROM TheaterCityHalls tch
                  JOIN Theaters t ON tch.TheaterId = t.TheaterId
                  JOIN Cities c ON tch.CityId = c.CityId
                  ORDER BY t.TheaterName, c.CityName, tch.HallName");
            ddlEditHall.DataSource = dtHalls;
            ddlEditHall.DataTextField = "HALLDISPLAY";
            ddlEditHall.DataValueField = "THEATERCITYHALLID";
            ddlEditHall.DataBind();

            // Populate showtime dropdown
            DataTable dtShowtimes = OracleHelper.ExecuteQuery("SELECT ShowtimeId, ShowtimeName FROM Showtimes ORDER BY ShowtimeId");
            ddlEditShowtime.DataSource = dtShowtimes;
            ddlEditShowtime.DataTextField = "SHOWTIMENAME";
            ddlEditShowtime.DataValueField = "SHOWTIMEID";
            ddlEditShowtime.DataBind();

            // Set selected values from current row
            DataTable dtCurrent = OracleHelper.ExecuteQuery(
                "SELECT MovieId, TheaterCityHallId, ShowtimeId, IsHolidayPricing FROM Shows WHERE ShowId = :Id",
                new OracleParameter(":Id", gvShows.DataKeys[e.NewEditIndex].Value));
            if (dtCurrent.Rows.Count > 0)
            {
                ddlEditMovie.SelectedValue = dtCurrent.Rows[0]["MOVIEID"].ToString();
                ddlEditHall.SelectedValue = dtCurrent.Rows[0]["THEATERCITYHALLID"].ToString();
                ddlEditShowtime.SelectedValue = dtCurrent.Rows[0]["SHOWTIMEID"].ToString();
                ddlEditHoliday.SelectedValue = dtCurrent.Rows[0]["ISHOLIDAYPRICING"].ToString().Trim();
            }
        }

        protected void gvShows_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvShows.EditIndex = -1;
            BindGrid();
        }

        protected void gvShows_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvShows.DataKeys[e.RowIndex].Value);
                GridViewRow row = gvShows.Rows[e.RowIndex];
                int movieId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditMovie")).SelectedValue);
                int hallId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditHall")).SelectedValue);
                int showtimeId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditShowtime")).SelectedValue);
                string showDate = ((TextBox)row.FindControl("txtEditShowDate")).Text;
                decimal ticketPrice = Convert.ToDecimal(((TextBox)row.FindControl("txtEditPrice")).Text);
                string holidayPricing = ((DropDownList)row.FindControl("ddlEditHoliday")).SelectedValue;

                string sql = @"UPDATE Shows SET MovieId = :MovieId, TheaterCityHallId = :TheaterCityHallId, 
                               ShowtimeId = :ShowtimeId, ShowDate = :ShowDate, TicketPrice = :TicketPrice, 
                               IsHolidayPricing = :IsHolidayPricing WHERE ShowId = :Id";
                OracleHelper.ExecuteNonQuery(sql,
                    new OracleParameter(":MovieId", movieId),
                    new OracleParameter(":TheaterCityHallId", hallId),
                    new OracleParameter(":ShowtimeId", showtimeId),
                    new OracleParameter(":ShowDate", Convert.ToDateTime(showDate)),
                    new OracleParameter(":TicketPrice", ticketPrice),
                    new OracleParameter(":IsHolidayPricing", holidayPricing),
                    new OracleParameter(":Id", id));

                gvShows.EditIndex = -1;
                BindGrid();
                ShowMessage("Show updated successfully!", false);
            }
            catch (OracleException ox) when (ox.Number == 1)
            {
                ShowMessage("A show already exists for this movie, hall, time slot, and date.", true);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvShows_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvShows.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM Shows WHERE ShowId = :Id",
                    new OracleParameter(":Id", id));
                BindGrid();
                ShowMessage("Show deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvShows_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvShows.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}

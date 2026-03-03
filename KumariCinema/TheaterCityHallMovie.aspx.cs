using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class TheaterCityHallMovie : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadHalls();
            }
        }

        private void LoadHalls()
        {
            DataTable dt = OracleHelper.ExecuteQuery(
                @"SELECT tch.TheaterCityHallId, 
                         tch.HallName || ' (' || t.TheaterName || ' - ' || c.CityName || ')' AS DisplayName
                  FROM TheaterCityHalls tch
                  JOIN Theaters t ON tch.TheaterId = t.TheaterId
                  JOIN Cities c ON tch.CityId = c.CityId
                  ORDER BY t.TheaterName, c.CityName, tch.HallName");
            ddlHall.DataSource = dt;
            ddlHall.DataTextField = "DISPLAYNAME";
            ddlHall.DataValueField = "THEATERCITYHALLID";
            ddlHall.DataBind();
            ddlHall.Items.Insert(0, new ListItem("-- Select a Theater Hall --", ""));
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlHall.SelectedValue))
            {
                pnlHallInfo.Visible = false;
                return;
            }

            int hallId = Convert.ToInt32(ddlHall.SelectedValue);

            // Load hall details
            DataTable dtHall = OracleHelper.ExecuteQuery(
                @"SELECT tch.HallName, tch.HallCapacity, t.TheaterName, c.CityName
                  FROM TheaterCityHalls tch
                  JOIN Theaters t ON tch.TheaterId = t.TheaterId
                  JOIN Cities c ON tch.CityId = c.CityId
                  WHERE tch.TheaterCityHallId = :Id",
                new OracleParameter(":Id", hallId));

            if (dtHall.Rows.Count > 0)
            {
                lblHallName.Text = dtHall.Rows[0]["HALLNAME"].ToString();
                lblTheaterName.Text = dtHall.Rows[0]["THEATERNAME"].ToString();
                lblCity.Text = dtHall.Rows[0]["CITYNAME"].ToString();
                lblCapacity.Text = dtHall.Rows[0]["HALLCAPACITY"].ToString();
                pnlHallInfo.Visible = true;
            }

            // Load movies and showtimes
            string sql = @"SELECT s.ShowId, m.Title AS MovieTitle, 
                                  CASE WHEN m.Duration IS NOT NULL THEN m.Duration || ' min' ELSE 'N/A' END AS Duration,
                                  m.Language, m.Genre, st.ShowtimeName,
                                  s.ShowDate, s.TicketPrice, s.IsHolidayPricing
                           FROM Shows s
                           JOIN Movies m ON s.MovieId = m.MovieId
                           JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                           WHERE s.TheaterCityHallId = :HallId
                           ORDER BY s.ShowDate DESC, st.ShowtimeId";

            DataTable dtShows = OracleHelper.ExecuteQuery(sql, new OracleParameter(":HallId", hallId));
            gvHallMovies.DataSource = dtShows;
            gvHallMovies.DataBind();
        }

        protected void gvHallMovies_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvHallMovies.PageIndex = e.NewPageIndex;
            btnFilter_Click(sender, e);
        }
    }
}

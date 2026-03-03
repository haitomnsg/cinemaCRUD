using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class OccupancyPerformer : Page
    {
        private const string OccupancyQuery = @"
SELECT * FROM (
    SELECT tch.HallName, t.TheaterName, c.CityName, tch.HallCapacity,
           COUNT(DISTINCT sh.ShowId) AS TotalShows,
           COUNT(DISTINCT sh.ShowId) * tch.HallCapacity AS TotalSeatCapacity,
           COUNT(tk.TicketId) AS PaidTickets,
           ROUND(COUNT(tk.TicketId) * 100.0 / (COUNT(DISTINCT sh.ShowId) * tch.HallCapacity), 2) AS OccupancyPct
    FROM Shows sh
    JOIN TheaterCityHalls tch ON sh.TheaterCityHallId = tch.TheaterCityHallId
    JOIN Theaters t ON tch.TheaterId = t.TheaterId
    JOIN Cities c ON tch.CityId = c.CityId
    LEFT JOIN Tickets tk ON tk.ShowId = sh.ShowId AND tk.BookingStatus = 'Bought'
    WHERE sh.MovieId = :MovieId
    GROUP BY tch.TheaterCityHallId, tch.HallName, t.TheaterName, c.CityName, tch.HallCapacity
    ORDER BY OccupancyPct DESC
) WHERE ROWNUM <= 3";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMovies();
            }
        }

        private void LoadMovies()
        {
            DataTable dt = OracleHelper.ExecuteQuery(
                "SELECT MovieId, Title || ' (' || Language || ', ' || Genre || ')' AS DisplayName FROM Movies ORDER BY Title");
            ddlMovie.DataSource = dt;
            ddlMovie.DataTextField = "DISPLAYNAME";
            ddlMovie.DataValueField = "MOVIEID";
            ddlMovie.DataBind();
            ddlMovie.Items.Insert(0, new ListItem("-- Select a Movie --", ""));
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlMovie.SelectedValue))
            {
                pnlMovieInfo.Visible = false;
                pnlQuery.Visible = false;
                return;
            }

            int movieId = Convert.ToInt32(ddlMovie.SelectedValue);

            // Load movie details
            DataTable dtMovie = OracleHelper.ExecuteQuery(
                "SELECT Title, Language, Genre FROM Movies WHERE MovieId = :MovieId",
                new OracleParameter(":MovieId", movieId));

            if (dtMovie.Rows.Count > 0)
            {
                lblMovieTitle.Text = dtMovie.Rows[0]["TITLE"].ToString();
                lblLanguage.Text = dtMovie.Rows[0]["LANGUAGE"].ToString();
                lblGenre.Text = dtMovie.Rows[0]["GENRE"].ToString();
                pnlMovieInfo.Visible = true;
            }

            // Show the SQL query
            lblQuery.Text = OccupancyQuery.Replace(":MovieId", movieId.ToString());
            pnlQuery.Visible = true;

            // Execute occupancy query
            DataTable dtOccupancy = OracleHelper.ExecuteQuery(OccupancyQuery,
                new OracleParameter(":MovieId", movieId));
            gvOccupancy.DataSource = dtOccupancy;
            gvOccupancy.DataBind();
        }
    }
}

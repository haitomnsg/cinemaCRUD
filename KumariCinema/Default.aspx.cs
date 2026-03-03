using System;
using System.Data;
using System.Web.UI;

namespace KumariCinema
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            try
            {
                // Total Users
                object result = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Users");
                lblTotalUsers.Text = result != null ? result.ToString() : "0";

                // Total Movies
                result = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Movies");
                lblTotalMovies.Text = result != null ? result.ToString() : "0";

                // Total Tickets (Bought)
                result = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Tickets WHERE BookingStatus = 'Bought'");
                lblTotalTickets.Text = result != null ? result.ToString() : "0";
                lblBoughtTickets.Text = lblTotalTickets.Text;

                // Total Halls
                result = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM TheaterCityHalls");
                lblTotalHalls.Text = result != null ? result.ToString() : "0";

                // Total Revenue
                result = OracleHelper.ExecuteScalar(
                    @"SELECT NVL(SUM(s.TicketPrice), 0) FROM Tickets t 
                      JOIN Shows s ON t.ShowId = s.ShowId 
                      WHERE t.BookingStatus = 'Bought'");
                lblTotalRevenue.Text = result != null ? Convert.ToDecimal(result).ToString("N0") : "0";

                // Booked (pending) tickets
                result = OracleHelper.ExecuteScalar("SELECT COUNT(*) FROM Tickets WHERE BookingStatus = 'Booked'");
                lblBookedTickets.Text = result != null ? result.ToString() : "0";

                // Recent Tickets (using ROWNUM for Oracle compatibility)
                DataTable dt = OracleHelper.ExecuteQuery(
                    @"SELECT * FROM (
                        SELECT t.TicketId, u.Username, m.Title AS MovieTitle, 
                               tch.HallName, t.SeatNumber, t.BookingStatus, t.BookingDate
                        FROM Tickets t
                        JOIN Users u ON t.UserId = u.UserId
                        JOIN Shows s ON t.ShowId = s.ShowId
                        JOIN Movies m ON s.MovieId = m.MovieId
                        JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                        ORDER BY t.BookingDate DESC
                      ) WHERE ROWNUM <= 10");
                gvRecentTickets.DataSource = dt;
                gvRecentTickets.DataBind();
            }
            catch (Exception)
            {
                // Database might not be available yet
            }
        }
    }
}
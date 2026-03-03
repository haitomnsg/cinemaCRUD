using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class UserTicket : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            DataTable dt = OracleHelper.ExecuteQuery("SELECT UserId, Username || ' (' || Email || ')' AS DisplayName FROM Users ORDER BY Username");
            ddlUser.DataSource = dt;
            ddlUser.DataTextField = "DISPLAYNAME";
            ddlUser.DataValueField = "USERID";
            ddlUser.DataBind();
            ddlUser.Items.Insert(0, new ListItem("-- Select a User --", ""));
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(ddlUser.SelectedValue))
            {
                pnlUserInfo.Visible = false;
                return;
            }

            int userId = Convert.ToInt32(ddlUser.SelectedValue);

            // Load user details
            DataTable dtUser = OracleHelper.ExecuteQuery(
                "SELECT Username, Email, Phone, Address FROM Users WHERE UserId = :UserId",
                new OracleParameter(":UserId", userId));

            if (dtUser.Rows.Count > 0)
            {
                lblUserName.Text = dtUser.Rows[0]["USERNAME"].ToString();
                lblUserEmail.Text = dtUser.Rows[0]["EMAIL"].ToString();
                lblUserAddress.Text = dtUser.Rows[0]["ADDRESS"] != DBNull.Value ? dtUser.Rows[0]["ADDRESS"].ToString() : "N/A";
                pnlUserInfo.Visible = true;
            }

            // Load tickets for last 6 months
            string sql = @"SELECT t.TicketId, m.Title AS MovieTitle, tch.HallName, st.ShowtimeName,
                                  s.ShowDate, t.SeatNumber, t.BookingStatus, s.TicketPrice, 
                                  t.BookingDate, t.PaymentDate
                           FROM Tickets t
                           JOIN Shows s ON t.ShowId = s.ShowId
                           JOIN Movies m ON s.MovieId = m.MovieId
                           JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                           JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                           WHERE t.UserId = :UserId
                             AND t.BookingDate >= ADD_MONTHS(SYSDATE, -6)
                           ORDER BY t.BookingDate DESC";

            DataTable dtTickets = OracleHelper.ExecuteQuery(sql, new OracleParameter(":UserId", userId));
            lblTicketCount.Text = dtTickets.Rows.Count.ToString();
            gvUserTickets.DataSource = dtTickets;
            gvUserTickets.DataBind();
        }

        protected void gvUserTickets_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvUserTickets.PageIndex = e.NewPageIndex;
            btnFilter_Click(sender, e);
        }
    }
}

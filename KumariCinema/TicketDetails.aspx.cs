using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class TicketDetails : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid();
            }
        }

        private void LoadDropdowns()
        {
            DataTable dtUsers = OracleHelper.ExecuteQuery("SELECT UserId, Username FROM Users ORDER BY Username");
            ddlUser.DataSource = dtUsers;
            ddlUser.DataTextField = "USERNAME";
            ddlUser.DataValueField = "USERID";
            ddlUser.DataBind();
            ddlUser.Items.Insert(0, new ListItem("-- Select User --", ""));

            DataTable dtShows = OracleHelper.ExecuteQuery(
                @"SELECT s.ShowId, m.Title || ' - ' || tch.HallName || ' - ' || st.ShowtimeName || ' (' || TO_CHAR(s.ShowDate,'DD-Mon-YYYY') || ') Rs.' || s.TicketPrice AS ShowInfo
                  FROM Shows s
                  JOIN Movies m ON s.MovieId = m.MovieId
                  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                  ORDER BY s.ShowDate DESC");
            ddlShow.DataSource = dtShows;
            ddlShow.DataTextField = "SHOWINFO";
            ddlShow.DataValueField = "SHOWID";
            ddlShow.DataBind();
            ddlShow.Items.Insert(0, new ListItem("-- Select Show --", ""));
        }

        private void BindGrid()
        {
            DataTable dt = OracleHelper.ExecuteQuery(
                @"SELECT t.TicketId, u.Username, 
                         m.Title || ' - ' || tch.HallName || ' - ' || st.ShowtimeName AS ShowInfo,
                         t.SeatNumber, t.BookingStatus, t.BookingDate, t.PaymentDate,
                         t.UserId, t.ShowId
                  FROM Tickets t
                  JOIN Users u ON t.UserId = u.UserId
                  JOIN Shows s ON t.ShowId = s.ShowId
                  JOIN Movies m ON s.MovieId = m.MovieId
                  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                  ORDER BY t.TicketId");
            gvTickets.DataSource = dt;
            gvTickets.DataBind();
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
            lblFormTitle.Text = "Add New Ticket";
            hfId.Value = "";
            txtSeatNumber.Text = "";
            txtBookingDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            txtPaymentDate.Text = "";
            ddlStatus.SelectedValue = "Booked";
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
                OracleParameter pPaymentDate;
                if (string.IsNullOrEmpty(txtPaymentDate.Text))
                    pPaymentDate = new OracleParameter(":PaymentDate", OracleDbType.Date) { Value = DBNull.Value };
                else
                    pPaymentDate = new OracleParameter(":PaymentDate", DateTime.Parse(txtPaymentDate.Text));

                OracleParameter pBookingDate;
                if (string.IsNullOrEmpty(txtBookingDate.Text))
                    pBookingDate = new OracleParameter(":BookingDate", DateTime.Now);
                else
                    pBookingDate = new OracleParameter(":BookingDate", DateTime.Parse(txtBookingDate.Text));

                if (string.IsNullOrEmpty(hfId.Value))
                {
                    string sql = @"INSERT INTO Tickets (TicketId, UserId, ShowId, SeatNumber, BookingStatus, BookingDate, PaymentDate) 
                                   VALUES (seq_ticket_id.NEXTVAL, :UserId, :ShowId, :SeatNumber, :BookingStatus, :BookingDate, :PaymentDate)";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":UserId", Convert.ToInt32(ddlUser.SelectedValue)),
                        new OracleParameter(":ShowId", Convert.ToInt32(ddlShow.SelectedValue)),
                        new OracleParameter(":SeatNumber", txtSeatNumber.Text.Trim()),
                        new OracleParameter(":BookingStatus", ddlStatus.SelectedValue),
                        pBookingDate,
                        pPaymentDate);
                    ShowMessage("Ticket added successfully!", false);
                }
                else
                {
                    string sql = @"UPDATE Tickets SET UserId = :UserId, ShowId = :ShowId, SeatNumber = :SeatNumber, 
                                   BookingStatus = :BookingStatus, BookingDate = :BookingDate, PaymentDate = :PaymentDate 
                                   WHERE TicketId = :Id";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":UserId", Convert.ToInt32(ddlUser.SelectedValue)),
                        new OracleParameter(":ShowId", Convert.ToInt32(ddlShow.SelectedValue)),
                        new OracleParameter(":SeatNumber", txtSeatNumber.Text.Trim()),
                        new OracleParameter(":BookingStatus", ddlStatus.SelectedValue),
                        pBookingDate,
                        pPaymentDate,
                        new OracleParameter(":Id", Convert.ToInt32(hfId.Value)));
                    ShowMessage("Ticket updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvTickets_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTickets.EditIndex = e.NewEditIndex;
            BindGrid();

            GridViewRow row = gvTickets.Rows[e.NewEditIndex];

            // Populate User dropdown
            DropDownList ddlEditUser = (DropDownList)row.FindControl("ddlEditUser");
            DataTable dtUsers = OracleHelper.ExecuteQuery("SELECT UserId, Username FROM Users ORDER BY Username");
            ddlEditUser.DataSource = dtUsers;
            ddlEditUser.DataTextField = "USERNAME";
            ddlEditUser.DataValueField = "USERID";
            ddlEditUser.DataBind();

            // Populate Show dropdown
            DropDownList ddlEditShow = (DropDownList)row.FindControl("ddlEditShow");
            DataTable dtShows = OracleHelper.ExecuteQuery(
                @"SELECT s.ShowId, m.Title || ' - ' || tch.HallName || ' - ' || st.ShowtimeName AS ShowInfo
                  FROM Shows s
                  JOIN Movies m ON s.MovieId = m.MovieId
                  JOIN TheaterCityHalls tch ON s.TheaterCityHallId = tch.TheaterCityHallId
                  JOIN Showtimes st ON s.ShowtimeId = st.ShowtimeId
                  ORDER BY s.ShowDate DESC");
            ddlEditShow.DataSource = dtShows;
            ddlEditShow.DataTextField = "SHOWINFO";
            ddlEditShow.DataValueField = "SHOWID";
            ddlEditShow.DataBind();

            // Set selected values
            DataTable dtTicket = OracleHelper.ExecuteQuery(
                "SELECT UserId, ShowId, BookingStatus FROM Tickets WHERE TicketId = :Id",
                new OracleParameter(":Id", gvTickets.DataKeys[e.NewEditIndex].Value));
            if (dtTicket.Rows.Count > 0)
            {
                ddlEditUser.SelectedValue = dtTicket.Rows[0]["USERID"].ToString();
                ddlEditShow.SelectedValue = dtTicket.Rows[0]["SHOWID"].ToString();

                DropDownList ddlEditStatus = (DropDownList)row.FindControl("ddlEditStatus");
                ddlEditStatus.SelectedValue = dtTicket.Rows[0]["BOOKINGSTATUS"].ToString();
            }
        }

        protected void gvTickets_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTickets.EditIndex = -1;
            BindGrid();
        }

        protected void gvTickets_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvTickets.DataKeys[e.RowIndex].Value);
                GridViewRow row = gvTickets.Rows[e.RowIndex];

                int userId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditUser")).SelectedValue);
                int showId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditShow")).SelectedValue);
                string seat = ((TextBox)row.FindControl("txtEditSeat")).Text.Trim();
                string status = ((DropDownList)row.FindControl("ddlEditStatus")).SelectedValue;

                OracleParameter pPaymentDate;
                if (status == "Bought")
                    pPaymentDate = new OracleParameter(":PaymentDate", DateTime.Now);
                else
                    pPaymentDate = new OracleParameter(":PaymentDate", OracleDbType.Date) { Value = DBNull.Value };

                string sql = @"UPDATE Tickets SET UserId = :UserId, ShowId = :ShowId, SeatNumber = :SeatNumber, 
                               BookingStatus = :BookingStatus, PaymentDate = :PaymentDate WHERE TicketId = :Id";
                OracleHelper.ExecuteNonQuery(sql,
                    new OracleParameter(":UserId", userId),
                    new OracleParameter(":ShowId", showId),
                    new OracleParameter(":SeatNumber", seat),
                    new OracleParameter(":BookingStatus", status),
                    pPaymentDate,
                    new OracleParameter(":Id", id));

                gvTickets.EditIndex = -1;
                BindGrid();
                ShowMessage("Ticket updated successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvTickets_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvTickets.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM Tickets WHERE TicketId = :Id",
                    new OracleParameter(":Id", id));
                BindGrid();
                ShowMessage("Ticket deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvTickets_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTickets.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}

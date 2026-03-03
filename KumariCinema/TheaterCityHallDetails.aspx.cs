using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class TheaterCityHallDetails : Page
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
            DataTable dtTheaters = OracleHelper.ExecuteQuery("SELECT TheaterId, TheaterName FROM Theaters ORDER BY TheaterName");
            ddlTheater.DataSource = dtTheaters;
            ddlTheater.DataTextField = "THEATERNAME";
            ddlTheater.DataValueField = "THEATERID";
            ddlTheater.DataBind();
            ddlTheater.Items.Insert(0, new ListItem("-- Select Theater --", ""));

            DataTable dtCities = OracleHelper.ExecuteQuery("SELECT CityId, CityName FROM Cities ORDER BY CityName");
            ddlCity.DataSource = dtCities;
            ddlCity.DataTextField = "CITYNAME";
            ddlCity.DataValueField = "CITYID";
            ddlCity.DataBind();
            ddlCity.Items.Insert(0, new ListItem("-- Select City --", ""));
        }

        private void BindGrid()
        {
            DataTable dt = OracleHelper.ExecuteQuery(
                @"SELECT tch.TheaterCityHallId, t.TheaterName, c.CityName, tch.HallName, tch.HallCapacity,
                         tch.TheaterId, tch.CityId
                  FROM TheaterCityHalls tch
                  JOIN Theaters t ON tch.TheaterId = t.TheaterId
                  JOIN Cities c ON tch.CityId = c.CityId
                  ORDER BY tch.TheaterCityHallId");
            gvHalls.DataSource = dt;
            gvHalls.DataBind();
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
            lblFormTitle.Text = "Add New Hall";
            hfId.Value = "";
            txtHallName.Text = "";
            txtHallCapacity.Text = "";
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
                    string sql = @"INSERT INTO TheaterCityHalls (TheaterCityHallId, TheaterId, CityId, HallName, HallCapacity) 
                                   VALUES (seq_theatercityhall_id.NEXTVAL, :TheaterId, :CityId, :HallName, :HallCapacity)";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":TheaterId", Convert.ToInt32(ddlTheater.SelectedValue)),
                        new OracleParameter(":CityId", Convert.ToInt32(ddlCity.SelectedValue)),
                        new OracleParameter(":HallName", txtHallName.Text.Trim()),
                        new OracleParameter(":HallCapacity", Convert.ToInt32(txtHallCapacity.Text)));
                    ShowMessage("Hall added successfully!", false);
                }
                else
                {
                    string sql = @"UPDATE TheaterCityHalls SET TheaterId = :TheaterId, CityId = :CityId, 
                                   HallName = :HallName, HallCapacity = :HallCapacity WHERE TheaterCityHallId = :Id";
                    OracleHelper.ExecuteNonQuery(sql,
                        new OracleParameter(":TheaterId", Convert.ToInt32(ddlTheater.SelectedValue)),
                        new OracleParameter(":CityId", Convert.ToInt32(ddlCity.SelectedValue)),
                        new OracleParameter(":HallName", txtHallName.Text.Trim()),
                        new OracleParameter(":HallCapacity", Convert.ToInt32(txtHallCapacity.Text)),
                        new OracleParameter(":Id", Convert.ToInt32(hfId.Value)));
                    ShowMessage("Hall updated successfully!", false);
                }
                pnlForm.Visible = false;
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvHalls_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvHalls.EditIndex = e.NewEditIndex;
            BindGrid();

            // Populate dropdowns in edit row
            GridViewRow row = gvHalls.Rows[e.NewEditIndex];
            DropDownList ddlEditTheater = (DropDownList)row.FindControl("ddlEditTheater");
            DropDownList ddlEditCity = (DropDownList)row.FindControl("ddlEditCity");

            DataTable dtTheaters = OracleHelper.ExecuteQuery("SELECT TheaterId, TheaterName FROM Theaters ORDER BY TheaterName");
            ddlEditTheater.DataSource = dtTheaters;
            ddlEditTheater.DataTextField = "THEATERNAME";
            ddlEditTheater.DataValueField = "THEATERID";
            ddlEditTheater.DataBind();

            DataTable dtCities = OracleHelper.ExecuteQuery("SELECT CityId, CityName FROM Cities ORDER BY CityName");
            ddlEditCity.DataSource = dtCities;
            ddlEditCity.DataTextField = "CITYNAME";
            ddlEditCity.DataValueField = "CITYID";
            ddlEditCity.DataBind();

            // Set selected values
            DataTable dtCurrent = OracleHelper.ExecuteQuery(
                "SELECT TheaterId, CityId FROM TheaterCityHalls WHERE TheaterCityHallId = :Id",
                new OracleParameter(":Id", gvHalls.DataKeys[e.NewEditIndex].Value));
            if (dtCurrent.Rows.Count > 0)
            {
                ddlEditTheater.SelectedValue = dtCurrent.Rows[0]["THEATERID"].ToString();
                ddlEditCity.SelectedValue = dtCurrent.Rows[0]["CITYID"].ToString();
            }
        }

        protected void gvHalls_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvHalls.EditIndex = -1;
            BindGrid();
        }

        protected void gvHalls_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvHalls.DataKeys[e.RowIndex].Value);
                GridViewRow row = gvHalls.Rows[e.RowIndex];
                int theaterId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditTheater")).SelectedValue);
                int cityId = Convert.ToInt32(((DropDownList)row.FindControl("ddlEditCity")).SelectedValue);
                string hallName = ((TextBox)row.FindControl("txtEditHallName")).Text.Trim();
                int capacity = Convert.ToInt32(((TextBox)row.FindControl("txtEditCapacity")).Text);

                string sql = @"UPDATE TheaterCityHalls SET TheaterId = :TheaterId, CityId = :CityId, 
                               HallName = :HallName, HallCapacity = :HallCapacity WHERE TheaterCityHallId = :Id";
                OracleHelper.ExecuteNonQuery(sql,
                    new OracleParameter(":TheaterId", theaterId),
                    new OracleParameter(":CityId", cityId),
                    new OracleParameter(":HallName", hallName),
                    new OracleParameter(":HallCapacity", capacity),
                    new OracleParameter(":Id", id));

                gvHalls.EditIndex = -1;
                BindGrid();
                ShowMessage("Hall updated successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvHalls_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvHalls.DataKeys[e.RowIndex].Value);
                OracleHelper.ExecuteNonQuery("DELETE FROM TheaterCityHalls WHERE TheaterCityHallId = :Id",
                    new OracleParameter(":Id", id));
                BindGrid();
                ShowMessage("Hall deleted successfully!", false);
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, true);
            }
        }

        protected void gvHalls_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvHalls.PageIndex = e.NewPageIndex;
            BindGrid();
        }
    }
}

using System;
using System.Data;
using System.Web.UI;

public partial class AdminDashboard : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminID"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            if (Session["AdminName"] != null)
            {
                litAdmin.Text = Session["AdminName"].ToString();
            }
            else
            {
                litAdmin.Text = "Admin";
            }
            LoadStats();
            LoadBookings();
            LoadMessages();
        }
    }

    private void LoadStats()
    {
        object bikeCount = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Bikes WHERE IsAvailable=1");
        litBikeCount.Text = bikeCount != null ? bikeCount.ToString() : "0";

        object bookingCount = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM TestDriveBookings");
        litBookingCount.Text = bookingCount != null ? bookingCount.ToString() : "0";

        object msgCount = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM ContactMessages WHERE IsRead=0");
        litMessageCount.Text = msgCount != null ? msgCount.ToString() : "0";

        object custCount = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Customers");
        litCustomerCount.Text = custCount != null ? custCount.ToString() : "0";
    }

    private void LoadBookings()
    {
        string sql = "SELECT TOP 10 b.BookingID, c.FullName, c.Phone, bk.BikeName, b.BookingDate, b.TimeSlot, b.Status FROM TestDriveBookings b INNER JOIN Customers c ON c.CustomerID = b.CustomerID INNER JOIN Bikes bk ON bk.BikeID = b.BikeID ORDER BY b.CreatedDate DESC";
        DataTable dt = DBHelper.GetDataTable(sql);
        rptBookings.DataSource = dt;
        rptBookings.DataBind();
    }

    private void LoadMessages()
    {
        string sql = "SELECT TOP 10 MessageID, FullName, Email, Subject, IsRead, CreatedDate FROM ContactMessages ORDER BY CreatedDate DESC";
        DataTable dt = DBHelper.GetDataTable(sql);
        rptMessages.DataSource = dt;
        rptMessages.DataBind();
    }
}

using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class BookTestDrive : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBikes();
            PreSelectBike();
        }
    }

    private void LoadBikes()
    {
        List<Bike> bikes = Bike.GetAll();
        foreach (Bike b in bikes)
        {
            ddlBike.Items.Add(new ListItem(b.BikeName + " (" + b.FormattedPrice + ")", b.BikeID.ToString()));
        }
    }

    private void PreSelectBike()
    {
        string bikeId = Request.QueryString["bikeId"];
        if (!string.IsNullOrEmpty(bikeId))
        {
            ListItem item = ddlBike.Items.FindByValue(bikeId);
            if (item != null) item.Selected = true;
        }
    }

    protected void btnBook_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            string name     = txtName.Text.Trim();
            string email    = txtEmail.Text.Trim();
            string phone    = txtPhone.Text.Trim();
            string notes    = txtNotes.Text.Trim();
            string timeSlot = ddlTime.SelectedValue;
            string bikeName = ddlBike.SelectedItem.Text;
            int    bikeId   = int.Parse(ddlBike.SelectedValue);
            DateTime bookingDate = DateTime.Parse(txtDate.Text);

            if (bookingDate.Date < DateTime.Today)
            {
                pnlError.Visible = true;
                return;
            }

            bool ok = Bike.BookTestDrive(name, email, phone, bikeId, bookingDate, timeSlot, notes);
            if (ok)
            {
                string dateStr = bookingDate.ToString("dd MMM yyyy");

                // Owner ko alert email
                EmailHelper.SendTestDriveAlert(name, email, phone, bikeName, dateStr, timeSlot, notes);
                // Customer ko confirmation
                EmailHelper.SendCustomerConfirmation(email, name, "testdrive");

                pnlForm.Visible    = false;
                pnlSuccess.Visible = true;
                pnlError.Visible   = false;
            }
            else
            {
                pnlError.Visible = true;
            }
        }
        catch (Exception)
        {
            pnlError.Visible = true;
        }
    }
}

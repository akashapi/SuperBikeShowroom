using System;
using System.Web.UI;

public partial class Contact : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;
        try
        {
            string name    = txtName.Text.Trim();
            string email   = txtEmail.Text.Trim();
            string phone   = txtPhone.Text.Trim();
            string subject = ddlSubject.SelectedValue;
            string message = txtMessage.Text.Trim();

            bool saved = Bike.SaveContactMessage(name, email, phone, subject, message);
            if (saved)
            {
                // Owner ko alert email
                EmailHelper.SendContactAlert(name, email, phone, subject, message);
                // Customer ko confirmation
                EmailHelper.SendCustomerConfirmation(email, name, "contact");

                txtName.Text    = "";
                txtEmail.Text   = "";
                txtPhone.Text   = "";
                txtMessage.Text = "";
                ddlSubject.SelectedIndex = 0;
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

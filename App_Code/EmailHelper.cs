using System;
using System.Configuration;
using System.Net;
using System.Net.Mail;

public static class EmailHelper
{
    private static string SmtpEmail    = ConfigurationManager.AppSettings["SmtpEmail"];
    private static string SmtpPassword = ConfigurationManager.AppSettings["SmtpPassword"];
    private static string OwnerEmail   = ConfigurationManager.AppSettings["OwnerEmail"];

    private static void SendEmail(string toEmail, string subject, string body)
    {
        try
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress(SmtpEmail, "Akku Superbikes");
            mail.To.Add(toEmail);
            mail.Subject = subject;
            mail.Body = body;
            mail.IsBodyHtml = true;

            SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
            smtp.Credentials = new NetworkCredential(SmtpEmail, SmtpPassword);
            smtp.EnableSsl = true;
            smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
            smtp.Send(mail);
        }
        catch (Exception) { }
    }

    // Owner ko email jab contact form submit ho
    public static void SendContactAlert(string name, string email, string phone, string subject, string message)
    {
        string body = "<html><body style='font-family:Arial,sans-serif;background:#f0f0f0;padding:20px;'>"
            + "<div style='max-width:580px;margin:0 auto;background:#1c1c1c;border-top:4px solid #e8001d;border-radius:8px;padding:30px;'>"
            + "<h2 style='color:#e8001d;margin-top:0;'>&#128386; New Contact Enquiry</h2>"
            + "<p style='color:#aaa;margin-bottom:20px;'>Akku Superbikes website se naya enquiry aaya hai.</p>"
            + "<table style='width:100%;border-collapse:collapse;'>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;width:30%;'>Name</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + name + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Email</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + email + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Phone</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + phone + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Subject</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + subject + "</td></tr>"
            + "<tr><td style='padding:10px 0;color:#888;vertical-align:top;'>Message</td><td style='padding:10px 0;color:#fff;'>" + message + "</td></tr>"
            + "</table>"
            + "<p style='color:#555;font-size:12px;margin-top:24px;border-top:1px solid #333;padding-top:16px;'>Akku Superbikes</p>"
            + "</div></body></html>";

        SendEmail(OwnerEmail, "New Enquiry: " + subject + " - " + name, body);
    }

    // Owner ko email jab test drive book ho
    public static void SendTestDriveAlert(string name, string email, string phone, string bikeName, string date, string timeSlot, string notes)
    {
        string body = "<html><body style='font-family:Arial,sans-serif;background:#f0f0f0;padding:20px;'>"
            + "<div style='max-width:580px;margin:0 auto;background:#1c1c1c;border-top:4px solid #e8001d;border-radius:8px;padding:30px;'>"
            + "<h2 style='color:#e8001d;margin-top:0;'>&#127949; New Test Ride Booking!</h2>"
            + "<p style='color:#aaa;margin-bottom:20px;'>Akku Superbikes website se naya test ride booking aaya hai.</p>"
            + "<table style='width:100%;border-collapse:collapse;'>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;width:30%;'>Customer</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + name + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Email</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + email + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Phone</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + phone + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Bike</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#e8001d;font-weight:bold;'>" + bikeName + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Date</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + date + "</td></tr>"
            + "<tr><td style='padding:10px 0;border-bottom:1px solid #333;color:#888;'>Time</td><td style='padding:10px 0;border-bottom:1px solid #333;color:#fff;'>" + timeSlot + "</td></tr>"
            + "<tr><td style='padding:10px 0;color:#888;vertical-align:top;'>Notes</td><td style='padding:10px 0;color:#fff;'>" + (string.IsNullOrEmpty(notes) ? "None" : notes) + "</td></tr>"
            + "</table>"
            + "<p style='color:#555;font-size:12px;margin-top:24px;border-top:1px solid #333;padding-top:16px;'>Akku Superbikes</p>"
            + "</div></body></html>";

        SendEmail(OwnerEmail, "Test Ride Booking: " + bikeName + " by " + name, body);
    }

    // Customer ko confirmation email
    public static void SendCustomerConfirmation(string toEmail, string name, string type)
    {
        string subject = "";
        string heading = "";
        string msg = "";

        if (type == "contact")
        {
            subject = "We received your enquiry - Akku Superbikes";
            heading = "Thank you for your enquiry!";
            msg = "We have received your message and will get back to you within 24 hours.";
        }
        else
        {
            subject = "Test Ride Booking Confirmed - Akku Superbikes";
            heading = "Test Ride Booking Received!";
            msg = "Your test ride booking has been received. Our team will call you shortly to confirm the slot.";
        }

        string body = "<html><body style='font-family:Arial,sans-serif;background:#f0f0f0;padding:20px;'>"
            + "<div style='max-width:580px;margin:0 auto;background:#fff;border-radius:8px;overflow:hidden;'>"
            + "<div style='background:#0a0a0a;padding:24px;text-align:center;'>"
            + "<h1 style='color:#e8001d;margin:0;'>&#9889; Akku Superbikes</h1>"
            + "</div>"
            + "<div style='padding:32px;'>"
            + "<h2 style='color:#1a1a1a;'>Hello " + name + ",</h2>"
            + "<h3 style='color:#e8001d;'>" + heading + "</h3>"
            + "<p style='color:#555;line-height:1.8;'>" + msg + "</p>"
            + "<p style='color:#555;line-height:1.8;'>Urgent queries? Call: <strong>+91 98765 43210</strong></p>"
            + "<div style='margin-top:24px;padding-top:20px;border-top:1px solid #eee;color:#aaa;font-size:12px;'>"
            + "<p>Akku Superbikes</p>"
            + "</div></div></div></body></html>";

        SendEmail(toEmail, subject, body);
    }
}

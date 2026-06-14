<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="section">
        <div class="container">
            <p class="sec-tag" style="text-align:center;">Get In Touch</p>
            <h2 class="sec-title" style="text-align:center;">Contact Us</h2>
            <div class="sec-line" style="margin-left:auto; margin-right:auto;"></div>
            <p class="sec-sub" style="text-align:center;">Have a question? We are here to help.</p>

            <div class="contact-grid">

                <!-- Info -->
                <div>
                    <div class="feature-box" style="margin-bottom:20px;">
                        <div class="feature-icon">&#128205;</div>
                        <h3>Address</h3>
                        <p>Plot 45, Sector-4, Near Bokaro Mall<br />Bokaro - 827001, Jharkhand</p>
                    </div>
                    <div class="feature-box" style="margin-bottom:20px;">
                        <div class="feature-icon">&#128222;</div>
                        <h3>Phone</h3>
                        <p>+91 82524 92074</p>
                    </div>
                    <div class="feature-box" style="margin-bottom:20px;">
                        <div class="feature-icon">&#9993;</div>
                        <h3>Email</h3>
                        <p>ak4786289@gmail.com</p>
                    </div>
                    <div class="feature-box">
                        <div class="feature-icon">&#128336;</div>
                        <h3>Working Hours</h3>
                        <p>Mon - Sat: 9:00 AM to 7:00 PM<br />Sunday: 10:00 AM to 5:00 PM</p>
                    </div>
                </div>

                <!-- Form -->
                <div class="form-card">
                    <h3 style="color:#fff; margin-bottom:24px;">Send Us a Message</h3>

                    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                        <div class="alert alert-ok">Message sent! We will get back to you within 24 hours.</div>
                    </asp:Panel>
                    <asp:Panel ID="pnlError" runat="server" Visible="false">
                        <div class="alert alert-err">Something went wrong. Please try again.</div>
                    </asp:Panel>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Full Name</label>
                            <asp:TextBox ID="txtName" runat="server" placeholder="Your name" />
                            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" ErrorMessage="Required" CssClass="val-error" Display="Dynamic" />
                        </div>
                        <div class="form-group">
                            <label>Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" placeholder="+91 xxxxx xxxxx" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" placeholder="you@example.com" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" ErrorMessage="Required" CssClass="val-error" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Subject</label>
                        <asp:DropDownList ID="ddlSubject" runat="server">
                            <asp:ListItem Value="">-- Select subject --</asp:ListItem>
                            <asp:ListItem Value="Bike Enquiry">Bike Enquiry</asp:ListItem>
                            <asp:ListItem Value="Test Drive Request">Test Drive Request</asp:ListItem>
                            <asp:ListItem Value="Finance Enquiry">Finance Enquiry</asp:ListItem>
                            <asp:ListItem Value="Service Booking">Service Booking</asp:ListItem>
                            <asp:ListItem Value="General Query">General Query</asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="ddlSubject" InitialValue="" ErrorMessage="Please select a subject" CssClass="val-error" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label>Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" placeholder="How can we help you?" Rows="5" />
                        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" CssClass="val-error" Display="Dynamic" />
                    </div>

                    <asp:Button ID="btnSend" runat="server" Text="Send Message" CssClass="btn btn-red" OnClick="btnSend_Click" style="width:100%; padding:14px; font-size:1rem;" />
                </div>

            </div>
        </div>
    </section>

</asp:Content>

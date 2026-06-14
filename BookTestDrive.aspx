<%@ Page Title="Book Test Drive" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="BookTestDrive.aspx.cs" Inherits="BookTestDrive" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="section">
        <div class="container">
            <p class="sec-tag" style="text-align:center;">Experience Before You Buy</p>
            <h2 class="sec-title" style="text-align:center;">Book a Test Ride</h2>
            <div class="sec-line" style="margin-left:auto; margin-right:auto;"></div>
            <p class="sec-sub" style="text-align:center;">Fill in your details and we will confirm your slot within 24 hours.</p>

            <div class="form-wrap">
                <div class="form-card">

                    <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                        <div class="alert alert-ok">Your test ride has been booked! We will call you to confirm the slot.</div>
                    </asp:Panel>
                    <asp:Panel ID="pnlError" runat="server" Visible="false">
                        <div class="alert alert-err">Something went wrong. Please try again or call us directly.</div>
                    </asp:Panel>

                    <asp:Panel ID="pnlForm" runat="server">
                        <div class="form-row">
                            <div class="form-group">
                                <label>Full Name</label>
                                <asp:TextBox ID="txtName" runat="server" placeholder="Your full name" />
                                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" CssClass="val-error" Display="Dynamic" />
                            </div>
                            <div class="form-group">
                                <label>Phone Number</label>
                                <asp:TextBox ID="txtPhone" runat="server" placeholder="+91 98xxx xxxxx" />
                                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="val-error" Display="Dynamic" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Email Address</label>
                            <asp:TextBox ID="txtEmail" runat="server" placeholder="you@example.com" />
                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="val-error" Display="Dynamic" />
                        </div>

                        <div class="form-group">
                            <label>Select Bike</label>
                            <asp:DropDownList ID="ddlBike" runat="server">
                                <asp:ListItem Value="">-- Choose a bike --</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvBike" runat="server" ControlToValidate="ddlBike" InitialValue="" ErrorMessage="Please select a bike" CssClass="val-error" Display="Dynamic" />
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label>Preferred Date</label>
                                <asp:TextBox ID="txtDate" runat="server" TextMode="Date" />
                                <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Date is required" CssClass="val-error" Display="Dynamic" />
                            </div>
                            <div class="form-group">
                                <label>Time Slot</label>
                                <asp:DropDownList ID="ddlTime" runat="server">
                                    <asp:ListItem Value="">-- Choose a slot --</asp:ListItem>
                                    <asp:ListItem Value="09:00 AM">09:00 AM</asp:ListItem>
                                    <asp:ListItem Value="10:00 AM">10:00 AM</asp:ListItem>
                                    <asp:ListItem Value="11:00 AM">11:00 AM</asp:ListItem>
                                    <asp:ListItem Value="12:00 PM">12:00 PM</asp:ListItem>
                                    <asp:ListItem Value="02:00 PM">02:00 PM</asp:ListItem>
                                    <asp:ListItem Value="03:00 PM">03:00 PM</asp:ListItem>
                                    <asp:ListItem Value="04:00 PM">04:00 PM</asp:ListItem>
                                    <asp:ListItem Value="05:00 PM">05:00 PM</asp:ListItem>
                                </asp:DropDownList>
                                <asp:RequiredFieldValidator ID="rfvTime" runat="server" ControlToValidate="ddlTime" InitialValue="" ErrorMessage="Please select a time slot" CssClass="val-error" Display="Dynamic" />
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Additional Notes</label>
                            <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" placeholder="Any special requests..." />
                        </div>

                        <asp:Button ID="btnBook" runat="server" Text="Confirm Booking" CssClass="btn btn-red" OnClick="btnBook_Click" style="width:100%; padding:14px; font-size:1rem;" />
                    </asp:Panel>

                </div>
            </div>
        </div>
    </section>

</asp:Content>

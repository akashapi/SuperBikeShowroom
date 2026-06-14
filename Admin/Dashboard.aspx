<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-wrap">
        <div class="container">

            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:40px; flex-wrap:wrap; gap:16px;">
                <div>
                    <h2 class="sec-title">Admin Dashboard</h2>
                    <p style="color:#888;">Welcome, <asp:Literal ID="litAdmin" runat="server" /></p>
                </div>
                <div style="display:flex; gap:12px;">
                    <a href="../Default.aspx" class="btn btn-outline" target="_blank">View Site</a>
                    <a href="Logout.aspx" class="btn btn-red">Logout</a>
                </div>
            </div>

            <!-- Stats -->
            <div class="stats-row">
                <div class="stat-box">
                    <div class="big"><asp:Literal ID="litBikeCount" runat="server" /></div>
                    <div class="lbl">Bikes In Stock</div>
                </div>
                <div class="stat-box">
                    <div class="big"><asp:Literal ID="litBookingCount" runat="server" /></div>
                    <div class="lbl">Test Ride Bookings</div>
                </div>
                <div class="stat-box">
                    <div class="big"><asp:Literal ID="litMessageCount" runat="server" /></div>
                    <div class="lbl">New Messages</div>
                </div>
                <div class="stat-box">
                    <div class="big"><asp:Literal ID="litCustomerCount" runat="server" /></div>
                    <div class="lbl">Customers</div>
                </div>
            </div>

            <!-- Recent Bookings -->
            <h3 style="color:#fff; margin-bottom:16px;">Recent Test Ride Bookings</h3>
            <div class="admin-card" style="margin-bottom:48px; overflow-x:auto;">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Customer</th>
                            <th>Phone</th>
                            <th>Bike</th>
                            <th>Date</th>
                            <th>Time Slot</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptBookings" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("BookingID") %></td>
                                    <td><%# Eval("FullName") %></td>
                                    <td><%# Eval("Phone") %></td>
                                    <td><%# Eval("BikeName") %></td>
                                    <td><%# Eval("BookingDate", "{0:dd MMM yyyy}") %></td>
                                    <td><%# Eval("TimeSlot") %></td>
                                    <td><%# Eval("Status") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <!-- Recent Messages -->
            <h3 style="color:#fff; margin-bottom:16px;">Recent Contact Messages</h3>
            <div class="admin-card" style="overflow-x:auto;">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Name</th>
                            <th>Email</th>
                            <th>Subject</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptMessages" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td><%# Eval("MessageID") %></td>
                                    <td><%# Eval("FullName") %></td>
                                    <td><%# Eval("Email") %></td>
                                    <td><%# Eval("Subject") %></td>
                                    <td><%# Eval("CreatedDate", "{0:dd MMM yyyy}") %></td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

        </div>
    </div>

</asp:Content>

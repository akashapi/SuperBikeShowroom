<%@ Page Title="Bike Detail" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="BikeDetail.aspx.cs" Inherits="BikeDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <asp:Panel ID="pnlNotFound" runat="server" Visible="false">
        <div style="text-align:center; padding:100px 20px;">
            <div style="font-size:4rem; margin-bottom:20px;">&#127949;</div>
            <h2 style="color:#ccc;">Bike not found</h2>
            <p style="color:#888; margin:12px 0 28px;">The bike you are looking for does not exist.</p>
            <a href="Bikes.aspx" class="btn btn-red">Back to Collection</a>
        </div>
    </asp:Panel>

    <asp:Panel ID="pnlDetail" runat="server" Visible="false">
        <section style="padding:60px 0;">
            <div class="container">

                <p class="breadcrumb">
                    <a href="Default.aspx">Home</a> &rsaquo;
                    <a href="Bikes.aspx">Our Bikes</a> &rsaquo;
                    <asp:Literal ID="litBreadcrumb" runat="server" />
                </p>

                <div class="detail-grid">
                    <div>
                        <asp:Image ID="imgBike" runat="server" CssClass="detail-img" />
                    </div>
                    <div>
                        <div class="detail-brand">
                            <asp:Literal ID="litBrand" runat="server" /> &middot; <asp:Literal ID="litCategory" runat="server" />
                        </div>
                        <h1 class="detail-name"><asp:Literal ID="litBikeName" runat="server" /></h1>
                        <span class="badge-stock">&#10004; In Stock</span>
                        <div class="detail-price"><asp:Literal ID="litPrice" runat="server" /></div>

                        <table class="spec-table">
                            <tr><td>Year</td><td><asp:Literal ID="litYear" runat="server" /></td></tr>
                            <tr><td>Engine</td><td><asp:Literal ID="litEngine" runat="server" /> cc</td></tr>
                            <tr><td>Top Speed</td><td><asp:Literal ID="litTopSpeed" runat="server" /> km/h</td></tr>
                            <tr><td>Fuel Type</td><td>Petrol</td></tr>
                            <tr><td>Color</td><td><asp:Literal ID="litColor" runat="server" /></td></tr>
                            <tr><td>Units Available</td><td><asp:Literal ID="litStock" runat="server" /></td></tr>
                        </table>

                        <p class="detail-desc"><asp:Literal ID="litDesc" runat="server" /></p>

                        <div class="detail-btns">
                            <asp:HyperLink ID="hlTestRide" runat="server" CssClass="btn btn-red">Book Test Ride</asp:HyperLink>
                            <a href="Contact.aspx" class="btn btn-outline">Enquire Now</a>
                        </div>
                    </div>
                </div>

            </div>
        </section>
    </asp:Panel>

</asp:Content>

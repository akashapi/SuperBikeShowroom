<%@ Page Title="Our Bikes" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Bikes.aspx.cs" Inherits="Bikes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="section">
        <div class="container">
            <p class="sec-tag">Our Inventory</p>
            <h2 class="sec-title">Superbike Collection</h2>
            <div class="sec-line"></div>
            <p class="sec-sub">Browse our full range of high-performance motorcycles.</p>

            <!-- Filter Bar -->
            <div class="filter-bar">
                <div class="filter-group">
                    <label>Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged">
                        <asp:ListItem Value="">All Categories</asp:ListItem>
                        <asp:ListItem Value="Sport">Sport</asp:ListItem>
                        <asp:ListItem Value="Cruiser">Cruiser</asp:ListItem>
                        <asp:ListItem Value="Naked">Naked</asp:ListItem>
                        <asp:ListItem Value="Adventure">Adventure</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-group">
                    <label>Min Price (Rs.)</label>
                    <asp:TextBox ID="txtMin" runat="server" placeholder="e.g. 500000" />
                </div>
                <div class="filter-group">
                    <label>Max Price (Rs.)</label>
                    <asp:TextBox ID="txtMax" runat="server" placeholder="e.g. 3000000" />
                </div>
                <div class="filter-group">
                    <label>&nbsp;</label>
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filter" CssClass="btn btn-red" OnClick="btnFilter_Click" />
                </div>
                <div class="filter-group">
                    <label>&nbsp;</label>
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-outline" OnClick="btnReset_Click" />
                </div>
            </div>

            <p style="color:#888; margin-bottom:24px;">
                Showing <strong style="color:#fff;"><asp:Literal ID="litCount" runat="server" /></strong> bikes
            </p>

            <div class="bike-grid">
                <asp:Repeater ID="rptBikes" runat="server">
                    <ItemTemplate>
                        <div class="bike-card">
                            <img src='<%# Eval("ImageUrl") %>' alt='<%# Eval("BikeName") %>' />
                            <div class="bike-card-body">
                                <span class="bike-cat"><%# Eval("Category") %></span>
                                <div class="bike-name"><%# Eval("BikeName") %></div>
                                <div class="bike-brand"><%# Eval("Brand") %> &middot; <%# Eval("Year") %></div>
                                <div class="bike-specs">
                                    <div>
                                        <span class="spec-lbl">Engine</span>
                                        <span class="spec-val"><%# Eval("EngineCC") %> cc</span>
                                    </div>
                                    <div>
                                        <span class="spec-lbl">Top Speed</span>
                                        <span class="spec-val"><%# Eval("TopSpeed") %> km/h</span>
                                    </div>
                                    <div>
                                        <span class="spec-lbl">Color</span>
                                        <span class="spec-val"><%# Eval("Color") %></span>
                                    </div>
                                    <div>
                                        <span class="spec-lbl">Stock</span>
                                        <span class="spec-val"><%# Eval("StockQty") %> unit(s)</span>
                                    </div>
                                </div>
                                <div class="bike-price"><%# Eval("FormattedPrice") %></div>
                                <div class="bike-actions">
                                    <a href='BikeDetail.aspx?id=<%# Eval("BikeID") %>' class="btn btn-red">Details</a>
                                    <a href='BookTestDrive.aspx?bikeId=<%# Eval("BikeID") %>' class="btn btn-outline">Test Ride</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <asp:Panel ID="pnlNoBikes" runat="server" Visible="false">
                <div style="text-align:center; padding:80px 20px; color:#888;">
                    <div style="font-size:3rem; margin-bottom:16px;">&#127949;</div>
                    <h3 style="color:#ccc; margin-bottom:8px;">No bikes found</h3>
                    <p>Try adjusting your filters.</p>
                </div>
            </asp:Panel>
        </div>
    </section>

</asp:Content>

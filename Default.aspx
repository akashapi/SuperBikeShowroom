<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO -->
    <section class="hero">
        <div class="container hero-inner">
            <p class="hero-tag">Bokaro's No.1 Superbike Dealer</p>
            <h1>Ride The <span>Legend.</span><br />Own The Road.</h1>
            <p>Handpicked superbikes from the world's greatest brands. Ducati, Kawasaki, BMW, Yamaha, Honda and more.</p>
            <div class="hero-btns">
                <a href="Bikes.aspx" class="btn btn-red">Explore Bikes</a>
                <a href="BookTestDrive.aspx" class="btn btn-outline">Book Test Ride</a>
            </div>
            <div class="hero-stats">
                <div>
                    <div class="stat-num"><asp:Literal ID="litCount" runat="server" /><span>+</span></div>
                    <div class="stat-lbl">Bikes In Stock</div>
                </div>
                <div>
                    <div class="stat-num">8<span>+</span></div>
                    <div class="stat-lbl">Premium Brands</div>
                </div>
                <div>
                    <div class="stat-num">2500<span>+</span></div>
                    <div class="stat-lbl">Happy Riders</div>
                </div>
            </div>
        </div>
    </section>

    <!-- FEATURED BIKES -->
    <section class="section">
        <div class="container">
            <p class="sec-tag">Fresh Arrivals</p>
            <h2 class="sec-title">Featured Bikes</h2>
            <div class="sec-line"></div>
            <p class="sec-sub">Machines built for those who refuse to compromise.</p>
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
            <div style="text-align:center; margin-top:40px;">
                <a href="Bikes.aspx" class="btn btn-outline">View All Bikes &rarr;</a>
            </div>
        </div>
    </section>

    <!-- WHY US -->
    <section class="section section-dark">
        <div class="container">
            <h2 class="sec-title">Why Choose Us?</h2>
            <div class="sec-line"></div>
            <div class="feature-grid" style="margin-top:32px;">
                <div class="feature-box">
                    <div class="feature-icon">&#127942;</div>
                    <h3>Authorized Dealer</h3>
                    <p>Official dealerships for 8+ top brands with full manufacturer warranty.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#128295;</div>
                    <h3>Expert Service</h3>
                    <p>Factory-trained technicians with state-of-the-art workshop.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#128179;</div>
                    <h3>Easy Finance</h3>
                    <p>Flexible EMI options starting at 0% with all major banks.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#127949;</div>
                    <h3>Free Test Ride</h3>
                    <p>Book a test ride on any bike in our showroom. Feel it before you buy.</p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>

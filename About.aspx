<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div style="background:linear-gradient(135deg,#0a0a0a,#1a0005); padding:80px 0; border-bottom:1px solid #2e2e2e;">
        <div class="container" style="text-align:center;">
            <p class="sec-tag">Our Story</p>
            <h1 class="sec-title" style="font-size:3rem;">About Akku Superbikes</h1>
            <div class="sec-line" style="margin-left:auto; margin-right:auto;"></div>
            <p style="color:#888; max-width:600px; margin:0 auto; font-size:1.05rem;">
                Founded in 2010, we have been Bokaro's most trusted destination for premium motorcycles.
            </p>
        </div>
    </div>

    <section class="section">
        <div class="container">
            <div style="display:grid; grid-template-columns:1fr 1fr; gap:60px; align-items:center;">
                <div>
                    <h2 class="sec-title">A Passion For Performance</h2>
                    <div class="sec-line"></div>
                    <p style="color:#aaa; margin-bottom:18px; line-height:1.8;">
                        Akku Superbikes was born from a single obsession: putting the world's finest
                        motorcycles in the hands of riders who demand the best.
                    </p>
                    <p style="color:#aaa; margin-bottom:18px; line-height:1.8;">
                        What started as a small showroom on Sector-4 has grown into India's most
                        comprehensive superbike destination.
                    </p>
                    <p style="color:#aaa; line-height:1.8;">
                        We are authorized dealers for Ducati, Kawasaki, BMW Motorrad, Yamaha, Honda,
                        Suzuki, KTM, and Harley-Davidson.
                    </p>
                </div>
                <div style="background:#1c1c1c; border:1px solid #2e2e2e; border-radius:6px; padding:40px;">
                    <div style="display:grid; grid-template-columns:1fr 1fr; gap:32px; text-align:center;">
                        <div>
                            <div style="font-family:Georgia,serif; font-size:3rem; color:#fff;">14</div>
                            <div style="color:#888; font-size:0.82rem; text-transform:uppercase; letter-spacing:1px;">Years in Business</div>
                        </div>
                        <div>
                            <div style="font-family:Georgia,serif; font-size:3rem; color:#fff;">8+</div>
                            <div style="color:#888; font-size:0.82rem; text-transform:uppercase; letter-spacing:1px;">Premium Brands</div>
                        </div>
                        <div>
                            <div style="font-family:Georgia,serif; font-size:3rem; color:#fff;">2500</div>
                            <div style="color:#888; font-size:0.82rem; text-transform:uppercase; letter-spacing:1px;">Bikes Sold</div>
                        </div>
                        <div>
                            <div style="font-family:Georgia,serif; font-size:3rem; color:#fff;">50+</div>
                            <div style="color:#888; font-size:0.82rem; text-transform:uppercase; letter-spacing:1px;">Expert Staff</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section section-dark">
        <div class="container">
            <h2 class="sec-title" style="text-align:center;">Authorized Brands</h2>
            <div class="sec-line" style="margin-left:auto; margin-right:auto;"></div>
            <div class="brand-grid">
                <div class="brand-box">Ducati</div>
                <div class="brand-box">Kawasaki</div>
                <div class="brand-box">BMW Motorrad</div>
                <div class="brand-box">Yamaha</div>
                <div class="brand-box">Honda</div>
                <div class="brand-box">Suzuki</div>
                <div class="brand-box">KTM</div>
                <div class="brand-box">Harley-Davidson</div>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <h2 class="sec-title" style="text-align:center;">Our Services</h2>
            <div class="sec-line" style="margin-left:auto; margin-right:auto;"></div>
            <div class="feature-grid" style="margin-top:32px;">
                <div class="feature-box">
                    <div class="feature-icon">&#127949;</div>
                    <h3>Sales</h3>
                    <p>New bikes, used bikes, and pre-booked models with expert guidance.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#128295;</div>
                    <h3>Workshop</h3>
                    <p>Factory-certified service bay with genuine spare parts.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#128179;</div>
                    <h3>Finance</h3>
                    <p>Tie-ups with 15+ banks for the best EMI rates.</p>
                </div>
                <div class="feature-box">
                    <div class="feature-icon">&#128737;</div>
                    <h3>Insurance</h3>
                    <p>Comprehensive bike insurance processed on delivery day.</p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>

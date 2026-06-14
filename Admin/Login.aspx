<%@ Page Title="Admin Login" Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="AdminLogin" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8" />
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<title>Admin Login - Akku Superbikes</title>
<style>
* { box-sizing:border-box; margin:0; padding:0; }
body {
    min-height:100vh;
    background:#0a0a0a;
    display:flex;
    align-items:center;
    justify-content:center;
    font-family:'Segoe UI',Arial,sans-serif;
}
.wrap { width:100%; max-width:420px; padding:20px; }
.logo { text-align:center; margin-bottom:32px; }
.logo .bolt { font-size:3.5rem; color:#e8001d; display:block; }
.logo h1 { color:#fff; font-size:1.7rem; font-family:Georgia,serif; margin-top:8px; }
.logo p { color:#e8001d; font-size:0.72rem; letter-spacing:4px; text-transform:uppercase; margin-top:4px; }
.card {
    background:#1c1c1c;
    border:1px solid #2e2e2e;
    border-top:3px solid #e8001d;
    border-radius:8px;
    padding:36px;
}
.card h2 { color:#fff; text-align:center; margin-bottom:28px; font-size:1.2rem; font-weight:600; }
.field { margin-bottom:20px; }
.field label { display:block; color:#888; font-size:0.75rem; text-transform:uppercase; letter-spacing:1px; margin-bottom:7px; }
.field input {
    width:100%;
    background:#0a0a0a;
    color:#e0e0e0;
    border:1px solid #2e2e2e;
    border-radius:5px;
    padding:13px 16px;
    font-size:1rem;
    font-family:'Segoe UI',Arial,sans-serif;
}
.field input:focus { outline:none; border-color:#e8001d; }
.btn {
    width:100%;
    background:#e8001d;
    color:#fff;
    border:none;
    border-radius:5px;
    padding:14px;
    font-size:1rem;
    font-weight:700;
    cursor:pointer;
    margin-top:6px;
    letter-spacing:0.5px;
}
.btn:hover { background:#b0001a; }
.err {
    background:rgba(232,0,29,0.1);
    color:#ff6b6b;
    border:1px solid rgba(232,0,29,0.3);
    border-radius:5px;
    padding:12px 16px;
    margin-bottom:20px;
    font-size:0.9rem;
    font-weight:600;
    text-align:center;
}
.val-error { color:#ff6b6b; font-size:0.78rem; margin-top:4px; display:block; }
.back { text-align:center; margin-top:18px; }
.back a { color:#555; font-size:0.82rem; text-decoration:none; }
.back a:hover { color:#e8001d; }
</style>
</head>
<body>
<div class="wrap">

    <div class="logo">
        <span class="bolt">&#9889;</span>
        <h1>Akku Superbikes</h1>
        <p>Admin Portal</p>
    </div>

    <div class="card">
        <h2>Sign In to Dashboard</h2>

        <asp:Panel ID="pnlError" runat="server" Visible="false">
            <div class="err">&#10008; Invalid username or password.</div>
        </asp:Panel>

        <div class="field">
            <label>Username</label>
            <asp:TextBox ID="txtUsername" runat="server" placeholder="Enter username" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtUsername"
                ErrorMessage="Username required" CssClass="val-error" Display="Dynamic" />
        </div>

        <div class="field">
            <label>Password</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter password" />
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPassword"
                ErrorMessage="Password required" CssClass="val-error" Display="Dynamic" />
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Login to Dashboard"
            CssClass="btn" OnClick="btnLogin_Click" />
    </div>

    <div class="back">
        <a href="../Default.aspx">&#8592; Back to Website</a>
    </div>

</div>
</body>
</html>

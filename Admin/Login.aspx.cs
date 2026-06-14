using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

public partial class AdminLogin : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["AdminID"] != null)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        if (!Page.IsValid) return;

        string username = txtUsername.Text.Trim();
        string password = txtPassword.Text;
        string hash = HashPassword(password);

        SqlParameter[] p = new SqlParameter[2];
        p[0] = new SqlParameter("@Username", username);
        p[1] = new SqlParameter("@Hash", hash);

        string sql = "SELECT AdminID, FullName FROM AdminUsers WHERE Username = @Username AND PasswordHash = @Hash AND IsActive = 1";
        DataTable dt = DBHelper.GetDataTable(sql, CommandType.Text, p);

        if (dt.Rows.Count > 0)
        {
            Session["AdminID"]   = dt.Rows[0]["AdminID"].ToString();
            Session["AdminName"] = dt.Rows[0]["FullName"].ToString();
            Response.Redirect("Dashboard.aspx");
        }
        else
        {
            pnlError.Visible = true;
        }
    }

    private string HashPassword(string input)
    {
        using (SHA256 sha = SHA256.Create())
        {
            byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(input));
            StringBuilder sb = new StringBuilder();
            foreach (byte b in bytes)
                sb.Append(b.ToString("x2"));
            return sb.ToString();
        }
    }
}

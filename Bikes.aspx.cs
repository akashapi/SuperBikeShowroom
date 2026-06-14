using System;
using System.Collections.Generic;
using System.Web.UI;

public partial class Bikes : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBikes("", "", "");
        }
    }

    private void LoadBikes(string category, string minPrice, string maxPrice)
    {
        List<Bike> bikes = Bike.GetAllFiltered(category, minPrice, maxPrice);
        rptBikes.DataSource = bikes;
        rptBikes.DataBind();
        litCount.Text = bikes.Count.ToString();
        pnlNoBikes.Visible = (bikes.Count == 0);
    }

    protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
    {
        ApplyFilters();
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        ApplyFilters();
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        ddlCategory.SelectedIndex = 0;
        txtMin.Text = "";
        txtMax.Text = "";
        LoadBikes("", "", "");
    }

    private void ApplyFilters()
    {
        LoadBikes(ddlCategory.SelectedValue, txtMin.Text, txtMax.Text);
    }
}

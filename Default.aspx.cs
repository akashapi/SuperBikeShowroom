using System;
using System.Collections.Generic;
using System.Web.UI;

public partial class _Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadBikes();
        }
    }

    private void LoadBikes()
    {
        List<Bike> bikes = Bike.GetAll();
        int take = bikes.Count > 6 ? 6 : bikes.Count;
        rptBikes.DataSource = bikes.GetRange(0, take);
        rptBikes.DataBind();
        litCount.Text = bikes.Count.ToString();
    }
}

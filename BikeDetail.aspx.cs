using System;
using System.Web.UI;

public partial class BikeDetail : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int bikeId = 0;
            if (int.TryParse(Request.QueryString["id"], out bikeId))
            {
                LoadBike(bikeId);
            }
            else
            {
                pnlNotFound.Visible = true;
            }
        }
    }

    private void LoadBike(int bikeId)
    {
        Bike bike = Bike.GetByID(bikeId);
        if (bike == null)
        {
            pnlNotFound.Visible = true;
            return;
        }
        Page.Title = bike.BikeName + " - Thunder Road Superbikes";
        litBreadcrumb.Text = bike.BikeName;
        imgBike.ImageUrl = bike.ImageUrl;
        imgBike.AlternateText = bike.BikeName;
        litBrand.Text = bike.Brand;
        litCategory.Text = bike.Category;
        litBikeName.Text = bike.BikeName;
        litPrice.Text = bike.FormattedPrice;
        litYear.Text = bike.Year.ToString();
        litEngine.Text = bike.EngineCC.ToString();
        litTopSpeed.Text = bike.TopSpeed.ToString();
        litColor.Text = bike.Color;
        litStock.Text = bike.StockQty.ToString();
        litDesc.Text = bike.Description;
        hlTestRide.NavigateUrl = "BookTestDrive.aspx?bikeId=" + bike.BikeID.ToString();
        pnlDetail.Visible = true;
    }
}

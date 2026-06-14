using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;

public class Bike
{
    public int BikeID { get; set; }
    public string BikeName { get; set; }
    public string Brand { get; set; }
    public string Model { get; set; }
    public int Year { get; set; }
    public decimal Price { get; set; }
    public int EngineCC { get; set; }
    public int TopSpeed { get; set; }
    public string Color { get; set; }
    public string Description { get; set; }
    public string ImageUrl { get; set; }
    public int StockQty { get; set; }
    public bool IsAvailable { get; set; }
    public string Category { get; set; }

    public string FormattedPrice
    {
        get { return "Rs." + string.Format("{0:N0}", Price); }
    }

    public static List<Bike> GetAll()
    {
        List<Bike> bikes = new List<Bike>();
        string sql = "SELECT BikeID, BikeName, Brand, Model, Year, Price, EngineCC, TopSpeed, Color, Description, ImageUrl, StockQty, IsAvailable, Category FROM Bikes WHERE IsAvailable = 1 ORDER BY BikeName";
        DataTable dt = DBHelper.GetDataTable(sql);
        foreach (DataRow row in dt.Rows)
        {
            bikes.Add(MapRow(row));
        }
        return bikes;
    }

    public static List<Bike> GetAllFiltered(string category, string minPrice, string maxPrice)
    {
        List<Bike> bikes = new List<Bike>();

        string sql = "SELECT BikeID, BikeName, Brand, Model, Year, Price, EngineCC, TopSpeed, Color, Description, ImageUrl, StockQty, IsAvailable, Category FROM Bikes WHERE IsAvailable = 1";

        if (!string.IsNullOrEmpty(category))
        {
            sql = sql + " AND Category = '" + category.Replace("'", "") + "'";
        }

        decimal minVal;
        decimal maxVal;

        if (!string.IsNullOrEmpty(minPrice) && decimal.TryParse(minPrice, out minVal))
        {
            sql = sql + " AND Price >= " + minVal;
        }

        if (!string.IsNullOrEmpty(maxPrice) && decimal.TryParse(maxPrice, out maxVal))
        {
            sql = sql + " AND Price <= " + maxVal;
        }

        sql = sql + " ORDER BY BikeName";

        DataTable dt = DBHelper.GetDataTable(sql);
        foreach (DataRow row in dt.Rows)
        {
            bikes.Add(MapRow(row));
        }
        return bikes;
    }

    public static Bike GetByID(int bikeID)
    {
        SqlParameter[] p = new SqlParameter[1];
        p[0] = new SqlParameter("@BikeID", bikeID);
        DataTable dt = DBHelper.GetDataTable("SELECT * FROM Bikes WHERE BikeID = @BikeID", CommandType.Text, p);
        if (dt.Rows.Count > 0)
        {
            return MapRow(dt.Rows[0]);
        }
        return null;
    }

    public static bool SaveContactMessage(string fullName, string email, string phone, string subject, string message)
    {
        SqlParameter[] p = new SqlParameter[5];
        p[0] = new SqlParameter("@FullName", fullName);
        p[1] = new SqlParameter("@Email", email);
        p[2] = new SqlParameter("@Phone", string.IsNullOrEmpty(phone) ? (object)DBNull.Value : phone);
        p[3] = new SqlParameter("@Subject", subject);
        p[4] = new SqlParameter("@Message", message);

        string sql = "INSERT INTO ContactMessages (FullName, Email, Phone, Subject, Message) VALUES (@FullName, @Email, @Phone, @Subject, @Message)";
        int rows = DBHelper.ExecuteNonQuery(sql, CommandType.Text, p);
        return rows > 0;
    }

    public static bool BookTestDrive(string fullName, string email, string phone, int bikeID, DateTime bookingDate, string timeSlot, string notes)
    {
        // Check if customer exists
        SqlParameter[] checkP = new SqlParameter[1];
        checkP[0] = new SqlParameter("@Email", email);
        object existing = DBHelper.ExecuteScalar("SELECT CustomerID FROM Customers WHERE Email = @Email", CommandType.Text, checkP);

        int customerID;

        if (existing == null || existing == DBNull.Value)
        {
            SqlParameter[] insP = new SqlParameter[3];
            insP[0] = new SqlParameter("@FullName", fullName);
            insP[1] = new SqlParameter("@Email", email);
            insP[2] = new SqlParameter("@Phone", phone);
            object newID = DBHelper.ExecuteScalar("INSERT INTO Customers (FullName, Email, Phone) OUTPUT INSERTED.CustomerID VALUES (@FullName, @Email, @Phone)", CommandType.Text, insP);
            customerID = Convert.ToInt32(newID);
        }
        else
        {
            customerID = Convert.ToInt32(existing);
        }

        SqlParameter[] bookP = new SqlParameter[5];
        bookP[0] = new SqlParameter("@CustomerID", customerID);
        bookP[1] = new SqlParameter("@BikeID", bikeID);
        bookP[2] = new SqlParameter("@BookingDate", bookingDate);
        bookP[3] = new SqlParameter("@TimeSlot", timeSlot);
        bookP[4] = new SqlParameter("@Notes", string.IsNullOrEmpty(notes) ? (object)DBNull.Value : notes);

        string bookSql = "INSERT INTO TestDriveBookings (CustomerID, BikeID, BookingDate, TimeSlot, Notes) VALUES (@CustomerID, @BikeID, @BookingDate, @TimeSlot, @Notes)";
        int rows = DBHelper.ExecuteNonQuery(bookSql, CommandType.Text, bookP);
        return rows > 0;
    }

    private static Bike MapRow(DataRow row)
    {
        Bike b = new Bike();
        b.BikeID = Convert.ToInt32(row["BikeID"]);
        b.BikeName = row["BikeName"].ToString();
        b.Brand = row["Brand"].ToString();
        b.Model = row["Model"].ToString();
        b.Year = Convert.ToInt32(row["Year"]);
        b.Price = Convert.ToDecimal(row["Price"]);
        b.EngineCC = Convert.ToInt32(row["EngineCC"]);
        b.TopSpeed = Convert.ToInt32(row["TopSpeed"]);
        b.Color = row["Color"].ToString();
        b.Description = row["Description"].ToString();
        b.ImageUrl = row["ImageUrl"].ToString();
        b.StockQty = Convert.ToInt32(row["StockQty"]);
        b.IsAvailable = Convert.ToBoolean(row["IsAvailable"]);
        b.Category = row["Category"].ToString();
        return b;
    }
}

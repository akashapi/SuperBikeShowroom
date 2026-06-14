using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public static class DBHelper
{
    private static string GetConn()
    {
        return ConfigurationManager.ConnectionStrings["SuperBikeDB"].ConnectionString;
    }

    public static DataTable GetDataTable(string sql, CommandType cmdType, SqlParameter[] parameters)
    {
        DataTable dt = new DataTable();
        using (SqlConnection conn = new SqlConnection(GetConn()))
        {
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.CommandType = cmdType;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
        }
        return dt;
    }

    public static DataTable GetDataTable(string sql)
    {
        return GetDataTable(sql, CommandType.Text, null);
    }

    public static object ExecuteScalar(string sql, CommandType cmdType, SqlParameter[] parameters)
    {
        using (SqlConnection conn = new SqlConnection(GetConn()))
        {
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.CommandType = cmdType;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                conn.Open();
                return cmd.ExecuteScalar();
            }
        }
    }

    public static object ExecuteScalar(string sql)
    {
        return ExecuteScalar(sql, CommandType.Text, null);
    }

    public static int ExecuteNonQuery(string sql, CommandType cmdType, SqlParameter[] parameters)
    {
        using (SqlConnection conn = new SqlConnection(GetConn()))
        {
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.CommandType = cmdType;
                if (parameters != null)
                {
                    cmd.Parameters.AddRange(parameters);
                }
                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }
    }
}

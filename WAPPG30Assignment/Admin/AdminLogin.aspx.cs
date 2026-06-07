using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WAPPG30Assignment.Admin
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            try
            {
                con.Open();

                string query = @"SELECT * FROM Admins
                                 WHERE Email=@Email
                                 AND Password=@Password";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Email", txtAdminEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtAdminPassword.Text);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                sda.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    Session["AdminID"] = dt.Rows[0]["AdminID"].ToString();
                    Session["AdminName"] = dt.Rows[0]["FullName"].ToString();

                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid Admin Login')</script>");
                }

                con.Close();
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "')</script>");
            }
        }
    }
}
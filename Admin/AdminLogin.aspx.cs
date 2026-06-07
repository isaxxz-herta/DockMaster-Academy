using System;
using System.Data.SqlClient;
using System.Configuration;

namespace WAPPG30Assignment.Admin
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                Response.Redirect("~/Member/MemberDashboard.aspx");
            }

            if (Session["AdminID"] != null)
            {
                Response.Redirect("~/Admin/AdminDashboard.aspx");
            }
        }
        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string query = "SELECT UserID, FullName, RoleID FROM Users WHERE Email=@Email AND Password=@Password AND RoleID=1";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    Session["AdminID"] = reader["UserID"].ToString();
                    Session["AdminName"] = reader["FullName"].ToString();
                    Session["RoleID"] = reader["RoleID"].ToString();

                    Response.Redirect("~/Admin/AdminDashboard.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid Admin Credentials.');</script>");
                }
            }
        }

    }
}
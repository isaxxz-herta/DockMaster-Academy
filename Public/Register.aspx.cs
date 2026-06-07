using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


namespace WAPPG30Assignment.Public
{
    public partial class Register : System.Web.UI.Page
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

        protected void btnRegister_Click1(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";

                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                int emailExists = (int)checkCmd.ExecuteScalar();

                if (emailExists > 0)
                {
                    Response.Write("<script>alert('Email already exists.');</script>");
                    return;
                }

                string insertQuery = @"INSERT INTO Users(FullName, Email, Password, PhoneNumber, RoleID) VALUES (@FullName, @Email, @Password, @PhoneNumber, @RoleID)";

                SqlCommand cmd = new SqlCommand(insertQuery, con);

                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);
                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text);
                cmd.Parameters.AddWithValue("@RoleID", 2);

                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('Registration Successful.'); window.location='Login.aspx';</script>");
            }
        }
    }
}
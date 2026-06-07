using System;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

namespace WAPPG30Assignment.Member
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT FullName, Email, PhoneNumber, ProfileImage FROM Users WHERE UserID=@UserID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtFullName.Text = reader["FullName"].ToString();

                    txtEmail.Text = reader["Email"].ToString();

                    txtPhoneNumber.Text = reader["PhoneNumber"].ToString();

                    if (reader["ProfileImage"] != DBNull.Value)
                    {
                        imgProfile.ImageUrl = reader["ProfileImage"].ToString();
                    }
                }
            }
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            string imagePath = null;

            if (fuProfileImage.HasFile)
            {
                string fileName = Path.GetFileName(fuProfileImage.FileName);

                imagePath = "~/Images/ProfileImages/" + fileName;

                fuProfileImage.SaveAs(Server.MapPath(imagePath));
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query;

                if (imagePath != null)
                {
                    query = "UPDATE Users SET FullName=@FullName, Email=@Email, PhoneNumber=@PhoneNumber, ProfileImage=@ProfileImage WHERE UserID=@UserID";
                }
                else
                {
                    query = "UPDATE Users SET FullName=@FullName, Email=@Email, PhoneNumber=@PhoneNumber WHERE UserID=@UserID";
                }

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);

                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                if (imagePath != null)
                {
                    cmd.Parameters.AddWithValue("@ProfileImage", imagePath);
                }

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Profile updated successfully.";

            LoadProfile();
        }

    }
}
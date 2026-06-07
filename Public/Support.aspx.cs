using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Public
{
    public partial class Support : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSubmitFeedback_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Feedback (UserID, CourseID, FeedbackMessage, FeedbackDate) VALUES (@UserID, @CourseID, @FeedbackMessage, @FeedbackDate)";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                cmd.Parameters.AddWithValue("@CourseID", DBNull.Value);

                cmd.Parameters.AddWithValue("@FeedbackMessage", txtMessage.Text);

                cmd.Parameters.AddWithValue("@FeedbackDate", DateTime.Now);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "Feedback submitted successfully.";

            txtMessage.Text = "";
        }
    }
}
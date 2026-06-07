using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Member
{
    public partial class Achievements : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadAchievements();
            }
        }

        private void LoadAchievements()
        {
            DataTable dt = new DataTable();

            dt.Columns.Add("AchievementTitle");

            dt.Columns.Add("AchievementDescription");

            dt.Columns.Add("DateEarned");

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                string enrollmentQuery = "SELECT COUNT(*) FROM Enrollments WHERE UserID=@UserID";

                SqlCommand enrollmentCmd = new SqlCommand(enrollmentQuery, con);

                enrollmentCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                int enrollmentCount = Convert.ToInt32(enrollmentCmd.ExecuteScalar());

                if (enrollmentCount >= 1)
                {
                    dt.Rows.Add(
                        "First Enrollment",
                        "Successfully enrolled into your first course.",
                        DateTime.Now.ToShortDateString()
                    );
                }

                string assessmentQuery = "SELECT COUNT(*) FROM AssessmentAttempts WHERE UserID=@UserID";

                SqlCommand assessmentCmd = new SqlCommand(assessmentQuery, con);

                assessmentCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                int assessmentCount = Convert.ToInt32(assessmentCmd.ExecuteScalar());

                if (assessmentCount >= 1)
                {
                    dt.Rows.Add(
                        "Assessment Explorer",
                        "Completed your first assessment.",
                        DateTime.Now.ToShortDateString()
                    );
                }

                string certificateQuery = "SELECT COUNT(*) FROM Certificates WHERE UserID=@UserID";

                SqlCommand certificateCmd = new SqlCommand(certificateQuery, con);

                certificateCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                int certificateCount = Convert.ToInt32(certificateCmd.ExecuteScalar());

                if (certificateCount >= 1)
                {
                    dt.Rows.Add(
                        "Certified Learner",
                        "Earned your first certificate.",
                        DateTime.Now.ToShortDateString()
                    );
                }

                if (assessmentCount >= 5)
                {
                    dt.Rows.Add(
                        "Assessment Master",
                        "Completed 5 assessments.",
                        DateTime.Now.ToShortDateString()
                    );
                }
            }

            gvAchievements.DataSource = dt;

            gvAchievements.DataBind();
        }
    }
}
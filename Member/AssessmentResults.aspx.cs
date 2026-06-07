using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Member
{
    public partial class AssessmentResults : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadResults();
            }
        }

        private void LoadResults()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Assessments.AssessmentTitle, AssessmentAttempts.Score, AssessmentAttempts.TotalMarks, AssessmentAttempts.AttemptStatus, AssessmentAttempts.AttemptDate FROM AssessmentAttempts INNER JOIN Assessments ON AssessmentAttempts.AssessmentID = Assessments.AssessmentID WHERE AssessmentAttempts.UserID=@UserID ORDER BY AssessmentAttempts.AttemptDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvResults.DataSource = dt;

                gvResults.DataBind();
            }
        }

        protected void gvResults_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}
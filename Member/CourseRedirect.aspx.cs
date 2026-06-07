using System;
using System.Configuration;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Member
{
    public partial class CourseRedirect : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (Request.QueryString["CourseID"] == null)
            {
                Response.Redirect("~/Member/MyCourses.aspx");
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT TOP 1 LessonID FROM Lessons WHERE CourseID=@CourseID ORDER BY LessonOrder ASC";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@CourseID", Request.QueryString["CourseID"]);

                con.Open();

                object lessonID = cmd.ExecuteScalar();

                if (lessonID != null)
                {
                    Response.Redirect("~/Member/LearningPage.aspx?LessonID=" + lessonID.ToString());
                }
                else
                {
                    Response.Write("<script>alert('No lessons available for this course yet.'); window.location='/Member/MyCourses.aspx';</script>");
                }
            }
        }
    }
}
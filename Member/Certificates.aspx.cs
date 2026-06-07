using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Member
{
    public partial class Certificates : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadCertificates();
            }
        }

        private void LoadCertificates()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT Certificates.CertificateCode, Courses.CourseTitle, Certificates.IssueDate FROM Certificates INNER JOIN Courses ON Certificates.CourseID = Courses.CourseID WHERE Certificates.UserID=@UserID ORDER BY Certificates.IssueDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvCertificates.DataSource = dt;

                gvCertificates.DataBind();
            }
        }

        protected void gvCertificates_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}
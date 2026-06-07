using System;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace WAPPG30Assignment.Member
{
    public partial class AssessmentPage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null || Session["RoleID"].ToString() != "2")
            {
                Response.Redirect("~/Public/Login.aspx");
            }

            if (Request.QueryString["AssessmentID"] == null)
            {
                Response.Redirect("~/Member/MyCourses.aspx");
            }

            if (!IsPostBack)
            {
                LoadAssessment();
                LoadQuestions();
            }
        }

        private void LoadAssessment()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT AssessmentTitle, AssessmentDescription, TimeLimitMinutes FROM Assessments WHERE AssessmentID=@AssessmentID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", Request.QueryString["AssessmentID"]);

                con.Open();

                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblAssessmentTitle.Text = reader["AssessmentTitle"].ToString();

                    lblAssessmentDescription.Text = reader["AssessmentDescription"].ToString();

                    lblTimer.Text = "Time Limit: " + reader["TimeLimitMinutes"].ToString() + " Minutes";
                }
            }
        }

        private void LoadQuestions()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT QuestionID, QuestionText, OptionA, OptionB, OptionC, OptionD FROM Questions WHERE AssessmentID=@AssessmentID ORDER BY QuestionOrder ASC";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@AssessmentID", Request.QueryString["AssessmentID"]);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                rptQuestions.DataSource = dt;

                rptQuestions.DataBind();
            }
        }

        protected void rptQuestions_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                RadioButtonList rblAnswers = (RadioButtonList)e.Item.FindControl("rblAnswers");

                DataRowView row = (DataRowView)e.Item.DataItem;

                rblAnswers.Items.Add(new ListItem(row["OptionA"].ToString(), "A"));
                rblAnswers.Items.Add(new ListItem(row["OptionB"].ToString(), "B"));
                rblAnswers.Items.Add(new ListItem(row["OptionC"].ToString(), "C"));
                rblAnswers.Items.Add(new ListItem(row["OptionD"].ToString(), "D"));
            }
        }

        protected void btnSubmitAssessment_Click(object sender, EventArgs e)
        {
            int totalScore = 0;

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                foreach (RepeaterItem item in rptQuestions.Items)
                {
                    HiddenField hfQuestionID = (HiddenField)item.FindControl("hfQuestionID");

                    RadioButtonList rblAnswers = (RadioButtonList)item.FindControl("rblAnswers");

                    int questionID = Convert.ToInt32(hfQuestionID.Value);

                    string selectedAnswer = rblAnswers.SelectedValue;

                    string query = "SELECT CorrectAnswer, Marks FROM Questions WHERE QuestionID=@QuestionID";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@QuestionID", questionID);

                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        string correctAnswer = reader["CorrectAnswer"].ToString();

                        int marks = Convert.ToInt32(reader["Marks"]);

                        if (selectedAnswer == correctAnswer)
                        {
                            totalScore += marks;
                        }
                    }

                    reader.Close();
                }

                string assessmentQuery = "SELECT PassingMarks FROM Assessments WHERE AssessmentID=@AssessmentID";

                SqlCommand assessmentCmd = new SqlCommand(assessmentQuery, con);

                assessmentCmd.Parameters.AddWithValue("@AssessmentID", Request.QueryString["AssessmentID"]);

                int passingMarks = Convert.ToInt32(assessmentCmd.ExecuteScalar());

                string resultStatus = totalScore >= passingMarks ? "Passed" : "Failed";

                string insertQuery = "INSERT INTO AssessmentAttempts (UserID, AssessmentID, Score, TotalMarks, AttemptDate, AttemptStatus) VALUES (@UserID, @AssessmentID, @Score, @TotalMarks, @AttemptDate, @AttemptStatus)";

                SqlCommand insertCmd = new SqlCommand(insertQuery, con);

                insertCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                insertCmd.Parameters.AddWithValue("@AssessmentID", Request.QueryString["AssessmentID"]);
                insertCmd.Parameters.AddWithValue("@Score", totalScore);
                insertCmd.Parameters.AddWithValue("@TotalMarks", 100);
                insertCmd.Parameters.AddWithValue("@AttemptDate", DateTime.Now);
                insertCmd.Parameters.AddWithValue("@AttemptStatus", resultStatus);

                insertCmd.ExecuteNonQuery();

                Session["LatestScore"] = totalScore;

                Session["LatestResult"] = resultStatus;

                Response.Redirect("~/Member/AssessmentResults.aspx");

                if (resultStatus == "Passed")
                {
                    string courseQuery = "SELECT Lessons.CourseID FROM Assessments INNER JOIN Lessons ON Assessments.LessonID = Lessons.LessonID WHERE Assessments.AssessmentID=@AssessmentID";

                    SqlCommand courseCmd = new SqlCommand(courseQuery, con);

                    courseCmd.Parameters.AddWithValue("@AssessmentID", Request.QueryString["AssessmentID"]);

                    int courseID = Convert.ToInt32(courseCmd.ExecuteScalar());

                    string checkCertificateQuery = "SELECT COUNT(*) FROM Certificates WHERE UserID=@UserID AND CourseID=@CourseID";

                    SqlCommand checkCertificateCmd = new SqlCommand(checkCertificateQuery, con);

                    checkCertificateCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                    checkCertificateCmd.Parameters.AddWithValue("@CourseID", courseID);

                    int certificateExists = (int)checkCertificateCmd.ExecuteScalar();

                    if (certificateExists == 0)
                    {
                        string certificateCode = "CERT-" + Guid.NewGuid().ToString().Substring(0, 8).ToUpper();

                        string certificateInsertQuery = "INSERT INTO Certificates (UserID, CourseID, CertificateCode, IssueDate) VALUES (@UserID, @CourseID, @CertificateCode, @IssueDate)";

                        SqlCommand certificateCmd = new SqlCommand(certificateInsertQuery, con);

                        certificateCmd.Parameters.AddWithValue("@UserID", Session["UserID"]);
                        certificateCmd.Parameters.AddWithValue("@CourseID", courseID);
                        certificateCmd.Parameters.AddWithValue("@CertificateCode", certificateCode);
                        certificateCmd.Parameters.AddWithValue("@IssueDate", DateTime.Now);

                        certificateCmd.ExecuteNonQuery();
                    }
                }
            }
        }
    }
}
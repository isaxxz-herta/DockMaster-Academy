using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WAPPG30Assignment.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null || Session["RoleID"].ToString() != "1")
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
            }

            if (!IsPostBack)
            {
                LoadUsers();
            }
        }

        private void LoadUsers()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT UserID, FullName, Email, PhoneNumber, RoleID FROM Users";

                SqlCommand cmd = new SqlCommand(query, con);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                gvUsers.DataSource = dt;

                gvUsers.DataBind();
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            if (ViewState["UserID"] == null)
            {
                lblStatus.Text = "Please select a user first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "UPDATE Users SET FullName=@FullName, Email=@Email, PhoneNumber=@PhoneNumber, RoleID=@RoleID WHERE UserID=@UserID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@FullName", txtFullName.Text);

                cmd.Parameters.AddWithValue("@Email", txtEmail.Text);

                cmd.Parameters.AddWithValue("@PhoneNumber", txtPhoneNumber.Text);

                cmd.Parameters.AddWithValue("@RoleID", ddlRole.SelectedValue);

                cmd.Parameters.AddWithValue("@UserID", ViewState["UserID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "User updated successfully.";

            LoadUsers();
        }

        protected void btnDeleteUser_Click(object sender, EventArgs e)
        {
            if (ViewState["UserID"] == null)
            {
                lblStatus.Text = "Please select a user first.";
                return;
            }

            string connectionString = ConfigurationManager.ConnectionStrings["DockMasterDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Users WHERE UserID=@UserID";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@UserID", ViewState["UserID"]);

                con.Open();

                cmd.ExecuteNonQuery();
            }

            lblStatus.Text = "User deleted successfully.";

            LoadUsers();

            btnClear_Click(sender, e);
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtFullName.Text = "";

            txtEmail.Text = "";

            txtPhoneNumber.Text = "";

            ddlRole.SelectedIndex = 0;

            ViewState["UserID"] = null;

            lblStatus.Text = "";
        }

        protected void gvUsers_SelectedIndexChanged(object sender, EventArgs e)
        {
            GridViewRow row = gvUsers.SelectedRow;

            txtFullName.Text = row.Cells[1].Text;

            txtEmail.Text = row.Cells[2].Text;

            txtPhoneNumber.Text = row.Cells[3].Text;

            ddlRole.SelectedValue = row.Cells[4].Text;

            ViewState["UserID"] = gvUsers.DataKeys[row.RowIndex].Value.ToString();
        }
    }
}
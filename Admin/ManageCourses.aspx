<%@ Page Title="Manage Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageCourses.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">
            <div class="dashboard-hero-content">

                <h1>Manage Courses</h1>

                <p>
                    Manage available courses in the platform.
                </p>

            </div>
        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>
                    <h2>Course Information</h2>
                    <p>
                        Add, update, or delete courses from the learning platform.
                    </p>
                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblCourseTitle" runat="server" Text="Course Title"></asp:Label>

                    <asp:TextBox ID="txtCourseTitle"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvCourseTitle"
                        runat="server"
                        ControlToValidate="txtCourseTitle"
                        Display="Dynamic"
                        ErrorMessage="Course Title is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblInstructor" runat="server" Text="Instructor Name"></asp:Label>

                    <asp:TextBox ID="txtInstructorName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvInstructorName"
                        runat="server"
                        ControlToValidate="txtInstructorName"
                        Display="Dynamic"
                        ErrorMessage="Instructor Name is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblDescription"
                    runat="server"
                    Text="Course Description">
                </asp:Label>

                <asp:TextBox ID="txtCourseDescription"
                    runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine">
                </asp:TextBox>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblDifficulty"
                        runat="server"
                        Text="Difficulty Level">
                    </asp:Label>

                    <asp:DropDownList ID="ddlDifficultyLevel"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem>Beginner</asp:ListItem>
                        <asp:ListItem>Intermediate</asp:ListItem>
                        <asp:ListItem>Advanced</asp:ListItem>

                    </asp:DropDownList>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblEstimatedDuration"
                        runat="server"
                        Text="Estimated Duration">
                    </asp:Label>

                    <asp:TextBox ID="txtEstimatedDuration"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblThumbnailImage"
                        runat="server"
                        Text="Thumbnail Image">
                    </asp:Label>

                    <div class="file-upload-container">

                        <asp:FileUpload ID="fuThumbnail"
                            runat="server" />

                    </div>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblPublishStatus"
                        runat="server"
                        Text="Publish Status">
                    </asp:Label>

                    <asp:DropDownList ID="ddlPublishStatus"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem>Published</asp:ListItem>
                        <asp:ListItem>Draft</asp:ListItem>

                    </asp:DropDownList>

                </div>

            </div>

            <div class="btn-row">

                <asp:Button ID="btnAddCourse"
                    runat="server"
                    Text="Add Course"
                    CssClass="primary-action-btn"
                    OnClick="btnAddCourse_Click" />

                <asp:Button ID="btnUpdateCourse"
                    runat="server"
                    Text="Update Course"
                    CssClass="secondary-action-btn"
                    OnClick="btnUpdateCourse_Click" />

                <asp:Button ID="btnDeleteCourse"
                    runat="server"
                    Text="Delete Course"
                    CssClass="danger-action-btn"
                    OnClick="btnDeleteCourse_Click" />

                <asp:Button ID="btnClear"
                    runat="server"
                    Text="Clear"
                    CssClass="secondary-action-btn"
                    OnClick="btnClear_Click" />

            </div>

            <div style="margin-top: 24px;">

                <asp:Label ID="lblStatus"
                    runat="server"
                    CssClass="notification-info">
                </asp:Label>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>
                    <h2>Course List</h2>

                    <p>
                        View and manage all existing courses.
                    </p>
                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvCourses"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    DataKeyNames="CourseID"
                    GridLines="None"
                    OnSelectedIndexChanged="gvCourses_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField DataField="CourseID" HeaderText="Course ID" />

                        <asp:BoundField DataField="CourseTitle" HeaderText="Title" />

                        <asp:BoundField DataField="InstructorName" HeaderText="Instructor" />

                        <asp:BoundField DataField="DifficultyLevel" HeaderText="Difficulty" />

                        <asp:BoundField DataField="EstimatedDuration" HeaderText="Duration" />

                        <asp:BoundField DataField="PublishStatus" HeaderText="Status" />

                        <asp:CommandField ShowSelectButton="True" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
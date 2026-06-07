<%@ Page Title="My Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="WAPPG30Assignment.Member.MyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    My Courses
                </h1>

                <p>
                    View and continue your enrolled courses.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Enrolled Courses
                    </h2>

                    <p>
                        Continue learning and track your enrolled course progress.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvMyCourses"
                    runat="server"
                    CssClass="gridview"
                    GridLines="None"
                    AutoGenerateColumns="False"
                    OnSelectedIndexChanged="gvMyCourses_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField 
                            DataField="CourseTitle" 
                            HeaderText="Course Title" />

                        <asp:BoundField 
                            DataField="InstructorName" 
                            HeaderText="Instructor" />

                        <asp:BoundField 
                            DataField="DifficultyLevel" 
                            HeaderText="Difficulty" />

                        <asp:BoundField 
                            DataField="EnrollmentDate" 
                            HeaderText="Enrollment" />

                        <asp:BoundField 
                            DataField="EnrollmentStatus" 
                            HeaderText="Status" />

                        <asp:HyperLinkField 
                            DataNavigateUrlFields="CourseID"
                            DataNavigateUrlFormatString="~/Member/CourseRedirect.aspx?CourseID={0}"
                            Text="Continue Learning" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
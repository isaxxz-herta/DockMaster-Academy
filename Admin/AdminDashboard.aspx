<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="WAPPG30Assignment.Admin.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">
            <div class="dashboard-hero-content">

                <h1>
                    Admin Dashboard
                </h1>

                <p>
                    Manage courses, lessons, assessments, questions, users, and platform content from one centralized dashboard.
                </p>

                <div class="dashboard-action-row">

                    <asp:Button ID="btnManageCourses"
                        runat="server"
                        CssClass="primary-action-btn"
                        OnClick="btnManageCourses_Click"
                        Text="Manage Courses" />

                    <asp:Button ID="btnManageLessons"
                        runat="server"
                        CssClass="secondary-action-btn"
                        OnClick="btnManageLessons_Click"
                        Text="Manage Lessons" />

                    <asp:Button ID="btnManageAssessments"
                        runat="server"
                        CssClass="secondary-action-btn"
                        OnClick="btnManageAssessments_Click"
                        Text="Manage Assessments" />

                    <asp:Button ID="btnManageQuestions"
                        runat="server"
                        CssClass="secondary-action-btn"
                        OnClick="btnManageQuestions_Click"
                        Text="Manage Questions" />

                    <asp:Button ID="btnManageUsers"
                        runat="server"
                        CssClass="secondary-action-btn"
                        OnClick="btnManageUsers_Click"
                        Text="Manage Users" />

                    <asp:Button ID="btnViewFeedback"
                        runat="server"
                        CssClass="secondary-action-btn"
                        OnClick="btnViewFeedback_Click"
                        Text="View Feedback" />

                </div>

            </div>
        </div>

        <div class="summary-card-row">

            <div class="summary-card">
                <h3>
                    <asp:Label ID="lblTotalUsers" runat="server"></asp:Label>
                </h3>
                <span>Total Users</span>
            </div>

            <div class="summary-card">
                <h3>
                    <asp:Label ID="lblTotalCourses" runat="server"></asp:Label>
                </h3>
                <span>Total Courses</span>
            </div>

            <div class="summary-card">
                <h3>
                    <asp:Label ID="lblTotalLessons" runat="server"></asp:Label>
                </h3>
                <span>Total Lessons</span>
            </div>

            <div class="summary-card">
                <h3>
                    <asp:Label ID="lblTotalAssessments" runat="server"></asp:Label>
                </h3>
                <span>Total Assessments</span>
            </div>

        </div>

        <div class="feature-highlight-grid">

            <div class="feature-highlight-card">
                <h2>Course Management</h2>
                <p>
                    Create, update, organize, and maintain all learning courses within the platform.
                </p>
            </div>

            <div class="feature-highlight-card">
                <h2>Assessment System</h2>
                <p>
                    Manage quizzes, questions, assessments, and monitor learning quality efficiently.
                </p>
            </div>

            <div class="feature-highlight-card">
                <h2>User Administration</h2>
                <p>
                    Control user access, manage accounts, and monitor overall platform activity.
                </p>
            </div>

        </div>

    </div>

</asp:Content>
<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="WAPPG30Assignment.Admin.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="admin-dashboard">

        <div class="admin-header">

            <h1>Admin Dashboard</h1>

            <p>
                Manage users, courses, lessons, and quizzes for DockMaster Academy.
            </p>

        </div>

        <div class="admin-cards">

            <div class="admin-card">

                <img src="../Images/tutorialdocker.png" alt="Manage Courses" />

                <h2>Manage Courses</h2>

                <p>
                    Create, update, and manage Docker learning courses.
                </p>

                <a href="ManageCourses.aspx" class="admin-btn">
                    Manage Courses
                </a>

            </div>

            <div class="admin-card">

                <img src="../Images/video.png" alt="Manage Lessons" />

                <h2>Manage Lessons</h2>

                <p>
                    Organize lessons, tutorial content, and learning materials.
                </p>

                <a href="ManageLessons.aspx" class="admin-btn">
                    Manage Lessons
                </a>

            </div>

            <div class="admin-card">

                <img src="../Images/quiz.png" alt="Manage Quizzes" />

                <h2>Manage Quizzes</h2>

                <p>
                    Create and manage quiz questions and assessments.
                </p>

                <a href="ManageQuizzes.aspx" class="admin-btn">
                    Manage Quizzes
                </a>

            </div>

            <div class="admin-card">

                <img src="../Images/DOCKMASTERLOGO.png" alt="Manage Users" />

                <h2>Manage Users</h2>

                <p>
                    View and manage registered users and member accounts.
                </p>

                <a href="ManageUsers.aspx" class="admin-btn">
                    Manage Users
                </a>

            </div>

        </div>

    </section>

</asp:Content>
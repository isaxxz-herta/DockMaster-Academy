<%@ Page Title="Member Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MemberDashboard.aspx.cs" Inherits="WAPPG30Assignment.Member.MemberDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="member-dashboard">

        <div class="dashboard-header">

            <h1>Welcome Back</h1>

            <p>
                Continue your Docker learning journey and track your progress.
            </p>

        </div>

        <div class="dashboard-cards">

            <div class="dashboard-card">

                <img src="../Images/DockerBasics.png" alt="Courses" />

                <h2>My Courses</h2>

                <p>
                    Access your enrolled Docker courses and continue learning.
                </p>

                <a href="MyCourses.aspx" class="dashboard-btn">
                    View Courses
                </a>

            </div>

            <div class="dashboard-card">

                <img src="../Images/tutorialdocker.png" alt="Lessons" />

                <h2>Learning Modules</h2>

                <p>
                    Review tutorials, lessons, and Docker learning materials.
                </p>

                <a href="LearningPage.aspx" class="dashboard-btn">
                    Start Learning
                </a>

            </div>

            <div class="dashboard-card">

                <img src="../Images/quiz.png" alt="Quiz" />

                <h2>Quiz Assessment</h2>

                <p>
                    Test your Docker knowledge through quizzes and assessments.
                </p>

                <a href="Quiz.aspx" class="dashboard-btn">
                    Take Quiz
                </a>

            </div>

        </div>

    </section>

</asp:Content>
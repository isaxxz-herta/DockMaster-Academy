<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WAPPG30Assignment.Public.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="about-page">

        <div class="about-header">

            <h1>About DockMaster Academy</h1>

            <p>
                DockMaster Academy is a Docker e-learning platform designed
                to help students and beginners learn containerization concepts
                through structured tutorials, video lessons, and quizzes.
            </p>

        </div>

        <div class="about-content">

            <div class="about-card">

                <img src="../Images/tutorialdocker.png" alt="Tutorials" />

                <h2>Interactive Learning</h2>

                <p>
                    Learn Docker concepts through step-by-step tutorials,
                    guided learning materials, and practical examples.
                </p>

            </div>

            <div class="about-card">

                <img src="../Images/video.png" alt="Video Lessons" />

                <h2>Video-Based Tutorials</h2>

                <p>
                    Watch embedded educational videos that simplify complex
                    Docker topics into beginner-friendly lessons.
                </p>

            </div>

            <div class="about-card">

                <img src="../Images/quiz.png" alt="Quiz System" />

                <h2>Knowledge Assessment</h2>

                <p>
                    Strengthen your understanding through quizzes and simple
                    assessments after completing lessons.
                </p>

            </div>

        </div>

    </section>

</asp:Content>
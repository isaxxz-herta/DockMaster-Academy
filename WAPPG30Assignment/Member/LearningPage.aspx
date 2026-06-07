<%@ Page Title="Learning Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LearningPage.aspx.cs" Inherits="WAPPG30Assignment.Member.LearningPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="learning-page">

        <div class="learning-header">

            <h1>Docker Fundamentals</h1>

            <p>
                Learn Docker concepts through tutorials and video lessons.
            </p>

        </div>

        <div class="learning-container">

            <div class="lesson-sidebar">

                <h2>Lessons</h2>

                <ul class="lesson-menu">

                    <li>Introduction to Docker</li>
                    <li>Docker Architecture</li>
                    <li>Working with Images</li>
                    <li>Managing Containers</li>
                    <li>Docker Networking</li>
                    <li>Docker Compose</li>

                </ul>

            </div>

            <div class="lesson-content">

                <div class="video-wrapper">

                    <iframe
                        src="https://www.youtube.com/embed/3c-iBn73dDE"
                        title="Docker Tutorial"
                        frameborder="0"
                        allowfullscreen>
                    </iframe>

                </div>

                <div class="lesson-notes">

                    <h2>Lesson Notes</h2>

                    <p>
                        Docker is a containerization platform that enables
                        developers to package applications together with their
                        dependencies into portable containers.
                    </p>

                    <p>
                        Containers help ensure consistency between development,
                        testing, and deployment environments.
                    </p>

                    <p>
                        Docker images act as templates for creating containers,
                        while Dockerfiles automate image creation processes.
                    </p>

                </div>

                <div class="lesson-actions">

                    <a href="Quiz.aspx" class="dashboard-btn">
                        Proceed to Quiz
                    </a>

                </div>

            </div>

        </div>

    </section>

</asp:Content>
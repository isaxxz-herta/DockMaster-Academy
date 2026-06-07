<%@ Page Title="My Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="WAPPG30Assignment.Member.MyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="mycourses-page">

        <div class="mycourses-header">

            <h1>My Courses</h1>

            <p>
                Continue learning through your enrolled Docker courses.
            </p>

        </div>

        <div class="mycourses-container">

            <div class="mycourse-card">

                <img src="../Images/DockerBasics.png" alt="Docker Fundamentals" />

                <div class="mycourse-content">

                    <h2>Docker Fundamentals</h2>

                    <p>
                        Learn the basics of Docker containers, images,
                        and networking concepts.
                    </p>

                    <div class="progress-section">

                        <span>Progress</span>

                        <div class="progress-bar">

                            <div class="progress-fill progress-70"></div>

                        </div>

                        <span class="progress-text">70% Completed</span>

                    </div>

                    <a href="LearningPage.aspx" class="mycourse-btn">
                        Continue Learning
                    </a>

                </div>

            </div>

            <div class="mycourse-card">

                <img src="../Images/DockerCompose.jpeg" alt="Docker Compose" />

                <div class="mycourse-content">

                    <h2>Docker Compose Essentials</h2>

                    <p>
                        Understand multi-container applications using
                        Docker Compose workflows.
                    </p>

                    <div class="progress-section">

                        <span>Progress</span>

                        <div class="progress-bar">

                            <div class="progress-fill progress-40"></div>

                        </div>

                        <span class="progress-text">40% Completed</span>

                    </div>

                    <a href="LearningPage.aspx" class="mycourse-btn">
                        Continue Learning
                    </a>

                </div>

            </div>

        </div>

    </section>

</asp:Content>
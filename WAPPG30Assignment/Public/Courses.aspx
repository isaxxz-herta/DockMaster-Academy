<%@ Page Title="Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="WAPPG30Assignment.Public.Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="courses-page">

        <div class="courses-header">

            <h1>Explore Docker Courses</h1>

            <p>
                Browse beginner-friendly Docker courses designed to help
                you understand containerization and deployment concepts.
            </p>

        </div>

        <div class="course-container">

            <!-- COURSE 1 -->

            <div class="course-card">

                <img src="../Images/DockerBasics.png" alt="Docker Basics" />

                <div class="course-content">

                    <h3>Docker Fundamentals</h3>

                    <p>
                        Learn Docker architecture, images, containers,
                        networking, and volumes.
                    </p>

                    <p class="course-level">
                        Level: Beginner
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>

                </div>

            </div>

            <!-- COURSE 2 -->

            <div class="course-card">

                <img src="../Images/DockerCompose.png" alt="Docker Compose" />

                <div class="course-content">

                    <h3>Docker Compose Essentials</h3>

                    <p>
                        Learn how to manage multi-container applications
                        using Docker Compose.
                    </p>

                    <p class="course-level">
                        Level: Intermediate
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>

                </div>

            </div>

            <!-- COURSE 3 -->

            <div class="course-card">

                <img src="../Images/DockerTutorial.jpeg" alt="Docker Tutorial" />

                <div class="course-content">

                    <h3>Container Deployment</h3>

                    <p>
                        Understand deployment workflows and container
                        management concepts.
                    </p>

                    <p class="course-level">
                        Level: Intermediate
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>

                </div>

            </div>

        </div>

    </section>

</asp:Content>
<%@ Page Title="Course Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CourseDetails.aspx.cs" Inherits="WAPPG30Assignment.Public.CourseDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="course-details-page">

        <div class="course-banner">

            <img src="../Images/DockerBasics.png" alt="Docker Fundamentals" />

            <div class="course-banner-content">

                <h1>Docker Fundamentals</h1>

                <p>
                    Learn the fundamentals of Docker, including containers,
                    images, networking, and deployment concepts.
                </p>

                <span class="details-level">
                    Beginner Level
                </span>

            </div>

        </div>

        <div class="course-details-content">

            <div class="course-description">

                <h2>Course Description</h2>

                <p>
                    This course introduces students to Docker containerization
                    concepts and demonstrates how Docker can simplify software
                    deployment and application management.
                </p>

                <p>
                    Students will learn how to work with Docker images,
                    containers, Dockerfiles, networking, and Docker Compose.
                </p>

            </div>

            <div class="lesson-section">

                <h2>Lessons Included</h2>

                <ul class="lesson-list">

                    <li>Introduction to Docker</li>
                    <li>Docker Architecture</li>
                    <li>Working with Docker Images</li>
                    <li>Managing Containers</li>
                    <li>Docker Networking</li>
                    <li>Docker Compose Basics</li>

                </ul>

            </div>

            <div class="video-section">

                <h2>Course Preview</h2>

                <div class="video-container">

                    <iframe
                        src="https://www.youtube.com/embed/3c-iBn73dDE"
                        title="Docker Tutorial"
                        frameborder="0"
                        allowfullscreen>
                    </iframe>

                </div>

            </div>

            <div class="course-action">

                <a href="Register.aspx" class="enroll-btn">
                    Enroll Now
                </a>

            </div>

        </div>

    </section>

</asp:Content>
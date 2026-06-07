<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WAPPG30Assignment.Public.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="hero-section">
        <div class="hero-content">
            <h1>Master Docker Through Interactive Learning</h1>

            <p>
                Learn Docker fundamentals, containerization, deployment strategies,
                and DevOps concepts through beginner-friendly tutorials and quizzes.
            </p>

            <div class="hero-buttons">
                <a href="Courses.aspx" class="btn-primary">Explore Courses</a>
                <a href="Register.aspx" class="btn-secondary">Get Started</a>
            </div>
        </div>
    </div>

    <section class="features-section">

        <h2 class="section-title">Why Learn With DockMaster Academy?</h2>

        <div class="features-container">

            <div class="feature-card">
                <img src="../Images/DockerTutorial.jpeg" alt="Tutorials" />
                <h3>Step-by-Step Tutorials</h3>

                <p>
                    Learn Docker concepts through structured lessons and guided content.
                </p>
            </div>

            <div class="feature-card">
                <img src="../Images/video.png" alt="Video Lessons" />
                <h3>Video Learning</h3>

                <p>
                    Watch embedded tutorial videos for practical Docker understanding.
                </p>
            </div>

            <div class="feature-card">
                <img src="../Images/quiz.png" alt="Quiz System" />
                <h3>Interactive Quizzes</h3>

                <p>
                    Test your knowledge with quizzes after completing lessons.
                </p>
            </div>

        </div>

    </section>

    <section class="courses-preview">

        <h2 class="section-title">Featured Courses</h2>

        <div class="course-container">

            <div class="course-card">

                <img src="../Images/DockerBasics.png" alt="Docker Basics" />

                <div class="course-content">
                    <h3>Docker Fundamentals</h3>

                    <p>
                        Learn containers, images, volumes, networking,
                        and Docker architecture.
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>
                </div>

            </div>

            <div class="course-card">

                <img src="../Images/DockerCompose.png" alt="Docker Compose" />

                <div class="course-content">
                    <h3>Docker Compose Essentials</h3>

                    <p>
                        Understand multi-container applications using Docker Compose.
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>
                </div>

            </div>

            <div class="course-card">

                <img src="../Images/DockerTutorial.jpeg" alt="Deployment" />

                <div class="course-content">
                    <h3>Container Deployment</h3>

                    <p>
                        Learn deployment strategies and container management concepts.
                    </p>

                    <a href="CourseDetails.aspx" class="course-btn">
                        View Course
                    </a>
                </div>

            </div>

        </div>

    </section>

    <section class="cta-section">

        <div class="cta-content">

            <h2>Start Your Docker Learning Journey Today</h2>

            <p>
                Join DockMaster Academy and improve your containerization skills.
            </p>

            <a href="Register.aspx" class="btn-primary">
                Register Now
            </a>

        </div>

    </section>

</asp:Content>
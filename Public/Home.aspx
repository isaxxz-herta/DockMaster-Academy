<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WAPPG30Assignment.Public.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="hero-section">

        <div class="hero-content">

            <h1>
                Master Docker, DevOps, and Cloud Technologies
            </h1>

            <p>
                Learn through interactive lessons, assessments, certifications, and hands-on technology courses designed for modern IT professionals.
            </p>

            <a 
                href="/Public/Courses.aspx"
                class="custom-btn">

                Explore Courses

            </a>

        </div>

    </section>

    <section class="page-section">

        <h2 class="section-title">
            Why Choose DockMaster Academy
        </h2>

        <div class="card-grid">

            <div class="info-card">

                <h3>
                    Hands-On Learning
                </h3>

                <p>
                    Gain practical Docker and DevOps experience through real-world learning modules and assessments.
                </p>

            </div>

            <div class="info-card">

                <h3>
                    Industry-Focused Courses
                </h3>

                <p>
                    Learn Kubernetes, CI/CD, monitoring, containerization, and deployment technologies aligned with industry standards.
                </p>

            </div>

            <div class="info-card">

                <h3>
                    Earn Certificates
                </h3>

                <p>
                    Complete assessments and earn certificates to showcase your technical expertise and achievements.
                </p>

            </div>

        </div>

    </section>

    <section class="page-section">

        <h2 class="section-title">
            Featured Courses
        </h2>

        <div class="course-container">

            <div class="course-card">

                <img 
                    src="/Images/CourseThumbnails/DockerFundamentals.png"
                    class="course-thumbnail"
                    alt="Docker Fundamentals" />

                <div class="course-content">

                    <h3>
                        Docker Fundamentals
                    </h3>

                    <p>
                        Learn Docker basics, images, containers, and deployment fundamentals.
                    </p>

                </div>

            </div>

            <div class="course-card">

                <img 
                    src="/Images/CourseThumbnails/DockerKubernetes.jpg"
                    class="course-thumbnail"
                    alt="Kubernetes Basics" />

                <div class="course-content">

                    <h3>
                        Kubernetes Basics
                    </h3>

                    <p>
                        Understand pods, deployments, services, and orchestration fundamentals.
                    </p>

                </div>

            </div>

            <div class="course-card">

                <img 
                    src="/Images/CourseThumbnails/DockerCICD.png"
                    class="course-thumbnail"
                    alt="CI CD Pipelines" />

                <div class="course-content">

                    <h3>
                        CI CD Pipelines
                    </h3>

                    <p>
                        Automate testing and deployments using modern CI/CD workflows.
                    </p>

                </div>

            </div>

        </div>

    </section>

    <section class="page-section text-center-section">

    <div class="cta-content">

            <h2 class="section-title">
                Start Your Learning Journey Today
            </h2>

            <p>
                Register now and begin exploring professional DevOps and cloud computing courses.
            </p>

            <br />

            <a 
                href="/Public/Register.aspx"
                class="custom-btn">

                Register Now

            </a>

        </div>

    </section>

</asp:Content>
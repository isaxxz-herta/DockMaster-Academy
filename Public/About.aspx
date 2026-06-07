<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WAPPG30Assignment.Public.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="about-page-wrapper">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    About DockMaster Academy
                </h1>

                <p>
                    DockMaster Academy is an online learning platform focused on Docker, DevOps, Kubernetes, cloud technologies, and modern software deployment practices.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="feature-highlight-grid">

                <div class="feature-highlight-card">

                    <h2>
                        Our Mission
                    </h2>

                    <p>
                        To provide accessible and practical technology education for students and aspiring IT professionals.
                    </p>

                </div>

                <div class="feature-highlight-card">

                    <h2>
                        Our Vision
                    </h2>

                    <p>
                        To become a trusted learning platform for containerization, DevOps, and cloud-native technologies.
                    </p>

                </div>

                <div class="feature-highlight-card">

                    <h2>
                        What We Offer
                    </h2>

                    <p>
                        Interactive learning modules, assessments, certificates, dashboards, and practical DevOps-focused courses.
                    </p>

                </div>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>

                    <h2>
                        Platform Overview
                    </h2>

                    <p>
                        Our platform provides structured learning experiences through interactive lessons, assessments, certificates, and progress tracking features designed to help learners improve their technical skills.
                    </p>

                </div>

            </div>

            <div class="timeline">

                <div class="timeline-item">

                    <div class="timeline-dot"></div>

                    <h3>
                        Course Enrollment and Learning Management
                    </h3>

                    <p>
                        Access structured learning modules and guided DevOps learning experiences.
                    </p>

                </div>

                <div class="timeline-item">

                    <div class="timeline-dot"></div>

                    <h3>
                        Interactive Assessments and Quizzes
                    </h3>

                    <p>
                        Evaluate your knowledge with quizzes, practical tests, and assessments.
                    </p>

                </div>

                <div class="timeline-item">

                    <div class="timeline-dot"></div>

                    <h3>
                        Progress Tracking and Certificates
                    </h3>

                    <p>
                        Monitor learning progress and earn certificates after completing courses.
                    </p>

                </div>

                <div class="timeline-item">

                    <div class="timeline-dot"></div>

                    <h3>
                        Administrative Course Management
                    </h3>

                    <p>
                        Manage courses, lessons, users, and educational content efficiently.
                    </p>

                </div>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>

                    <h2>
                        Our Location
                    </h2>

                    <p>
                        DockMaster Academy is based at Asia Pacific University of Technology and Innovation (APU), Kuala Lumpur, Malaysia.
                    </p>

                </div>

            </div>

            <div class="lesson-video-container">

                <iframe
                    class="embed-responsive-item"
                    src="https://www.google.com/maps?q=Asia+Pacific+University+of+Technology+and+Innovation&output=embed"
                    width="100%"
                    height="450"
                    style="border:0;"
                    allowfullscreen=""
                    loading="lazy">

                </iframe>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px; text-align: center;">

            <div class="section-card-header" style="justify-content: center;">

                <div>

                    <h2>
                        Begin Your Learning Journey
                    </h2>

                    <p>
                        Explore professional technology courses and strengthen your DevOps and cloud computing knowledge today.
                    </p>

                </div>

            </div>

            <a href="/Public/Courses.aspx" class="primary-action-btn">
                View Courses
            </a>

        </div>

    </div>

</asp:Content>
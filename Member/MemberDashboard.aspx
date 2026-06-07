<%@ Page Title="Member Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MemberDashboard.aspx.cs" Inherits="WAPPG30Assignment.Member.MemberDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Member Dashboard
                </h1>

                <p>

                    <asp:Label ID="lblWelcome"
                        runat="server">
                    </asp:Label>

                </p>

                <div class="course-meta-row">

                    <div class="course-meta-item">
                        Track your learning progress and continue your courses.
                    </div>

                </div>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Quick Actions
                    </h2>

                    <p>
                        Access your courses, profile, achievements, and certificates quickly.
                    </p>

                </div>

            </div>

            <div class="quick-action-grid">

                <div class="quick-action-card">

                    <h3>
                        My Courses
                    </h3>

                    <p>
                        Continue learning and access enrolled courses.
                    </p>

                    <div class="btn-row">

                        <asp:Button ID="btnMyCourses"
                            runat="server"
                            Text="Open"
                            CssClass="primary-action-btn"
                            OnClick="btnMyCourses_Click" />

                    </div>

                </div>

                <div class="quick-action-card">

                    <h3>
                        My Profile
                    </h3>

                    <p>
                        View and manage your member profile information.
                    </p>

                    <div class="btn-row">

                        <asp:Button ID="btnProfile"
                            runat="server"
                            Text="Open"
                            CssClass="secondary-action-btn"
                            OnClick="btnProfile_Click" />

                    </div>

                </div>

                <div class="quick-action-card">

                    <h3>
                        Certificates
                    </h3>

                    <p>
                        Access earned certificates and credentials.
                    </p>

                    <div class="btn-row">

                        <asp:Button ID="btnCertificates"
                            runat="server"
                            Text="Open"
                            CssClass="secondary-action-btn"
                            OnClick="btnCertificates_Click" />

                    </div>

                </div>

                <div class="quick-action-card">

                    <h3>
                        Achievements
                    </h3>

                    <p>
                        Review learning milestones and accomplishments.
                    </p>

                    <div class="btn-row">

                        <asp:Button ID="btnAchiements"
                            runat="server"
                            Text="Open"
                            CssClass="secondary-action-btn"
                            OnClick="btnAchiements_Click" />

                    </div>

                </div>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>

                    <h2>
                        Learning Summary
                    </h2>

                    <p>
                        Track your current learning performance and progress.
                    </p>

                </div>

            </div>

            <div class="summary-card-row">

                <div class="summary-card">

                    <h3>

                        <asp:Label ID="lblEnrolledCourses"
                            runat="server">
                        </asp:Label>

                    </h3>

                    <span>
                        Enrolled Courses
                    </span>

                </div>

                <div class="summary-card">

                    <h3>

                        <asp:Label ID="lblCompletedAssessments"
                            runat="server">
                        </asp:Label>

                    </h3>

                    <span>
                        Completed Assessments
                    </span>

                </div>

                <div class="summary-card">

                    <h3>

                        <asp:Label ID="lblCertificatesEarned"
                            runat="server">
                        </asp:Label>

                    </h3>

                    <span>
                        Certificates Earned
                    </span>

                </div>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>

                    <h2>
                        Latest Enrolled Course
                    </h2>

                    <p>
                        Continue your latest learning activity.
                    </p>

                </div>

            </div>

            <div class="info-banner">

                <div>

                    <h3>
                        Current Course
                    </h3>

                    <p>

                        <asp:Label ID="lblLatestCourse"
                            runat="server">
                        </asp:Label>

                    </p>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
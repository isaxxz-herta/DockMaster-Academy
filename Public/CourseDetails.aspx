<%@ Page Title="Course Details" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CourseDetails.aspx.cs" Inherits="WAPPG30Assignment.Public.CourseDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="course-details-wrapper">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>

                    <asp:Label ID="lblCourseTitle"
                        runat="server">
                    </asp:Label>

                </h1>

                <p>
                    Explore detailed course information and begin your learning journey.
                </p>

                <div class="course-meta-row">

                    <div class="course-meta-item">

                        <strong>Instructor:</strong>

                        <asp:Label ID="lblInstructor"
                            runat="server">
                        </asp:Label>

                    </div>

                    <div class="course-meta-item">

                        <strong>Difficulty:</strong>

                        <asp:Label ID="lblDifficulty"
                            runat="server">
                        </asp:Label>

                    </div>

                </div>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Course Description
                    </h2>

                    <p>
                        Learn more about the course content, structure, and learning objectives.
                    </p>

                </div>

            </div>

            <div class="course-description-content">

                <asp:Label ID="lblDescription"
                    runat="server">
                </asp:Label>

            </div>

            <div class="content-divider"></div>

            <div class="btn-row">

                <asp:Button ID="btnEnroll"
                    runat="server"
                    Text="Enroll Now"
                    CssClass="primary-action-btn"
                    OnClick="btnEnroll_Click" />

            </div>

            <div style="margin-top: 24px;">

                <asp:Label ID="lblStatus"
                    runat="server"
                    CssClass="notification-info">
                </asp:Label>

            </div>

        </div>

    </div>

</asp:Content>
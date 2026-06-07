<%@ Page Title="Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="WAPPG30Assignment.Public.Courses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="page-section">

        <div class="courses-header">

            <h1 class="section-title">
                Explore Professional Courses
            </h1>

            <p class="courses-subtitle">
                Browse Docker, Kubernetes, DevOps, CI/CD, monitoring, deployment, and cloud technology courses.
            </p>

        </div>

        <div class="search-container">

            <asp:TextBox
                ID="txtSearch"
                runat="server"
                CssClass="form-control search-box"
                placeholder="Search courses...">
            </asp:TextBox>

            <asp:Button
                ID="btnSearch"
                runat="server"
                Text="Search"
                CssClass="custom-btn"
                OnClick="btnSearch_Click" />

        </div>

        <div class="course-container">

            <asp:Repeater ID="rptCourses" runat="server">

                <ItemTemplate>

                    <div class="course-card">

                        <asp:Image
                            ID="imgThumbnail"
                            runat="server"
                            ImageUrl='<%# Eval("ThumbnailPath") %>'
                            CssClass="course-thumbnail" />

                        <div class="course-content">

                            <h3>
                                <%# Eval("CourseTitle") %>
                            </h3>

                            <p class="course-level">
                                <%# Eval("DifficultyLevel") %>
                            </p>

                            <p>
                                Instructor:
                                <%# Eval("InstructorName") %>
                            </p>

                            <p class="course-description">
                                <%# Eval("CourseDescription") %>
                            </p>

                            <a
                                href='/Public/CourseDetails.aspx?CourseID=<%# Eval("CourseID") %>'
                                class="custom-btn">

                                View Course

                            </a>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </section>

</asp:Content>
<%@ Page Title="Learning Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="LearningPage.aspx.cs" Inherits="WAPPG30Assignment.Member.LearningPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="learning-page-wrapper">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>

                    <asp:Label ID="lblLessonTitle"
                        runat="server">
                    </asp:Label>

                </h1>

                <p>
                    Continue your learning journey and complete the lesson content below.
                </p>

            </div>

        </div>

        <div class="lesson-content-area">

            <div class="section-card-header">

                <div>

                    <h2>
                        Lesson Video
                    </h2>

                    <p>
                        Watch the lesson video carefully before proceeding.
                    </p>

                </div>

            </div>

            <div class="lesson-video-container">

                <iframe id="lessonVideo"
                    runat="server">
                </iframe>

            </div>

            <div class="content-divider"></div>

            <div class="section-card-header">

                <div>

                    <h2>
                        Lesson Content
                    </h2>

                    <p>
                        Read the lesson notes and materials below.
                    </p>

                </div>

            </div>

            <p>

                <asp:Label ID="lblLessonContent"
                    runat="server">
                </asp:Label>

            </p>

            <div class="content-divider"></div>

            <div class="btn-row">

                <asp:Button ID="btnPrevious"
                    runat="server"
                    Text="Previous Lesson"
                    CssClass="secondary-action-btn"
                    OnClick="btnPrevious_Click" />

                <asp:Button ID="btnNext"
                    runat="server"
                    Text="Next Lesson"
                    CssClass="secondary-action-btn"
                    OnClick="btnNext_Click" />

                <asp:Button ID="btnAssessment"
                    runat="server"
                    Text="Take Assessment"
                    CssClass="primary-action-btn"
                    OnClick="btnAssessment_Click" />

            </div>

        </div>

    </div>

</asp:Content>
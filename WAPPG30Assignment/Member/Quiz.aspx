<%@ Page Title="Quiz" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Quiz.aspx.cs" Inherits="WAPPG30Assignment.Member.Quiz" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="quiz-page">

        <div class="quiz-container">

            <div class="quiz-header">

                <h1>Docker Fundamentals Quiz</h1>

                <p>
                    Test your understanding of Docker concepts.
                </p>

            </div>

            <div class="quiz-question">

                <h2>
                    1. What is Docker primarily used for?
                </h2>

                <asp:RadioButtonList
                    ID="rblQuestion1"
                    runat="server"
                    CssClass="quiz-options">

                    <asp:ListItem>Database Management</asp:ListItem>
                    <asp:ListItem>Containerization</asp:ListItem>
                    <asp:ListItem>Video Editing</asp:ListItem>
                    <asp:ListItem>Graphic Design</asp:ListItem>

                </asp:RadioButtonList>

            </div>

            <div class="quiz-question">

                <h2>
                    2. Which file is used to build Docker images?
                </h2>

                <asp:RadioButtonList
                    ID="rblQuestion2"
                    runat="server"
                    CssClass="quiz-options">

                    <asp:ListItem>docker.txt</asp:ListItem>
                    <asp:ListItem>DockerBuild</asp:ListItem>
                    <asp:ListItem>Dockerfile</asp:ListItem>
                    <asp:ListItem>container.exe</asp:ListItem>

                </asp:RadioButtonList>

            </div>

            <div class="quiz-question">

                <h2>
                    3. What command is used to list running containers?
                </h2>

                <asp:RadioButtonList
                    ID="rblQuestion3"
                    runat="server"
                    CssClass="quiz-options">

                    <asp:ListItem>docker run</asp:ListItem>
                    <asp:ListItem>docker ps</asp:ListItem>
                    <asp:ListItem>docker start</asp:ListItem>
                    <asp:ListItem>docker build</asp:ListItem>

                </asp:RadioButtonList>

            </div>

            <div class="quiz-submit">

                <asp:Button
                    ID="btnSubmitQuiz"
                    runat="server"
                    Text="Submit Quiz"
                    CssClass="quiz-btn" />

            </div>

        </div>

    </section>

</asp:Content>
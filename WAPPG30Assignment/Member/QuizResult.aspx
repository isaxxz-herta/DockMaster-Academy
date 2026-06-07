<%@ Page Title="Quiz Result" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="QuizResult.aspx.cs" Inherits="WAPPG30Assignment.Member.QuizResult" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="quizresult-page">

        <div class="quizresult-container">

            <div class="result-icon">

                <img src="../Images/quiz.png" alt="Quiz Result" />

            </div>

            <h1>Quiz Completed</h1>

            <p class="result-message">
                Congratulations! You have successfully completed the quiz.
            </p>

            <div class="score-box">

                <h2>Your Score</h2>

                <span class="score-value">80%</span>

            </div>

            <div class="result-details">

                <div class="result-card">

                    <h3>Total Questions</h3>

                    <p>3</p>

                </div>

                <div class="result-card">

                    <h3>Correct Answers</h3>

                    <p>2</p>

                </div>

                <div class="result-card">

                    <h3>Status</h3>

                    <p>Passed</p>

                </div>

            </div>

            <div class="result-actions">

                <a href="LearningPage.aspx" class="dashboard-btn">
                    Return to Learning
                </a>

                <a href="MyCourses.aspx" class="dashboard-btn">
                    My Courses
                </a>

            </div>

        </div>

    </section>

</asp:Content>
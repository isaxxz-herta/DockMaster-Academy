<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AssessmentPage.aspx.cs" Inherits="WAPPG30Assignment.Member.AssessmentPage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="assessment-page-wrapper">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    <asp:Label ID="lblAssessmentTitle" runat="server"></asp:Label>
                </h1>

                <p>
                    <asp:Label ID="lblAssessmentDescription" runat="server"></asp:Label>
                </p>

                <div class="course-meta-row">

                    <div class="course-meta-item">

                        <asp:Label ID="lblTimer"
                            runat="server"
                            Text="Time Remaining:">
                        </asp:Label>

                    </div>

                </div>

            </div>

        </div>

        <div class="assessment-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Assessment Questions
                    </h2>

                    <p>
                        Answer all questions carefully before submitting the assessment.
                    </p>

                </div>

            </div>

            <asp:Repeater ID="rptQuestions"
                runat="server"
                OnItemDataBound="rptQuestions_ItemDataBound">

                <ItemTemplate>

                    <div class="assessment-question">

                        <asp:HiddenField 
                            ID="hfQuestionID" 
                            runat="server"
                            Value='<%# Eval("QuestionID") %>' />

                        <h3>
                            <%# Eval("QuestionText") %>
                        </h3>

                        <div class="assessment-options">

                            <asp:RadioButtonList ID="rblAnswers"
                                runat="server">
                            </asp:RadioButtonList>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

            <div class="btn-row">

                <asp:Button ID="btnSubmitAssessment"
                    runat="server"
                    Text="Submit Assessment"
                    CssClass="primary-action-btn"
                    OnClick="btnSubmitAssessment_Click" />

            </div>

        </div>

    </div>

</asp:Content>
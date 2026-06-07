<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageQuestions.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageQuestions" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Manage Questions
                </h1>

                <p>
                    Manage questions for assessments.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Question Information
                    </h2>

                    <p>
                        Create, update, and manage assessment questions.
                    </p>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblAssessmentID"
                    runat="server"
                    Text="Select Assessment">
                </asp:Label>

                <asp:DropDownList ID="ddlAssessments"
                    runat="server"
                    CssClass="form-control">
                </asp:DropDownList>

            </div>

            <div class="form-group">

                <asp:Label ID="lblQuestionText"
                    runat="server"
                    Text="Question Text">
                </asp:Label>

                <asp:TextBox ID="txtQuestionText"
                    runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvQuestionText"
                    runat="server"
                    ControlToValidate="txtQuestionText"
                    Display="Dynamic"
                    ErrorMessage="Question is required!"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblOptionA"
                        runat="server"
                        Text="Option A">
                    </asp:Label>

                    <asp:TextBox ID="txtOptionA"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblOptionB"
                        runat="server"
                        Text="Option B">
                    </asp:Label>

                    <asp:TextBox ID="txtOptionB"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblOptionC"
                        runat="server"
                        Text="Option C">
                    </asp:Label>

                    <asp:TextBox ID="txtOptionC"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblOptionD"
                        runat="server"
                        Text="Option D">
                    </asp:Label>

                    <asp:TextBox ID="txtOptionD"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblCorrectAnswer"
                        runat="server"
                        Text="Correct Answer">
                    </asp:Label>

                    <asp:DropDownList ID="ddlCorrectAnswer"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem>A</asp:ListItem>
                        <asp:ListItem>B</asp:ListItem>
                        <asp:ListItem>C</asp:ListItem>
                        <asp:ListItem Value="D"></asp:ListItem>

                    </asp:DropDownList>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblQuestionOrder"
                        runat="server"
                        Text="Question Order">
                    </asp:Label>

                    <asp:TextBox ID="txtQuestionOrder"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblMarks"
                    runat="server"
                    Text="Marks">
                </asp:Label>

                <asp:TextBox ID="txtMarks"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvMarks"
                    runat="server"
                    ControlToValidate="txtMarks"
                    Display="Dynamic"
                    ErrorMessage="Marks is required!"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>

            </div>

            <div class="btn-row">

                <asp:Button ID="btnAddQuestion"
                    runat="server"
                    Text="Add Question"
                    CssClass="primary-action-btn"
                    OnClick="btnAddQuestion_Click" />

                <asp:Button ID="btnUpdateQuestion"
                    runat="server"
                    Text="Update Question"
                    CssClass="secondary-action-btn"
                    OnClick="btnUpdateQuestion_Click" />

                <asp:Button ID="btnDeleteQuestion"
                    runat="server"
                    Text="Delete Question"
                    CssClass="danger-action-btn"
                    OnClick="btnDeleteQuestion_Click" />

                <asp:Button ID="btnClear"
                    runat="server"
                    Text="Clear"
                    CssClass="secondary-action-btn"
                    OnClick="btnClear_Click" />

            </div>

            <div style="margin-top: 24px;">

                <asp:Label ID="lblStatus"
                    runat="server"
                    CssClass="notification-info">
                </asp:Label>

            </div>

        </div>

        <div class="section-card" style="margin-top: 40px;">

            <div class="section-card-header">

                <div>

                    <h2>
                        Question List
                    </h2>

                    <p>
                        View and manage all questions.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvQuestions"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    DataKeyNames="QuestionID"
                    GridLines="None"
                    OnSelectedIndexChanged="gvQuestions_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField DataField="QuestionID" HeaderText="Question ID" />

                        <asp:BoundField DataField="AssessmentTitle" HeaderText="Assessment" />

                        <asp:BoundField DataField="CorrectAnswer" HeaderText="Correct Answer" />

                        <asp:BoundField DataField="Marks" HeaderText="Marks" />

                        <asp:CommandField ShowSelectButton="True" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>

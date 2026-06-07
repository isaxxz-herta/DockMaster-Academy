<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageAssessments.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageAssessments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Manage Assessments
                </h1>

                <p>
                    Manage assessments and quizzes for lessons.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Assessment Information
                    </h2>

                    <p>
                        Create, update, and manage assessments for lessons.
                    </p>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblSelectLesson"
                    runat="server"
                    Text="Select Lesson">
                </asp:Label>

                <asp:DropDownList ID="ddlLessons"
                    runat="server"
                    CssClass="form-control">
                </asp:DropDownList>

            </div>

            <div class="form-group">

                <asp:Label ID="lblAssessmentTitle"
                    runat="server"
                    Text="Assessment Title">
                </asp:Label>

                <asp:TextBox ID="txtAssessmentTitle"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvAssessmentTitle"
                    runat="server"
                    ControlToValidate="txtAssessmentTitle"
                    Display="Dynamic"
                    ErrorMessage="Assessment Title is required!"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-group">

                <asp:Label ID="lblDescription"
                    runat="server"
                    Text="Assessment Description">
                </asp:Label>

                <asp:TextBox ID="txtAssessmentDescription"
                    runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine">
                </asp:TextBox>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblTotalMarks"
                        runat="server"
                        Text="Total Marks">
                    </asp:Label>

                    <asp:TextBox ID="txtTotalMarks"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvTotalMarks"
                        runat="server"
                        ControlToValidate="txtTotalMarks"
                        Display="Dynamic"
                        ErrorMessage="Total Marks is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblPassingMarks"
                        runat="server"
                        Text="Passing Marks">
                    </asp:Label>

                    <asp:TextBox ID="txtPassingMarks"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblTimeLimit"
                    runat="server"
                    Text="Time Limit (Minutes)">
                </asp:Label>

                <asp:TextBox ID="txtTimeLimit"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

            </div>

            <div class="btn-row">

                <asp:Button ID="btnAddAssessment"
                    runat="server"
                    Text="Add Assessment"
                    CssClass="primary-action-btn"
                    OnClick="btnAddAssessment_Click" />

                <asp:Button ID="btnUpdateAssessment"
                    runat="server"
                    Text="Update Assessment"
                    CssClass="secondary-action-btn"
                    OnClick="btnUpdateAssessment_Click" />

                <asp:Button ID="btnDeleteAssessment"
                    runat="server"
                    Text="Delete Assessment"
                    CssClass="danger-action-btn"
                    OnClick="btnDeleteAssessment_Click" />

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
                        Assessment List
                    </h2>

                    <p>
                        View and manage all assessments.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvAssessments"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    DataKeyNames="AssessmentID"
                    GridLines="None"
                    OnSelectedIndexChanged="gvAssessments_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField DataField="AssessmentID" HeaderText="Assessment ID" />

                        <asp:BoundField DataField="LessonTitle" HeaderText="Lesson" />

                        <asp:BoundField DataField="AssessmentTitle" HeaderText="Assessment Title" />

                        <asp:BoundField DataField="PassingMarks" HeaderText="Passing Marks" />

                        <asp:BoundField DataField="TimeLimitMinutes" HeaderText="Time Limit" />

                        <asp:CommandField ShowSelectButton="True" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>

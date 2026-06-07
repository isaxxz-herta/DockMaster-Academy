<%@ Page Title="Manage Lessons" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageLessons.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageLessons" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Manage Lessons
                </h1>

                <p>
                    Manage lessons for courses.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Lesson Information
                    </h2>

                    <p>
                        Create, update, and organize lessons for courses.
                    </p>

                </div>

            </div>

            <div class="form-group">

                <asp:Label ID="lblSelectCourse"
                    runat="server"
                    Text="Select Course">
                </asp:Label>

                <asp:DropDownList ID="ddlCourses"
                    runat="server"
                    CssClass="form-control">
                </asp:DropDownList>

            </div>

            <div class="form-group">

                <asp:Label ID="lblLessonTitle"
                    runat="server"
                    Text="Lesson Title">
                </asp:Label>

                <asp:TextBox ID="txtLessonTitle"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator ID="rfvLessonTitle"
                    runat="server"
                    ControlToValidate="txtLessonTitle"
                    Display="Dynamic"
                    ErrorMessage="Lesson Title is required!"
                    ForeColor="Red">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-group">

                <asp:Label ID="lblLessonContent"
                    runat="server"
                    Text="Lesson Content">
                </asp:Label>

                <asp:TextBox ID="txtLessonContent"
                    runat="server"
                    CssClass="form-control"
                    TextMode="MultiLine">
                </asp:TextBox>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblVideoURL"
                        runat="server"
                        Text="Video URL">
                    </asp:Label>

                    <asp:TextBox ID="txtVideoURL"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblLessonOrder"
                        runat="server"
                        Text="Lesson Order">
                    </asp:Label>

                    <asp:TextBox ID="txtLessonOrder"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvLessonOrder"
                        runat="server"
                        ControlToValidate="txtLessonOrder"
                        Display="Dynamic"
                        ErrorMessage="Lesson Order is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

            </div>

            <div class="btn-row">

                <asp:Button ID="btnAddLesson"
                    runat="server"
                    Text="Add Lesson"
                    CssClass="primary-action-btn"
                    OnClick="btnAddLesson_Click" />

                <asp:Button ID="btnUpdateLesson"
                    runat="server"
                    Text="Update Lesson"
                    CssClass="secondary-action-btn"
                    OnClick="btnUpdateLesson_Click" />

                <asp:Button ID="btnDeleteLesson"
                    runat="server"
                    Text="Delete Lesson"
                    CssClass="danger-action-btn"
                    OnClick="btnDeleteLesson_Click" />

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
                        Lesson List
                    </h2>

                    <p>
                        View and manage all lessons.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvLessons"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    DataKeyNames="LessonID"
                    GridLines="None"
                    OnSelectedIndexChanged="gvLessons_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField DataField="LessonID" HeaderText="Lesson ID" />

                        <asp:BoundField DataField="CourseTitle" HeaderText="Course Title" />

                        <asp:BoundField DataField="LessonTitle" HeaderText="Lesson Title" />

                        <asp:BoundField DataField="LessonOrder" HeaderText="Lesson Order" />

                        <asp:CommandField ShowSelectButton="True" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
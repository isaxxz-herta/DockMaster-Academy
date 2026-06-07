<%@ Page Title="Manage Courses" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageCourses.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="manage-page">

        <div class="manage-header">

            <h1>Manage Courses</h1>

            <p>
                Create and manage Docker learning courses.
            </p>

        </div>

        <div class="manage-container">

            <div class="manage-form">

                <h2>Add New Course</h2>

                <div class="form-group">

                    <label>Course Title</label>

                    <asp:TextBox
                        ID="txtCourseTitle"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Description</label>

                    <asp:TextBox
                        ID="txtCourseDescription"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Level</label>

                    <asp:DropDownList
                        ID="ddlCourseLevel"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem>Beginner</asp:ListItem>
                        <asp:ListItem>Intermediate</asp:ListItem>
                        <asp:ListItem>Advanced</asp:ListItem>

                    </asp:DropDownList>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnAddCourse"
                        runat="server"
                        Text="Add Course"
                        CssClass="manage-btn" />

                </div>

            </div>

            <div class="manage-table">

                <h2>Course List</h2>

                <asp:GridView
                    ID="gvCourses"
                    runat="server"
                    CssClass="gridview"
                    AutoGenerateColumns="False">

                    <Columns>

                        <asp:BoundField HeaderText="Course ID" />
                        <asp:BoundField HeaderText="Course Title" />
                        <asp:BoundField HeaderText="Level" />

                        <asp:TemplateField HeaderText="Actions">

                            <ItemTemplate>

                                <asp:Button
                                    ID="btnEdit"
                                    runat="server"
                                    Text="Edit"
                                    CssClass="table-btn" />

                                <asp:Button
                                    ID="btnDelete"
                                    runat="server"
                                    Text="Delete"
                                    CssClass="table-btn delete-btn" />

                            </ItemTemplate>

                        </asp:TemplateField>

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </section>

</asp:Content>
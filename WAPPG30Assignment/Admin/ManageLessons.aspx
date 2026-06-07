<%@ Page Title="Manage Lessons" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageLessons.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageLessons" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="manage-page">

        <div class="manage-header">

            <h1>Manage Lessons</h1>

            <p>
                Organize lesson content and learning materials.
            </p>

        </div>

        <div class="manage-container">

            <div class="manage-form">

                <h2>Add New Lesson</h2>

                <div class="form-group">

                    <label>Lesson Title</label>

                    <asp:TextBox
                        ID="txtLessonTitle"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Lesson Content</label>

                    <asp:TextBox
                        ID="txtLessonContent"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="6"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnAddLesson"
                        runat="server"
                        Text="Add Lesson"
                        CssClass="manage-btn" />

                </div>

            </div>

            <div class="manage-table">

                <h2>Lesson List</h2>

                <asp:GridView
                    ID="gvLessons"
                    runat="server"
                    CssClass="gridview"
                    AutoGenerateColumns="False">

                    <Columns>

                        <asp:BoundField HeaderText="Lesson ID" />
                        <asp:BoundField HeaderText="Lesson Title" />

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
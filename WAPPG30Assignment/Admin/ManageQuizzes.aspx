<%@ Page Title="Manage Quizzes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageQuizzes.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageQuizzes" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="manage-page">

        <div class="manage-header">

            <h1>Manage Quizzes</h1>

            <p>
                Create and manage quiz questions and answers.
            </p>

        </div>

        <div class="manage-container">

            <div class="manage-form">

                <h2>Add New Quiz Question</h2>

                <div class="form-group">

                    <label>Question</label>

                    <asp:TextBox
                        ID="txtQuestion"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="4"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Correct Answer</label>

                    <asp:TextBox
                        ID="txtAnswer"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnAddQuiz"
                        runat="server"
                        Text="Add Question"
                        CssClass="manage-btn" />

                </div>

            </div>

            <div class="manage-table">

                <h2>Quiz Question List</h2>

                <asp:GridView
                    ID="gvQuizzes"
                    runat="server"
                    CssClass="gridview"
                    AutoGenerateColumns="False">

                    <Columns>

                        <asp:BoundField HeaderText="Quiz ID" />
                        <asp:BoundField HeaderText="Question" />
                        <asp:BoundField HeaderText="Correct Answer" />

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
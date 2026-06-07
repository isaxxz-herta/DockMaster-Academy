<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="manage-page">

        <div class="manage-header">

            <h1>Manage Users</h1>

            <p>
                View and manage registered member accounts.
            </p>

        </div>

        <div class="manage-container">

            <div class="manage-form">

                <h2>Add New User</h2>

                <div class="form-group">

                    <label>Full Name</label>

                    <asp:TextBox
                        ID="txtUserName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Email Address</label>

                    <asp:TextBox
                        ID="txtUserEmail"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Phone Number</label>

                    <asp:TextBox
                        ID="txtUserPhone"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnAddUser"
                        runat="server"
                        Text="Add User"
                        CssClass="manage-btn" />

                </div>

            </div>

            <div class="manage-table">

                <h2>User List</h2>

                <asp:GridView
                    ID="gvUsers"
                    runat="server"
                    CssClass="gridview"
                    AutoGenerateColumns="False">

                    <Columns>

                        <asp:BoundField HeaderText="User ID" />
                        <asp:BoundField HeaderText="Full Name" />
                        <asp:BoundField HeaderText="Email" />
                        <asp:BoundField HeaderText="Phone" />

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
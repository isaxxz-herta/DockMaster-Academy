<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="WAPPG30Assignment.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Manage Users
                </h1>

                <p>
                    Manage users for DockMaster Academy.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        User Information
                    </h2>

                    <p>
                        Update and manage user accounts within the platform.
                    </p>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblFullName"
                        runat="server"
                        Text="Full Name">
                    </asp:Label>

                    <asp:TextBox ID="txtFullName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvFullName"
                        runat="server"
                        ControlToValidate="txtFullName"
                        Display="Dynamic"
                        ErrorMessage="Full Name is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblEmail"
                        runat="server"
                        Text="Email">
                    </asp:Label>

                    <asp:TextBox ID="txtEmail"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Email">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvEmail"
                        runat="server"
                        ControlToValidate="txtEmail"
                        Display="Dynamic"
                        ErrorMessage="Email is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblPhone"
                        runat="server"
                        Text="Phone Number">
                    </asp:Label>

                    <asp:TextBox ID="txtPhoneNumber"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Phone">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblRole"
                        runat="server"
                        Text="Role">
                    </asp:Label>

                    <asp:DropDownList ID="ddlRole"
                        runat="server"
                        CssClass="form-control">

                        <asp:ListItem Value="1">Admin</asp:ListItem>
                        <asp:ListItem Value="2">Member</asp:ListItem>

                    </asp:DropDownList>

                </div>

            </div>

            <div class="btn-row">

                <asp:Button ID="btnUpdateUser"
                    runat="server"
                    Text="Update User"
                    CssClass="primary-action-btn"
                    OnClick="btnUpdateUser_Click" />

                <asp:Button ID="btnDeleteUser"
                    runat="server"
                    Text="Delete User"
                    CssClass="danger-action-btn"
                    OnClick="btnDeleteUser_Click" />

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
                        User List
                    </h2>

                    <p>
                        View and manage all registered users.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvUsers"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    DataKeyNames="UserID"
                    GridLines="None"
                    OnSelectedIndexChanged="gvUsers_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField DataField="UserID" HeaderText="User ID" />

                        <asp:BoundField DataField="FullName" HeaderText="Full Name" />

                        <asp:BoundField DataField="Email" HeaderText="Email" />

                        <asp:BoundField DataField="PhoneNumber" HeaderText="Phone Number" />

                        <asp:BoundField DataField="RoleID" HeaderText="Role ID" />

                        <asp:CommandField ShowSelectButton="True" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
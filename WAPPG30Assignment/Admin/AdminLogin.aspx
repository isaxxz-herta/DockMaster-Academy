<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="WAPPG30Assignment.Admin.AdminLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="adminlogin-page">

        <div class="adminlogin-container">

            <h1>Administrator Login</h1>

            <p class="adminlogin-subtitle">
                Access the DockMaster Academy administration panel.
            </p>

            <asp:ValidationSummary
                ID="ValidationSummary1"
                runat="server"
                CssClass="validation-summary"
                HeaderText="Please fix the following errors:" />

            <div class="form-group">

                <label>Admin Email</label>

                <asp:TextBox
                    ID="txtAdminEmail"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvAdminEmail"
                    runat="server"
                    ControlToValidate="txtAdminEmail"
                    ErrorMessage="Admin Email is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-group">

                <label>Password</label>

                <asp:TextBox
                    ID="txtAdminPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvAdminPassword"
                    runat="server"
                    ControlToValidate="txtAdminPassword"
                    ErrorMessage="Password is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-group">

                <asp:Button
                    ID="btnAdminLogin"
                    runat="server"
                    Text="Login"
                    CssClass="adminlogin-btn"
                    OnClick="btnAdminLogin_Click" />

            </div>

        </div>

    </section>

</asp:Content>
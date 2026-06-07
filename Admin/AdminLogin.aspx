<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="WAPPG30Assignment.Admin.AdminLogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-login-page">

        <div class="auth-wrapper">

            <div class="auth-card">

                <div class="auth-logo">

                    <img src="../Images/DOCKMASTERLOGO.png" alt="DockMaster Academy Logo" />

                </div>

                <h1 class="auth-title">
                    Admin Login
                </h1>

                <p class="auth-subtitle">
                    Access the DockMaster Academy administration dashboard.
                </p>

                <asp:ValidationSummary ID="vsAdminLogin"
                    runat="server"
                    ForeColor="Red"
                    CssClass="validation-error" />

                <div class="auth-form">

                    <div class="form-group">

                        <asp:Label ID="lblEmail"
                            runat="server"
                            Text="Email Address">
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

                        <asp:RegularExpressionValidator ID="revEmail"
                            runat="server"
                            ControlToValidate="txtEmail"
                            ErrorMessage="Invalid Email!"
                            ForeColor="Red"
                            ValidationExpression="^\w+([.-]?\w+)*@\w+([.-]?\w+)*(\.\w{2,3})+$">
                        </asp:RegularExpressionValidator>

                    </div>

                    <div class="form-group">

                        <asp:Label ID="lblPassword"
                            runat="server"
                            Text="Password">
                        </asp:Label>

                        <asp:TextBox ID="txtPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPassword"
                            runat="server"
                            ControlToValidate="txtPassword"
                            Display="Dynamic"
                            ErrorMessage="Password is required!"
                            ForeColor="Red">
                        </asp:RequiredFieldValidator>

                    </div>

                    <div class="btn-row">

                        <asp:Button ID="btnAdminLogin"
                            runat="server"
                            Text="Login"
                            CssClass="auth-submit-btn"
                            OnClick="btnAdminLogin_Click" />

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
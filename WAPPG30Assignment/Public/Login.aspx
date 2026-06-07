<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WAPPG30Assignment.Public.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="login-page">

        <div class="login-container">

            <h1>Member Login</h1>

            <p class="login-subtitle">
                Access your Docker learning dashboard.
            </p>

            <asp:ValidationSummary
                ID="ValidationSummary1"
                runat="server"
                CssClass="validation-summary"
                HeaderText="Please fix the following errors:" />

            <div class="form-group">

                <label>Email Address</label>

                <asp:TextBox
                    ID="txtEmail"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Email is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    ID="revEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"
                    ErrorMessage="Invalid email format."
                    CssClass="validation-error">
                </asp:RegularExpressionValidator>

            </div>

            <div class="form-group">

                <label>Password</label>

                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvPassword"
                    runat="server"
                    ControlToValidate="txtPassword"
                    ErrorMessage="Password is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

            </div>

            <div class="form-group">

                <asp:Button
                    ID="btnLogin"
                    runat="server"
                    Text="Login"
                    CssClass="login-btn"
                    OnClick="btnLogin_Click" />

            </div>

            <div class="login-register-link">

                <p>
                    Don't have an account?
                    <a href="Register.aspx">Register Here</a>
                </p>

                <p style="margin-top: 15px;">

                    <a href="../Admin/AdminLogin.aspx">
                        Login as Administrator
                    </a>

                </p>

            </div>

        </div>

    </section>

</asp:Content>
<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WAPPG30Assignment.Public.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-login-page">

        <div class="auth-wrapper">

            <div class="auth-card">

                <h1 class="auth-title">
                    Login
                </h1>

                <p class="auth-subtitle">
                    Access your DockMaster Academy learning dashboard.
                </p>

                <asp:ValidationSummary ID="vsLogin"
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

                        <asp:Button ID="btnLogin"
                            runat="server"
                            Text="Login"
                            CssClass="auth-submit-btn"
                            OnClick="btnLogin_Click" />

                    </div>

                    <div style="margin-top:20px; text-align:center;">

                        <asp:HyperLink ID="hlRegister"
                            runat="server"
                            NavigateUrl="~/Public/Register.aspx"
                            style="color:#38bdf8; font-weight:600;">

                            Don't have an account? Register Here

                        </asp:HyperLink>

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
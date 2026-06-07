<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WAPPG30Assignment.Public.Register" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-login-page">

        <div class="auth-wrapper">

            <div class="auth-card">

                <h1 class="auth-title">
                    Register
                </h1>

                <p class="auth-subtitle">
                    Create your DockMaster Academy learning account.
                </p>

                <asp:ValidationSummary ID="vsRegister"
                    runat="server"
                    ForeColor="Red"
                    CssClass="validation-error" />

                <div class="auth-form">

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

                        <asp:Label ID="lblPhone"
                            runat="server"
                            Text="Phone Number">
                        </asp:Label>

                        <asp:TextBox ID="txtPhone"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Phone">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvPhone"
                            runat="server"
                            ControlToValidate="txtPhone"
                            Display="Dynamic"
                            ErrorMessage="Phone Number is required!"
                            ForeColor="Red">
                        </asp:RequiredFieldValidator>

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

                    <div class="form-group">

                        <asp:Label ID="lblConfirmPassword"
                            runat="server"
                            Text="Confirm Password">
                        </asp:Label>

                        <asp:TextBox ID="txtConfirmPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password">
                        </asp:TextBox>

                        <asp:RequiredFieldValidator ID="rfvConfirmPassword"
                            runat="server"
                            ControlToValidate="txtConfirmPassword"
                            Display="Dynamic"
                            ErrorMessage="Confirm Password is required!"
                            ForeColor="Red">
                        </asp:RequiredFieldValidator>

                        <asp:CompareValidator ID="cvPassword"
                            runat="server"
                            ControlToCompare="txtPassword"
                            ControlToValidate="txtConfirmPassword"
                            ErrorMessage="Passwords does not match!"
                            ForeColor="Red">
                        </asp:CompareValidator>

                    </div>

                    <div class="btn-row">

                        <asp:Button ID="btnRegister"
                            runat="server"
                            CssClass="auth-submit-btn"
                            Text="Register"
                            OnClick="btnRegister_Click1" />

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
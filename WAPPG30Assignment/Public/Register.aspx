<%@ Page Title="Register" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="WAPPG30Assignment.Public.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="register-page">

        <div class="register-container">

            <h1>Create Your Account</h1>

            <p class="register-subtitle">
                Join DockMaster Academy and start learning Docker today.
            </p>

            <asp:ValidationSummary
                ID="ValidationSummary1"
                runat="server"
                CssClass="validation-summary"
                HeaderText="Please fix the following errors:" />

            <div class="form-group">

                <label>Full Name</label>

                <asp:TextBox
                    ID="txtFullName"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvFullName"
                    runat="server"
                    ControlToValidate="txtFullName"
                    ErrorMessage="Full Name is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

                <asp:RegularExpressionValidator
                    ID="revFullName"
                    runat="server"
                    ControlToValidate="txtFullName"
                    ValidationExpression="^[A-Za-z\s]+$"
                    ErrorMessage="Name must contain letters only."
                    CssClass="validation-error">
                </asp:RegularExpressionValidator>

            </div>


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
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Invalid email format."
                    CssClass="validation-error" SetFocusOnError="True"></asp:RegularExpressionValidator>

            </div>

            <div class="form-group">

                <label>Phone Number</label>

                <asp:TextBox
                    ID="txtPhone"
                    runat="server"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvPhone"
                    runat="server"
                    ControlToValidate="txtPhone"
                    ErrorMessage="Phone Number is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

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

                <label>Confirm Password</label>

                <asp:TextBox
                    ID="txtConfirmPassword"
                    runat="server"
                    TextMode="Password"
                    CssClass="form-control">
                </asp:TextBox>

                <asp:RequiredFieldValidator
                    ID="rfvConfirmPassword"
                    runat="server"
                    ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Confirm Password is required."
                    CssClass="validation-error">
                </asp:RequiredFieldValidator>

                <asp:CompareValidator
                    ID="cvPassword"
                    runat="server"
                    ControlToCompare="txtPassword"
                    ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Passwords do not match."
                    CssClass="validation-error">
                </asp:CompareValidator>

            </div>

            <div class="form-group">

                <asp:Button
                    ID="btnRegister"
                    runat="server"
                    Text="Register"
                    CssClass="register-btn"
                    OnClick="btnRegister_Click" />

            </div>

        </div>

    </section>

</asp:Content>
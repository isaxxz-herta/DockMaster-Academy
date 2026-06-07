<%@ Page Title="Support" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Support.aspx.cs" Inherits="WAPPG30Assignment.Public.Support" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="support-page">

        <div class="support-container">

            <div class="support-info">

                <h1>Contact Support</h1>

                <p>
                    Need help with your learning journey?
                    Reach out to the DockMaster Academy support team.
                </p>

                <div class="support-details">

                    <p>Email: support@dockmasteracademy.com</p>

                    <p>Phone: +60 12-345 6789</p>

                    <p>Location: Kuala Lumpur, Malaysia</p>

                </div>

            </div>

            <div class="support-form">

                <asp:ValidationSummary
                    ID="ValidationSummary1"
                    runat="server"
                    CssClass="validation-summary"
                    HeaderText="Please fix the following errors:" />

                <div class="form-group">

                    <label>Full Name</label>

                    <asp:TextBox
                        ID="txtName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator
                        ID="rfvName"
                        runat="server"
                        ControlToValidate="txtName"
                        ErrorMessage="Full Name is required."
                        CssClass="validation-error">
                    </asp:RequiredFieldValidator>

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
                        ValidationExpression="^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"
                        ErrorMessage="Invalid email format."
                        CssClass="validation-error">
                    </asp:RegularExpressionValidator>

                </div>

                <div class="form-group">

                    <label>Message</label>

                    <asp:TextBox
                        ID="txtMessage"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="6"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator
                        ID="rfvMessage"
                        runat="server"
                        ControlToValidate="txtMessage"
                        ErrorMessage="Message is required."
                        CssClass="validation-error">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnSubmit"
                        runat="server"
                        Text="Submit"
                        CssClass="support-btn" />

                </div>

            </div>

        </div>

    </section>

</asp:Content>
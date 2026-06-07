<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="WAPPG30Assignment.Member.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    My Profile
                </h1>

                <p>
                    Manage your account information.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Profile Information
                    </h2>

                    <p>
                        Update and manage your member account details.
                    </p>

                </div>

            </div>

            <div class="profile-avatar-section">

                <asp:Image ID="imgProfile"
                    runat="server"
                    CssClass="profile-avatar-image" />

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblFullName"
                        runat="server">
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
                        runat="server">
                    </asp:Label>

                    <asp:TextBox ID="txtEmail"
                        runat="server"
                        CssClass="form-control">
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
                        ValidationExpression="\w+([-.+']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        Display="Dynamic"
                        EnableClientScript="False">
                    </asp:RegularExpressionValidator>

                </div>

            </div>

            <div class="form-row">

                <div class="form-group">

                    <asp:Label ID="lblPhone"
                        runat="server">
                    </asp:Label>

                    <asp:TextBox ID="txtPhoneNumber"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator ID="rfvPhone"
                        runat="server"
                        ControlToValidate="txtPhoneNumber"
                        Display="Dynamic"
                        ErrorMessage="Phone Number is required!"
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="form-group">

                    <asp:Label ID="lblProfileImage"
                        runat="server"
                        Text="Profile Image">
                    </asp:Label>

                    <div class="file-upload-container">

                        <asp:FileUpload ID="fuProfileImage"
                            runat="server" />

                    </div>

                </div>

            </div>

            <div style="margin-top: 20px;">

                <asp:ValidationSummary ID="vsUpdate"
                    runat="server"
                    ForeColor="Red"
                    CssClass="validation-error" />

            </div>

            <div class="btn-row">

                <asp:Button ID="btnUpdateProfile"
                    runat="server"
                    Text="Update Profile"
                    CssClass="primary-action-btn"
                    OnClick="btnUpdateProfile_Click" />

            </div>

            <div style="margin-top: 24px;">

                <asp:Label ID="lblStatus"
                    runat="server"
                    CssClass="notification-info">
                </asp:Label>

            </div>

        </div>

    </div>

</asp:Content>
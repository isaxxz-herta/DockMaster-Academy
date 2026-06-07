<%@ Page Title="Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="WAPPG30Assignment.Member.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <section class="profile-page">

        <div class="profile-container">

            <h1>My Profile</h1>

            <p class="profile-subtitle">
                Manage and update your account information.
            </p>

            <div class="profile-form">

                <div class="form-group">

                    <label>Full Name</label>

                    <asp:TextBox
                        ID="txtFullName"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Email Address</label>

                    <asp:TextBox
                        ID="txtEmail"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <label>Phone Number</label>

                    <asp:TextBox
                        ID="txtPhone"
                        runat="server"
                        CssClass="form-control">
                    </asp:TextBox>

                </div>

                <div class="form-group">

                    <asp:Button
                        ID="btnUpdate"
                        runat="server"
                        Text="Update Profile"
                        CssClass="profile-btn" />

                </div>

            </div>

        </div>

    </section>

</asp:Content>
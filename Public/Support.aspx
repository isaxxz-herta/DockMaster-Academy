<%@ Page Title="Support and Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Support.aspx.cs" Inherits="WAPPG30Assignment.Public.Support" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Support and Feedback
                </h1>

                <p>
                    Submit your feedback or report issues regarding the learning platform.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Feedback Form
                    </h2>

                    <p>
                        Share your suggestions, report technical issues, or provide platform feedback.
                    </p>

                </div>

            </div>

            <div class="auth-form">

                <div class="form-group">

                    <asp:Label ID="lblMessage"
                        runat="server"
                        Text="Feedback Message">
                    </asp:Label>

                    <asp:TextBox 
                        ID="txtMessage" 
                        runat="server"
                        CssClass="form-control"
                        TextMode="MultiLine"
                        Rows="8">
                    </asp:TextBox>

                    <asp:RequiredFieldValidator 
                        ID="rfvMessage" 
                        runat="server"
                        ControlToValidate="txtMessage"
                        ErrorMessage="Feedback message is required."
                        ForeColor="Red">
                    </asp:RequiredFieldValidator>

                </div>

                <div class="btn-row">

                    <asp:Button 
                        ID="btnSubmitFeedback" 
                        runat="server"
                        Text="Submit Feedback"
                        CssClass="primary-action-btn"
                        OnClick="btnSubmitFeedback_Click" />

                </div>

                <div style="margin-top: 24px;">

                    <asp:Label ID="lblStatus"
                        runat="server"
                        CssClass="notification-info">
                    </asp:Label>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
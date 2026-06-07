<%@ Page Title="View Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ViewFeedback.aspx.cs" Inherits="WAPPG30Assignment.Admin.ViewFeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="management-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    User Feedback
                </h1>

                <p>
                    View feedback submitted by users.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Feedback List
                    </h2>

                    <p>
                        Review all submitted user feedback and platform comments.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView 
                    ID="gvFeedback" 
                    runat="server" 
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    GridLines="None">

                    <Columns>

                        <asp:BoundField 
                            DataField="FeedbackID" 
                            HeaderText="Feedback ID" />

                        <asp:BoundField 
                            DataField="FullName" 
                            HeaderText="User" />

                        <asp:BoundField 
                            DataField="FeedbackMessage" 
                            HeaderText="Feedback Message" />

                        <asp:BoundField 
                            DataField="FeedbackDate" 
                            HeaderText="Date Submitted" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
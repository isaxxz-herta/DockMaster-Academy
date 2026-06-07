<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AssessmentResults.aspx.cs" Inherits="WAPPG30Assignment.Member.AssessmentResults" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Assessment Results
                </h1>

                <p>
                    View your assessment attempts and performance.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Assessment Performance
                    </h2>

                    <p>
                        Review completed assessments, scores, and attempt history.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvResults"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    GridLines="None"
                    OnSelectedIndexChanged="gvResults_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField 
                            DataField="AssessmentTitle" 
                            HeaderText="Assessment" />

                        <asp:BoundField 
                            DataField="Score" 
                            HeaderText="Score" />

                        <asp:BoundField 
                            DataField="TotalMarks" 
                            HeaderText="Total Marks" />

                        <asp:BoundField 
                            DataField="AttemptStatus" 
                            HeaderText="Status" />

                        <asp:BoundField 
                            DataField="AttemptDate" 
                            HeaderText="Attempt Date" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>
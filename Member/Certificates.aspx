<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Certificates.aspx.cs" Inherits="WAPPG30Assignment.Member.Certificates" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="dashboard-container">

        <div class="dashboard-hero">

            <div class="dashboard-hero-content">

                <h1>
                    Certificates
                </h1>

                <p>
                    View your earned certificates.
                </p>

            </div>

        </div>

        <div class="section-card">

            <div class="section-card-header">

                <div>

                    <h2>
                        Earned Certificates
                    </h2>

                    <p>
                        Review certificates awarded after successfully completing courses.
                    </p>

                </div>

            </div>

            <div class="table-wrapper">

                <asp:GridView ID="gvCertificates"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="gridview"
                    GridLines="None"
                    OnSelectedIndexChanged="gvCertificates_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField 
                            DataField="CertificateCode" 
                            HeaderText="Certificate Code" />

                        <asp:BoundField 
                            DataField="CourseTitle" 
                            HeaderText="Course" />

                        <asp:BoundField 
                            DataField="IssueDate" 
                            HeaderText="Issue Date" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </div>

</asp:Content>

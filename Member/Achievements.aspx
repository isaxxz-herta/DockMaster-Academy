<%@ Page Title="Achievements" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Achievements.aspx.cs" Inherits="WAPPG30Assignment.Member.Achievements" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h1>
        Achievements
    </h1>

    <p>
        View your learning achievements and milestones.
    </p>

    <p>
        &nbsp;
    </p>

    <asp:GridView ID="gvAchievements" runat="server" AutoGenerateColumns="False">

        <Columns>

            <asp:BoundField DataField="AchievementTitle" HeaderText="Achievement" />

            <asp:BoundField DataField="AchievementDescription" HeaderText="Description" />

            <asp:BoundField DataField="DateEarned" HeaderText="Date Earned" />

        </Columns>

    </asp:GridView>

</asp:Content>
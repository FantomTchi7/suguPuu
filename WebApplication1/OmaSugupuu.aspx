<%@ Page Title="Vlad sugupuu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="OmaSugupuu.aspx.cs" Inherits="WebApplication1.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main>
        <h1>XML katsetamine: Vlad sugupuu</h1>
        <div class="row">
            <asp:Xml runat="server"
                DocumentSource="~/VladSugupuu.xml"
                TransformSource="~/VladParing.xslt">
            </asp:Xml>
        </div>
    </main>
</asp:Content>

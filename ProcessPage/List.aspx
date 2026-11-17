<%@ Page Title="Processes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true"
    CodeBehind="List.aspx.cs" Inherits="QlyMain.ProcessPage.List" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <section class="content-header">
        <h1>Processes</h1>
        <ol class="breadcrumb">
            <li><a href="~/index.aspx" runat="server"><i class="fa fa-dashboard"></i>Home</a></li>
            <li class="active">Processes</li>
        </ol>
    </section>
    <div class="content">
        <div class="panel panel-success">
            <div class="panel-heading">Add New Process</div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-md-3">
                        <label for="<%= txtCode.ClientID %>">Process code</label>
                        <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" MaxLength="50" />
                    </div>
                    <div class="col-md-5">
                        <label for="<%= txtName.ClientID %>">Process name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" MaxLength="100" />
                    </div>
                    <div class="col-md-2">
                        <label for="<%= txtSort.ClientID %>">Sort order</label>
                        <asp:TextBox ID="txtSort" runat="server" CssClass="form-control" TextMode="Number" Text="0" />
                    </div>
                    <div class="col-md-2">
                        <label>&nbsp;</label>
                        <asp:Button ID="btnAdd" runat="server" Text="Add" OnClick="btnAdd_Click" CssClass="btn btn-success btn-block" />
                    </div>
                </div>
                <asp:Label ID="lblMessage" runat="server" />
            </div>
        </div>

        <div class="panel">
            <div class="panel-body">
                <asp:GridView ID="gvProcess" runat="server" AutoGenerateColumns="False" DataKeyNames="ProcessID"
                    CssClass="table table-bordered table-condensed" ShowHeaderWhenEmpty="true" EmptyDataText="No data"
                    OnRowEditing="gvProcess_RowEditing" OnRowCancelingEdit="gvProcess_RowCancelingEdit"
                    OnRowUpdating="gvProcess_RowUpdating" OnRowCommand="gvProcess_RowCommand">
                    <Columns>
                        <asp:TemplateField HeaderText="Code">
                            <ItemTemplate><%# Eval("ProcessCode") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditCode" runat="server" CssClass="form-control" MaxLength="50" Text='<%# Bind("ProcessCode") %>' aria-label="Process code" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Name">
                            <ItemTemplate><%# Eval("ProcessName") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditName" runat="server" CssClass="form-control" MaxLength="100" Text='<%# Bind("ProcessName") %>' aria-label="Process name" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Sort">
                            <ItemTemplate><%# Eval("SortOrder") %></ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtEditSort" runat="server" CssClass="form-control" TextMode="Number" Text='<%# Bind("SortOrder") %>' aria-label="Sort order" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='label <%# (bool)Eval("IsActive") ? "label-success" : "label-default" %>'><%# (bool)Eval("IsActive") ? "Active" : "Inactive" %></span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="CreatedBy" HeaderText="Created by" ReadOnly="true" />
                        <asp:BoundField DataField="CreatedDate" HeaderText="Created" DataFormatString="{0:yyyy-MM-dd}" ReadOnly="true" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Edit" CssClass="btn btn-xs btn-primary" Text="Edit" />
                                <asp:LinkButton runat="server" CommandName="ToggleActive" CommandArgument='<%# Container.DataItemIndex %>'
                                    CssClass='<%# (bool)Eval("IsActive") ? "btn btn-xs btn-warning" : "btn btn-xs btn-success" %>'
                                    Text='<%# (bool)Eval("IsActive") ? "Deactivate" : "Activate" %>'
                                    OnClientClick='<%# (bool)Eval("IsActive") ? "return confirm(\"Hide this process from the Process dropdowns?\");" : "" %>' />
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:LinkButton runat="server" CommandName="Update" CssClass="btn btn-xs btn-success" Text="Save" />
                                <asp:LinkButton runat="server" CommandName="Cancel" CssClass="btn btn-xs btn-default" Text="Cancel" />
                            </EditItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Empleados1.aspx.cs" Inherits="GesPresta.Empleados1" %>

<%@ Register src="Cabecera.ascx" tagname="Cabecera" tagprefix="uc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Empleados - Practica 2 Mavio Borges Santos</title>
       <link href="HojaEstilos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <uc1:Cabecera ID="Cabecera1" runat="server" />
        <div class="container">

            
            <div class="form_empleados">
                <h3 class="text-center" > DATOS DE LOS EMPLEADOS </h3>
                 <div>
                      <span class="form_lbl">Codigo Empleado</span>
                     
                     <asp:TextBox ID="txtCodEmp" runat="server" style="margin-left: 0px" Width="371px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     <span class="form_lbl">NIF</span>
                     <asp:TextBox ID="txtNifEmp" runat="server" style="margin-left: 0px" Width="366px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Apellidos y Nombre</span>
                     <asp:TextBox ID="txtNomEmp" runat="server" style="margin-left: 0px" Width="476px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Dirección</span>
                     <asp:TextBox ID="txtDirEmp" runat="server" style="margin-left: 0px" Width="843px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Ciudad</span>
                     <asp:TextBox ID="txtCiuEmp" runat="server" style="margin-left: 0px" Width="358px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Teléfonos</span>
                     <asp:TextBox ID="txtTelEmp" runat="server" style="margin-left: 0px" Width="820px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Fecha de Nacimiento</span>
                     <asp:TextBox ID="txtFnaEmp" runat="server" style="margin-left: 0px" Width="264px"></asp:TextBox>
                </div>
                <br />
                 <div>
                     
                     <span class="form_lbl">Fecha de Ingreso</span> <asp:TextBox ID="txtFinEmp" runat="server" style="margin-left: 0px" Width="270px"></asp:TextBox>
                </div>
                <br />

               
                <div style="width: 1129px">
                      <span class="form_lbl">Sexo</span>
                      <asp:RadioButtonList ID="rblSexEmp" runat="server" RepeatDirection="Horizontal" Width="231px">
                          <asp:ListItem Selected="True" Value="H">Hombre</asp:ListItem>
                          <asp:ListItem Value="M">Mujer</asp:ListItem>
                      </asp:RadioButtonList>
                      <div>
                          
                      <span class="form_lbl">Departamento</span>
                          <asp:DropDownList ID="ddlDepEmp" runat="server">
                              <asp:ListItem Selected="True">Investigación</asp:ListItem>
                              <asp:ListItem>Desarrollo</asp:ListItem>
                              <asp:ListItem>Innovación</asp:ListItem>
                              <asp:ListItem>Administración</asp:ListItem>
                          </asp:DropDownList>
                          <div class="text-center">
                              <asp:Button ID="cmdEnviar" runat="server" Text="Enviar" OnClick="cmdEnviar_Click" />
                          </div>
                      </div>
                </div>

               
             </div>
        </div>
        <p>
            <asp:Label ID="lblValores" runat="server" BackColor="#66FFFF" EnableTheming="True" Visible="False" Width="60%"></asp:Label>
        </p>
    </form>
</body>
</html>

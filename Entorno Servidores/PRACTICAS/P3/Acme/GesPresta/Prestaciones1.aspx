<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Prestaciones1.aspx.cs" Inherits="GesPresta.Prestaciones1" %>

<%@ Register src="Cabecera.ascx" tagname="Cabecera" tagprefix="uc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Prestaciones -  Mavio Borges Santos</title>
     <link href="HojaEstilos.css" rel="stylesheet" />
   
</head>
<body>
    <form id="form1" runat="server">
        <uc1:Cabecera ID="Cabecera1" runat="server" />
         <div class="container">

      
      <div class="form_prestaciones">
          <h2 class="text-center" > DATOS DE LAS PRESTACIONES </h2>
           <div>
                <span class="form_lbl">Codigo Prestación</span>
               
               <asp:TextBox ID="txtCodPre" runat="server" style="margin-left: 0px" Width="371px"></asp:TextBox>
          </div>
          <br />
           <div>
               <span class="form_lbl">Descripción</span>
               <asp:TextBox ID="txtDesPre" runat="server" style="margin-left: 0px" Width="366px"></asp:TextBox>
          </div>
          <br />
           <div>
               
               <span class="form_lbl">Importe Fijo</span>
               <asp:TextBox ID="txtImpPre" runat="server" style="margin-left: 0px" Width="476px"></asp:TextBox>
          </div>
          <br />
           <div>
               
               <span class="form_lbl">Porcentaje Del Importe</span>
               <asp:TextBox ID="txtPorPre" runat="server" style="margin-left: 0px" Width="199px"></asp:TextBox>
          </div>
          <br />

         
          <div style="width: 1129px">
                <div>
                    
                <span class="form_lbl">Departamento</span>
                    <asp:DropDownList ID="ddlTipPre" runat="server">
                        <asp:ListItem>Dentaria</asp:ListItem>
                        <asp:ListItem>Familiar</asp:ListItem>
                        <asp:ListItem Selected="True">Ocular</asp:ListItem>
                        <asp:ListItem>Otras</asp:ListItem>
                    </asp:DropDownList>
                    <div class="text-center">
                        <asp:Button ID="cmdEnviar" runat="server" Text="Enviar" PostBackUrl="~/Prestaciones1Respuesta.aspx" OnClick="cmdEnviar_Click" />
                    </div>
                </div>
          </div>

         
          <br />
          <br />
          <br />
          <br />

         
       </div>
  </div>
    </form>
</body>
</html>

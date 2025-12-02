<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EmpleadosCalendar.aspx.cs" Inherits="GesPresta.EmpleadosCalendar" %>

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

               
                <div style="width: 1129px; height: 71px;">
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
                          
                      </div>
                </div>
                                               <div class="text-">

     
     &nbsp;<span class="form_lbl">Fecha de Nacimiento</span>
                                                   
                                                   
                                                     <asp:TextBox ID="txtFnaEmp" CssClass="d-block" runat="server" style="margin-left: 0px" Width="231px"></asp:TextBox>
                                                   <asp:Calendar ID="cFnaEmp" runat="server" BackColor="White" BorderColor="#999999" CellPadding="4" DayNameFormat="Shortest" Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" Height="180px" Width="200px" style="margin-left: 273px; margin-top: 0px" OnSelectionChanged="cFnaEmp_SelectionChanged">
                                                       <DayHeaderStyle BackColor="#CCCCCC" Font-Bold="True" Font-Size="7pt" />
                                                       <NextPrevStyle VerticalAlign="Bottom" />
                                                       <OtherMonthDayStyle ForeColor="#808080" />
                                                       <SelectedDayStyle BackColor="#666666" Font-Bold="True" ForeColor="White" />
                                                       <SelectorStyle BackColor="#CCCCCC" />
                                                       <TitleStyle BackColor="#999999" BorderColor="Black" Font-Bold="True" />
                                                       <TodayDayStyle BackColor="#CCCCCC" ForeColor="Black" />
                                                       <WeekendDayStyle BackColor="#FFFFCC" />
                                                   </asp:Calendar>
  
    <div style="margin-left: 2px; margin-top: 26px">
     
     <span class="form_lbl">Fecha de Ingreso</span> <asp:TextBox ID="txtFinEmp" runat="server" style="margin-left: 0px" Width="270px"></asp:TextBox>
                                                   <asp:Calendar ID="cFinEmp" runat="server" BackColor="White" BorderColor="#999999" CellPadding="4" DayNameFormat="Shortest" Font-Names="Verdana" Font-Size="8pt" ForeColor="Black" Height="180px" Width="200px" style="margin-left: 273px; margin-top: 0px" OnSelectionChanged="cFinEmp_SelectionChanged">
                                                       <DayHeaderStyle BackColor="#CCCCCC" Font-Bold="True" Font-Size="7pt" />
                                                       <NextPrevStyle VerticalAlign="Bottom" />
                                                       <OtherMonthDayStyle ForeColor="#808080" />
                                                       <SelectedDayStyle BackColor="#666666" Font-Bold="True" ForeColor="White" />
                                                       <SelectorStyle BackColor="#CCCCCC" />
                                                       <TitleStyle BackColor="#999999" BorderColor="Black" Font-Bold="True" />
                                                       <TodayDayStyle BackColor="#CCCCCC" ForeColor="Black" />
                                                       <WeekendDayStyle BackColor="#FFFFCC" />
                                                   </asp:Calendar>
  
</div>
 <div>
                    <div class="">
     <span class="d-block w-100" style="width:100%;">Antiguedad:</span>

</div>
   
      <asp:TextBox ID="txtAnyos" runat="server" style="margin-left: 0px; margin-top: 13px;" Width="168px"></asp:TextBox>   <span class="text-left">Años</span> 
     <br />
      <asp:TextBox ID="txtMeses" runat="server" style="margin-left: 0px; margin-top: 11px;" Width="164px"></asp:TextBox>   <span class="text-left">Meses</span> 
     <br />
      <asp:TextBox ID="txtDias" runat="server" style="margin-left: 0px; margin-top: 14px;" Width="164px"></asp:TextBox>   <span class="text-left">Dias</span>
     <br />
     <br />
     <asp:Label ID="lblError1" runat="server" CssClass="errAlert " Text=""></asp:Label>
     <asp:Label ID="lblError2" runat="server" CssClass="errAlert " Text=""></asp:Label>
     <asp:Label ID="lblError3" runat="server" CssClass="errAlert " Text=""></asp:Label>
</div>
</div>
                <div class="text-center">
    <asp:Button ID="cmdEnviar" runat="server" Text="Enviar" OnClick="cmdEnviar_Click" />

</div>
 
             </div>
        </div>
        <p>
            &nbsp;</p>
    </form>
</body>
</html>

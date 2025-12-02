<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GesPresta.Default" %>

<%@ Register src="Cabecera.ascx" tagname="Cabecera" tagprefix="uc1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Practica 2 - Mavio Borges Santos 2DAW</title>
    <link href="HojaEstilos.css" rel="stylesheet" />

</head>
<body>
    <form id="form1" runat="server">
        <uc1:Cabecera ID="Cabecera" runat="server" />   
        
        <div class="container">
               <p class="p_body" >
                   La corporación ACME está comrometida con sus empleados. Para ello ha estabelecido una seria de prestaciones que pueden utilizar sus empleados para obtener auidas sociales asociados a diversos gastos de tipo familiar, médico, etc.</p>
               <p class="p_body">
                   Esta aplicación a través de Web permite realizar todas las tareas de gestión realacionadas con la prestación de ayudas a los empleados.</p>
               <p class="p_body">
                   Para cualquier duda o consulta puede contactar con el Departamento de Ayuda Social:  <a href="mailto:ayuda.social@acme.com">  ayuda.social@acme.com  </a>  </p>

    
        </div>
    </form>

</body>
</html>

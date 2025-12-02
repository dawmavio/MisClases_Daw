using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GesPresta
{
    public partial class EmpleadosCalendar : System.Web.UI.Page
    {
        private void ValidarFechas()
        {
            // Ocultamos errores previos
            lblError1.Visible = lblError2.Visible = lblError3.Visible = false;

            DateTime hoy = DateTime.Now;

            if (cFnaEmp.SelectedDate != DateTime.MinValue && cFinEmp.SelectedDate != DateTime.MinValue)
            {
                // Validaciones
                if (cFinEmp.SelectedDate < cFnaEmp.SelectedDate)
                {
                    lblError1.Text = "Error: la fecha de ingreso no puede ser menor que la de nacimiento.";
                    lblError1.ForeColor = System.Drawing.Color.Red;
                    lblError1.Visible = true;
                }
                else if (cFinEmp.SelectedDate > hoy)
                {
                    lblError2.Text = "Error: la fecha de ingreso no puede ser mayor que la fecha actual.";
                    lblError2.ForeColor = System.Drawing.Color.Red;
                    lblError2.Visible = true;
                }
                else if (cFnaEmp.SelectedDate > hoy)
                {
                    lblError3.Text = "Error: la fecha de nacimiento no puede ser mayor que la fecha actual.";
                    lblError3.ForeColor = System.Drawing.Color.Red;
                    lblError3.Visible = true;
                }
                else
                {
                    CalcularAntiguedad();
                }
            }
        }
        private void CalcularAntiguedad()
        {
            DateTime hoy = DateTime.Now;
            TimeSpan diferencia = hoy - cFinEmp.SelectedDate;
            DateTime fechaMin = new DateTime(1, 1, 1);

            txtAnyos.Text = ((fechaMin + diferencia).Year - 1).ToString();
            txtMeses.Text = ((fechaMin + diferencia).Month - 1).ToString();
            txtDias.Text = ((fechaMin + diferencia).Day).ToString();
        }




        protected void Page_Load(object sender, EventArgs e)
        {

            txtCodEmp.Focus();
            // Sitúa el foco en el elemento Código Empleado
        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void RadioButtonList2_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void RadioButton1_CheckedChanged(object sender, EventArgs e)
        {

        }

        protected void RadioButton1_CheckedChanged1(object sender, EventArgs e)
        {

        }

        protected void cmdEnviar_Click(object sender, EventArgs e)
        {

        }

        protected void cFnaEmp_SelectionChanged(object sender, EventArgs e)
        {
            txtFnaEmp.Text = cFnaEmp.SelectedDate.ToShortDateString();
            ValidarFechas();
        }

        protected void cFinEmp_SelectionChanged(object sender, EventArgs e)
        {
            txtFinEmp.Text = cFinEmp.SelectedDate.ToShortDateString();
            ValidarFechas();
        }
    }
}
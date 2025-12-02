using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Runtime.InteropServices.ComTypes;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace PRACTICA21_MAVIO_BORGES_SANTOS
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        const decimal IVA = 0.21m;
        const decimal EUR_TO_USD = 1.1672m;
        const decimal EUR_TO_GBP = 0.8740m;

        private void btnCalcular_Click(object sender, EventArgs e)
        {
            try
            {
                decimal precioBase = decimal.Parse(txtPrecioBase.Text);
                decimal desc = decimal.Parse(txtDesc.Text);
                int minUno = int.Parse(txtMinUno.Text);
                int minDos = int.Parse(txtMinDos.Text);
                int minTres = int.Parse(txtMinTres.Text);


                int secUno = int.Parse(txtSecUno.Text);
                int secDos = int.Parse(txtSecDos.Text);
                int secTres = int.Parse(txtSecTres.Text);

                decimal precioNeto, precioIva, totEur, totUsd, totGbp;
                if (minUno < 0 || minDos < 0 || minTres < 0 || secUno < 0 || secDos < 0 || secTres < 0 || precioBase < 0 || desc < 0) // mientras no exista niguna entrada negativa
                {
                    MessageBox.Show("ERROR: No se admiten numeros negativos.");
                }
                else
                {                   
                    // Calcular segundos y minutos
                    int totalSec = (minUno * 60 + secUno) + (minDos * 60 + secDos) + (minTres * 60 + secTres);
                    int minTot = totalSec / 60;
                    totalSec = totalSec % 60;
                    lblDurTot.Text = $"Duración total: {minTot:D2}:{totalSec:D2}";


                    //Calcular importes
                    precioNeto = precioBase * (1 - desc);
                    precioIva = (IVA * precioNeto) ;
                    totEur = precioNeto + precioIva;
                    totUsd = totEur * EUR_TO_USD;
                    totGbp = totEur * EUR_TO_GBP;

                    lblPrecioNeto.Text = $"Neto: {precioNeto.ToString("C2")}" ;
                    lblIVA.Text =$"IVA: {precioIva.ToString("C2")} ";
                    lblTotEUR.Text =$"Total(EUR) {totEur.ToString("C2")}";
                    lblTotUSD.Text = $"Total(USD) {totUsd.ToString("C2")}";
                    lblTotGBP.Text = $"Total(GBP) {totGbp.ToString("C2")}";
                }
            }
            catch (FormatException)
            {
                MessageBox.Show("Revisa los campos, los formatos tiene que ser numericos.");
            }

        }
    }
}

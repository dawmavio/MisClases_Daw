using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace PRACTICA21_MAVIO_BORGES_SANTOS
{
    internal class Program
    {
        static void Main(string[] args)

        {

            const decimal IVA = 0.21m;
            const decimal EUR_TO_USD = 1.1672m;
            const decimal EUR_TO_GBP = 0.8740m;

            try
            {
                //DATOS DE CANCION

                Console.WriteLine("Inserta los minutos de la primera cancion:"); //minuto 1
                int minUno = int.Parse(Console.ReadLine());
                Console.WriteLine("Inserta los segundos de la primera cancion:");
                int secUno = int.Parse(Console.ReadLine());

                Console.WriteLine("Inserta los minutos de la segunda cancion:"); //minuto 2
                int minDos = int.Parse(Console.ReadLine());
                Console.WriteLine("Inserta los segundos de la segunda cancion:");
                int secDos = int.Parse(Console.ReadLine());

                Console.WriteLine("Inserta los minutos de la tercera cancion:"); //minuto 3
                int minTres = int.Parse(Console.ReadLine());
                Console.WriteLine("Inserta los segundos de la tercera cancion:");
                int secTres = int.Parse(Console.ReadLine());

                Console.WriteLine("Inserta el Precio Base: Ejemplo 12");
                decimal precioBase = decimal.Parse(Console.ReadLine());

                Console.WriteLine("Inserta su descuento: Ejemplo 0,15");
                decimal desc = decimal.Parse(Console.ReadLine());

               

                decimal precioNeto, precioIva, totEur, totUsd, totGbp;

                if (minUno < 0 || minDos < 0 || minTres < 0 || secUno < 0 || secDos < 0 || secTres < 0 || precioBase < 0 || desc < 0) //Evitandola  entrada negativa
                {
                    Console.WriteLine("ERROR: No se admiten numeros negativos.");
                }
                else
                {
                    // Calcular segundos y minutos
                    int totalSec = (minUno * 60 + secUno) + (minDos * 60 + secDos) + (minTres * 60 + secTres);
                    int minTot = totalSec / 60;
                    totalSec = totalSec % 60;


                    //Calcular importes
                    precioNeto = precioBase * (1 - desc);
                    precioIva = (IVA * precioNeto);
                    totEur = precioNeto + precioIva;
                    totUsd = totEur * EUR_TO_USD;
                    totGbp = totEur * EUR_TO_GBP;

                    Console.WriteLine("Detalles de Financiacion: \r\n");
                    Console.WriteLine($"Neto: {precioNeto.ToString("C2")}");
                    Console.WriteLine($"IVA: {precioIva.ToString("C2")} ");
                    Console.WriteLine($"Total(EUR) {totEur.ToString("C2")}");
                    Console.WriteLine($"Total(USD) {totUsd.ToString("C2")}");
                    Console.WriteLine($"Total(GBP) {totGbp.ToString("C2")}");


                    Console.WriteLine($"Duración total: {minTot:D2}:{totalSec:D2}");
                }
               

            }
            catch (FormatException Fex)
            {
                string menssageError = $"Revisa el tipo de formato a introducir, solo pueden ser numericos. Error: {Fex}";
            }
            Console.WriteLine("Presiona cualquier tecla para salir...");
            Console.ReadKey();
        }
    }
}

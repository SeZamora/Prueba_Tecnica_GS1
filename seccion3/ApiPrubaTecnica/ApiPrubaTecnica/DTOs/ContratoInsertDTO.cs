using System.ComponentModel.DataAnnotations.Schema;
using System.ComponentModel.DataAnnotations;

namespace ApiPrubaTecnica.DTOs
{
    public class ContratoInsertDTO
    { 
        public int IdSubdireccion { get; set; }
        public int IdTpcontrato { get; set; }
        public int IdEmpleado { get; set; }
        public int IdDepartamento { get; set; }
        public int IdPuesto { get; set; }
        public double Salario { get; set; }

    }
}

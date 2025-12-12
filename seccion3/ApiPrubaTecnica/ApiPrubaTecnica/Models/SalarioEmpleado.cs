
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("salario_empleado")]
    public class SalarioEmpleado
    {
        [Key]
        [Column("id_salario")]
        public int IdSalario { get; set; }

        [Column("salario")]
        public decimal Salario { get; set; }

        [Column("fecha_inicio")]
        public DateTime FechaInicio { get; set; }

        [Column("fecha_final")]
        public DateTime? FechaFinal { get; set; }

        [Column("id_empleado")]
        public int IdEmpleado { get; set; }

        [ForeignKey(nameof(IdEmpleado))]
        public Empleado Empleado { get; set; }

        public ICollection<ContratoEmpleado> Contratos { get; set; } = new List<ContratoEmpleado>();
    }
}


using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("contrato_empleado")]
    public class ContratoEmpleado
    {
        [Key]
        [Column("id_contrato")]
        public int IdContrato { get; set; }

        [Column("fecha_inicio")]
        public DateTime FechaInicio { get; set; }

        [Column("fecha_fin")]
        public DateTime? FechaFin { get; set; }

        [Column("activo")]
        public bool Activo { get; set; }

        [Column("id_subdireccion")]
        public int IdSubdireccion { get; set; }

        [Column("id_tpcontrato")]
        public int IdTpcontrato { get; set; }

        [Column("id_empleado")]
        public int IdEmpleado { get; set; }

        [Column("id_departamento")]
        public int IdDepartamento { get; set; }

        [Column("id_puesto")]
        public int IdPuesto { get; set; }

        [Column("id_salario")]
        public int IdSalario { get; set; }

      
        [ForeignKey(nameof(IdSubdireccion))]
        public Subdireccion Subdireccion { get; set; }

        [ForeignKey(nameof(IdTpcontrato))]
        public TipoContrato TipoContrato { get; set; }

        [ForeignKey(nameof(IdEmpleado))]
        public Empleado Empleado { get; set; }

        [ForeignKey(nameof(IdDepartamento))]
        public Departamento Departamento { get; set; }

        [ForeignKey(nameof(IdPuesto))]
        public Puesto Puesto { get; set; }

        [ForeignKey(nameof(IdSalario))]
        public SalarioEmpleado SalarioEmpleado { get; set; }
    }
}

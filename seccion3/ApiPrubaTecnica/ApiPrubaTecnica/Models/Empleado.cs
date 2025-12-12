using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("empleado")]
    public class Empleado
    {
        [Key]
        [Column("id_empleado")]
        public int IdEmpleado { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        [Column("apellido")]
        public string Apellido { get; set; }

        [Column("usuario")]
        public string Usuario { get; set; }

        [Column("clave")]
        public string Clave { get; set; }

        [Column("activo")]
        public bool Activo { get; set; }

   
        public ICollection<SalarioEmpleado> Salarios { get; set; } = new List<SalarioEmpleado>();
        public ICollection<ContratoEmpleado> Contratos { get; set; } = new List<ContratoEmpleado>();
        public ICollection<Departamento> DepartamentosJefe { get; set; } = new List<Departamento>();
    }
}

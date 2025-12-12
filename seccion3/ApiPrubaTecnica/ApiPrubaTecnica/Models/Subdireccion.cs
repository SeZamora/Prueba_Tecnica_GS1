using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("subdireccion")]
    public class Subdireccion
    {
        [Key]
        [Column("id_subdireccion")]
        public int IdSubdireccion { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        [Column("id_departamento")]
        public int IdDepartamento { get; set; }

        [ForeignKey(nameof(IdDepartamento))]
        public Departamento Departamento { get; set; }

        public ICollection<ContratoEmpleado> Contratos { get; set; } = new List<ContratoEmpleado>();
    }
}
    
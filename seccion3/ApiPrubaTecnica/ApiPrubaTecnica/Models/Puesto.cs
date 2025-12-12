using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("puesto")]
    public class Puesto
    {
        [Key]
        [Column("id_puesto")]
        public int IdPuesto { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        [Column("id_unidad")]
        public int IdUnidad { get; set; }

        [ForeignKey(nameof(IdUnidad))]
        public UnidadOrganizacional UnidadOrganizacional { get; set; }

        public ICollection<ContratoEmpleado> Contratos { get; set; } = new List<ContratoEmpleado>();
    }
}

using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("unidad_organizacional")]
    public class UnidadOrganizacional
    {
        [Key]
        [Column("id_unidad")]
        public int IdUnidad { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        public ICollection<Puesto> Puestos { get; set; } = new List<Puesto>();
    }
}

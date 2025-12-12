using System.Collections.Generic;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;

    [Table("departamento")]
    public class Departamento
    {
        [Key]
        [Column("id_departamento")]
        public int IdDepartamento { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        [Column("descripcion")]
        public string Descripcion { get; set; }

        [Column("id_subdireccion")]
        public int IdSubdireccion { get; set; }

        [ForeignKey(nameof(IdSubdireccion))]
        public Subdireccion Subdireccion { get; set; }
    }

}

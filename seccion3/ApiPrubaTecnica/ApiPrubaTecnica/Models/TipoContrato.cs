using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace ApiPrubaTecnica.Models
{
    [Table("tipo_contrato")]
    public class TipoContrato
    {
        [Key]
        [Column("id_tpcontrato")]
        public int IdTpcontrato { get; set; }

        [Column("nombre")]
        public string Nombre { get; set; }

        public ICollection<ContratoEmpleado> Contratos { get; set; } = new List<ContratoEmpleado>();
    }
}

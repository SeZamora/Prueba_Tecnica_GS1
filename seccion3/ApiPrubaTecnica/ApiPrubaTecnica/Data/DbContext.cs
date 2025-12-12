using Microsoft.EntityFrameworkCore;
using ApiPrubaTecnica.Models;

namespace ApiPrubaTecnica.Data
{
    public class Gs1Context : DbContext
    {
        public Gs1Context(DbContextOptions<Gs1Context> options) : base(options) { }

        public DbSet<Empleado> Empleados { get; set; }
        public DbSet<Departamento> Departamentos { get; set; }
        public DbSet<TipoContrato> TiposContrato { get; set; }
        public DbSet<UnidadOrganizacional> UnidadesOrganizacionales { get; set; }
        public DbSet<Puesto> Puestos { get; set; }
        public DbSet<SalarioEmpleado> SalariosEmpleado { get; set; }
        public DbSet<Subdireccion> Subdirecciones { get; set; }
        public DbSet<ContratoEmpleado> ContratosEmpleado { get; set; }

    }

}

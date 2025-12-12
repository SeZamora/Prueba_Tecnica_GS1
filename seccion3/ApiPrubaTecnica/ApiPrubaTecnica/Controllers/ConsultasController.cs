using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ApiPrubaTecnica.Data;
using ApiPrubaTecnica.Models;
using System;
using System.Linq;
using System.Threading.Tasks;

namespace ApiPrubaTecnica.Controllers
{
    [ApiController]
    [Route("gs1/[controller]")]
    [Authorize]
    public class ConsultasController : ControllerBase
    {
        private readonly Gs1Context _context;

        public ConsultasController(Gs1Context context)
        {
            _context = context;
        }


        private int? GetCurrentEmpleadoId()
        {
            var v = HttpContext.Items["IdEmpleado"]?.ToString();
            if (int.TryParse(v, out var id)) return id;
            return null;
        }


        [HttpGet("empleados-salario-mas-alto")]
        public async Task<IActionResult> EmpleadosSalarioMasAlto()
        {
            var query = await _context.Empleados
                .Where(e => e.Activo)
                .Select(e => new
                {
                    e.IdEmpleado,
                    e.Nombre,
                    e.Apellido,
                    SalarioActual = e.Salarios.FirstOrDefault(s => s.FechaFinal == null).Salario
                })
                .OrderByDescending(e => e.SalarioActual)
                .ToListAsync();

            return Ok(query);
        }

        [HttpGet("empleados-ordenados")]
        public async Task<IActionResult> EmpleadosOrdenados()
        {
            var query = await _context.Empleados
                .OrderByDescending(e => e.Apellido)
                .ThenBy(e => e.Nombre)
                .Select(e => new { e.IdEmpleado, e.Nombre, e.Apellido })
                .ToListAsync();

            return Ok(query);
        }

        [HttpGet("empleados-por-departamento")]
        public async Task<IActionResult> EmpleadosPorDepartamento()
        {
            var query = await _context.ContratosEmpleado
                .Where(c => c.Activo)
                .Include(c => c.Empleado)
                .Include(c => c.Departamento)
                .GroupBy(c => new { c.IdDepartamento, c.Departamento.Nombre })
                .Select(g => new
                {
                    g.Key.IdDepartamento,
                    g.Key.Nombre,
                    Empleados = g.Select(c => new { c.Empleado.IdEmpleado, c.Empleado.Nombre, c.Empleado.Apellido })
                })
                .ToListAsync();

            return Ok(query);
        }

        [HttpGet("empleados-salario-bajo-promedio")]
        public async Task<IActionResult> EmpleadosSalarioBajoPromedio()
        {
            var fecha12Meses = DateTime.Now.AddMonths(-12);

 
            var promedios = await _context.SalariosEmpleado
                .Where(s => s.FechaInicio >= fecha12Meses)
                .GroupBy(s => s.IdEmpleado)
                .Select(g => new
                {
                    IdEmpleado = g.Key,
                    Promedio = g.Average(s => s.Salario)
                })
                .ToListAsync();

            var minPromedio = promedios.Min(p => p.Promedio);

            var query = promedios
                .Where(p => p.Promedio == minPromedio)
                .Join(_context.Empleados.AsEnumerable(),
                      p => p.IdEmpleado,
                      e => e.IdEmpleado,
                      (p, e) => new
                      {
                          e.IdEmpleado,
                          e.Nombre,
                          e.Apellido,
                          Promedio12Meses = p.Promedio
                      })
                .ToList();

            return Ok(query);
        }




        [HttpGet("mi-salario")]
        [Authorize]
        public async Task<IActionResult> MiSalario()
        {
   
            var idEmpleadoStr = User.FindFirst("id_empleado")?.Value;
            if (string.IsNullOrEmpty(idEmpleadoStr)) return Unauthorized();

            var idEmpleado = int.Parse(idEmpleadoStr);

            var salarios = await _context.SalariosEmpleado
                .Where(s => s.IdEmpleado == idEmpleado)
                .OrderByDescending(s => s.FechaInicio)
                .Take(2)
                .Select(s => new { s.Salario, s.FechaInicio, s.FechaFinal })
                .ToListAsync();

            return Ok(salarios);
        }

    }
}

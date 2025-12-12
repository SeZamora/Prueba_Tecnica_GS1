using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ApiPrubaTecnica.Data;
using ApiPrubaTecnica.Models;
using ApiPrubaTecnica.DTOs;
using System;
using System.Threading.Tasks;

namespace ApiPrubaTecnica.Controllers
{
    [ApiController]
    [Route("gs1/[controller]")]
    [Authorize]
    public class ContratoEmpleadoController : ControllerBase
    {
        private readonly Gs1Context _context;

        public ContratoEmpleadoController(Gs1Context context)
        {
            _context = context;
        }


        private int? GetCurrentEmpleadoId()
        {
            var v = HttpContext.Items["IdEmpleado"]?.ToString();
            if (int.TryParse(v, out var id)) return id;
            return null;
        }


        private async Task SetSessionEmpleadoIdAsync(int? idEmpleado)
        {
            if (idEmpleado.HasValue)
            {
                await _context.Database.ExecuteSqlRawAsync($"SET @id_empleado_sesion = {idEmpleado.Value};");
            }
            else
            {
                await _context.Database.ExecuteSqlRawAsync("SET @id_empleado_sesion = NULL;");
            }
        }


        [HttpPost]
        public async Task<IActionResult> CrearContrato([FromBody] ContratoInsertDTO dto)
        {

            var operadorId = GetCurrentEmpleadoId();

         
            await using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {

                await SetSessionEmpleadoIdAsync(operadorId);


                var contratoAnterior = await _context.ContratosEmpleado
                    .Where(c => c.IdEmpleado == dto.IdEmpleado && c.Activo)
                    .FirstOrDefaultAsync();

                if (contratoAnterior != null)
                {
                    contratoAnterior.Activo = false;
                    _context.ContratosEmpleado.Update(contratoAnterior);
                  
                }

    
                var salario = new SalarioEmpleado
                {
                    IdEmpleado = dto.IdEmpleado,
                    Salario = (decimal)dto.Salario,
                    FechaInicio = DateTime.UtcNow
                };
                _context.SalariosEmpleado.Add(salario);
                await _context.SaveChangesAsync(); 


                var contrato = new ContratoEmpleado
                {
                    IdEmpleado = dto.IdEmpleado,
                    IdDepartamento = dto.IdDepartamento,
                    IdPuesto = dto.IdPuesto,
                    IdSubdireccion = dto.IdSubdireccion,
                    IdTpcontrato = dto.IdTpcontrato,
                    IdSalario = salario.IdSalario,
                    FechaInicio = DateTime.UtcNow,
                    Activo = true
                };

                _context.ContratosEmpleado.Add(contrato);
                await _context.SaveChangesAsync();

                await transaction.CommitAsync();

                return CreatedAtAction(nameof(GetContratoById), new { id = contrato.IdContrato }, contrato);
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
              
                return StatusCode(500, new { message = "Error al crear contrato", detail = ex.Message });
            }
        }

        [HttpGet("{id}")]
        public async Task<IActionResult> GetContratoById(int id)
        {
            var contrato = await _context.ContratosEmpleado
                .Include(c => c.Empleado)
                .Include(c => c.Departamento)
                .Include(c => c.Puesto)
                .Include(c => c.Subdireccion)
                .Include(c => c.TipoContrato)
                .Include(c => c.SalarioEmpleado)
                .FirstOrDefaultAsync(c => c.IdContrato == id);

            if (contrato == null) return NotFound();
            return Ok(contrato);
        }


        [HttpPut("desactivar/{id}")]
        public async Task<IActionResult> DesactivarContrato(int id)
        {
            var operadorId = GetCurrentEmpleadoId();

            await using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                await SetSessionEmpleadoIdAsync(operadorId);

                var contrato = await _context.ContratosEmpleado.FindAsync(id);
                if (contrato == null) return NotFound();

                contrato.Activo = false;
                _context.ContratosEmpleado.Update(contrato);
                await _context.SaveChangesAsync();

                await transaction.CommitAsync();
                return Ok(contrato);
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { message = "Error al desactivar contrato", detail = ex.Message });
            }
        }

        [HttpPut("editar/{id}")]
        public async Task<IActionResult> EditarContrato(int id, [FromBody] ContratoEditarDTO dto)
        {
            var operadorId = GetCurrentEmpleadoId();

            await using var transaction = await _context.Database.BeginTransactionAsync();
            try
            {
                await SetSessionEmpleadoIdAsync(operadorId);

                var contrato = await _context.ContratosEmpleado.FindAsync(id);
                if (contrato == null) return NotFound();

                contrato.IdPuesto = dto.IdPuesto;
                contrato.IdDepartamento = dto.IdDepartamento;
                contrato.IdSubdireccion = dto.IdSubdireccion;

                _context.ContratosEmpleado.Update(contrato);
                await _context.SaveChangesAsync();

                await transaction.CommitAsync();
                return Ok(contrato);
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { message = "Error al editar contrato", detail = ex.Message });
            }
        }

        [HttpPut("cambiar-salario/{id}")]
        public async Task<IActionResult> CambiarSalario(int id, [FromBody] ContratoActualizarSalarioDTO dto)
        {
            var operadorId = GetCurrentEmpleadoId();

            await using var transaction = await _context.Database.BeginTransactionAsync();

            try
            {
                await SetSessionEmpleadoIdAsync(operadorId);

                var contrato = await _context.ContratosEmpleado
                    .FirstOrDefaultAsync(c => c.IdContrato == id);

                if (contrato == null)
                    return NotFound(new { message = "Contrato no encontrado" });

    
                var salarioAnterior = await _context.SalariosEmpleado
                    .Where(s => s.IdEmpleado == contrato.IdEmpleado && s.FechaFinal == null)
                    .FirstOrDefaultAsync();

                var fechaInicioNuevoSalario = DateTime.UtcNow;

                if (salarioAnterior != null)
                {
                    salarioAnterior.FechaFinal = fechaInicioNuevoSalario;
                    _context.SalariosEmpleado.Update(salarioAnterior);
                    await _context.SaveChangesAsync();
                }


                var nuevoSalario = new SalarioEmpleado
                {
                    IdEmpleado = contrato.IdEmpleado,
                    Salario = dto.NuevoSalario,
                    FechaInicio = fechaInicioNuevoSalario,
                    FechaFinal = null
                };

                _context.SalariosEmpleado.Add(nuevoSalario);
                await _context.SaveChangesAsync();


                contrato.IdSalario = nuevoSalario.IdSalario;
                _context.ContratosEmpleado.Update(contrato);
                await _context.SaveChangesAsync();

                await transaction.CommitAsync();

                return Ok(new
                {
                    message = "Salario actualizado correctamente",
                    contrato
                });
            }
            catch (Exception ex)
            {
                await transaction.RollbackAsync();
                return StatusCode(500, new { message = "Error al cambiar salario", detail = ex.Message });
            }
        }



        [HttpGet("activos")]
        public async Task<IActionResult> GetContratosActivos()
        {
            var contratos = await _context.ContratosEmpleado
                .Include(c => c.Empleado)
                .Include(c => c.Departamento)
                .Include(c => c.Puesto)
                .Include(c => c.Subdireccion)
                .Include(c => c.TipoContrato)
                .Include(c => c.SalarioEmpleado)
                .Where(c => c.Activo)
                .ToListAsync();

            return Ok(contratos);
        }
    }
}

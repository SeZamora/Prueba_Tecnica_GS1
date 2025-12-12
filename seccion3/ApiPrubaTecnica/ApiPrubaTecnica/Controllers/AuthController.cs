using ApiPrubaTecnica.Data;
using ApiPrubaTecnica.DTOs;
using ApiPrubaTecnica.Services;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace ApiPrubaTecnica.Controllers
{
    [ApiController]
    [Route("gs1/[controller]")]
    public class AuthController : ControllerBase
    {
        private readonly Gs1Context _context;
        private readonly JwtService _jwt;

        public AuthController(Gs1Context context, JwtService jwt)
        {
            _context = context;
            _jwt = jwt;
        }

        [HttpPost("login")]
        public async Task<IActionResult> Login([FromBody] LoginUser request)
        {
            var empleado = await _context.Empleados
                .FirstOrDefaultAsync(e =>
                    e.Usuario == request.Usuario &&
                    e.Clave == request.Clave &&
                    e.Activo == true);

            if (empleado == null)
            {
                return Unauthorized(new { message = "Usuario o clave incorrectos" });
            }

            string token = _jwt.GenerateToken(
                empleado.IdEmpleado,
                empleado.Nombre,
                empleado.Usuario
            );

            return Ok(new
            {
                token,
                empleado = new
                {
                    empleado.IdEmpleado,
                    empleado.Nombre,
                    empleado.Apellido,
                    empleado.Usuario
                }
            });
        }

        [Authorize]
        [HttpGet("me")]
        public IActionResult GetCurrentUser()
        {
            var idEmpleado = HttpContext.Items["IdEmpleado"]?.ToString();
            var usuario = HttpContext.Items["Usuario"]?.ToString();

            return Ok(new { idEmpleado, usuario });
        }
    }
}

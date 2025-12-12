using System.IdentityModel.Tokens.Jwt;

namespace ApiPrubaTecnica.Middleware
{
    public class JwtUserMiddleware
    {
        private readonly RequestDelegate _next;

        public JwtUserMiddleware(RequestDelegate next)
        {
            _next = next;
        }

        public async Task InvokeAsync(HttpContext context)
        {
 
            var authHeader = context.Request.Headers["Authorization"].FirstOrDefault();
            if (!string.IsNullOrEmpty(authHeader) && authHeader.StartsWith("Bearer "))
            {
                var token = authHeader.Substring("Bearer ".Length).Trim();

                var jwtHandler = new JwtSecurityTokenHandler();
                if (jwtHandler.CanReadToken(token))
                {
                    var jwtToken = jwtHandler.ReadJwtToken(token);

      
                    var idEmpleado = jwtToken.Claims.FirstOrDefault(c => c.Type == "id_empleado")?.Value;
                    var usuario = jwtToken.Claims.FirstOrDefault(c => c.Type == "usuario")?.Value;

          
                    if (!string.IsNullOrEmpty(idEmpleado))
                        context.Items["IdEmpleado"] = idEmpleado;

                    if (!string.IsNullOrEmpty(usuario))
                        context.Items["Usuario"] = usuario;
                }
            }


            await _next(context);
        }
    }


    public static class JwtUserMiddlewareExtensions
    {
        public static IApplicationBuilder UseJwtUserMiddleware(this IApplicationBuilder builder)
        {
            return builder.UseMiddleware<JwtUserMiddleware>();
        }
    }
}

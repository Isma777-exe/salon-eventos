using Aforo.Application;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;

//En lugar de construir el almacén directamente en `Program.cs`, se expone un método de extensión. 
// Así la API solo dice *“añade la infraestructura”* 
// y no conoce los detalles del constructor.

//Empleado para cambiar a EF si se modifica el metodo
namespace Aforo.Infrastructure;

public static class DependencyInjection
{
    public static IServiceCollection AddAforoInfrastructure(
        this IServiceCollection services,
        IConfiguration configuration)
    {
        var section = configuration.GetSection("Database");
        var password = section["Password"];

        if (string.IsNullOrWhiteSpace(password))
            throw new InvalidOperationException(
                "Configura Database__Password (variable de entorno o user-secrets).");

        var port = int.TryParse(section["Port"], out var parsedPort)
            ? parsedPort
            : 5432;

        services.AddSingleton<IAforoStore>(_ => new PostgresAforoStore(
            section["Host"] ?? "localhost",
            port,
            section["Name"] ?? "aforo",
            section["User"] ?? "aforo_dev",
            password));

        return services;
    }
}
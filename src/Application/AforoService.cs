using Aforo.Domain;

namespace Aforo.Application;

/// <summary>Resultado de CU2/CU3 tras CU4: si no es Registrado, la operación se rechaza (RN-02).</summary>
public enum EstadoAcceso
{
    Registrado,
    SalonInexistente,
    AforoExcedido,
    SalidaInvalida
}

public sealed record ResultadoAcceso(EstadoAcceso Estado, Ocupacion? Ocupacion = null);

/// <summary>Resultado de CU1 Registrar salón.</summary>
public enum EstadoSalon
{
    Creado,
    NombreDuplicado
}

public sealed record ResultadoSalon(EstadoSalon Estado, Ocupacion? Salon = null);

public interface IAforoStore
{
    Task<IReadOnlyList<Ocupacion>> ListarOcupacionAsync(CancellationToken ct);
    Task<Ocupacion?> ConsultarOcupacionAsync(Guid salonId, CancellationToken ct);
    Task<ResultadoSalon> CrearSalonAsync(
        string nombre, int capacidad, decimal? pctAviso, CancellationToken ct);
    Task<Ocupacion?> CambiarAvisoAsync(Guid salonId, decimal? pctAviso, CancellationToken ct);
    Task<ResultadoAcceso> RegistrarAccesoAsync(Acceso acceso, CancellationToken ct);
    Task<IReadOnlyList<Alerta>> ListarAlertasAsync(CancellationToken ct);
    Task<Resumen> ConsultarResumenAsync(CancellationToken ct);
    Task<string> ConsultarVersionAsync(CancellationToken ct);
}

/// <summary>Casos de uso de models/casos-de-uso.puml (CU1-CU8).</summary>
public sealed class AforoService(IAforoStore store)
{
    /// <summary>CU5 Consultar ocupación (Administrador): listado de salones.</summary>
    public Task<IReadOnlyList<Ocupacion>> ListarOcupacionAsync(CancellationToken ct) =>
        store.ListarOcupacionAsync(ct);

    /// <summary>CU5 Consultar ocupación (Administrador): ocupación de un salón.</summary>
    public Task<Ocupacion?> ConsultarOcupacionAsync(Guid salonId, CancellationToken ct) =>
        store.ConsultarOcupacionAsync(salonId, ct);

    /// <summary>CU1 Registrar salón (Administrador).</summary>
    public Task<ResultadoSalon> CrearSalonAsync(
        string nombre, int capacidad, decimal? pctAviso, CancellationToken ct) =>
        store.CrearSalonAsync(nombre, capacidad, pctAviso, ct);

    /// <summary>CU6 Configurar pct_aviso (Administrador).</summary>
    public Task<Ocupacion?> CambiarAvisoAsync(
        Guid salonId, decimal? pctAviso, CancellationToken ct) =>
        store.CambiarAvisoAsync(salonId, pctAviso, ct);

    /// <summary>
    /// CU2 Registrar ingreso (TipoAcceso.Ingreso) / CU3 Registrar salida (TipoAcceso.Salida)
    /// (Administrador); ambos <<include>> CU4 Validar ocupación/capacidad.
    /// RN-02: si CU4 rechaza (AforoExcedido, SalidaInvalida, SalonInexistente) no se registra nada.
    /// </summary>
    public Task<ResultadoAcceso> RegistrarAccesoAsync(Acceso acceso, CancellationToken ct) =>
        store.RegistrarAccesoAsync(acceso, ct);

    /// <summary>
    /// CU7 Consultar alertas con brecha (Administrador); <<include>> CU5.
    /// Incluido por CU8. Orden: mayor brecha primero.
    /// </summary>
    public async Task<IReadOnlyList<Alerta>> ListarAlertasAsync(CancellationToken ct)
    {
        var alertas = await store.ListarAlertasAsync(ct);
        return alertas
            .OrderByDescending(a => a.Brecha)
            .ThenBy(a => a.Nombre)
            .ToArray();
    }

    /// <summary>CU8 Ver panel y resumen de alerta (Administrador y Gerente); <<include>> CU7 (ListarAlertasAsync).</summary>
    public Task<Resumen> ConsultarResumenAsync(CancellationToken ct) =>
        store.ConsultarResumenAsync(ct);

    /// <summary>Sin caso de uso en el diagrama: consulta técnica de versión.</summary>
    public Task<string> ConsultarVersionAsync(CancellationToken ct) =>
        store.ConsultarVersionAsync(ct);
}
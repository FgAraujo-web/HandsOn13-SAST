var builder = WebApplication.CreateBuilder(args);

builder.Services.AddControllers();
builder.Services.AddProblemDetails();

var app = builder.Build();

app.UseExceptionHandler();
app.UseHttpsRedirection();

app.MapControllers();

app.MapGet("/api/health", () => Results.Ok(new
{
    status = "OK",
    application = "SecureCode Lab",
    handsOn = 13,
    topic = "SAST"
}));

await app.RunAsync().ConfigureAwait(false);

// Necessario para os testes de integracao com WebApplicationFactory.
#pragma warning disable CA1515
public partial class Program { }
#pragma warning restore CA1515

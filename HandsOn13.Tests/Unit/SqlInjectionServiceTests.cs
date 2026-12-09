using System.Data;
using HandsOn13.Api.Services.Vulnerable;
using Microsoft.Data.Sqlite;
using Xunit;

namespace HandsOn13.Tests.Unit;

public class SqlInjectionServiceTests
{
    private static SqliteConnection CreateDatabase()
    {
        var connection = new SqliteConnection("Data Source=:memory:");
        connection.Open();

        using var command = connection.CreateCommand();

        command.CommandText = """
            CREATE TABLE Demo (
                Id INTEGER PRIMARY KEY,
                Name TEXT NOT NULL
            );

            INSERT INTO Demo (Name) VALUES
                ('Ana'),
                ('Pedro'),
                ('O''Connor');
            """;

        command.ExecuteNonQuery();

        return connection;
    }

    [Fact]
    public void CreateQueryUsesParameterizedSql()
    {
        using var connection = CreateDatabase();
        using var command =
            SqlInjectionService.CreateQuery(connection, "Ana");

        Assert.Equal(
            "SELECT * FROM Demo WHERE Name = @name",
            command.CommandText);
    }

    [Fact]
    public void CreateQueryCreatesExpectedParameter()
    {
        using var connection = CreateDatabase();
        using var command =
            SqlInjectionService.CreateQuery(connection, "Ana");

        Assert.Single(command.Parameters);
        var parameter = command.Parameters[0];

        Assert.Equal("@name", parameter.ParameterName);
        Assert.Equal(DbType.String, parameter.DbType);
        Assert.Equal("Ana", parameter.Value);
    }

    [Fact]
    public void CreateQueryReturnsMatchingRecord()
    {
        using var connection = CreateDatabase();
        using var command =
            SqlInjectionService.CreateQuery(connection, "Ana");

        using var reader = command.ExecuteReader();

        Assert.True(reader.Read());
        Assert.Equal("Ana", reader.GetString(1));
        Assert.False(reader.Read());
    }

    [Fact]
    public void CreateQueryHandlesApostrophes()
    {
        using var connection = CreateDatabase();
        using var command =
            SqlInjectionService.CreateQuery(connection, "O'Connor");

        using var reader = command.ExecuteReader();

        Assert.True(reader.Read());
        Assert.Equal("O'Connor", reader.GetString(1));
        Assert.False(reader.Read());
    }

    [Fact]
    public void CreateQueryReturnsNoRecordsForUnknownName()
    {
        using var connection = CreateDatabase();
        using var command =
            SqlInjectionService.CreateQuery(connection, "Inexistente");

        using var reader = command.ExecuteReader();

        Assert.False(reader.Read());
    }

    [Fact]
    public void CreateQueryTreatsSqlInjectionAsLiteralValue()
    {
        using var connection = CreateDatabase();

        const string input = "' OR '1'='1";

        using var command =
            SqlInjectionService.CreateQuery(connection, input);

        Assert.Equal(
            "SELECT * FROM Demo WHERE Name = @name",
            command.CommandText);

        Assert.Equal(input, command.Parameters[0].Value);

        using var reader = command.ExecuteReader();

        Assert.False(reader.Read());
    }
}

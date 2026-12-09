using System.Data;
using System.Data.Common;

namespace HandsOn13.Api.Services.Vulnerable;

internal static class SqlInjectionService
{
    internal static DbCommand CreateQuery(
        DbConnection connection, string name)
    {
        var command = connection.CreateCommand();

        command.CommandText =
            "SELECT * FROM Demo WHERE Name = @name";

        var parameter = command.CreateParameter();
        parameter.ParameterName = "@name";
        parameter.DbType = DbType.String;
        parameter.Value = name;

        command.Parameters.Add(parameter);

        return command;
    }
}

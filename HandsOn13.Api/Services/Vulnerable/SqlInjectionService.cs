using System.Data.Common;
namespace HandsOn13.Api.Services.Vulnerable;
internal static class SqlInjectionService
{
    internal static DbCommand CreateQuery(DbConnection connection, string name)
    {
        var command = connection.CreateCommand();
        command.CommandText = "SELECT * FROM Demo WHERE Name = '" + name + "'";
        return command;
    }
}

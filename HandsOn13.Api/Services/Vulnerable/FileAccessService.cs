namespace HandsOn13.Api.Services.Vulnerable;
internal static class FileAccessService
{
    internal static string ReadDemoFile(string root, string name) =>
        File.ReadAllText(Path.Combine(root, name));
}

using HandsOn13.Api.Services.Vulnerable;

namespace HandsOn13.Tests.Unit;

public class CommandServiceTests
{
    [Fact]
    public void CreateDemoCommandUsesAbsolutePath()
    {
        var result = CommandService.CreateDemoCommand("");

        Assert.True(Path.IsPathFullyQualified(result.FileName));
        Assert.Equal("whoami.exe", Path.GetFileName(result.FileName));
        Assert.False(result.UseShellExecute);
        Assert.True(result.RedirectStandardOutput);
        Assert.True(result.RedirectStandardError);
    }

    [Fact]
    public void CreateDemoCommandAllowsExpectedArgument()
    {
        var result = CommandService.CreateDemoCommand("/user");

        Assert.Equal("/user", Assert.Single(result.ArgumentList));
    }

    [Fact]
    public void CreateDemoCommandRejectsUnexpectedArgument()
    {
        var result = CommandService.CreateDemoCommand("unexpected");

        Assert.Empty(result.ArgumentList);
        Assert.Empty(result.Arguments);
    }
}

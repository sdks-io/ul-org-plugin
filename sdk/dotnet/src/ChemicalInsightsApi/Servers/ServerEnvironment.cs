namespace ChemicalInsightsApi.Servers;

public enum ServerEnvironment
{
    /// <summary>
    /// prod
    /// </summary>
    Production,
}

public static class ServerEnvironmentExtensions
{
    extension(ServerEnvironment)
    {
        public static ServerEnvironment Default() => ServerEnvironment.Production;
    }
}

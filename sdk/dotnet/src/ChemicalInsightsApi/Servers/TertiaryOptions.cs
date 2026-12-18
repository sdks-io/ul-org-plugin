using System;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Servers;

public class TertiaryOptions
{
    public ProductionOptions Production { get; set; } = new();

    internal UrlTemplate Resolve(ServerEnvironment environment, string path) =>
        environment switch
        {
            ServerEnvironment.Production => new UrlTemplate(Production.BaseUrl, path, []),
            _ => throw new ArgumentOutOfRangeException(
                nameof(environment),
                environment,
                $"{nameof(ServerEnvironment)} holds no known value.")
        };

    public class ProductionOptions
    {
        public string BaseUrl { get; set; } = "https://ulri-ci-api-dev-01.azurewebsites.net";
    }
}

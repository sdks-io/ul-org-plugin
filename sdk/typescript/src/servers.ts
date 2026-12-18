import type { ClientOptions } from "./client-options.js";
import type { ServerBase, UrlTemplate } from "./core/api-request.js";
import { resolveBaseUrl } from "./core/url.js";
import * as s from "./core/validation/index.js";

export type Servers = {
  default: (subPath: string) => UrlTemplate;
  secondary: (subPath: string) => UrlTemplate;
  tertiary: (subPath: string) => UrlTemplate;
  quaternary: (subPath: string) => UrlTemplate;
};

const serverSchemas = {
  default: { baseUrl: s.of(s.defaulted(s.string(), "https://api.chemicalinsights.ul.org")) },
  secondary: { baseUrl: s.of(s.defaulted(s.string(), "http://localhost:9300")) },
  tertiary: { baseUrl: s.of(s.defaulted(s.string(), "https://ulri-ci-api-dev-01.azurewebsites.net")) },
  quaternary: { baseUrl: s.of(s.defaulted(s.string(), "https://ulri-ci-api-stg-01.azurewebsites.net")) },
};

export function buildServers(options: ClientOptions): Servers {
  const base = {
    default: resolveBaseUrl(defaultServer(options)),
    secondary: resolveBaseUrl(secondaryServer(options)),
    tertiary: resolveBaseUrl(tertiaryServer(options)),
    quaternary: resolveBaseUrl(quaternaryServer(options)),
  };
  return {
    default: (subPath) => ({ baseUrl: base.default, subPath }),
    secondary: (subPath) => ({ baseUrl: base.secondary, subPath }),
    tertiary: (subPath) => ({ baseUrl: base.tertiary, subPath }),
    quaternary: (subPath) => ({ baseUrl: base.quaternary, subPath }),
  };
}

function defaultServer(options: ClientOptions): ServerBase {
  return { baseUrl: serverSchemas.default.baseUrl.decode(options.serverOptions?.default?.baseUrl) };
}

function secondaryServer(options: ClientOptions): ServerBase {
  return { baseUrl: serverSchemas.secondary.baseUrl.decode(options.serverOptions?.secondary?.baseUrl) };
}

function tertiaryServer(options: ClientOptions): ServerBase {
  return { baseUrl: serverSchemas.tertiary.baseUrl.decode(options.serverOptions?.tertiary?.baseUrl) };
}

function quaternaryServer(options: ClientOptions): ServerBase {
  return { baseUrl: serverSchemas.quaternary.baseUrl.decode(options.serverOptions?.quaternary?.baseUrl) };
}

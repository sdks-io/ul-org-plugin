import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { noneAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import { uuid } from "../core/uuid.js";
import * as s from "../core/validation/index.js";
import {
  gridColumnConfigRequestSchema,
  type GridColumnConfigRequest,
} from "../models/grid-column-config-request.js";
import {
  gridColumnCreatedResponseSchema,
  type GridColumnCreatedResponse,
} from "../models/grid-column-created-response.js";
import { gridConfigRequestSchema, type GridConfigRequest } from "../models/grid-config-request.js";
import { gridConfigResponseSchema, type GridConfigResponse } from "../models/grid-config-response.js";
import { helpContentResponseSchema, type HelpContentResponse } from "../models/help-content-response.js";
import { linkSpecResponseSchema, type LinkSpecResponse } from "../models/link-spec-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * UI configuration used by the Navigator frontend: grid configuration, link specifications and help
 * content.
 */
export class PlatformUiConfig {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;

  constructor(rawClient: RawClient, servers: Servers) {
    this.#rawClient = rawClient;
    this.#servers = servers;
  }

  /**
   * Create one or more columns for an existing grid
   *
   * @remarks
   * Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array
   * of column definitions. All columns are validated before any are inserted (all-or-nothing).
   * fieldName, displayOrder, and rowGroupIndex must be unique within the submitted array and across
   * existing columns.
   *
   * @returns All columns created successfully.
   *
   * @throws {@link PlatformUiConfig.CreateColumnsError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  createColumns(
    request: PlatformUiConfig.CreateColumnsRequest,
    options?: RequestOptions,
  ): ApiPromise<GridColumnCreatedResponse[], PlatformUiConfig.CreateColumnsError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/ui-config/grid/{gridKey}/columns"),
        auth: noneAuth,
        pathParams: [{ name: "gridKey", value: request.gridKey, schema: s.string() }],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: {
          kind: "json",
          value: request.body,
          schema: s.array(s.lazy(() => gridColumnConfigRequestSchema)),
        },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => gridColumnCreatedResponseSchema)) },
        errorFactory: PlatformUiConfig.CreateColumnsError,
      },
      options,
    );
  }

  /**
   * Create a grid configuration
   *
   * @remarks
   * Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.
   *
   * @returns Grid created successfully.
   *
   * @throws {@link PlatformUiConfig.CreateGridError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  createGrid(
    request: PlatformUiConfig.CreateGridRequest,
    options?: RequestOptions,
  ): ApiPromise<GridConfigResponse, PlatformUiConfig.CreateGridError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/ui-config/grid"),
        auth: noneAuth,
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "json", value: request.body, schema: gridConfigRequestSchema },
      },
      {
        success: { kind: "json", schema: gridConfigResponseSchema },
        errorFactory: PlatformUiConfig.CreateGridError,
      },
      options,
    );
  }

  /**
   * Get all UI help content records
   *
   * @remarks
   * Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend
   * loads this at startup and resolves tooltip or panel help by lookupKey. Returns an empty array
   * when no records are configured.
   *
   * @returns Successful response. Returns all help content records, or an empty array when none are
   * configured.
   *
   * @throws {@link PlatformUiConfig.GetAllHelpContentError} when the API answers with an error
   * status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  getAllHelpContent(
    options?: RequestOptions,
  ): ApiPromise<HelpContentResponse[], PlatformUiConfig.GetAllHelpContentError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/ui-config/help-content"),
        auth: noneAuth,
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => helpContentResponseSchema)) },
        errorFactory: PlatformUiConfig.GetAllHelpContentError,
      },
      options,
    );
  }

  /**
   * Get all active UI link specifications
   *
   * @remarks
   * Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows
   * where is_active = true are returned. The frontend loads this at startup and resolves link
   * behavior by linkKey. Returns an empty array when no active records are configured.
   *
   * @returns Successful response. Returns active link specs ordered by linkKey, or an empty array
   * when none are active.
   *
   * @throws {@link PlatformUiConfig.GetAllLinkSpecsError} when the API answers with an error status
   * — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  getAllLinkSpecs(
    options?: RequestOptions,
  ): ApiPromise<LinkSpecResponse[], PlatformUiConfig.GetAllLinkSpecsError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/ui-config/link-specs"),
        auth: noneAuth,
        pathParams: [],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => linkSpecResponseSchema)) },
        errorFactory: PlatformUiConfig.GetAllLinkSpecsError,
      },
      options,
    );
  }

  /**
   * Get grid configuration by grid key
   *
   * @remarks
   * Returns the grid configuration including ordered active column definitions for the given unique
   * grid key. Only active grids and active columns are returned. Columns are ordered by display
   * order. When detailGridKey is set, the detail grid is loaded and included one level deep.
   *
   * @returns Successful response. Returns the grid config, or an empty body when no active grid
   * matches the key.
   *
   * @throws {@link PlatformUiConfig.GetByGridKeyError} when the API answers with an error status —
   * narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  getByGridKey(
    request: PlatformUiConfig.GetByGridKeyRequest,
    options?: RequestOptions,
  ): ApiPromise<GridConfigResponse, PlatformUiConfig.GetByGridKeyError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/ui-config/grid/search/by-grid-key/{gridKey}"),
        auth: noneAuth,
        pathParams: [{ name: "gridKey", value: request.gridKey, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: gridConfigResponseSchema },
        errorFactory: PlatformUiConfig.GetByGridKeyError,
      },
      options,
    );
  }
}

export namespace PlatformUiConfig {
  export type CreateColumnsRequest = {
    /** Unique logical identifier for the parent grid. */
    gridKey: string;
    /** Non-empty array of column definitions to create. */
    body: GridColumnConfigRequest[];
  };

  export class CreateColumnsError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Declared<"problemDetail5", ProblemDetail>
      | Declared<"problemDetail6", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<CreateColumnsError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 404, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 409, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail5", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail6", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type CreateGridRequest = {
    /** Grid configuration to create. */
    body: GridConfigRequest;
  };

  export class CreateGridError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Declared<"problemDetail5", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<CreateGridError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 409, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail5", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export class GetAllHelpContentError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<GetAllHelpContentError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export class GetAllLinkSpecsError extends ApiError {
    declare readonly payload: Declared<"problemDetail", ProblemDetail> | Undeclared;

    static readonly errors: ErrorDecoders<GetAllLinkSpecsError> = [
      { on: 500, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type GetByGridKeyRequest = {
    /** Unique logical identifier for the grid (ui_grid.grid_key). */
    gridKey: string;
  };

  export class GetByGridKeyError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<GetByGridKeyError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}

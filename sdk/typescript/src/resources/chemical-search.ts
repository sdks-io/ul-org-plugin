import type { AuthSchemes } from "../auth-schemes.js";
import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { anyAuth } from "../core/auth/schemes.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import { uuid } from "../core/uuid.js";
import * as s from "../core/validation/index.js";
import {
  chemicalBatchSearchResponseSchema,
  type ChemicalBatchSearchResponse,
} from "../models/chemical-batch-search-response.js";
import {
  chemicalSearchStandardSearchResponseSchema,
  type ChemicalSearchStandardSearchResponse,
} from "../models/chemical-search-standard-search-response.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Chemical search by name, identifier or modified search value.
 */
export class ChemicalSearch {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;
  readonly #auth: AuthSchemes;

  constructor(rawClient: RawClient, servers: Servers, auth: AuthSchemes) {
    this.#rawClient = rawClient;
    this.#servers = servers;
    this.#auth = auth;
  }

  /**
   * Batch search chemicals by modified value equality
   *
   * @remarks
   * Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank
   * lines. Uses the same normalization and equality lookup as GET equal, with no prefix/contains
   * fallback. The number of nonblank terms is limited to the shared batch maximum (see API limits),
   * with 255 characters per trimmed term (configurable) and 1,048,576 request-body bytes
   * (configurable). Validates the whole batch before lookup. Returns all exact matches, grouped by
   * input order and ordered by rank, search value and id within each term. Repeated inputs and
   * duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already
   * returned in this request, otherwise false. Each unmatched term returns one row with null
   * chemical fields, the submitted searchValue, existing no-match messages in searchMsg and
   * CASRN/InChIKey suggestions when available. Matched rows have empty searchMsg and suggestions.
   * No projection, sorting or result truncation.
   *
   * @returns Flat array of matches, duplicates and no-match rows
   *
   * @throws {@link ChemicalSearch.ChemicalBatchSearchChemicalByEqualError} when the API answers
   * with an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalBatchSearchChemicalByEqual(
    request: ChemicalSearch.ChemicalBatchSearchChemicalByEqualRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalBatchSearchResponse[], ChemicalSearch.ChemicalBatchSearchChemicalByEqualError> {
    return this.#rawClient.execute(
      {
        method: "POST",
        urlTemplate: this.#servers.default("/chemical/search/equal"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [],
        query: [],
        headers: [{ name: "Idempotency-Key", value: uuid(), schema: s.string() }],
        body: { kind: "text", value: request.body, schema: s.string() },
      },
      {
        success: { kind: "json", schema: s.array(s.lazy(() => chemicalBatchSearchResponseSchema)) },
        errorFactory: ChemicalSearch.ChemicalBatchSearchChemicalByEqualError,
      },
      options,
    );
  }

  /**
   * Search chemicals by modified value contains
   *
   * @remarks
   * Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and
   * numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with
   * space; LIKE wildcards escaped) and returns rows whose modified value contains the normalized
   * word.
   *
   * @returns Search result wrapper with data, total and suggestions.
   *
   * @throws {@link ChemicalSearch.ChemicalSearchChemicalByContainError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchChemicalByContain(
    request: ChemicalSearch.ChemicalSearchChemicalByContainRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByContainError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/search/contain/{word}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "word", value: request.word, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalSearchStandardSearchResponseSchema },
        errorFactory: ChemicalSearch.ChemicalSearchChemicalByContainError,
      },
      options,
    );
  }

  /**
   * Search chemicals by modified value equality
   *
   * @remarks
   * Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and
   * numeric values keep their dashes; unicode dashes normalized; otherwise hyphen replaced with
   * space; LIKE wildcards escaped) and returns rows whose modified value exactly matches the
   * normalized word.
   *
   * @returns Search result wrapper with data, total and suggestions.
   *
   * @throws {@link ChemicalSearch.ChemicalSearchChemicalByEqualError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchChemicalByEqual(
    request: ChemicalSearch.ChemicalSearchChemicalByEqualRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByEqualError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/search/equal/{word}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "word", value: request.word, schema: s.string() }],
        query: [],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalSearchStandardSearchResponseSchema },
        errorFactory: ChemicalSearch.ChemicalSearchChemicalByEqualError,
      },
      options,
    );
  }

  /**
   * Search chemicals by identifier, name or value prefix
   *
   * @remarks
   * Multi-step chemical search.
   *
   * 1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped),
   *    InChIKeys and numeric values (e.g. partial CASRN `1912-24`) keep their dashes; unicode
   *    dashes are normalized; otherwise `-` is replaced by a space.
   * 2. Exact step: rows whose modified value equals the word (or the word without spaces) for the
   *    configured identifier/name types.
   * 3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first
   *    exact hit is a CASRN): rows whose modified value starts with the word, limited to `top`.
   *    InChIKey values are included only when the word is at least 14 characters long.
   * 4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to
   *    `top`.
   *
   * No match returns `200` with empty `data`, explanatory `messages` and optional `suggestions`
   * (e.g. a formatted CASRN for digits-only input, or related InChIKeys).
   *
   * @returns Search result wrapper with data, total, suggestions and messages.
   *
   * @throws {@link ChemicalSearch.ChemicalSearchChemicalByStartWithError} when the API answers with
   * an error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalSearchChemicalByStartWith(
    request: ChemicalSearch.ChemicalSearchChemicalByStartWithRequest,
    options?: RequestOptions,
  ): ApiPromise<ChemicalSearchStandardSearchResponse, ChemicalSearch.ChemicalSearchChemicalByStartWithError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/search/start-with/{word}"),
        auth: anyAuth(this.#auth.apiKeyHeader, this.#auth.apiKeyQuery),
        pathParams: [{ name: "word", value: request.word, schema: s.string() }],
        query: [{ name: "top", value: request.top, schema: s.optional(s.int()) }],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "json", schema: chemicalSearchStandardSearchResponseSchema },
        errorFactory: ChemicalSearch.ChemicalSearchChemicalByStartWithError,
      },
      options,
    );
  }
}

export namespace ChemicalSearch {
  export type ChemicalBatchSearchChemicalByEqualRequest = {
    /** One complete search term per line; UTF-8 plain text */
    body: string;
  };

  export class ChemicalBatchSearchChemicalByEqualError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalBatchSearchChemicalByEqualError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 413, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 415, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchChemicalByContainRequest = {
    /** Search word */
    word: string;
  };

  export class ChemicalSearchChemicalByContainError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchChemicalByContainError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchChemicalByEqualRequest = {
    /** Search word */
    word: string;
  };

  export class ChemicalSearchChemicalByEqualError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchChemicalByEqualError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }

  export type ChemicalSearchChemicalByStartWithRequest = {
    /**
     * Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id,
     * DTXSID/DTXCID or a prefix of these. Max 255 characters.
     */
    word: string;
    /** Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100. */
    top?: number;
  };

  export class ChemicalSearchChemicalByStartWithError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalSearchChemicalByStartWithError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}

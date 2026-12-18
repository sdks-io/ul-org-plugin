import { ApiError, type Declared, type Undeclared } from "../core/api-error.js";
import type { ApiPromise } from "../core/api-promise.js";
import type { RequestOptions } from "../core/api-request.js";
import { noneAuth } from "../core/auth/schemes.js";
import type { BinaryContent } from "../core/binary.js";
import type { RawClient } from "../core/raw-client.js";
import type { ErrorDecoders } from "../core/response-decoder.js";
import * as s from "../core/validation/index.js";
import { imageTypeSchema, type ImageType } from "../models/image-type.js";
import { problemDetailInternalSchema, type ProblemDetail } from "../models/problem-detail.js";
import type { Servers } from "../servers.js";

/**
 * Chemical structure image rendering from SMILES.
 */
export class ChemicalImage {
  readonly #rawClient: RawClient;
  readonly #servers: Servers;

  constructor(rawClient: RawClient, servers: Servers) {
    this.#rawClient = rawClient;
    this.#servers = servers;
  }

  /**
   * Render chemical structure image
   *
   * @remarks
   * Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the
   * given cichem_id.
   *
   * @returns Chemical structure image
   *
   * @throws {@link ChemicalImage.ChemicalGetImageByCichemIdError} when the API answers with an
   * error status — narrow on `err.payload.kind`
   *
   * @throws {@link ChemicalInsightsApiError} when no usable response was produced: a connection
   * failure, a timeout, a body that would not decode, a value that would not encode, or a
   * credential that could not be obtained
   */
  chemicalGetImageByCichemId(
    request: ChemicalImage.ChemicalGetImageByCichemIdRequest,
    options?: RequestOptions,
  ): ApiPromise<BinaryContent, ChemicalImage.ChemicalGetImageByCichemIdError> {
    return this.#rawClient.execute(
      {
        method: "GET",
        urlTemplate: this.#servers.default("/chemical/image/by-cichem-id/{cichemId}"),
        auth: noneAuth,
        pathParams: [{ name: "cichemId", value: request.cichemId, schema: s.string() }],
        query: [{ name: "type", value: request.type, schema: s.optional(s.lazy(() => imageTypeSchema)) }],
        headers: [],
        body: { kind: "empty" },
      },
      {
        success: { kind: "binary", contentType: "application/octet-stream" },
        errorFactory: ChemicalImage.ChemicalGetImageByCichemIdError,
      },
      options,
    );
  }
}

export namespace ChemicalImage {
  export type ChemicalGetImageByCichemIdRequest = {
    /** Chemical Insights Chemical id */
    cichemId: string;
    /** Case-insensitive image type. Allowed values: png, svg. */
    type?: ImageType;
  };

  export class ChemicalGetImageByCichemIdError extends ApiError {
    declare readonly payload:
      | Declared<"problemDetail", ProblemDetail>
      | Declared<"problemDetail2", ProblemDetail>
      | Declared<"problemDetail3", ProblemDetail>
      | Declared<"problemDetail4", ProblemDetail>
      | Undeclared;

    static readonly errors: ErrorDecoders<ChemicalGetImageByCichemIdError> = [
      { on: 400, kind: "problemDetail", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 404, kind: "problemDetail2", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 422, kind: "problemDetail3", decode: { kind: "json", schema: problemDetailInternalSchema } },
      { on: 500, kind: "problemDetail4", decode: { kind: "json", schema: problemDetailInternalSchema } },
    ];
  }
}

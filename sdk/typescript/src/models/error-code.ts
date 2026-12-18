import * as s from "../core/validation/index.js";
import type { EnumSchema } from "../core/validation/schema.js";

/** Stable machine-readable error code. */
export const ErrorCode = {
  Conflict: "CONFLICT",
  InternalError: "INTERNAL_ERROR",
  InvalidProjection: "INVALID_PROJECTION",
  NotFound: "NOT_FOUND",
  PayloadTooLarge: "PAYLOAD_TOO_LARGE",
  SmilesUnavailable: "SMILES_UNAVAILABLE",
  SubstructureNotFound: "SUBSTRUCTURE_NOT_FOUND",
  UnsupportedMediaType: "UNSUPPORTED_MEDIA_TYPE",
  ValidationError: "VALIDATION_ERROR",
} as const;
export type ErrorCode = (typeof ErrorCode)[keyof typeof ErrorCode] | (string & {});

export const errorCodeSchema: EnumSchema<ErrorCode> = s.enumOf<ErrorCode>(ErrorCode);

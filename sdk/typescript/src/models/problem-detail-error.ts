import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import { errorCodeSchema, type ErrorCode } from "./error-code.js";

/**
 * RFC 9457 problem details returned for every error response, with media type
 * application/problem+json. Additional members may be added in the future.
 */
export type ProblemDetailError = {
  /** URI reference identifying the problem type. */
  type?: string;
  /** Short, human-readable summary of the problem type. */
  title?: string;
  /** HTTP status code of the response. */
  status?: number;
  /** Human-readable explanation specific to this occurrence of the problem. */
  detail?: string;
  /** URI reference identifying the request that caused the problem. */
  instance?: string;
  /** Stable machine-readable error code. */
  errorCode?: ErrorCode;
  /** Rejected input value; present on projection errors. */
  invalidValue?: string;
  /** Accepted values for the rejected input; present on projection errors. */
  allowedValues?: string[];
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

const problemDetailErrorProperties: s.Shape<ProblemDetailError> = {
  type: s.optional(s.string()),
  title: s.optional(s.string()),
  status: s.optional(s.int()),
  detail: s.optional(s.string()),
  instance: s.optional(s.string()),
  errorCode: s.optional(s.lazy(() => errorCodeSchema)),
  invalidValue: s.optional(s.string()),
  allowedValues: s.optional(s.array(s.string())),
};

export const problemDetailErrorInternalSchema: Schema<ProblemDetailError> = s.object<ProblemDetailError>(
  problemDetailErrorProperties,
  { additionalProperties: s.json() },
);

export const problemDetailErrorSchema: Schema<ProblemDetailError> = s.lazySchema(() =>
  s.object<ProblemDetailError>(
    {
      ...problemDetailErrorProperties,
      type: s.optional(s.string().check(s.url())),
      instance: s.optional(s.string().check(s.url())),
    },
    { additionalProperties: s.json() },
  ),
);

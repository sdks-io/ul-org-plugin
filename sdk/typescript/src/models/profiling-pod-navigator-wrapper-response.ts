import * as s from "../core/validation/index.js";
import type { JsonValue, Schema } from "../core/validation/schema.js";
import {
  htppPodNavigatorResponseSchema,
  type HtppPodNavigatorResponse,
} from "./htpp-pod-navigator-response.js";
import {
  httrPodNavigatorResponseSchema,
  type HttrPodNavigatorResponse,
} from "./httr-pod-navigator-response.js";

/** POD navigator wrapper response with HTPP and HTTR POD data */
export type ProfilingPodNavigatorWrapperResponse = {
  /** List of HTTR POD records */
  httrPoDs?: HttrPodNavigatorResponse[];
  /** List of HTPP POD records */
  htppPoDs?: HtppPodNavigatorResponse[];
  /** @default "cipher-pod" */
  projection?: "cipher-pod";
  /** Properties the service sent or accepts beyond those declared. */
  additionalProperties?: Record<string, JsonValue>;
};

export const profilingPodNavigatorWrapperResponseSchema: Schema<ProfilingPodNavigatorWrapperResponse> =
  s.object<ProfilingPodNavigatorWrapperResponse>(
    {
      httrPoDs: s.optional(s.array(s.lazy(() => httrPodNavigatorResponseSchema))),
      htppPoDs: s.optional(s.array(s.lazy(() => htppPodNavigatorResponseSchema))),
      projection: s.defaulted(s.literal("cipher-pod"), "cipher-pod"),
      _keysMap: {
        httrPoDs: "httrPODs",
        htppPoDs: "htppPODs",
      },
    },
    { additionalProperties: s.json() },
  );

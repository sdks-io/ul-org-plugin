<!-- Generated file — do not edit; regenerated with the SDK. -->

# ChemicalImage — operations

Accessor: `client.chemicalImage` · Source: `src/resources/chemical-image.ts` · 1 operation · Request and error types: namespace `ChemicalImage`

**Type sources**: every type an operation names, with the file that declares it and the schema value exported beside it. Import every name from `chemical-insights-api`; the `Source` path is where to **read** the shape, never what to import. `ApiError`, the runtime error family and the file vocabulary are excluded — see sdk-map.md.

### chemicalGetImageByCichemId

- **Signature**: `chemicalGetImageByCichemId(request: ChemicalImage.ChemicalGetImageByCichemIdRequest, options?: RequestOptions): ApiPromise<BinaryContent, ChemicalImage.ChemicalGetImageByCichemIdError>`
- **Wire**: `GET /chemical/image/by-cichem-id/{cichemId}`
- **Auth**: none — public; no credential is sent
- **Request body**: none — no `Content-Type` header is sent
- **Returns**: `BinaryContent` — an unread `stream` the caller owns: buffer it with `new Response(…)`, read it with a reader or `for await`, or release it with `stream.cancel()`
- **Error**: `ChemicalInsightsApiError` with `kind: "api"`, an instance of `ChemicalImage.ChemicalGetImageByCichemIdError` — **typed arms**, narrowed on `err.payload.kind`
- **Error arms**: `"problemDetail"` [400] `ProblemDetail` · `"problemDetail2"` [404] `ProblemDetail` · `"problemDetail3"` [422] `ProblemDetail` · `"problemDetail4"` [500] `ProblemDetail` · `"undeclared"` [any other] `rawBody: ArrayBuffer`

**Fields** — `ChemicalImage.ChemicalGetImageByCichemIdRequest` (2):

| Field | Channel | Type | Req |
| --- | --- | --- | --- |
| `cichemId` | `path` | `string` | yes |
| `type` | `query` | `ImageType` | no |

| Type | Schema value | Source |
| --- | --- | --- |
| `ImageType` | `imageTypeSchema` | `src/models/image-type.ts` |
| `ProblemDetail` | `problemDetailSchema` | `src/models/problem-detail.ts` |


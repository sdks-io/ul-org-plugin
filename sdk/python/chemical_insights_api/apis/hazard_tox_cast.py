from __future__ import annotations

from uuid import UUID, uuid4

from ..auth import AsyncAuthSchemes, AuthSchemes
from ..core import (
    AnySchemes,
    ApiResult,
    AsyncAnySchemes,
    AsyncRawClient,
    AsyncRequestOptionsOrDict,
    RawClient,
    RequestOptionsOrDict,
    SecuredRawResponse,
    async_json_decoder,
    json_body,
    json_decoder,
    param,
    unwrap,
)
from ..errors.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error import (
    HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody,
    hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error import (
    HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody,
    hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_toxcast_ar_pathway_model_error import (
    HazardListToxcastArPathwayModelErrorBody,
    hazard_list_toxcast_ar_pathway_model_error_mapper,
)
from ..errors.hazard_list_toxcast_er_pathway_model_error import (
    HazardListToxcastErPathwayModelErrorBody,
    hazard_list_toxcast_er_pathway_model_error_mapper,
)
from ..errors.hazard_search_toxcast_ar_pathway_model_by_cichem_id_error import (
    HazardSearchToxcastArPathwayModelByCichemIdErrorBody,
    hazard_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_toxcast_er_pathway_model_by_cichem_id_error import (
    HazardSearchToxcastErPathwayModelByCichemIdErrorBody,
    hazard_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
)
from ..models.enums.toxcast_ar_pathway_model_projection import ToxcastArPathwayModelProjectionOrStr
from ..models.enums.toxcast_er_pathway_model_projection import ToxcastErPathwayModelProjectionOrStr
from ..models.toxcast_ar_pathway_model_batch_request import (
    ToxcastArPathwayModelBatchRequest,
    ToxcastArPathwayModelBatchRequestDict,
)
from ..models.toxcast_ar_pathway_model_list_response import ToxcastArPathwayModelListResponse
from ..models.toxcast_er_pathway_model_batch_request import (
    ToxcastErPathwayModelBatchRequest,
    ToxcastErPathwayModelBatchRequestDict,
)
from ..models.toxcast_er_pathway_model_list_response import ToxcastErPathwayModelListResponse
from ..models.unions.toxcast_ar_pathway_model_projection_response import ToxcastArPathwayModelProjectionResponse
from ..models.unions.toxcast_er_pathway_model_projection_response import ToxcastErPathwayModelProjectionResponse
from ..server.server import Server


class HazardToxCast:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardToxCastWithRawResponse(client, server, auth)

    def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ToxcastArPathwayModelProjectionResponse]:
        """Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-ar. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request, batch size exceeded, or invalid projection Payload too large Request content type
                is not supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ToxcastErPathwayModelProjectionResponse]:
        """Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request, batch size exceeded, or invalid projection Payload too large Request content type
                is not supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_list_toxcast_ar_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ToxcastArPathwayModelListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_toxcast_ar_pathway_model(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_toxcast_er_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ToxcastErPathwayModelListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_toxcast_er_pathway_model(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ToxcastArPathwayModelProjectionResponse]:
        """Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
        - cipher-toxcast-ar: flattened agonist and antagonist model results
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request or invalid projection Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_toxcast_ar_pathway_model_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ToxcastErPathwayModelProjectionResponse]:
        """Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including threshold values and references
        - cipher-toxcast-er: fields for the Navigator UI
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request or invalid projection Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_toxcast_er_pathway_model_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardToxCastWithRawResponse:
        return self._with_raw_response


class AsyncHazardToxCast:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardToxCastWithRawResponse(client, server, auth)

    async def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ToxcastArPathwayModelProjectionResponse]:
        """Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-ar. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request, batch size exceeded, or invalid projection Payload too large Request content type
                is not supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ToxcastErPathwayModelProjectionResponse]:
        """Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request, batch size exceeded, or invalid projection Payload too large Request content type
                is not supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_list_toxcast_ar_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ToxcastArPathwayModelListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_toxcast_ar_pathway_model(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_toxcast_er_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ToxcastErPathwayModelListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_toxcast_er_pathway_model(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ToxcastArPathwayModelProjectionResponse]:
        """Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
        - cipher-toxcast-ar: flattened agonist and antagonist model results
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request or invalid projection Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_toxcast_ar_pathway_model_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ToxcastErPathwayModelProjectionResponse]:
        """Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including threshold values and references
        - cipher-toxcast-er: fields for the Navigator UI
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful retrieval

        Raises:
            ApiError: Invalid request or invalid projection Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_toxcast_er_pathway_model_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardToxCastWithRawResponse:
        return self._with_raw_response


class HazardToxCastWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[ToxcastArPathwayModelProjectionResponse], HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody
    ]:
        """Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-ar. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/toxcast/ar/search/by-cichem-id"),
            query_params=[param[ToxcastArPathwayModelProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ToxcastArPathwayModelProjectionResponse]],
            error_mapper=hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[ToxcastErPathwayModelProjectionResponse], HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody
    ]:
        """Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/toxcast/er/search/by-cichem-id"),
            query_params=[param[ToxcastErPathwayModelProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ToxcastErPathwayModelProjectionResponse]],
            error_mapper=hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_toxcast_ar_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/ar"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ToxcastArPathwayModelListResponse],
            error_mapper=hazard_list_toxcast_ar_pathway_model_error_mapper,
            request_options=request_options,
        )

    def hazard_list_toxcast_er_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/er"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ToxcastErPathwayModelListResponse],
            error_mapper=hazard_list_toxcast_er_pathway_model_error_mapper,
            request_options=request_options,
        )

    def hazard_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardSearchToxcastArPathwayModelByCichemIdErrorBody]:
        """Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
        - cipher-toxcast-ar: flattened agonist and antagonist model results
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ToxcastArPathwayModelProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ToxcastArPathwayModelProjectionResponse]],
            error_mapper=hazard_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardSearchToxcastErPathwayModelByCichemIdErrorBody]:
        """Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including threshold values and references
        - cipher-toxcast-er: fields for the Navigator UI
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ToxcastErPathwayModelProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ToxcastErPathwayModelProjectionResponse]],
            error_mapper=hazard_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardToxCastWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        body: ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[ToxcastArPathwayModelProjectionResponse], HazardBatchSearchToxcastArPathwayModelByCichemIdErrorBody
    ]:
        """Returns ToxCast androgen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-ar. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/toxcast/ar/search/by-cichem-id"),
            query_params=[param[ToxcastArPathwayModelProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ToxcastArPathwayModelBatchRequest | ToxcastArPathwayModelBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ToxcastArPathwayModelProjectionResponse]],
            error_mapper=hazard_batch_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        body: ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[ToxcastErPathwayModelProjectionResponse], HazardBatchSearchToxcastErPathwayModelByCichemIdErrorBody
    ]:
        """Returns ToxCast estrogen receptor pathway model predictions for multiple CIChem identifiers. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-toxcast-er. Maximum
        batch size is 1000.

        Args:
            body: Batch request containing CIChem IDs
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/toxcast/er/search/by-cichem-id"),
            query_params=[param[ToxcastErPathwayModelProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ToxcastErPathwayModelBatchRequest | ToxcastErPathwayModelBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ToxcastErPathwayModelProjectionResponse]],
            error_mapper=hazard_batch_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_toxcast_ar_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ToxcastArPathwayModelListResponse, HazardListToxcastArPathwayModelErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/ar"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ToxcastArPathwayModelListResponse],
            error_mapper=hazard_list_toxcast_ar_pathway_model_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_toxcast_er_pathway_model(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ToxcastErPathwayModelListResponse, HazardListToxcastErPathwayModelErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
        concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/er"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ToxcastErPathwayModelListResponse],
            error_mapper=hazard_list_toxcast_er_pathway_model_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_toxcast_ar_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastArPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ToxcastArPathwayModelProjectionResponse], HazardSearchToxcastArPathwayModelByCichemIdErrorBody]:
        """Returns all ToxCast androgen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including confidence intervals, cytotoxicity, and pseudo AC metrics
        - cipher-toxcast-ar: flattened agonist and antagonist model results
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-ar. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/ar/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ToxcastArPathwayModelProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ToxcastArPathwayModelProjectionResponse]],
            error_mapper=hazard_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_toxcast_er_pathway_model_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ToxcastErPathwayModelProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ToxcastErPathwayModelProjectionResponse], HazardSearchToxcastErPathwayModelByCichemIdErrorBody]:
        """Returns all ToxCast estrogen receptor pathway model predictions for the specified CIChem identifier. Supports
        optional 'projection' query parameter to control response shape:
        - detail (default): all fields including threshold values and references
        - cipher-toxcast-er: fields for the Navigator UI
        Returns an empty list if no results are found.

        Args:
            cichem_id: CIChem chemical identifier
            projection: Response projection. Allowed values: detail (default), cipher-toxcast-er. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/toxcast/er/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ToxcastErPathwayModelProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ToxcastErPathwayModelProjectionResponse]],
            error_mapper=hazard_search_toxcast_er_pathway_model_by_cichem_id_error_mapper,
            request_options=request_options,
        )

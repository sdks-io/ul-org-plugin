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
from ..errors.hazard_batch_search_skin_sensitization_by_cichem_id_error import (
    HazardBatchSearchSkinSensitizationByCichemIdErrorBody,
    hazard_batch_search_skin_sensitization_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_skin_sensitization_error import (
    HazardListSkinSensitizationErrorBody,
    hazard_list_skin_sensitization_error_mapper,
)
from ..errors.hazard_search_skin_sensitization_by_cichem_id_error import (
    HazardSearchSkinSensitizationByCichemIdErrorBody,
    hazard_search_skin_sensitization_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_skin_sensitization_error import (
    HazardSearchSkinSensitizationErrorBody,
    hazard_search_skin_sensitization_error_mapper,
)
from ..models.skin_sensitization_by_cichem_id_batch_request import (
    SkinSensitizationByCichemIdBatchRequest,
    SkinSensitizationByCichemIdBatchRequestDict,
)
from ..models.skin_sensitization_list_response import SkinSensitizationListResponse
from ..models.skin_sensitization_summary_search_response import SkinSensitizationSummarySearchResponse
from ..server.server import Server


class HazardSkinSensitization:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardSkinSensitizationWithRawResponse(client, server, auth)

    def hazard_batch_search_skin_sensitization_by_cichem_id(
        self,
        body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no
        guaranteed order.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_skin_sensitization_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def hazard_list_skin_sensitization(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> SkinSensitizationListResponse:
        """Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.hazard_list_skin_sensitization(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_skin_sensitization(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_skin_sensitization(cichem_id, request_options=request_options)
        )

    def hazard_search_skin_sensitization_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no
        guaranteed order. Empty matches return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_skin_sensitization_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardSkinSensitizationWithRawResponse:
        return self._with_raw_response


class AsyncHazardSkinSensitization:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardSkinSensitizationWithRawResponse(client, server, auth)

    async def hazard_batch_search_skin_sensitization_by_cichem_id(
        self,
        body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no
        guaranteed order.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_skin_sensitization_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def hazard_list_skin_sensitization(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> SkinSensitizationListResponse:
        """Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.hazard_list_skin_sensitization(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_skin_sensitization(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_skin_sensitization(cichem_id, request_options=request_options)
        )

    async def hazard_search_skin_sensitization_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> SkinSensitizationSummarySearchResponse:
        """Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no
        guaranteed order. Empty matches return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_skin_sensitization_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardSkinSensitizationWithRawResponse:
        return self._with_raw_response


class HazardSkinSensitizationWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_skin_sensitization_by_cichem_id(
        self,
        body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdErrorBody]:
        """Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no
        guaranteed order.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/skin-sensitization/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_batch_search_skin_sensitization_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_skin_sensitization(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[SkinSensitizationListResponse, HazardListSkinSensitizationErrorBody]:
        """Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[SkinSensitizationListResponse],
            error_mapper=hazard_list_skin_sensitization_error_mapper,
            request_options=request_options,
        )

    def hazard_search_skin_sensitization(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationErrorBody]:
        """Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization/search"),
            query_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_search_skin_sensitization_error_mapper,
            request_options=request_options,
        )

    def hazard_search_skin_sensitization_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdErrorBody]:
        """Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no
        guaranteed order. Empty matches return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_search_skin_sensitization_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardSkinSensitizationWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_skin_sensitization_by_cichem_id(
        self,
        body: SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardBatchSearchSkinSensitizationByCichemIdErrorBody]:
        """Returns all skin sensitization records for a batch of Chemical Insights Unique Chemical IDs. Results have no
        guaranteed order.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/skin-sensitization/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[SkinSensitizationByCichemIdBatchRequest | SkinSensitizationByCichemIdBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_batch_search_skin_sensitization_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_skin_sensitization(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[SkinSensitizationListResponse, HazardListSkinSensitizationErrorBody]:
        """Returns skin sensitization records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[SkinSensitizationListResponse],
            error_mapper=hazard_list_skin_sensitization_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_skin_sensitization(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationErrorBody]:
        """Returns all skin sensitization records filtered by cichem_id. Results have no guaranteed order.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization/search"),
            query_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_search_skin_sensitization_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_skin_sensitization_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[SkinSensitizationSummarySearchResponse, HazardSearchSkinSensitizationByCichemIdErrorBody]:
        """Returns all skin sensitization records for one Chemical Insights Unique Chemical ID. Results have no
        guaranteed order. Empty matches return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/skin-sensitization/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[SkinSensitizationSummarySearchResponse],
            error_mapper=hazard_search_skin_sensitization_by_cichem_id_error_mapper,
            request_options=request_options,
        )

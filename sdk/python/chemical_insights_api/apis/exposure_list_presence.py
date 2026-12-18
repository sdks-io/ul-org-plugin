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
from ..errors.exposure_batch_search_list_presence_by_cichem_id_error import (
    ExposureBatchSearchListPresenceByCichemIdErrorBody,
    exposure_batch_search_list_presence_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_list_presence_error import (
    ExposureListListPresenceErrorBody,
    exposure_list_list_presence_error_mapper,
)
from ..errors.exposure_search_list_presence_by_cichem_id_error import (
    ExposureSearchListPresenceByCichemIdErrorBody,
    exposure_search_list_presence_by_cichem_id_error_mapper,
)
from ..models.list_presence_batch_request import ListPresenceBatchRequest, ListPresenceBatchRequestDict
from ..models.list_presence_full_search_response import ListPresenceFullSearchResponse
from ..models.list_presence_list_response import ListPresenceListResponse
from ..models.list_presence_response import ListPresenceResponse
from ..server.server import Server


class ExposureListPresence:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureListPresenceWithRawResponse(client, server, auth)

    def exposure_batch_search_list_presence_by_cichem_id(
        self,
        body: ListPresenceBatchRequest | ListPresenceBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ListPresenceFullSearchResponse:
        """Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_list_presence_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_list_presence(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ListPresenceListResponse:
        """Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_list_presence(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_list_presence_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ListPresenceResponse:
        """Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_list_presence_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureListPresenceWithRawResponse:
        return self._with_raw_response


class AsyncExposureListPresence:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureListPresenceWithRawResponse(client, server, auth)

    async def exposure_batch_search_list_presence_by_cichem_id(
        self,
        body: ListPresenceBatchRequest | ListPresenceBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ListPresenceFullSearchResponse:
        """Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_list_presence_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_list_presence(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ListPresenceListResponse:
        """Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_list_presence(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_list_presence_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ListPresenceResponse:
        """Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_list_presence_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureListPresenceWithRawResponse:
        return self._with_raw_response


class ExposureListPresenceWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_list_presence_by_cichem_id(
        self,
        body: ListPresenceBatchRequest | ListPresenceBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdErrorBody]:
        """Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/list-presence/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ListPresenceBatchRequest | ListPresenceBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ListPresenceFullSearchResponse],
            error_mapper=exposure_batch_search_list_presence_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_list_presence(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceListResponse, ExposureListListPresenceErrorBody]:
        """Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/list-presence"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ListPresenceListResponse],
            error_mapper=exposure_list_list_presence_error_mapper,
            request_options=request_options,
        )

    def exposure_search_list_presence_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ListPresenceResponse, ExposureSearchListPresenceByCichemIdErrorBody]:
        """Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/list-presence/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ListPresenceResponse],
            error_mapper=exposure_search_list_presence_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureListPresenceWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_list_presence_by_cichem_id(
        self,
        body: ListPresenceBatchRequest | ListPresenceBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceFullSearchResponse, ExposureBatchSearchListPresenceByCichemIdErrorBody]:
        """Returns list presence data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/list-presence/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ListPresenceBatchRequest | ListPresenceBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ListPresenceFullSearchResponse],
            error_mapper=exposure_batch_search_list_presence_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_list_presence(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceListResponse, ExposureListListPresenceErrorBody]:
        """Returns full list presence records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/list-presence"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ListPresenceListResponse],
            error_mapper=exposure_list_list_presence_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_list_presence_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ListPresenceResponse, ExposureSearchListPresenceByCichemIdErrorBody]:
        """Returns list presence data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/list-presence/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ListPresenceResponse],
            error_mapper=exposure_search_list_presence_by_cichem_id_error_mapper,
            request_options=request_options,
        )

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
from ..errors.exposure_batch_search_ivive_in_vivo_by_cichem_id_error import (
    ExposureBatchSearchIviveInVivoByCichemIdErrorBody,
    exposure_batch_search_ivive_in_vivo_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_ivive_in_vivo_error import (
    ExposureListIviveInVivoErrorBody,
    exposure_list_ivive_in_vivo_error_mapper,
)
from ..errors.exposure_search_ivive_in_vivo_by_cichem_id_error import (
    ExposureSearchIviveInVivoByCichemIdErrorBody,
    exposure_search_ivive_in_vivo_by_cichem_id_error_mapper,
)
from ..models.ivive_in_vivo_batch_request import IviveInVivoBatchRequest, IviveInVivoBatchRequestDict
from ..models.ivive_in_vivo_full_response import IviveInVivoFullResponse
from ..models.ivive_in_vivo_list_response import IviveInVivoListResponse
from ..server.server import Server


class ExposureIviveInVivo:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureIviveInVivoWithRawResponse(client, server, auth)

    def exposure_batch_search_ivive_in_vivo_by_cichem_id(
        self,
        body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IviveInVivoFullResponse]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for
        multiple Chemical Insights identifiers. Human data are used by default when available.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vivo records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_ivive_in_vivo_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_ivive_in_vivo(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IviveInVivoListResponse:
        """Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_ivive_in_vivo(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_ivive_in_vivo_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IviveInVivoFullResponse]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a
        specific Chemical Insights identifier. Human data are used by default when available.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vivo records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_ivive_in_vivo_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureIviveInVivoWithRawResponse:
        return self._with_raw_response


class AsyncExposureIviveInVivo:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureIviveInVivoWithRawResponse(client, server, auth)

    async def exposure_batch_search_ivive_in_vivo_by_cichem_id(
        self,
        body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IviveInVivoFullResponse]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for
        multiple Chemical Insights identifiers. Human data are used by default when available.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vivo records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_ivive_in_vivo_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_ivive_in_vivo(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IviveInVivoListResponse:
        """Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_ivive_in_vivo(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_ivive_in_vivo_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[IviveInVivoFullResponse]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a
        specific Chemical Insights identifier. Human data are used by default when available.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vivo records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_ivive_in_vivo_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureIviveInVivoWithRawResponse:
        return self._with_raw_response


class ExposureIviveInVivoWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_ivive_in_vivo_by_cichem_id(
        self,
        body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveInVivoFullResponse], ExposureBatchSearchIviveInVivoByCichemIdErrorBody]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for
        multiple Chemical Insights identifiers. Human data are used by default when available.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/invivo/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveInVivoBatchRequest | IviveInVivoBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveInVivoFullResponse]],
            error_mapper=exposure_batch_search_ivive_in_vivo_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_ivive_in_vivo(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveInVivoListResponse, ExposureListIviveInVivoErrorBody]:
        """Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/ivive/invivo"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IviveInVivoListResponse],
            error_mapper=exposure_list_ivive_in_vivo_error_mapper,
            request_options=request_options,
        )

    def exposure_search_ivive_in_vivo_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IviveInVivoFullResponse], ExposureSearchIviveInVivoByCichemIdErrorBody]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a
        specific Chemical Insights identifier. Human data are used by default when available.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/invivo/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveInVivoFullResponse]],
            error_mapper=exposure_search_ivive_in_vivo_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureIviveInVivoWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_ivive_in_vivo_by_cichem_id(
        self,
        body: IviveInVivoBatchRequest | IviveInVivoBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveInVivoFullResponse], ExposureBatchSearchIviveInVivoByCichemIdErrorBody]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for
        multiple Chemical Insights identifiers. Human data are used by default when available.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/invivo/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveInVivoBatchRequest | IviveInVivoBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveInVivoFullResponse]],
            error_mapper=exposure_batch_search_ivive_in_vivo_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_ivive_in_vivo(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveInVivoListResponse, ExposureListIviveInVivoErrorBody]:
        """Returns full in vivo records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/ivive/invivo"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IviveInVivoListResponse],
            error_mapper=exposure_list_ivive_in_vivo_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_ivive_in_vivo_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[IviveInVivoFullResponse], ExposureSearchIviveInVivoByCichemIdErrorBody]:
        """Returns in vivo experimental measurements of toxicokinetic properties, mostly from animal studies, for a
        specific Chemical Insights identifier. Human data are used by default when available.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/invivo/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveInVivoFullResponse]],
            error_mapper=exposure_search_ivive_in_vivo_by_cichem_id_error_mapper,
            request_options=request_options,
        )

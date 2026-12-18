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
from ..errors.exposure_batch_search_in_vitro_tk_by_cichem_id_error import (
    ExposureBatchSearchInVitroTkByCichemIdErrorBody,
    exposure_batch_search_in_vitro_tk_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_in_vitro_tk_error import (
    ExposureListInVitroTkErrorBody,
    exposure_list_in_vitro_tk_error_mapper,
)
from ..errors.exposure_search_in_vitro_tk_by_cichem_id_error import (
    ExposureSearchInVitroTkByCichemIdErrorBody,
    exposure_search_in_vitro_tk_by_cichem_id_error_mapper,
)
from ..models.in_vitro_tk_batch_request import InVitroTkBatchRequest, InVitroTkBatchRequestDict
from ..models.in_vitro_tk_full_response import InVitroTkFullResponse
from ..models.in_vitro_tk_list_response import InVitroTkListResponse
from ..server.server import Server


class ExposureInVitroTk:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureInVitroTkWithRawResponse(client, server, auth)

    def exposure_batch_search_in_vitro_tk_by_cichem_id(
        self,
        body: InVitroTkBatchRequest | InVitroTkBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[InVitroTkFullResponse]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vitro TK records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_in_vitro_tk_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_in_vitro_tk(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> InVitroTkListResponse:
        """Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_in_vitro_tk(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_in_vitro_tk_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[InVitroTkFullResponse]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vitro TK records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_in_vitro_tk_by_cichem_id(cichem_id, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> ExposureInVitroTkWithRawResponse:
        return self._with_raw_response


class AsyncExposureInVitroTk:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureInVitroTkWithRawResponse(client, server, auth)

    async def exposure_batch_search_in_vitro_tk_by_cichem_id(
        self,
        body: InVitroTkBatchRequest | InVitroTkBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[InVitroTkFullResponse]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vitro TK records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_in_vitro_tk_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_in_vitro_tk(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> InVitroTkListResponse:
        """Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_in_vitro_tk(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_in_vitro_tk_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[InVitroTkFullResponse]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            In vitro TK records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_in_vitro_tk_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureInVitroTkWithRawResponse:
        return self._with_raw_response


class ExposureInVitroTkWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_in_vitro_tk_by_cichem_id(
        self,
        body: InVitroTkBatchRequest | InVitroTkBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[InVitroTkFullResponse], ExposureBatchSearchInVitroTkByCichemIdErrorBody]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/invitrotk/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[InVitroTkBatchRequest | InVitroTkBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[InVitroTkFullResponse]],
            error_mapper=exposure_batch_search_in_vitro_tk_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_in_vitro_tk(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[InVitroTkListResponse, ExposureListInVitroTkErrorBody]:
        """Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/ivive/invitrotk"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[InVitroTkListResponse],
            error_mapper=exposure_list_in_vitro_tk_error_mapper,
            request_options=request_options,
        )

    def exposure_search_in_vitro_tk_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[InVitroTkFullResponse], ExposureSearchInVitroTkByCichemIdErrorBody]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[InVitroTkFullResponse]],
            error_mapper=exposure_search_in_vitro_tk_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureInVitroTkWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_in_vitro_tk_by_cichem_id(
        self,
        body: InVitroTkBatchRequest | InVitroTkBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[InVitroTkFullResponse], ExposureBatchSearchInVitroTkByCichemIdErrorBody]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for multiple Chemical Insights identifiers.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/invitrotk/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[InVitroTkBatchRequest | InVitroTkBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[InVitroTkFullResponse]],
            error_mapper=exposure_batch_search_in_vitro_tk_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_in_vitro_tk(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[InVitroTkListResponse, ExposureListInVitroTkErrorBody]:
        """Returns full in vitro TK records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/ivive/invitrotk"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[InVitroTkListResponse],
            error_mapper=exposure_list_in_vitro_tk_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_in_vitro_tk_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[InVitroTkFullResponse], ExposureSearchInVitroTkByCichemIdErrorBody]:
        """Returns in vitro measurements of toxicokinetic properties, including chemical-specific intrinsic hepatic
        clearance (Clint) and fraction unbound in plasma (fup), for a specific Chemical Insights identifier.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/invitrotk/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[InVitroTkFullResponse]],
            error_mapper=exposure_search_in_vitro_tk_by_cichem_id_error_mapper,
            request_options=request_options,
        )

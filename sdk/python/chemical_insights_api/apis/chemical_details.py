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
from ..errors.chemical_batch_search_detail_by_cichem_id_error import (
    ChemicalBatchSearchDetailByCichemIdErrorBody,
    chemical_batch_search_detail_by_cichem_id_error_mapper,
)
from ..errors.chemical_list_detail_error import ChemicalListDetailErrorBody, chemical_list_detail_error_mapper
from ..errors.chemical_search_detail_by_cichem_id_error import (
    ChemicalSearchDetailByCichemIdErrorBody,
    chemical_search_detail_by_cichem_id_error_mapper,
)
from ..models.chemical_detail_by_cichem_id_batch_request import (
    ChemicalDetailByCichemIdBatchRequest,
    ChemicalDetailByCichemIdBatchRequestDict,
)
from ..models.chemical_detail_list_response import ChemicalDetailListResponse
from ..models.chemical_detail_lookup_response import ChemicalDetailLookupResponse
from ..server.server import Server


class ChemicalDetails:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalDetailsWithRawResponse(client, server, auth)

    def chemical_batch_search_detail_by_cichem_id(
        self,
        body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalDetailLookupResponse:
        """Send a ``POST`` request.

        Args:
            body: Batch lookup request by cichem_id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_batch_search_detail_by_cichem_id(body, request_options=request_options)
        )

    def chemical_list_detail(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalDetailListResponse:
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
            self._with_raw_response.chemical_list_detail(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def chemical_search_detail_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalDetailLookupResponse:
        """Send a ``GET`` request.

        Args:
            cichem_id: Chemical cichem id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_detail_by_cichem_id(cichem_id, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> ChemicalDetailsWithRawResponse:
        return self._with_raw_response


class AsyncChemicalDetails:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalDetailsWithRawResponse(client, server, auth)

    async def chemical_batch_search_detail_by_cichem_id(
        self,
        body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalDetailLookupResponse:
        """Send a ``POST`` request.

        Args:
            body: Batch lookup request by cichem_id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_batch_search_detail_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def chemical_list_detail(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalDetailListResponse:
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
            await self._with_raw_response.chemical_list_detail(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def chemical_search_detail_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalDetailLookupResponse:
        """Send a ``GET`` request.

        Args:
            cichem_id: Chemical cichem id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_detail_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalDetailsWithRawResponse:
        return self._with_raw_response


class ChemicalDetailsWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_batch_search_detail_by_cichem_id(
        self,
        body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdErrorBody]:
        """Send a ``POST`` request.

        Args:
            body: Batch lookup request by cichem_id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/details/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalDetailLookupResponse],
            error_mapper=chemical_batch_search_detail_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def chemical_list_detail(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalDetailListResponse, ChemicalListDetailErrorBody]:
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
            url_template=self._server.default("/chemical/details"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalDetailListResponse],
            error_mapper=chemical_list_detail_error_mapper,
            request_options=request_options,
        )

    def chemical_search_detail_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdErrorBody]:
        """Send a ``GET`` request.

        Args:
            cichem_id: Chemical cichem id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/details/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalDetailLookupResponse],
            error_mapper=chemical_search_detail_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalDetailsWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_batch_search_detail_by_cichem_id(
        self,
        body: ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalDetailLookupResponse, ChemicalBatchSearchDetailByCichemIdErrorBody]:
        """Send a ``POST`` request.

        Args:
            body: Batch lookup request by cichem_id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/details/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalDetailByCichemIdBatchRequest | ChemicalDetailByCichemIdBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalDetailLookupResponse],
            error_mapper=chemical_batch_search_detail_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def chemical_list_detail(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalDetailListResponse, ChemicalListDetailErrorBody]:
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
            url_template=self._server.default("/chemical/details"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalDetailListResponse],
            error_mapper=chemical_list_detail_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_detail_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalDetailLookupResponse, ChemicalSearchDetailByCichemIdErrorBody]:
        """Send a ``GET`` request.

        Args:
            cichem_id: Chemical cichem id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/details/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalDetailLookupResponse],
            error_mapper=chemical_search_detail_by_cichem_id_error_mapper,
            request_options=request_options,
        )

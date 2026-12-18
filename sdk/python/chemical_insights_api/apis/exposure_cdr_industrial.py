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
from ..errors.exposure_batch_search_cdr_industrial_data_by_cichem_id_error import (
    ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody,
    exposure_batch_search_cdr_industrial_data_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_cdr_industrial_summary_by_cichem_id_error import (
    ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody,
    exposure_batch_search_cdr_industrial_summary_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_cdr_industrial_data_error import (
    ExposureListCdrIndustrialDataErrorBody,
    exposure_list_cdr_industrial_data_error_mapper,
)
from ..errors.exposure_list_cdr_industrial_summary_error import (
    ExposureListCdrIndustrialSummaryErrorBody,
    exposure_list_cdr_industrial_summary_error_mapper,
)
from ..errors.exposure_search_cdr_industrial_data_by_cichem_id_error import (
    ExposureSearchCdrIndustrialDataByCichemIdErrorBody,
    exposure_search_cdr_industrial_data_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_cdr_industrial_summary_by_cichem_id_error import (
    ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody,
    exposure_search_cdr_industrial_summary_by_cichem_id_error_mapper,
)
from ..models.cdr_industrial_data_batch_request import CdrIndustrialDataBatchRequest, CdrIndustrialDataBatchRequestDict
from ..models.cdr_industrial_data_full_search_response import CdrIndustrialDataFullSearchResponse
from ..models.cdr_industrial_data_list_response import CdrIndustrialDataListResponse
from ..models.cdr_industrial_data_response import CdrIndustrialDataResponse
from ..models.cdr_industrial_summary_batch_request import (
    CdrIndustrialSummaryBatchRequest,
    CdrIndustrialSummaryBatchRequestDict,
)
from ..models.cdr_industrial_summary_full_search_response import CdrIndustrialSummaryFullSearchResponse
from ..models.cdr_industrial_summary_list_response import CdrIndustrialSummaryListResponse
from ..models.cdr_industrial_summary_response import CdrIndustrialSummaryResponse
from ..server.server import Server


class ExposureCdrIndustrial:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureCdrIndustrialWithRawResponse(client, server, auth)

    def exposure_batch_search_cdr_industrial_data_by_cichem_id(
        self,
        body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrIndustrialDataFullSearchResponse:
        """Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_cdr_industrial_data_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_cdr_industrial_summary_by_cichem_id(
        self,
        body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrIndustrialSummaryFullSearchResponse:
        """Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_cdr_industrial_summary_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_cdr_industrial_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrIndustrialDataListResponse:
        """Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.exposure_list_cdr_industrial_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_cdr_industrial_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrIndustrialSummaryListResponse:
        """Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.exposure_list_cdr_industrial_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_cdr_industrial_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> CdrIndustrialDataResponse:
        """Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty list if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_cdr_industrial_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_cdr_industrial_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> CdrIndustrialSummaryResponse:
        """Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_cdr_industrial_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureCdrIndustrialWithRawResponse:
        return self._with_raw_response


class AsyncExposureCdrIndustrial:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureCdrIndustrialWithRawResponse(client, server, auth)

    async def exposure_batch_search_cdr_industrial_data_by_cichem_id(
        self,
        body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrIndustrialDataFullSearchResponse:
        """Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_cdr_industrial_data_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_cdr_industrial_summary_by_cichem_id(
        self,
        body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrIndustrialSummaryFullSearchResponse:
        """Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_cdr_industrial_summary_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_cdr_industrial_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrIndustrialDataListResponse:
        """Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.exposure_list_cdr_industrial_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_cdr_industrial_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrIndustrialSummaryListResponse:
        """Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.exposure_list_cdr_industrial_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_cdr_industrial_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> CdrIndustrialDataResponse:
        """Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty list if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_cdr_industrial_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_cdr_industrial_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> CdrIndustrialSummaryResponse:
        """Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_cdr_industrial_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureCdrIndustrialWithRawResponse:
        return self._with_raw_response


class ExposureCdrIndustrialWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_cdr_industrial_data_by_cichem_id(
        self,
        body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody]:
        """Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/industrial/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialDataFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_industrial_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_cdr_industrial_summary_by_cichem_id(
        self,
        body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody]:
        """Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialSummaryFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_industrial_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_cdr_industrial_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataErrorBody]:
        """Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialDataListResponse],
            error_mapper=exposure_list_cdr_industrial_data_error_mapper,
            request_options=request_options,
        )

    def exposure_list_cdr_industrial_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryErrorBody]:
        """Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialSummaryListResponse],
            error_mapper=exposure_list_cdr_industrial_summary_error_mapper,
            request_options=request_options,
        )

    def exposure_search_cdr_industrial_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdErrorBody]:
        """Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialDataResponse],
            error_mapper=exposure_search_cdr_industrial_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_cdr_industrial_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody]:
        """Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrIndustrialSummaryResponse],
            error_mapper=exposure_search_cdr_industrial_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureCdrIndustrialWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_cdr_industrial_data_by_cichem_id(
        self,
        body: CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialDataFullSearchResponse, ExposureBatchSearchCdrIndustrialDataByCichemIdErrorBody]:
        """Returns CDR industrial data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/industrial/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrIndustrialDataBatchRequest | CdrIndustrialDataBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialDataFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_industrial_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_cdr_industrial_summary_by_cichem_id(
        self,
        body: CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialSummaryFullSearchResponse, ExposureBatchSearchCdrIndustrialSummaryByCichemIdErrorBody]:
        """Returns CDR industrial summary records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrIndustrialSummaryBatchRequest | CdrIndustrialSummaryBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialSummaryFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_industrial_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_cdr_industrial_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialDataListResponse, ExposureListCdrIndustrialDataErrorBody]:
        """Returns full CDR industrial data records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialDataListResponse],
            error_mapper=exposure_list_cdr_industrial_data_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_cdr_industrial_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrIndustrialSummaryListResponse, ExposureListCdrIndustrialSummaryErrorBody]:
        """Returns full CDR industrial summary records ordered by cichem_id and id. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialSummaryListResponse],
            error_mapper=exposure_list_cdr_industrial_summary_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_cdr_industrial_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[CdrIndustrialDataResponse, ExposureSearchCdrIndustrialDataByCichemIdErrorBody]:
        """Returns CDR industrial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialDataResponse],
            error_mapper=exposure_search_cdr_industrial_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_cdr_industrial_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[CdrIndustrialSummaryResponse, ExposureSearchCdrIndustrialSummaryByCichemIdErrorBody]:
        """Returns summary of industrial use NAICS categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/industrial/summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrIndustrialSummaryResponse],
            error_mapper=exposure_search_cdr_industrial_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

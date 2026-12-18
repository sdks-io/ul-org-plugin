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
from ..errors.exposure_batch_search_cdr_consumer_data_by_cichem_id_error import (
    ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody,
    exposure_batch_search_cdr_consumer_data_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_cdr_consumer_summary_by_cichem_id_error import (
    ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody,
    exposure_batch_search_cdr_consumer_summary_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_cdr_consumer_data_error import (
    ExposureListCdrConsumerDataErrorBody,
    exposure_list_cdr_consumer_data_error_mapper,
)
from ..errors.exposure_list_cdr_consumer_summary_error import (
    ExposureListCdrConsumerSummaryErrorBody,
    exposure_list_cdr_consumer_summary_error_mapper,
)
from ..errors.exposure_search_cdr_consumer_data_by_cichem_id_error import (
    ExposureSearchCdrConsumerDataByCichemIdErrorBody,
    exposure_search_cdr_consumer_data_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_cdr_consumer_summary_by_cichem_id_error import (
    ExposureSearchCdrConsumerSummaryByCichemIdErrorBody,
    exposure_search_cdr_consumer_summary_by_cichem_id_error_mapper,
)
from ..models.cdr_consumer_data_batch_request import CdrConsumerDataBatchRequest, CdrConsumerDataBatchRequestDict
from ..models.cdr_consumer_data_full_search_response import CdrConsumerDataFullSearchResponse
from ..models.cdr_consumer_data_list_response import CdrConsumerDataListResponse
from ..models.cdr_consumer_data_response import CdrConsumerDataResponse
from ..models.cdr_consumer_summary_batch_request import (
    CdrConsumerSummaryBatchRequest,
    CdrConsumerSummaryBatchRequestDict,
)
from ..models.cdr_consumer_summary_full_search_response import CdrConsumerSummaryFullSearchResponse
from ..models.cdr_consumer_summary_list_response import CdrConsumerSummaryListResponse
from ..models.cdr_consumer_summary_response import CdrConsumerSummaryResponse
from ..server.server import Server


class ExposureCdrConsumer:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureCdrConsumerWithRawResponse(client, server, auth)

    def exposure_batch_search_cdr_consumer_data_by_cichem_id(
        self,
        body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrConsumerDataFullSearchResponse:
        """Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_cdr_consumer_data_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_cdr_consumer_summary_by_cichem_id(
        self,
        body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrConsumerSummaryFullSearchResponse:
        """Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_cdr_consumer_summary_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_cdr_consumer_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrConsumerDataListResponse:
        """Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not
        a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.exposure_list_cdr_consumer_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_cdr_consumer_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CdrConsumerSummaryListResponse:
        """Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is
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
            self._with_raw_response.exposure_list_cdr_consumer_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_cdr_consumer_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> CdrConsumerDataResponse:
        """Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_cdr_consumer_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_cdr_consumer_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> CdrConsumerSummaryResponse:
        """Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_cdr_consumer_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureCdrConsumerWithRawResponse:
        return self._with_raw_response


class AsyncExposureCdrConsumer:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureCdrConsumerWithRawResponse(client, server, auth)

    async def exposure_batch_search_cdr_consumer_data_by_cichem_id(
        self,
        body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrConsumerDataFullSearchResponse:
        """Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_cdr_consumer_data_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_cdr_consumer_summary_by_cichem_id(
        self,
        body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrConsumerSummaryFullSearchResponse:
        """Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_cdr_consumer_summary_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_cdr_consumer_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrConsumerDataListResponse:
        """Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not
        a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.exposure_list_cdr_consumer_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_cdr_consumer_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CdrConsumerSummaryListResponse:
        """Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is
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
            await self._with_raw_response.exposure_list_cdr_consumer_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_cdr_consumer_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> CdrConsumerDataResponse:
        """Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_cdr_consumer_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_cdr_consumer_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> CdrConsumerSummaryResponse:
        """Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty data array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_cdr_consumer_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureCdrConsumerWithRawResponse:
        return self._with_raw_response


class ExposureCdrConsumerWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_cdr_consumer_data_by_cichem_id(
        self,
        body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody]:
        """Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/consumer/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerDataFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_consumer_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_cdr_consumer_summary_by_cichem_id(
        self,
        body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody]:
        """Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/consumer/summary/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerSummaryFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_consumer_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_cdr_consumer_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerDataListResponse, ExposureListCdrConsumerDataErrorBody]:
        """Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not
        a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerDataListResponse],
            error_mapper=exposure_list_cdr_consumer_data_error_mapper,
            request_options=request_options,
        )

    def exposure_list_cdr_consumer_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryErrorBody]:
        """Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/exposure/use/cdr/consumer/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerSummaryListResponse],
            error_mapper=exposure_list_cdr_consumer_summary_error_mapper,
            request_options=request_options,
        )

    def exposure_search_cdr_consumer_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdErrorBody]:
        """Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerDataResponse],
            error_mapper=exposure_search_cdr_consumer_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_cdr_consumer_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdErrorBody]:
        """Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CdrConsumerSummaryResponse],
            error_mapper=exposure_search_cdr_consumer_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureCdrConsumerWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_cdr_consumer_data_by_cichem_id(
        self,
        body: CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerDataFullSearchResponse, ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody]:
        """Returns CDR consumer data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/consumer/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrConsumerDataBatchRequest | CdrConsumerDataBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerDataFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_consumer_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_cdr_consumer_summary_by_cichem_id(
        self,
        body: CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerSummaryFullSearchResponse, ExposureBatchSearchCdrConsumerSummaryByCichemIdErrorBody]:
        """Returns CDR consumer summary records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/cdr/consumer/summary/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CdrConsumerSummaryBatchRequest | CdrConsumerSummaryBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerSummaryFullSearchResponse],
            error_mapper=exposure_batch_search_cdr_consumer_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_cdr_consumer_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerDataListResponse, ExposureListCdrConsumerDataErrorBody]:
        """Returns full CDR consumer data records ordered by cichem_id and id. total is the page size. Traversal is not
        a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerDataListResponse],
            error_mapper=exposure_list_cdr_consumer_data_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_cdr_consumer_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CdrConsumerSummaryListResponse, ExposureListCdrConsumerSummaryErrorBody]:
        """Returns full CDR consumer summary records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/exposure/use/cdr/consumer/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerSummaryListResponse],
            error_mapper=exposure_list_cdr_consumer_summary_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_cdr_consumer_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[CdrConsumerDataResponse, ExposureSearchCdrConsumerDataByCichemIdErrorBody]:
        """Returns CDR consumer and commercial use data for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerDataResponse],
            error_mapper=exposure_search_cdr_consumer_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_cdr_consumer_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[CdrConsumerSummaryResponse, ExposureSearchCdrConsumerSummaryByCichemIdErrorBody]:
        """Returns summary of commercial or consumer use categories for a given Chemical Insights Registry of Chemicals
        Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/cdr/consumer/summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CdrConsumerSummaryResponse],
            error_mapper=exposure_search_cdr_consumer_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

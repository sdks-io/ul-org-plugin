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
from ..errors.hazard_batch_search_in_vivo_summary_by_cichem_id_error import (
    HazardBatchSearchInVivoSummaryByCichemIdErrorBody,
    hazard_batch_search_in_vivo_summary_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_in_vivo_summary_error import (
    HazardListInVivoSummaryErrorBody,
    hazard_list_in_vivo_summary_error_mapper,
)
from ..errors.hazard_search_in_vivo_summary_by_cichem_id_error import (
    HazardSearchInVivoSummaryByCichemIdErrorBody,
    hazard_search_in_vivo_summary_by_cichem_id_error_mapper,
)
from ..models.enums.in_vivo_summary_projection import InVivoSummaryProjectionOrStr
from ..models.in_vivo_summary_batch_by_cichem_id_request import (
    InVivoSummaryBatchByCichemIdRequest,
    InVivoSummaryBatchByCichemIdRequestDict,
)
from ..models.in_vivo_summary_list_response import InVivoSummaryListResponse
from ..models.unions.in_vivo_summary_lookup_projection_response import InVivoSummaryLookupProjectionResponse
from ..server.server import Server


class HazardInVivo:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardInVivoWithRawResponse(client, server, auth)

    def hazard_batch_search_in_vivo_summary_by_cichem_id(
        self,
        body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> InVivoSummaryLookupProjectionResponse:
        """Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected
        projection, without pagination or sorting.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human,
                in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names
                CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and
                IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_in_vivo_summary_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_list_in_vivo_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> InVivoSummaryListResponse:
        """Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
        not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_in_vivo_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_in_vivo_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> InVivoSummaryLookupProjectionResponse:
        """Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection,
        without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The
                uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE,
                IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_in_vivo_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardInVivoWithRawResponse:
        return self._with_raw_response


class AsyncHazardInVivo:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardInVivoWithRawResponse(client, server, auth)

    async def hazard_batch_search_in_vivo_summary_by_cichem_id(
        self,
        body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> InVivoSummaryLookupProjectionResponse:
        """Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected
        projection, without pagination or sorting.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human,
                in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names
                CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and
                IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_in_vivo_summary_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_list_in_vivo_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> InVivoSummaryListResponse:
        """Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
        not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_in_vivo_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_in_vivo_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> InVivoSummaryLookupProjectionResponse:
        """Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection,
        without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The
                uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE,
                IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_in_vivo_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardInVivoWithRawResponse:
        return self._with_raw_response


class HazardInVivoWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_in_vivo_summary_by_cichem_id(
        self,
        body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdErrorBody]:
        """Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected
        projection, without pagination or sorting.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human,
                in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names
                CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and
                IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/in-vivo/summaries/search/by-cichem-id"),
            query_params=[param[InVivoSummaryProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[InVivoSummaryLookupProjectionResponse],
            error_mapper=hazard_batch_search_in_vivo_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_in_vivo_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryListResponse, HazardListInVivoSummaryErrorBody]:
        """Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
        not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/in-vivo/summaries"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[InVivoSummaryListResponse],
            error_mapper=hazard_list_in_vivo_summary_error_mapper,
            request_options=request_options,
        )

    def hazard_search_in_vivo_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdErrorBody]:
        """Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection,
        without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The
                uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE,
                IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[InVivoSummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[InVivoSummaryLookupProjectionResponse],
            error_mapper=hazard_search_in_vivo_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardInVivoWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_in_vivo_summary_by_cichem_id(
        self,
        body: InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardBatchSearchInVivoSummaryByCichemIdErrorBody]:
        """Returns all matching in vivo records for a batch of Chemical Insights Unique Chemical IDs using the selected
        projection, without pagination or sorting.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default), cipher-exec-summary, in-vivo-human,
                in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The uppercase enum names
                CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE, IN_VIVO_ENDOCRINE_SCREENING, and
                IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/in-vivo/summaries/search/by-cichem-id"),
            query_params=[param[InVivoSummaryProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[InVivoSummaryBatchByCichemIdRequest | InVivoSummaryBatchByCichemIdRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[InVivoSummaryLookupProjectionResponse],
            error_mapper=hazard_batch_search_in_vivo_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_in_vivo_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryListResponse, HazardListInVivoSummaryErrorBody]:
        """Returns full in vivo summary records ordered by cichem_id and id using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are
        not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/in-vivo/summaries"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[InVivoSummaryListResponse],
            error_mapper=hazard_list_in_vivo_summary_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_in_vivo_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: InVivoSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[InVivoSummaryLookupProjectionResponse, HazardSearchInVivoSummaryByCichemIdErrorBody]:
        """Returns all matching records for one Chemical Insights Unique Chemical ID using the selected projection,
        without pagination or sorting. The cipher-exec-summary projection returns its existing aggregated hierarchy.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                in-vivo-human, in-vivo-dose-response, in-vivo-endocrine-screening, in-vivo-mortality-response. The
                uppercase enum names CIPHER_EXEC_SUMMARY, IN_VIVO_HUMAN, IN_VIVO_DOSE_RESPONSE,
                IN_VIVO_ENDOCRINE_SCREENING, and IN_VIVO_MORTALITY_RESPONSE are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/in-vivo/summaries/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[InVivoSummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[InVivoSummaryLookupProjectionResponse],
            error_mapper=hazard_search_in_vivo_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

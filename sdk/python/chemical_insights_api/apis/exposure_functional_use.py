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
from ..errors.exposure_batch_search_collected_functional_use_by_cichem_id_error import (
    ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody,
    exposure_batch_search_collected_functional_use_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_predicted_functional_use_by_cichem_id_error import (
    ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody,
    exposure_batch_search_predicted_functional_use_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_collected_functional_use_error import (
    ExposureListCollectedFunctionalUseErrorBody,
    exposure_list_collected_functional_use_error_mapper,
)
from ..errors.exposure_list_predicted_functional_use_error import (
    ExposureListPredictedFunctionalUseErrorBody,
    exposure_list_predicted_functional_use_error_mapper,
)
from ..errors.exposure_search_collected_functional_use_by_cichem_id_error import (
    ExposureSearchCollectedFunctionalUseByCichemIdErrorBody,
    exposure_search_collected_functional_use_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_predicted_functional_use_by_cichem_id_error import (
    ExposureSearchPredictedFunctionalUseByCichemIdErrorBody,
    exposure_search_predicted_functional_use_by_cichem_id_error_mapper,
)
from ..models.functional_use_batch_request import FunctionalUseBatchRequest, FunctionalUseBatchRequestDict
from ..models.functional_use_full_search_response import FunctionalUseFullSearchResponse
from ..models.functional_use_list_response import FunctionalUseListResponse
from ..models.functional_use_response import FunctionalUseResponse
from ..models.predicted_functional_use_batch_request import (
    PredictedFunctionalUseBatchRequest,
    PredictedFunctionalUseBatchRequestDict,
)
from ..models.predicted_functional_use_full_search_response import PredictedFunctionalUseFullSearchResponse
from ..models.predicted_functional_use_list_response import PredictedFunctionalUseListResponse
from ..models.predicted_functional_use_response import PredictedFunctionalUseResponse
from ..server.server import Server


class ExposureFunctionalUse:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureFunctionalUseWithRawResponse(client, server, auth)

    def exposure_batch_search_collected_functional_use_by_cichem_id(
        self,
        body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> FunctionalUseFullSearchResponse:
        """Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_collected_functional_use_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_predicted_functional_use_by_cichem_id(
        self,
        body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> PredictedFunctionalUseFullSearchResponse:
        """Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_predicted_functional_use_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_collected_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> FunctionalUseListResponse:
        """Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.exposure_list_collected_functional_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_predicted_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> PredictedFunctionalUseListResponse:
        """Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.exposure_list_predicted_functional_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_collected_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> FunctionalUseResponse:
        """Returns collected functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_collected_functional_use_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_predicted_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> PredictedFunctionalUseResponse:
        """Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_predicted_functional_use_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureFunctionalUseWithRawResponse:
        return self._with_raw_response


class AsyncExposureFunctionalUse:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureFunctionalUseWithRawResponse(client, server, auth)

    async def exposure_batch_search_collected_functional_use_by_cichem_id(
        self,
        body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> FunctionalUseFullSearchResponse:
        """Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_collected_functional_use_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_predicted_functional_use_by_cichem_id(
        self,
        body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> PredictedFunctionalUseFullSearchResponse:
        """Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_predicted_functional_use_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_collected_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> FunctionalUseListResponse:
        """Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.exposure_list_collected_functional_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_predicted_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> PredictedFunctionalUseListResponse:
        """Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.exposure_list_predicted_functional_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_collected_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> FunctionalUseResponse:
        """Returns collected functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_collected_functional_use_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_predicted_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> PredictedFunctionalUseResponse:
        """Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_predicted_functional_use_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureFunctionalUseWithRawResponse:
        return self._with_raw_response


class ExposureFunctionalUseWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_collected_functional_use_by_cichem_id(
        self,
        body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody]:
        """Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/functional/collected/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[FunctionalUseBatchRequest | FunctionalUseBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[FunctionalUseFullSearchResponse],
            error_mapper=exposure_batch_search_collected_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_predicted_functional_use_by_cichem_id(
        self,
        body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody
    ]:
        """Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/functional/predicted/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PredictedFunctionalUseFullSearchResponse],
            error_mapper=exposure_batch_search_predicted_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_collected_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionalUseListResponse, ExposureListCollectedFunctionalUseErrorBody]:
        """Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/collected"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[FunctionalUseListResponse],
            error_mapper=exposure_list_collected_functional_use_error_mapper,
            request_options=request_options,
        )

    def exposure_list_predicted_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseErrorBody]:
        """Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/predicted"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PredictedFunctionalUseListResponse],
            error_mapper=exposure_list_predicted_functional_use_error_mapper,
            request_options=request_options,
        )

    def exposure_search_collected_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdErrorBody]:
        """Returns collected functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/collected/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[FunctionalUseResponse],
            error_mapper=exposure_search_collected_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_predicted_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdErrorBody]:
        """Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PredictedFunctionalUseResponse],
            error_mapper=exposure_search_predicted_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureFunctionalUseWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_collected_functional_use_by_cichem_id(
        self,
        body: FunctionalUseBatchRequest | FunctionalUseBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionalUseFullSearchResponse, ExposureBatchSearchCollectedFunctionalUseByCichemIdErrorBody]:
        """Returns collected functional use data records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/functional/collected/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[FunctionalUseBatchRequest | FunctionalUseBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[FunctionalUseFullSearchResponse],
            error_mapper=exposure_batch_search_collected_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_predicted_functional_use_by_cichem_id(
        self,
        body: PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        PredictedFunctionalUseFullSearchResponse, ExposureBatchSearchPredictedFunctionalUseByCichemIdErrorBody
    ]:
        """Returns predicted functional use for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/functional/predicted/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[PredictedFunctionalUseBatchRequest | PredictedFunctionalUseBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PredictedFunctionalUseFullSearchResponse],
            error_mapper=exposure_batch_search_predicted_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_collected_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionalUseListResponse, ExposureListCollectedFunctionalUseErrorBody]:
        """Returns full collected functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/collected"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[FunctionalUseListResponse],
            error_mapper=exposure_list_collected_functional_use_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_predicted_functional_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[PredictedFunctionalUseListResponse, ExposureListPredictedFunctionalUseErrorBody]:
        """Returns full predicted functional use records ordered by cichem_id and id. total is the page size. Traversal
        is not a snapshot; concurrent changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/predicted"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PredictedFunctionalUseListResponse],
            error_mapper=exposure_list_predicted_functional_use_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_collected_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[FunctionalUseResponse, ExposureSearchCollectedFunctionalUseByCichemIdErrorBody]:
        """Returns collected functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/collected/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[FunctionalUseResponse],
            error_mapper=exposure_search_collected_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_predicted_functional_use_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[PredictedFunctionalUseResponse, ExposureSearchPredictedFunctionalUseByCichemIdErrorBody]:
        """Returns predicted functional use data for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/functional/predicted/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PredictedFunctionalUseResponse],
            error_mapper=exposure_search_predicted_functional_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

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
from ..errors.exposure_batch_search_ivive_by_cichem_id_error import (
    ExposureBatchSearchIviveByCichemIdErrorBody,
    exposure_batch_search_ivive_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_ivive_chemical_by_cichem_id_error import (
    ExposureBatchSearchIviveChemicalByCichemIdErrorBody,
    exposure_batch_search_ivive_chemical_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_ivive_chemical_error import (
    ExposureListIviveChemicalErrorBody,
    exposure_list_ivive_chemical_error_mapper,
)
from ..errors.exposure_list_ivive_error import ExposureListIviveErrorBody, exposure_list_ivive_error_mapper
from ..errors.exposure_search_ivive_by_cichem_id_error import (
    ExposureSearchIviveByCichemIdErrorBody,
    exposure_search_ivive_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_ivive_chemical_by_cichem_id_error import (
    ExposureSearchIviveChemicalByCichemIdErrorBody,
    exposure_search_ivive_chemical_by_cichem_id_error_mapper,
)
from ..models.enums.ivive_chemical_projection import IviveChemicalProjectionOrStr
from ..models.ivive_batch_request import IviveBatchRequest, IviveBatchRequestDict
from ..models.ivive_chemical_batch_request import IviveChemicalBatchRequest, IviveChemicalBatchRequestDict
from ..models.ivive_chemical_list_response import IviveChemicalListResponse
from ..models.ivive_full_response import IviveFullResponse
from ..models.ivive_list_response import IviveListResponse
from ..models.unions.ivive_chemical_projection_response import IviveChemicalProjectionResponse
from ..server.server import Server


class ExposureIvive:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureIviveWithRawResponse(client, server, auth)

    def exposure_batch_search_ivive_by_cichem_id(
        self, body: IviveBatchRequest | IviveBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IviveFullResponse]:
        """Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_ivive_by_cichem_id(body, request_options=request_options)
        )

    def exposure_batch_search_ivive_chemical_by_cichem_id(
        self,
        body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IviveChemicalProjectionResponse]:
        """Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports
        detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The
        cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with
        the ROCprop API.

        Args:
            body: Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses
                property-specific ordering.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE chemical records found (or empty array if none match)

        Raises:
            ApiError: Validation error (batch size, invalid projection) Request body exceeds the maximum allowed size.
                Request content type is not supported. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_ivive_chemical_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_list_ivive(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IviveListResponse:
        """Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            self._with_raw_response.exposure_list_ivive(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_ivive_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IviveChemicalListResponse:
        """Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal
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
            self._with_raw_response.exposure_list_ivive_chemical(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_ivive_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IviveFullResponse]:
        """Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_ivive_by_cichem_id(cichem_id, request_options=request_options)
        )

    def exposure_search_ivive_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IviveChemicalProjectionResponse]:
        """Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports
        detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the
        ROCprop API.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE chemical records found (or empty array if none match)

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_ivive_chemical_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureIviveWithRawResponse:
        return self._with_raw_response


class AsyncExposureIvive:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureIviveWithRawResponse(client, server, auth)

    async def exposure_batch_search_ivive_by_cichem_id(
        self,
        body: IviveBatchRequest | IviveBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IviveFullResponse]:
        """Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE records found (may be empty array)

        Raises:
            ApiError: Validation error (empty list or exceeds batch size) Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_ivive_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_ivive_chemical_by_cichem_id(
        self,
        body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IviveChemicalProjectionResponse]:
        """Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports
        detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The
        cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with
        the ROCprop API.

        Args:
            body: Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses
                property-specific ordering.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE chemical records found (or empty array if none match)

        Raises:
            ApiError: Validation error (batch size, invalid projection) Request body exceeds the maximum allowed size.
                Request content type is not supported. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_ivive_chemical_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_list_ivive(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IviveListResponse:
        """Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            await self._with_raw_response.exposure_list_ivive(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_ivive_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IviveChemicalListResponse:
        """Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal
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
            await self._with_raw_response.exposure_list_ivive_chemical(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_ivive_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[IviveFullResponse]:
        """Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE records found (may be empty array)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_ivive_by_cichem_id(cichem_id, request_options=request_options)
        )

    async def exposure_search_ivive_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IviveChemicalProjectionResponse]:
        """Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports
        detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the
        ROCprop API.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            IVIVE chemical records found (or empty array if none match)

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_ivive_chemical_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureIviveWithRawResponse:
        return self._with_raw_response


class ExposureIviveWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_ivive_by_cichem_id(
        self, body: IviveBatchRequest | IviveBatchRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IviveFullResponse], ExposureBatchSearchIviveByCichemIdErrorBody]:
        """Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveBatchRequest | IviveBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveFullResponse]],
            error_mapper=exposure_batch_search_ivive_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_ivive_chemical_by_cichem_id(
        self,
        body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureBatchSearchIviveChemicalByCichemIdErrorBody]:
        """Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports
        detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The
        cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with
        the ROCprop API.

        Args:
            body: Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses
                property-specific ordering.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/chemicals/search/by-cichem-id"),
            query_params=[param[IviveChemicalProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveChemicalBatchRequest | IviveChemicalBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveChemicalProjectionResponse]],
            error_mapper=exposure_batch_search_ivive_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_ivive(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveListResponse, ExposureListIviveErrorBody]:
        """Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/exposure/ivive"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IviveListResponse],
            error_mapper=exposure_list_ivive_error_mapper,
            request_options=request_options,
        )

    def exposure_list_ivive_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveChemicalListResponse, ExposureListIviveChemicalErrorBody]:
        """Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal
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
            url_template=self._server.default("/exposure/ivive/chemicals"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IviveChemicalListResponse],
            error_mapper=exposure_list_ivive_chemical_error_mapper,
            request_options=request_options,
        )

    def exposure_search_ivive_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IviveFullResponse], ExposureSearchIviveByCichemIdErrorBody]:
        """Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveFullResponse]],
            error_mapper=exposure_search_ivive_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_ivive_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureSearchIviveChemicalByCichemIdErrorBody]:
        """Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports
        detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the
        ROCprop API.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/chemicals/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[IviveChemicalProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IviveChemicalProjectionResponse]],
            error_mapper=exposure_search_ivive_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureIviveWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_ivive_by_cichem_id(
        self,
        body: IviveBatchRequest | IviveBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveFullResponse], ExposureBatchSearchIviveByCichemIdErrorBody]:
        """Returns IVIVE factors predicted with HTTK for multiple Chemical Insights identifiers. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            body: Batch search request with CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveBatchRequest | IviveBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveFullResponse]],
            error_mapper=exposure_batch_search_ivive_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_ivive_chemical_by_cichem_id(
        self,
        body: IviveChemicalBatchRequest | IviveChemicalBatchRequestDict,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureBatchSearchIviveChemicalByCichemIdErrorBody]:
        """Returns physico-chemical property records matching the provided Chemical Insights identifiers. Supports
        detail (default) and cipher-ivive-chemicals projections, selected by the projection query parameter. The
        cipher-ivive-chemicals projection uses property-specific ordering. This dataset is intended to be replaced with
        the ROCprop API.

        Args:
            body: Batch search request with cichem_id values. The cipher-ivive-chemicals projection uses
                property-specific ordering.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/ivive/chemicals/search/by-cichem-id"),
            query_params=[param[IviveChemicalProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IviveChemicalBatchRequest | IviveChemicalBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveChemicalProjectionResponse]],
            error_mapper=exposure_batch_search_ivive_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_ivive(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveListResponse, ExposureListIviveErrorBody]:
        """Returns full IVIVE records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/exposure/ivive"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IviveListResponse],
            error_mapper=exposure_list_ivive_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_ivive_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IviveChemicalListResponse, ExposureListIviveChemicalErrorBody]:
        """Returns full IVIVE chemical property records ordered by cichem_id and id. total is the page size. Traversal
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
            url_template=self._server.default("/exposure/ivive/chemicals"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IviveChemicalListResponse],
            error_mapper=exposure_list_ivive_chemical_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_ivive_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[IviveFullResponse], ExposureSearchIviveByCichemIdErrorBody]:
        """Returns IVIVE factors predicted with HTTK for a specific Chemical Insights identifier. These factors convert
        in vitro bioactive concentrations into administered equivalent doses.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveFullResponse]],
            error_mapper=exposure_search_ivive_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_ivive_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IviveChemicalProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IviveChemicalProjectionResponse], ExposureSearchIviveChemicalByCichemIdErrorBody]:
        """Returns physico-chemical property records matching the specified Chemical Insights identifier. Supports
        detail (default) and cipher-ivive-chemicals projections. This dataset is intended to be replaced with the
        ROCprop API.

        Args:
            cichem_id: Internal chemical identifier used by Chemical Insights.
            projection: Response projection. Allowed values: detail (all columns), cipher-ivive-chemicals (with
                display-formatted values). Case-insensitive. Default: detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/chemicals/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[IviveChemicalProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IviveChemicalProjectionResponse]],
            error_mapper=exposure_search_ivive_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )

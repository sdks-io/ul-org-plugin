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
from ..errors.exposure_batch_search_emission_by_cichem_id_error import (
    ExposureBatchSearchEmissionByCichemIdErrorBody,
    exposure_batch_search_emission_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_predicted_emission_by_cichem_id_error import (
    ExposureBatchSearchPredictedEmissionByCichemIdErrorBody,
    exposure_batch_search_predicted_emission_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_production_use_by_cichem_id_error import (
    ExposureBatchSearchProductionUseByCichemIdErrorBody,
    exposure_batch_search_production_use_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_emission_error import ExposureListEmissionErrorBody, exposure_list_emission_error_mapper
from ..errors.exposure_list_predicted_emission_error import (
    ExposureListPredictedEmissionErrorBody,
    exposure_list_predicted_emission_error_mapper,
)
from ..errors.exposure_list_production_use_error import (
    ExposureListProductionUseErrorBody,
    exposure_list_production_use_error_mapper,
)
from ..errors.exposure_search_emission_by_cichem_id_error import (
    ExposureSearchEmissionByCichemIdErrorBody,
    exposure_search_emission_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_predicted_emission_by_cichem_id_error import (
    ExposureSearchPredictedEmissionByCichemIdErrorBody,
    exposure_search_predicted_emission_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_production_use_by_cichem_id_error import (
    ExposureSearchProductionUseByCichemIdErrorBody,
    exposure_search_production_use_by_cichem_id_error_mapper,
)
from ..models.emission_cichem_id_batch_request import EmissionCichemIdBatchRequest, EmissionCichemIdBatchRequestDict
from ..models.emission_list_response import EmissionListResponse
from ..models.enums.emission_projection import EmissionProjectionOrStr
from ..models.enums.production_use_projection import ProductionUseProjectionOrStr
from ..models.predicted_emission_list_response import PredictedEmissionListResponse
from ..models.production_use_list_response import ProductionUseListResponse
from ..models.unions.emission_projection_response import EmissionProjectionResponse
from ..models.unions.predicted_emission_projection_response import PredictedEmissionProjectionResponse
from ..models.unions.production_use_projection_response import ProductionUseProjectionResponse
from ..server.server import Server


class ExposureEmission:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureEmissionWithRawResponse(client, server, auth)

    def exposure_batch_search_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns emission records for multiple chemical IDs. Supports projection selection through the projection
        query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_emission_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_batch_search_predicted_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[PredictedEmissionProjectionResponse]:
        """Returns predicted emission records for multiple chemical IDs. Supports projection selection through the
        projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_predicted_emission_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_batch_search_production_use_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ProductionUseProjectionResponse]:
        """Returns production and use volume records for multiple chemical IDs. Supports projection selection through
        the projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_production_use_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_list_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> EmissionListResponse:
        """Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_emission(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_predicted_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> PredictedEmissionListResponse:
        """Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not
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
            self._with_raw_response.exposure_list_predicted_emission(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_production_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ProductionUseListResponse:
        """Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_production_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns emission records for the given chemical ID. Supports optional projection parameter to control
        response detail level (default detail).

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_emission_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def exposure_search_predicted_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns predicted emission records for the given chemical ID. Supports optional projection parameter to
        control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_predicted_emission_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def exposure_search_production_use_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ProductionUseProjectionResponse]:
        """Returns production and use volume records for the given chemical ID. Supports optional projection parameter
        to control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_production_use_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureEmissionWithRawResponse:
        return self._with_raw_response


class AsyncExposureEmission:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureEmissionWithRawResponse(client, server, auth)

    async def exposure_batch_search_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns emission records for multiple chemical IDs. Supports projection selection through the projection
        query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_emission_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_batch_search_predicted_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[PredictedEmissionProjectionResponse]:
        """Returns predicted emission records for multiple chemical IDs. Supports projection selection through the
        projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_predicted_emission_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_batch_search_production_use_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ProductionUseProjectionResponse]:
        """Returns production and use volume records for multiple chemical IDs. Supports projection selection through
        the projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_production_use_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_list_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> EmissionListResponse:
        """Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_emission(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_predicted_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> PredictedEmissionListResponse:
        """Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not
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
            await self._with_raw_response.exposure_list_predicted_emission(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_production_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ProductionUseListResponse:
        """Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_production_use(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns emission records for the given chemical ID. Supports optional projection parameter to control
        response detail level (default detail).

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_emission_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def exposure_search_predicted_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[EmissionProjectionResponse]:
        """Returns predicted emission records for the given chemical ID. Supports optional projection parameter to
        control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_predicted_emission_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def exposure_search_production_use_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ProductionUseProjectionResponse]:
        """Returns production and use volume records for the given chemical ID. Supports optional projection parameter
        to control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_production_use_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureEmissionWithRawResponse:
        return self._with_raw_response


class ExposureEmissionWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureBatchSearchEmissionByCichemIdErrorBody]:
        """Returns emission records for multiple chemical IDs. Supports projection selection through the projection
        query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/search/by-cichem-id"),
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_batch_search_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_predicted_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[PredictedEmissionProjectionResponse], ExposureBatchSearchPredictedEmissionByCichemIdErrorBody]:
        """Returns predicted emission records for multiple chemical IDs. Supports projection selection through the
        projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/predicted/search/by-cichem-id"),
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[PredictedEmissionProjectionResponse]],
            error_mapper=exposure_batch_search_predicted_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_production_use_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ProductionUseProjectionResponse], ExposureBatchSearchProductionUseByCichemIdErrorBody]:
        """Returns production and use volume records for multiple chemical IDs. Supports projection selection through
        the projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/production-use/search/by-cichem-id"),
            query_params=[param[ProductionUseProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ProductionUseProjectionResponse]],
            error_mapper=exposure_batch_search_production_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[EmissionListResponse, ExposureListEmissionErrorBody]:
        """Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/emission"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[EmissionListResponse],
            error_mapper=exposure_list_emission_error_mapper,
            request_options=request_options,
        )

    def exposure_list_predicted_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[PredictedEmissionListResponse, ExposureListPredictedEmissionErrorBody]:
        """Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not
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
            url_template=self._server.default("/exposure/emission/predicted"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PredictedEmissionListResponse],
            error_mapper=exposure_list_predicted_emission_error_mapper,
            request_options=request_options,
        )

    def exposure_list_production_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductionUseListResponse, ExposureListProductionUseErrorBody]:
        """Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/emission/production-use"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductionUseListResponse],
            error_mapper=exposure_list_production_use_error_mapper,
            request_options=request_options,
        )

    def exposure_search_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchEmissionByCichemIdErrorBody]:
        """Returns emission records for the given chemical ID. Supports optional projection parameter to control
        response detail level (default detail).

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_search_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_predicted_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchPredictedEmissionByCichemIdErrorBody]:
        """Returns predicted emission records for the given chemical ID. Supports optional projection parameter to
        control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/predicted/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_search_predicted_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_production_use_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ProductionUseProjectionResponse], ExposureSearchProductionUseByCichemIdErrorBody]:
        """Returns production and use volume records for the given chemical ID. Supports optional projection parameter
        to control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/production-use/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ProductionUseProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ProductionUseProjectionResponse]],
            error_mapper=exposure_search_production_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureEmissionWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureBatchSearchEmissionByCichemIdErrorBody]:
        """Returns emission records for multiple chemical IDs. Supports projection selection through the projection
        query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/search/by-cichem-id"),
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_batch_search_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_predicted_emission_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[PredictedEmissionProjectionResponse], ExposureBatchSearchPredictedEmissionByCichemIdErrorBody]:
        """Returns predicted emission records for multiple chemical IDs. Supports projection selection through the
        projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/predicted/search/by-cichem-id"),
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[PredictedEmissionProjectionResponse]],
            error_mapper=exposure_batch_search_predicted_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_production_use_by_cichem_id(
        self,
        body: EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ProductionUseProjectionResponse], ExposureBatchSearchProductionUseByCichemIdErrorBody]:
        """Returns production and use volume records for multiple chemical IDs. Supports projection selection through
        the projection query parameter (default detail).

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/emission/production-use/search/by-cichem-id"),
            query_params=[param[ProductionUseProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[EmissionCichemIdBatchRequest | EmissionCichemIdBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ProductionUseProjectionResponse]],
            error_mapper=exposure_batch_search_production_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[EmissionListResponse, ExposureListEmissionErrorBody]:
        """Returns full emission records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/emission"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[EmissionListResponse],
            error_mapper=exposure_list_emission_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_predicted_emission(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[PredictedEmissionListResponse, ExposureListPredictedEmissionErrorBody]:
        """Returns full predicted emission records ordered by cichem_id and id. total is the page size. Traversal is not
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
            url_template=self._server.default("/exposure/emission/predicted"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PredictedEmissionListResponse],
            error_mapper=exposure_list_predicted_emission_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_production_use(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductionUseListResponse, ExposureListProductionUseErrorBody]:
        """Returns full production use records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/emission/production-use"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductionUseListResponse],
            error_mapper=exposure_list_production_use_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchEmissionByCichemIdErrorBody]:
        """Returns emission records for the given chemical ID. Supports optional projection parameter to control
        response detail level (default detail).

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_search_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_predicted_emission_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: EmissionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[EmissionProjectionResponse], ExposureSearchPredictedEmissionByCichemIdErrorBody]:
        """Returns predicted emission records for the given chemical ID. Supports optional projection parameter to
        control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary. The
                uppercase enum name CIPHER_EMISSION_SUMMARY is also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/predicted/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[EmissionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[EmissionProjectionResponse]],
            error_mapper=exposure_search_predicted_emission_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_production_use_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ProductionUseProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ProductionUseProjectionResponse], ExposureSearchProductionUseByCichemIdErrorBody]:
        """Returns production and use volume records for the given chemical ID. Supports optional projection parameter
        to control response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Values: detail (default), cipher-emission-summary,
                cipher-prod-vol. The uppercase enum names CIPHER_EMISSION_SUMMARY and CIPHER_PROD_VOL are also accepted.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/emission/production-use/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ProductionUseProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ProductionUseProjectionResponse]],
            error_mapper=exposure_search_production_use_by_cichem_id_error_mapper,
            request_options=request_options,
        )

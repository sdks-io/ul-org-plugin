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
from ..errors.exposure_batch_search_sample_summary_by_cichem_id_error import (
    ExposureBatchSearchSampleSummaryByCichemIdErrorBody,
    exposure_batch_search_sample_summary_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_study_detection_by_cichem_id_error import (
    ExposureBatchSearchStudyDetectionByCichemIdErrorBody,
    exposure_batch_search_study_detection_by_cichem_id_error_mapper,
)
from ..errors.exposure_get_media_by_cichem_id_error import (
    ExposureGetMediaByCichemIdErrorBody,
    exposure_get_media_by_cichem_id_error_mapper,
)
from ..errors.exposure_get_sample_summary_by_cichem_id_error import (
    ExposureGetSampleSummaryByCichemIdErrorBody,
    exposure_get_sample_summary_by_cichem_id_error_mapper,
)
from ..errors.exposure_get_study_detection_by_cichem_id_error import (
    ExposureGetStudyDetectionByCichemIdErrorBody,
    exposure_get_study_detection_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_media_error import ExposureListMediaErrorBody, exposure_list_media_error_mapper
from ..errors.exposure_list_sample_summary_error import (
    ExposureListSampleSummaryErrorBody,
    exposure_list_sample_summary_error_mapper,
)
from ..errors.exposure_list_study_detection_error import (
    ExposureListStudyDetectionErrorBody,
    exposure_list_study_detection_error_mapper,
)
from ..models.enums.sample_summary_projection import SampleSummaryProjectionOrStr
from ..models.enums.study_detection_projection import StudyDetectionProjectionOrStr
from ..models.media_response import MediaResponse
from ..models.sample_summary_batch_request import SampleSummaryBatchRequest, SampleSummaryBatchRequestDict
from ..models.sample_summary_list_response import SampleSummaryListResponse
from ..models.study_detection_batch_request import StudyDetectionBatchRequest, StudyDetectionBatchRequestDict
from ..models.study_detection_list_response import StudyDetectionListResponse
from ..models.unions.sample_summary_projection_response import SampleSummaryProjectionResponse
from ..models.unions.study_detection_projection_response import StudyDetectionProjectionResponse
from ..server.server import Server


class ExposureMedia:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureMediaWithRawResponse(client, server, auth)

    def exposure_batch_search_sample_summary_by_cichem_id(
        self,
        body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[SampleSummaryProjectionResponse]:
        """Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query
        parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_sample_summary_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_batch_search_study_detection_by_cichem_id(
        self,
        body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[StudyDetectionProjectionResponse]:
        """Returns study detection records for multiple chemical IDs. Supports projection selection via the projection
        query parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_study_detection_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_get_media_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[MediaResponse]:
        """Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with
        detection_count > 0) and study detections.

        Args:
            cichem_id: CICHEM identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of distinct harmonized media for the specified CICHEM ID. Returns an empty array if no data is found.

        Raises:
            ApiError: Invalid request: validation failed for a parameter or the request body. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_get_media_by_cichem_id(cichem_id, request_options=request_options)
        )

    def exposure_get_sample_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[SampleSummaryProjectionResponse]:
        """Returns sample summaries for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_get_sample_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def exposure_get_study_detection_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[StudyDetectionProjectionResponse]:
        """Returns study detection records for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_get_study_detection_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def exposure_list_media(self, *, request_options: RequestOptionsOrDict | None = None) -> list[MediaResponse]:
        """Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study
        detections.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of distinct harmonized media. Returns an empty array if no data is found.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.exposure_list_media(request_options=request_options))

    def exposure_list_sample_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> SampleSummaryListResponse:
        """Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_sample_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_study_detection(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> StudyDetectionListResponse:
        """Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_study_detection(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureMediaWithRawResponse:
        return self._with_raw_response


class AsyncExposureMedia:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureMediaWithRawResponse(client, server, auth)

    async def exposure_batch_search_sample_summary_by_cichem_id(
        self,
        body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[SampleSummaryProjectionResponse]:
        """Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query
        parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_sample_summary_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_batch_search_study_detection_by_cichem_id(
        self,
        body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[StudyDetectionProjectionResponse]:
        """Returns study detection records for multiple chemical IDs. Supports projection selection via the projection
        query parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Validation error (empty list, batch size exceeded, invalid projection) Request body exceeds the
                maximum allowed size. Request content type is not supported. Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_study_detection_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_get_media_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[MediaResponse]:
        """Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with
        detection_count > 0) and study detections.

        Args:
            cichem_id: CICHEM identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of distinct harmonized media for the specified CICHEM ID. Returns an empty array if no data is found.

        Raises:
            ApiError: Invalid request: validation failed for a parameter or the request body. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_get_media_by_cichem_id(cichem_id, request_options=request_options)
        )

    async def exposure_get_sample_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[SampleSummaryProjectionResponse]:
        """Returns sample summaries for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_get_sample_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def exposure_get_study_detection_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[StudyDetectionProjectionResponse]:
        """Returns study detection records for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns empty array when no results found.

        Raises:
            ApiError: Invalid projection value Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_get_study_detection_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def exposure_list_media(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[MediaResponse]:
        """Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study
        detections.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of distinct harmonized media. Returns an empty array if no data is found.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.exposure_list_media(request_options=request_options))

    async def exposure_list_sample_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> SampleSummaryListResponse:
        """Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_sample_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_study_detection(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> StudyDetectionListResponse:
        """Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_study_detection(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureMediaWithRawResponse:
        return self._with_raw_response


class ExposureMediaWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_sample_summary_by_cichem_id(
        self,
        body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureBatchSearchSampleSummaryByCichemIdErrorBody]:
        """Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query
        parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/media/sample-summary/search/by-cichem-id"),
            query_params=[param[SampleSummaryProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[SampleSummaryBatchRequest | SampleSummaryBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[SampleSummaryProjectionResponse]],
            error_mapper=exposure_batch_search_sample_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_study_detection_by_cichem_id(
        self,
        body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureBatchSearchStudyDetectionByCichemIdErrorBody]:
        """Returns study detection records for multiple chemical IDs. Supports projection selection via the projection
        query parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/media/study-detections/search/by-cichem-id"),
            query_params=[param[StudyDetectionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[StudyDetectionBatchRequest | StudyDetectionBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[StudyDetectionProjectionResponse]],
            error_mapper=exposure_batch_search_study_detection_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_get_media_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[MediaResponse], ExposureGetMediaByCichemIdErrorBody]:
        """Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with
        detection_count > 0) and study detections.

        Args:
            cichem_id: CICHEM identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[MediaResponse]],
            error_mapper=exposure_get_media_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_get_sample_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureGetSampleSummaryByCichemIdErrorBody]:
        """Returns sample summaries for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/sample-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[SampleSummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[SampleSummaryProjectionResponse]],
            error_mapper=exposure_get_sample_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_get_study_detection_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureGetStudyDetectionByCichemIdErrorBody]:
        """Returns study detection records for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/study-detections/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[StudyDetectionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[StudyDetectionProjectionResponse]],
            error_mapper=exposure_get_study_detection_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_media(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[MediaResponse], ExposureListMediaErrorBody]:
        """Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study
        detections.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[MediaResponse]],
            error_mapper=exposure_list_media_error_mapper,
            request_options=request_options,
        )

    def exposure_list_sample_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[SampleSummaryListResponse, ExposureListSampleSummaryErrorBody]:
        """Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/media/sample-summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[SampleSummaryListResponse],
            error_mapper=exposure_list_sample_summary_error_mapper,
            request_options=request_options,
        )

    def exposure_list_study_detection(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[StudyDetectionListResponse, ExposureListStudyDetectionErrorBody]:
        """Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/media/study-detections"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[StudyDetectionListResponse],
            error_mapper=exposure_list_study_detection_error_mapper,
            request_options=request_options,
        )


class AsyncExposureMediaWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_sample_summary_by_cichem_id(
        self,
        body: SampleSummaryBatchRequest | SampleSummaryBatchRequestDict,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureBatchSearchSampleSummaryByCichemIdErrorBody]:
        """Returns sample summaries for multiple chemical IDs. Supports projection selection via the projection query
        parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/media/sample-summary/search/by-cichem-id"),
            query_params=[param[SampleSummaryProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[SampleSummaryBatchRequest | SampleSummaryBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[SampleSummaryProjectionResponse]],
            error_mapper=exposure_batch_search_sample_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_study_detection_by_cichem_id(
        self,
        body: StudyDetectionBatchRequest | StudyDetectionBatchRequestDict,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureBatchSearchStudyDetectionByCichemIdErrorBody]:
        """Returns study detection records for multiple chemical IDs. Supports projection selection via the projection
        query parameter.

        Args:
            body: Batch request with chemical IDs
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/media/study-detections/search/by-cichem-id"),
            query_params=[param[StudyDetectionProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[StudyDetectionBatchRequest | StudyDetectionBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[StudyDetectionProjectionResponse]],
            error_mapper=exposure_batch_search_study_detection_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_get_media_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[MediaResponse], ExposureGetMediaByCichemIdErrorBody]:
        """Returns distinct harmonized medium values for a specific CICHEM ID from sample summaries (with
        detection_count > 0) and study detections.

        Args:
            cichem_id: CICHEM identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[MediaResponse]],
            error_mapper=exposure_get_media_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_get_sample_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: SampleSummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[SampleSummaryProjectionResponse], ExposureGetSampleSummaryByCichemIdErrorBody]:
        """Returns sample summaries for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full dataset with all
                available fields - cipher-smpl-smry-plot: aggregated plot data with samples and detections counts by
                source and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/sample-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[SampleSummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[SampleSummaryProjectionResponse]],
            error_mapper=exposure_get_sample_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_get_study_detection_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: StudyDetectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[StudyDetectionProjectionResponse], ExposureGetStudyDetectionByCichemIdErrorBody]:
        """Returns study detection records for the given chemical ID. Supports optional projection parameter to control
        response detail level.

        Args:
            cichem_id: Chemical identifier
            projection: Case-insensitive response projection. Allowed values: - detail (default): full projection with
                all available fields - cipher-grp-pop-by-source: aggregated study counts by source and medium -
                cipher-grp-pop-by-country: aggregated study counts by country and medium
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media/study-detections/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[StudyDetectionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[StudyDetectionProjectionResponse]],
            error_mapper=exposure_get_study_detection_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_media(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[MediaResponse], ExposureListMediaErrorBody]:
        """Returns all distinct harmonized medium values from sample summaries (with detection_count > 0) and study
        detections.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/media"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[MediaResponse]],
            error_mapper=exposure_list_media_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_sample_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[SampleSummaryListResponse, ExposureListSampleSummaryErrorBody]:
        """Returns full sample summaries records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/media/sample-summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[SampleSummaryListResponse],
            error_mapper=exposure_list_sample_summary_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_study_detection(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[StudyDetectionListResponse, ExposureListStudyDetectionErrorBody]:
        """Returns full study detections records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/media/study-detections"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[StudyDetectionListResponse],
            error_mapper=exposure_list_study_detection_error_mapper,
            request_options=request_options,
        )

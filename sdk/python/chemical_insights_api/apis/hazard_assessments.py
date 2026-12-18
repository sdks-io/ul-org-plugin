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
from ..errors.hazard_batch_search_assessment_by_cichem_id_error import (
    HazardBatchSearchAssessmentByCichemIdErrorBody,
    hazard_batch_search_assessment_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_carcinogenic_classification_by_cichem_id_error import (
    HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody,
    hazard_batch_search_carcinogenic_classification_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_assessment_error import HazardListAssessmentErrorBody, hazard_list_assessment_error_mapper
from ..errors.hazard_list_carcinogenic_classification_error import (
    HazardListCarcinogenicClassificationErrorBody,
    hazard_list_carcinogenic_classification_error_mapper,
)
from ..errors.hazard_search_assessment_by_cichem_id_error import (
    HazardSearchAssessmentByCichemIdErrorBody,
    hazard_search_assessment_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_carcinogenic_classification_by_cichem_id_error import (
    HazardSearchCarcinogenicClassificationByCichemIdErrorBody,
    hazard_search_carcinogenic_classification_by_cichem_id_error_mapper,
)
from ..models.assessment_batch_by_cichem_id_request import (
    AssessmentBatchByCichemIdRequest,
    AssessmentBatchByCichemIdRequestDict,
)
from ..models.assessment_list_response import AssessmentListResponse
from ..models.carcinogenic_classification_batch_by_cichem_id_request import (
    CarcinogenicClassificationBatchByCichemIdRequest,
    CarcinogenicClassificationBatchByCichemIdRequestDict,
)
from ..models.carcinogenic_classification_list_response import CarcinogenicClassificationListResponse
from ..models.carcinogenic_classification_search_response import CarcinogenicClassificationSearchResponse
from ..models.enums.assessment_projection import AssessmentProjectionOrStr
from ..models.unions.assessment_projection_response import AssessmentProjectionResponse
from ..server.server import Server


class HazardAssessments:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardAssessmentsWithRawResponse(client, server, auth)

    def hazard_batch_search_assessment_by_cichem_id(
        self,
        body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> AssessmentProjectionResponse:
        """Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including
                surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_assessment_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_batch_search_carcinogenic_classification_by_cichem_id(
        self,
        body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CarcinogenicClassificationSearchResponse:
        """Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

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
            self._with_raw_response.hazard_batch_search_carcinogenic_classification_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def hazard_list_assessment(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> AssessmentListResponse:
        """Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.hazard_list_assessment(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_carcinogenic_classification(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CarcinogenicClassificationListResponse:
        """Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is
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
            self._with_raw_response.hazard_list_carcinogenic_classification(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_assessment_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> AssessmentProjectionResponse:
        """Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return
        data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY,
                NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assessment_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_carcinogenic_classification_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> CarcinogenicClassificationSearchResponse:
        """Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches
        return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_carcinogenic_classification_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardAssessmentsWithRawResponse:
        return self._with_raw_response


class AsyncHazardAssessments:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardAssessmentsWithRawResponse(client, server, auth)

    async def hazard_batch_search_assessment_by_cichem_id(
        self,
        body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AssessmentProjectionResponse:
        """Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including
                surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_assessment_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_batch_search_carcinogenic_classification_by_cichem_id(
        self,
        body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CarcinogenicClassificationSearchResponse:
        """Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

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
            await self._with_raw_response.hazard_batch_search_carcinogenic_classification_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def hazard_list_assessment(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AssessmentListResponse:
        """Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.hazard_list_assessment(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_carcinogenic_classification(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CarcinogenicClassificationListResponse:
        """Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is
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
            await self._with_raw_response.hazard_list_carcinogenic_classification(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_assessment_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AssessmentProjectionResponse:
        """Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return
        data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY,
                NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assessment_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_carcinogenic_classification_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> CarcinogenicClassificationSearchResponse:
        """Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches
        return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_carcinogenic_classification_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardAssessmentsWithRawResponse:
        return self._with_raw_response


class HazardAssessmentsWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_assessment_by_cichem_id(
        self,
        body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdErrorBody]:
        """Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including
                surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/assessments/search/by-cichem-id"),
            query_params=[param[AssessmentProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssessmentProjectionResponse],
            error_mapper=hazard_batch_search_assessment_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_carcinogenic_classification_by_cichem_id(
        self,
        body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody
    ]:
        """Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/carcinogenic-classifications/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[
                CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict
            ](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CarcinogenicClassificationSearchResponse],
            error_mapper=hazard_batch_search_carcinogenic_classification_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_assessment(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentListResponse, HazardListAssessmentErrorBody]:
        """Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/assessments"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssessmentListResponse],
            error_mapper=hazard_list_assessment_error_mapper,
            request_options=request_options,
        )

    def hazard_list_carcinogenic_classification(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationErrorBody]:
        """Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/hazard/carcinogenic-classifications"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CarcinogenicClassificationListResponse],
            error_mapper=hazard_list_carcinogenic_classification_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assessment_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdErrorBody]:
        """Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return
        data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY,
                NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/assessments/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[AssessmentProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssessmentProjectionResponse],
            error_mapper=hazard_search_assessment_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_carcinogenic_classification_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdErrorBody]:
        """Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches
        return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CarcinogenicClassificationSearchResponse],
            error_mapper=hazard_search_carcinogenic_classification_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardAssessmentsWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_assessment_by_cichem_id(
        self,
        body: AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentProjectionResponse, HazardBatchSearchAssessmentByCichemIdErrorBody]:
        """Returns assessments for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names are also accepted, including
                surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/assessments/search/by-cichem-id"),
            query_params=[param[AssessmentProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[AssessmentBatchByCichemIdRequest | AssessmentBatchByCichemIdRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssessmentProjectionResponse],
            error_mapper=hazard_batch_search_assessment_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_carcinogenic_classification_by_cichem_id(
        self,
        body: CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        CarcinogenicClassificationSearchResponse, HazardBatchSearchCarcinogenicClassificationByCichemIdErrorBody
    ]:
        """Returns carcinogenic classification records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/carcinogenic-classifications/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[
                CarcinogenicClassificationBatchByCichemIdRequest | CarcinogenicClassificationBatchByCichemIdRequestDict
            ](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CarcinogenicClassificationSearchResponse],
            error_mapper=hazard_batch_search_carcinogenic_classification_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_assessment(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentListResponse, HazardListAssessmentErrorBody]:
        """Returns full assessment records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/assessments"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssessmentListResponse],
            error_mapper=hazard_list_assessment_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_carcinogenic_classification(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CarcinogenicClassificationListResponse, HazardListCarcinogenicClassificationErrorBody]:
        """Returns carcinogenic classification records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/hazard/carcinogenic-classifications"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CarcinogenicClassificationListResponse],
            error_mapper=hazard_list_carcinogenic_classification_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assessment_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: AssessmentProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AssessmentProjectionResponse, HazardSearchAssessmentByCichemIdErrorBody]:
        """Returns hazard assessment records for a single Chemical Insights Unique Chemical ID. Empty matches return
        data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Case-insensitive response projection. Allowed values: detail (default), cipher-exec-summary,
                noncancer-assessments, assessments-cancer-potency. The uppercase enum names CIPHER_EXEC_SUMMARY,
                NONCANCER_ASSESSMENTS, and ASSESSMENTS_CANCER_POTENCY are also accepted for this query parameter,
                including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/assessments/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[AssessmentProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssessmentProjectionResponse],
            error_mapper=hazard_search_assessment_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_carcinogenic_classification_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[CarcinogenicClassificationSearchResponse, HazardSearchCarcinogenicClassificationByCichemIdErrorBody]:
        """Returns carcinogenic classification records for one Chemical Insights Unique Chemical ID. Empty matches
        return data=[].

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/carcinogenic-classifications/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CarcinogenicClassificationSearchResponse],
            error_mapper=hazard_search_carcinogenic_classification_by_cichem_id_error_mapper,
            request_options=request_options,
        )

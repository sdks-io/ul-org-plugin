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
from ..errors.exposure_batch_search_intake_inference_by_cichem_id_error import (
    ExposureBatchSearchIntakeInferenceByCichemIdErrorBody,
    exposure_batch_search_intake_inference_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_intake_pathway_by_cichem_id_error import (
    ExposureBatchSearchIntakePathwayByCichemIdErrorBody,
    exposure_batch_search_intake_pathway_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_intake_prediction_by_cichem_id_error import (
    ExposureBatchSearchIntakePredictionByCichemIdErrorBody,
    exposure_batch_search_intake_prediction_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_intake_inference_error import (
    ExposureListIntakeInferenceErrorBody,
    exposure_list_intake_inference_error_mapper,
)
from ..errors.exposure_list_intake_pathway_error import (
    ExposureListIntakePathwayErrorBody,
    exposure_list_intake_pathway_error_mapper,
)
from ..errors.exposure_list_intake_prediction_error import (
    ExposureListIntakePredictionErrorBody,
    exposure_list_intake_prediction_error_mapper,
)
from ..errors.exposure_list_intake_summary_error import (
    ExposureListIntakeSummaryErrorBody,
    exposure_list_intake_summary_error_mapper,
)
from ..errors.exposure_search_intake_inference_by_cichem_id_error import (
    ExposureSearchIntakeInferenceByCichemIdErrorBody,
    exposure_search_intake_inference_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_intake_pathway_by_cichem_id_error import (
    ExposureSearchIntakePathwayByCichemIdErrorBody,
    exposure_search_intake_pathway_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_intake_prediction_by_cichem_id_error import (
    ExposureSearchIntakePredictionByCichemIdErrorBody,
    exposure_search_intake_prediction_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_intake_summary_by_cichem_id_error import (
    ExposureSearchIntakeSummaryByCichemIdErrorBody,
    exposure_search_intake_summary_by_cichem_id_error_mapper,
)
from ..models.enums.intake_prediction_list_projection import IntakePredictionListProjectionOrStr
from ..models.enums.intake_prediction_lookup_projection import IntakePredictionLookupProjectionOrStr
from ..models.intake_inference_batch_request import IntakeInferenceBatchRequest, IntakeInferenceBatchRequestDict
from ..models.intake_inference_full_response import IntakeInferenceFullResponse
from ..models.intake_inference_list_response import IntakeInferenceListResponse
from ..models.intake_pathway_batch_request import IntakePathwayBatchRequest, IntakePathwayBatchRequestDict
from ..models.intake_pathway_full_search_response import IntakePathwayFullSearchResponse
from ..models.intake_pathway_list_response import IntakePathwayListResponse
from ..models.intake_prediction_batch_request import IntakePredictionBatchRequest, IntakePredictionBatchRequestDict
from ..models.intake_summary_list_response import IntakeSummaryListResponse
from ..models.intake_summary_response import IntakeSummaryResponse
from ..models.unions.exposure_intake_predictions_response import ExposureIntakePredictionsResponse
from ..models.unions.intake_prediction_lookup_projection_response import IntakePredictionLookupProjectionResponse
from ..server.server import Server


class ExposureIntake:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureIntakeWithRawResponse(client, server, auth)

    def exposure_batch_search_intake_inference_by_cichem_id(
        self,
        body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IntakeInferenceFullResponse]:
        """Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_intake_inference_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_intake_pathway_by_cichem_id(
        self,
        body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IntakePathwayFullSearchResponse:
        """Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_intake_pathway_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_intake_prediction_by_cichem_id(
        self,
        body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IntakePredictionLookupProjectionResponse]:
        """Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the
        detail (default) and seem3-consensus-path-tiles projections.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested
                CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A
                whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_batch_search_intake_prediction_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def exposure_list_intake_inference(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IntakeInferenceListResponse:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_list_intake_inference(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_intake_pathway(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IntakePathwayListResponse:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_list_intake_pathway(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_intake_prediction(
        self,
        *,
        projection: IntakePredictionListProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ExposureIntakePredictionsResponse:
        """Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id
        and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from
        the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes
        can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection
        returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering;
        limit and nextCursor are ignored.

        Args:
            projection: Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as
                SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
            limit: Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
            next_cursor: Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Without projection: wrapper with data, page-local total, suggestions, limit, and nullable nextCursor.
            seem3-consensus-histo: plain array of cichemId and p50 pairs.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_list_intake_prediction(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_intake_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> IntakeSummaryListResponse:
        """Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total
        inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_list_intake_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_intake_inference_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IntakeInferenceFullResponse]:
        """Returns exposure inference records for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_intake_inference_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_intake_pathway_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> IntakePathwayFullSearchResponse:
        """Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns an object with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_intake_pathway_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_intake_prediction_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[IntakePredictionLookupProjectionResponse]:
        """Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The
        seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework,
        rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a
        consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is
        unspecified.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array;
                returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also
                accepted. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_intake_prediction_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def exposure_search_intake_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IntakeSummaryResponse]:
        """Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier. The data
        combines exposure predictions with exposure inferences for the Total demographic using the SEEM3-Consensus
        method.

        The response includes:
        - Percentile and rank values from both inference and prediction data
        - 50th percentile (p50) exposure values from both sources
        - Chemical identifier, method, and demographic information

        Returns an empty list if no data is found for the given CIChem ID.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure intake data. Returns 200 with an array of results (may be empty if no data found).

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_intake_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureIntakeWithRawResponse:
        return self._with_raw_response


class AsyncExposureIntake:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureIntakeWithRawResponse(client, server, auth)

    async def exposure_batch_search_intake_inference_by_cichem_id(
        self,
        body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IntakeInferenceFullResponse]:
        """Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_intake_inference_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_intake_pathway_by_cichem_id(
        self,
        body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IntakePathwayFullSearchResponse:
        """Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_intake_pathway_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_intake_prediction_by_cichem_id(
        self,
        body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IntakePredictionLookupProjectionResponse]:
        """Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the
        detail (default) and seem3-consensus-path-tiles projections.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested
                CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A
                whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the requested CiChem IDs.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_batch_search_intake_prediction_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def exposure_list_intake_inference(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IntakeInferenceListResponse:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_list_intake_inference(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_intake_pathway(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IntakePathwayListResponse:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_list_intake_pathway(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_intake_prediction(
        self,
        *,
        projection: IntakePredictionListProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ExposureIntakePredictionsResponse:
        """Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id
        and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from
        the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes
        can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection
        returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering;
        limit and nextCursor are ignored.

        Args:
            projection: Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as
                SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
            limit: Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
            next_cursor: Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Without projection: wrapper with data, page-local total, suggestions, limit, and nullable nextCursor.
            seem3-consensus-histo: plain array of cichemId and p50 pairs.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_list_intake_prediction(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_intake_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> IntakeSummaryListResponse:
        """Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total
        inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_list_intake_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_intake_inference_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[IntakeInferenceFullResponse]:
        """Returns exposure inference records for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_intake_inference_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_intake_pathway_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> IntakePathwayFullSearchResponse:
        """Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns an object with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_intake_pathway_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_intake_prediction_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[IntakePredictionLookupProjectionResponse]:
        """Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The
        seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework,
        rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a
        consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is
        unspecified.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array;
                returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also
                accepted. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with an empty array if no records exist for the CiChem ID.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_intake_prediction_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def exposure_search_intake_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[IntakeSummaryResponse]:
        """Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier. The data
        combines exposure predictions with exposure inferences for the Total demographic using the SEEM3-Consensus
        method.

        The response includes:
        - Percentile and rank values from both inference and prediction data
        - 50th percentile (p50) exposure values from both sources
        - Chemical identifier, method, and demographic information

        Returns an empty list if no data is found for the given CIChem ID.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure intake data. Returns 200 with an array of results (may be empty if no data found).

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_intake_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureIntakeWithRawResponse:
        return self._with_raw_response


class ExposureIntakeWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_intake_inference_by_cichem_id(
        self,
        body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IntakeInferenceFullResponse], ExposureBatchSearchIntakeInferenceByCichemIdErrorBody]:
        """Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/inferences/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IntakeInferenceFullResponse]],
            error_mapper=exposure_batch_search_intake_inference_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_intake_pathway_by_cichem_id(
        self,
        body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdErrorBody]:
        """Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/pathways/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakePathwayBatchRequest | IntakePathwayBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IntakePathwayFullSearchResponse],
            error_mapper=exposure_batch_search_intake_pathway_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_intake_prediction_by_cichem_id(
        self,
        body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[IntakePredictionLookupProjectionResponse], ExposureBatchSearchIntakePredictionByCichemIdErrorBody
    ]:
        """Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the
        detail (default) and seem3-consensus-path-tiles projections.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested
                CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A
                whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/predictions/search/by-cichem-id"),
            query_params=[param[IntakePredictionLookupProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakePredictionBatchRequest | IntakePredictionBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IntakePredictionLookupProjectionResponse]],
            error_mapper=exposure_batch_search_intake_prediction_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_intake_inference(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakeInferenceListResponse, ExposureListIntakeInferenceErrorBody]:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/inferences"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IntakeInferenceListResponse],
            error_mapper=exposure_list_intake_inference_error_mapper,
            request_options=request_options,
        )

    def exposure_list_intake_pathway(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakePathwayListResponse, ExposureListIntakePathwayErrorBody]:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/pathways"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IntakePathwayListResponse],
            error_mapper=exposure_list_intake_pathway_error_mapper,
            request_options=request_options,
        )

    def exposure_list_intake_prediction(
        self,
        *,
        projection: IntakePredictionListProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ExposureIntakePredictionsResponse, ExposureListIntakePredictionErrorBody]:
        """Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id
        and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from
        the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes
        can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection
        returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering;
        limit and nextCursor are ignored.

        Args:
            projection: Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as
                SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
            limit: Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
            next_cursor: Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/predictions"),
            query_params=[
                param[IntakePredictionListProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ExposureIntakePredictionsResponse],
            error_mapper=exposure_list_intake_prediction_error_mapper,
            request_options=request_options,
        )

    def exposure_list_intake_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakeSummaryListResponse, ExposureListIntakeSummaryErrorBody]:
        """Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total
        inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IntakeSummaryListResponse],
            error_mapper=exposure_list_intake_summary_error_mapper,
            request_options=request_options,
        )

    def exposure_search_intake_inference_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IntakeInferenceFullResponse], ExposureSearchIntakeInferenceByCichemIdErrorBody]:
        """Returns exposure inference records for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/inferences/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IntakeInferenceFullResponse]],
            error_mapper=exposure_search_intake_inference_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_intake_pathway_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdErrorBody]:
        """Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/pathways/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[IntakePathwayFullSearchResponse],
            error_mapper=exposure_search_intake_pathway_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_intake_prediction_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureSearchIntakePredictionByCichemIdErrorBody]:
        """Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The
        seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework,
        rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a
        consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is
        unspecified.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array;
                returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also
                accepted. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/predictions/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[IntakePredictionLookupProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IntakePredictionLookupProjectionResponse]],
            error_mapper=exposure_search_intake_prediction_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_intake_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IntakeSummaryResponse], ExposureSearchIntakeSummaryByCichemIdErrorBody]:
        """Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier. The data
        combines exposure predictions with exposure inferences for the Total demographic using the SEEM3-Consensus
        method.

        The response includes:
        - Percentile and rank values from both inference and prediction data
        - 50th percentile (p50) exposure values from both sources
        - Chemical identifier, method, and demographic information

        Returns an empty list if no data is found for the given CIChem ID.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IntakeSummaryResponse]],
            error_mapper=exposure_search_intake_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureIntakeWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_intake_inference_by_cichem_id(
        self,
        body: IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IntakeInferenceFullResponse], ExposureBatchSearchIntakeInferenceByCichemIdErrorBody]:
        """Returns exposure inference records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/inferences/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakeInferenceBatchRequest | IntakeInferenceBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IntakeInferenceFullResponse]],
            error_mapper=exposure_batch_search_intake_inference_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_intake_pathway_by_cichem_id(
        self,
        body: IntakePathwayBatchRequest | IntakePathwayBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakePathwayFullSearchResponse, ExposureBatchSearchIntakePathwayByCichemIdErrorBody]:
        """Returns exposure pathway records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/pathways/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakePathwayBatchRequest | IntakePathwayBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IntakePathwayFullSearchResponse],
            error_mapper=exposure_batch_search_intake_pathway_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_intake_prediction_by_cichem_id(
        self,
        body: IntakePredictionBatchRequest | IntakePredictionBatchRequestDict,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[IntakePredictionLookupProjectionResponse], ExposureBatchSearchIntakePredictionByCichemIdErrorBody
    ]:
        """Returns exposure prediction records for a batch of Chemical Insights Chemical Identifiers. Supports the
        detail (default) and seem3-consensus-path-tiles projections.

        Args:
            body: Batch lookup request body containing one or more CiChem IDs
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd for every requested
                CiChem ID. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also accepted. A
                whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/intake/predictions/search/by-cichem-id"),
            query_params=[param[IntakePredictionLookupProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[IntakePredictionBatchRequest | IntakePredictionBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IntakePredictionLookupProjectionResponse]],
            error_mapper=exposure_batch_search_intake_prediction_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_intake_inference(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakeInferenceListResponse, ExposureListIntakeInferenceErrorBody]:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/inferences"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IntakeInferenceListResponse],
            error_mapper=exposure_list_intake_inference_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_intake_pathway(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakePathwayListResponse, ExposureListIntakePathwayErrorBody]:
        """Returns full records using keyset pagination ordered by cichem_id and id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/pathways"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IntakePathwayListResponse],
            error_mapper=exposure_list_intake_pathway_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_intake_prediction(
        self,
        *,
        projection: IntakePredictionListProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ExposureIntakePredictionsResponse, ExposureListIntakePredictionErrorBody]:
        """Without a projection, returns full exposure prediction records using keyset pagination ordered by cichem_id
        and id ascending. total is the number of records in this page, not the dataset count. Pass the nextCursor from
        the preceding response; null means there are no more results. Traversal is not a snapshot; concurrent changes
        can cause omissions or repeats. page, size and sort are not supported. The seem3-consensus-histo projection
        returns all SEEM3-Consensus rows as a plain array, preserving duplicates and nulls without guaranteed ordering;
        limit and nextCursor are ignored.

        Args:
            projection: Optional response projection. Allowed value: seem3-consensus-histo; Uppercase enum names such as
                SEEM3_CONSENSUS_HISTO are also accepted. Omit for the paginated full list.
            limit: Maximum records per page (1-10000; default 1000). Ignored for seem3-consensus-histo.
            next_cursor: Opaque cursor returned by the preceding page. Ignored for seem3-consensus-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/predictions"),
            query_params=[
                param[IntakePredictionListProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ExposureIntakePredictionsResponse],
            error_mapper=exposure_list_intake_prediction_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_intake_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[IntakeSummaryListResponse, ExposureListIntakeSummaryErrorBody]:
        """Returns exposure-intake summary rows (SEEM3-Consensus predictions for the Total demographic joined with Total
        inferences) using keyset pagination ordered by cichem_id and prediction id ascending. total is the number of
        records in this page, not the dataset count. Pass the nextCursor from the preceding response; null means there
        are no more results. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size
        and sort are not supported.

        Args:
            limit: Maximum records per page (1-10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IntakeSummaryListResponse],
            error_mapper=exposure_list_intake_summary_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_intake_inference_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[IntakeInferenceFullResponse], ExposureSearchIntakeInferenceByCichemIdErrorBody]:
        """Returns exposure inference records for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/inferences/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IntakeInferenceFullResponse]],
            error_mapper=exposure_search_intake_inference_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_intake_pathway_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[IntakePathwayFullSearchResponse, ExposureSearchIntakePathwayByCichemIdErrorBody]:
        """Returns predicted exposure pathway probabilities for a given Chemical Insights Chemical Identifier.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/pathways/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[IntakePathwayFullSearchResponse],
            error_mapper=exposure_search_intake_pathway_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_intake_prediction_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: IntakePredictionLookupProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[IntakePredictionLookupProjectionResponse], ExposureSearchIntakePredictionByCichemIdErrorBody]:
        """Returns exposure prediction records for a given Chemical Insights Chemical Identifier. The
        seem3-consensus-path-tiles projection returns predicted exposure pathway probabilities from the SEEM framework,
        rounded to two decimal places, left-joined with SEEM3-Consensus predictions for inSeemAd. Pathways without a
        consensus prediction retain a null inSeemAd. Multiple consensus matches produce multiple rows; ordering is
        unspecified.

        Args:
            cichem_id: Chemical Insights Chemical Identifier
            projection: Response projection. seem3-consensus-path-tiles returns cichemId, probabilityDietary,
                probabilityResidential, probabilityFfpesticide, probabilityIndustrial, and inSeemAd as a plain array;
                returns [] if no pathways exist. Uppercase enum names DETAIL and SEEM3_CONSENSUS_PATH_TILES are also
                accepted. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/predictions/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[IntakePredictionLookupProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IntakePredictionLookupProjectionResponse]],
            error_mapper=exposure_search_intake_prediction_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_intake_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[IntakeSummaryResponse], ExposureSearchIntakeSummaryByCichemIdErrorBody]:
        """Returns exposure-intake data for a given Chemical Insights Registry of Chemicals Identifier. The data
        combines exposure predictions with exposure inferences for the Total demographic using the SEEM3-Consensus
        method.

        The response includes:
        - Percentile and rank values from both inference and prediction data
        - 50th percentile (p50) exposure values from both sources
        - Chemical identifier, method, and demographic information

        Returns an empty list if no data is found for the given CIChem ID.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/intake/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IntakeSummaryResponse]],
            error_mapper=exposure_search_intake_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

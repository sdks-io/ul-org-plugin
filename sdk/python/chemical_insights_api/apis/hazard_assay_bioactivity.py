from __future__ import annotations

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
    json_decoder,
    param,
    unwrap,
)
from ..errors.hazard_list_bioactivity_assay_list_error import (
    HazardListBioactivityAssayListErrorBody,
    hazard_list_bioactivity_assay_list_error_mapper,
)
from ..errors.hazard_list_bioactivity_error import HazardListBioactivityErrorBody, hazard_list_bioactivity_error_mapper
from ..errors.hazard_list_bioactivity_summary_assay_list_error import (
    HazardListBioactivitySummaryAssayListErrorBody,
    hazard_list_bioactivity_summary_assay_list_error_mapper,
)
from ..errors.hazard_list_bioactivity_summary_error import (
    HazardListBioactivitySummaryErrorBody,
    hazard_list_bioactivity_summary_error_mapper,
)
from ..errors.hazard_list_minimum_bioactivity_error import (
    HazardListMinimumBioactivityErrorBody,
    hazard_list_minimum_bioactivity_error_mapper,
)
from ..errors.hazard_search_bioactivity_assay_list_by_cichem_id_error import (
    HazardSearchBioactivityAssayListByCichemIdErrorBody,
    hazard_search_bioactivity_assay_list_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_bioactivity_by_aeid_error import (
    HazardSearchBioactivityByAeidErrorBody,
    hazard_search_bioactivity_by_aeid_error_mapper,
)
from ..errors.hazard_search_bioactivity_by_cichem_id_error import (
    HazardSearchBioactivityByCichemIdErrorBody,
    hazard_search_bioactivity_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_bioactivity_summary_assay_list_by_cichem_id_error import (
    HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody,
    hazard_search_bioactivity_summary_assay_list_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_bioactivity_summary_by_cichem_id_error import (
    HazardSearchBioactivitySummaryByCichemIdErrorBody,
    hazard_search_bioactivity_summary_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_minimum_bioactivity_by_cichem_id_error import (
    HazardSearchMinimumBioactivityByCichemIdErrorBody,
    hazard_search_minimum_bioactivity_by_cichem_id_error_mapper,
)
from ..models.bioactivity_assay_list_list_response import BioactivityAssayListListResponse
from ..models.bioactivity_list_response import BioactivityListResponse
from ..models.bioactivity_search_response import BioactivitySearchResponse
from ..models.bioactivity_summary_assay_list_list_response import BioactivitySummaryAssayListListResponse
from ..models.bioactivity_summary_list_response import BioactivitySummaryListResponse
from ..models.enums.bioactivity_assay_list_projection import BioactivityAssayListProjectionOrStr
from ..models.enums.bioactivity_projection import BioactivityProjectionOrStr
from ..models.enums.bioactivity_summary_assay_list_projection import BioactivitySummaryAssayListProjectionOrStr
from ..models.enums.bioactivity_summary_projection import BioactivitySummaryProjectionOrStr
from ..models.minimum_bioactivity_list_response import MinimumBioactivityListResponse
from ..models.minimum_bioactivity_search_response import MinimumBioactivitySearchResponse
from ..models.unions.bioactivity_assay_list_projection_response import BioactivityAssayListProjectionResponse
from ..models.unions.bioactivity_projection_response import BioactivityProjectionResponse
from ..models.unions.bioactivity_summary_assay_list_projection_response import (
    BioactivitySummaryAssayListProjectionResponse,
)
from ..models.unions.bioactivity_summary_projection_response import BioactivitySummaryProjectionResponse
from ..server.server import Server


class HazardAssayBioactivity:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardAssayBioactivityWithRawResponse(client, server, auth)

    def hazard_list_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivityListResponse:
        """Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_bioactivity(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_bioactivity_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivityAssayListListResponse:
        """Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is
        the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort
        and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_bioactivity_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_bioactivity_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryListResponse:
        """Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_bioactivity_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_bioactivity_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryAssayListListResponse:
        """Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination.
        total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
        size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_bioactivity_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_minimum_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> MinimumBioactivityListResponse:
        """Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_minimum_bioactivity(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_bioactivity_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityAssayListProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivityAssayListProjectionResponse:
        """Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the
        'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact
        AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or
        'cipher-potency-tissue' (same, grouped by tissue).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also
                accepted for this query parameter, including surrounding whitespace. A whitespace-only projection
                defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_bioactivity_assay_list_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_bioactivity_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> BioactivitySearchResponse:
        """Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.hazard_search_bioactivity_by_aeid(aeid, request_options=request_options))

    def hazard_search_bioactivity_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivityProjectionResponse:
        """Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter
        to select 'detail' (default, all columns) or 'cipher-potency-details' (compact
        potency/cytotoxicity/assay-annotation view).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Projection to return: detail (default), cipher-potency-details. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_bioactivity_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_bioactivity_summary_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryAssayListProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryAssayListProjectionResponse:
        """Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports
        the ``cipher-lst-cov-histo`` (assay-list screening coverage) and ``cipher-lst-active-histo`` (assay-list active
        endpoint counts) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this
                query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_bioactivity_summary_assay_list_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_bioactivity_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryProjectionResponse:
        """Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary'
        (chemistry-enriched summary for the Cipher UI) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact
                executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names
                CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding
                whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_bioactivity_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_minimum_bioactivity_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> MinimumBioactivitySearchResponse:
        """Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_minimum_bioactivity_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardAssayBioactivityWithRawResponse:
        return self._with_raw_response


class AsyncHazardAssayBioactivity:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardAssayBioactivityWithRawResponse(client, server, auth)

    async def hazard_list_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivityListResponse:
        """Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_bioactivity(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_bioactivity_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivityAssayListListResponse:
        """Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is
        the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort
        and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_bioactivity_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_bioactivity_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryListResponse:
        """Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_bioactivity_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_bioactivity_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryAssayListListResponse:
        """Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination.
        total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
        size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_bioactivity_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_minimum_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> MinimumBioactivityListResponse:
        """Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Page of records; nextCursor is null on the last page

        Raises:
            ApiError: Invalid pagination parameter Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_minimum_bioactivity(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_bioactivity_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityAssayListProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivityAssayListProjectionResponse:
        """Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the
        'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact
        AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or
        'cipher-potency-tissue' (same, grouped by tissue).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also
                accepted for this query parameter, including surrounding whitespace. A whitespace-only projection
                defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_bioactivity_assay_list_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_bioactivity_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> BioactivitySearchResponse:
        """Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_bioactivity_by_aeid(aeid, request_options=request_options)
        )

    async def hazard_search_bioactivity_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivityProjectionResponse:
        """Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter
        to select 'detail' (default, all columns) or 'cipher-potency-details' (compact
        potency/cytotoxicity/assay-annotation view).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Projection to return: detail (default), cipher-potency-details. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_bioactivity_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_bioactivity_summary_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryAssayListProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryAssayListProjectionResponse:
        """Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports
        the ``cipher-lst-cov-histo`` (assay-list screening coverage) and ``cipher-lst-active-histo`` (assay-list active
        endpoint counts) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this
                query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_bioactivity_summary_assay_list_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_bioactivity_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> BioactivitySummaryProjectionResponse:
        """Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary'
        (chemistry-enriched summary for the Cipher UI) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact
                executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names
                CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding
                whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_bioactivity_summary_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_minimum_bioactivity_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> MinimumBioactivitySearchResponse:
        """Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_minimum_bioactivity_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardAssayBioactivityWithRawResponse:
        return self._with_raw_response


class HazardAssayBioactivityWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_list_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityListResponse, HazardListBioactivityErrorBody]:
        """Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivityListResponse],
            error_mapper=hazard_list_bioactivity_error_mapper,
            request_options=request_options,
        )

    def hazard_list_bioactivity_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityAssayListListResponse, HazardListBioactivityAssayListErrorBody]:
        """Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is
        the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort
        and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivityAssayListListResponse],
            error_mapper=hazard_list_bioactivity_assay_list_error_mapper,
            request_options=request_options,
        )

    def hazard_list_bioactivity_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryListResponse, HazardListBioactivitySummaryErrorBody]:
        """Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivitySummaryListResponse],
            error_mapper=hazard_list_bioactivity_summary_error_mapper,
            request_options=request_options,
        )

    def hazard_list_bioactivity_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListErrorBody]:
        """Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination.
        total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
        size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivitySummaryAssayListListResponse],
            error_mapper=hazard_list_bioactivity_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    def hazard_list_minimum_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[MinimumBioactivityListResponse, HazardListMinimumBioactivityErrorBody]:
        """Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/minimum"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[MinimumBioactivityListResponse],
            error_mapper=hazard_list_minimum_bioactivity_error_mapper,
            request_options=request_options,
        )

    def hazard_search_bioactivity_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityAssayListProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdErrorBody]:
        """Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the
        'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact
        AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or
        'cipher-potency-tissue' (same, grouped by tissue).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also
                accepted for this query parameter, including surrounding whitespace. A whitespace-only projection
                defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivityAssayListProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivityAssayListProjectionResponse],
            error_mapper=hazard_search_bioactivity_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_bioactivity_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[BioactivitySearchResponse, HazardSearchBioactivityByAeidErrorBody]:
        """Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivitySearchResponse],
            error_mapper=hazard_search_bioactivity_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_bioactivity_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdErrorBody]:
        """Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter
        to select 'detail' (default, all columns) or 'cipher-potency-details' (compact
        potency/cytotoxicity/assay-annotation view).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Projection to return: detail (default), cipher-potency-details. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivityProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivityProjectionResponse],
            error_mapper=hazard_search_bioactivity_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_bioactivity_summary_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryAssayListProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody
    ]:
        """Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports
        the ``cipher-lst-cov-histo`` (assay-list screening coverage) and ``cipher-lst-active-histo`` (assay-list active
        endpoint counts) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this
                query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivitySummaryAssayListProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivitySummaryAssayListProjectionResponse],
            error_mapper=hazard_search_bioactivity_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_bioactivity_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdErrorBody]:
        """Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary'
        (chemistry-enriched summary for the Cipher UI) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact
                executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names
                CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding
                whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivitySummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[BioactivitySummaryProjectionResponse],
            error_mapper=hazard_search_bioactivity_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_minimum_bioactivity_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdErrorBody]:
        """Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[MinimumBioactivitySearchResponse],
            error_mapper=hazard_search_minimum_bioactivity_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardAssayBioactivityWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_list_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityListResponse, HazardListBioactivityErrorBody]:
        """Returns full Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the page
        size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivityListResponse],
            error_mapper=hazard_list_bioactivity_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_bioactivity_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityAssayListListResponse, HazardListBioactivityAssayListErrorBody]:
        """Returns full Bioactivity By Assay List records ordered by cichem_id and id, using keyset pagination. total is
        the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort
        and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivityAssayListListResponse],
            error_mapper=hazard_list_bioactivity_assay_list_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_bioactivity_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryListResponse, HazardListBioactivitySummaryErrorBody]:
        """Returns full Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivitySummaryListResponse],
            error_mapper=hazard_list_bioactivity_summary_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_bioactivity_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryAssayListListResponse, HazardListBioactivitySummaryAssayListErrorBody]:
        """Returns full Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset pagination.
        total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page,
        size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivitySummaryAssayListListResponse],
            error_mapper=hazard_list_bioactivity_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_minimum_bioactivity(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[MinimumBioactivityListResponse, HazardListMinimumBioactivityErrorBody]:
        """Returns full Minimum Bioactivity records ordered by cichem_id and id, using keyset pagination. total is the
        page size. Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and
        projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/minimum"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[MinimumBioactivityListResponse],
            error_mapper=hazard_list_minimum_bioactivity_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_bioactivity_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityAssayListProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityAssayListProjectionResponse, HazardSearchBioactivityAssayListByCichemIdErrorBody]:
        """Returns bioactivity-by-assay-list records for the given CIChem checksum chemical identifier. Use the
        'projection' parameter to select 'detail' (default, all columns), 'cipher-potency-assay-list' (compact
        AC50/cytotoxicity potency by assay list, representative high-confidence active hits only), or
        'cipher-potency-tissue' (same, grouped by tissue).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names POTENCY_ASSAY_LIST and POTENCY_TISSUE are also
                accepted for this query parameter, including surrounding whitespace. A whitespace-only projection
                defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivityAssayListProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivityAssayListProjectionResponse],
            error_mapper=hazard_search_bioactivity_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_bioactivity_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[BioactivitySearchResponse, HazardSearchBioactivityByAeidErrorBody]:
        """Returns bioactivity records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivitySearchResponse],
            error_mapper=hazard_search_bioactivity_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_bioactivity_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivityProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivityProjectionResponse, HazardSearchBioactivityByCichemIdErrorBody]:
        """Returns bioactivity records for the given CIChem checksum chemical identifier. Use the 'projection' parameter
        to select 'detail' (default, all columns) or 'cipher-potency-details' (compact
        potency/cytotoxicity/assay-annotation view).

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Projection to return: detail (default), cipher-potency-details. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivityProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivityProjectionResponse],
            error_mapper=hazard_search_bioactivity_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_bioactivity_summary_assay_list_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryAssayListProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        BioactivitySummaryAssayListProjectionResponse, HazardSearchBioactivitySummaryAssayListByCichemIdErrorBody
    ]:
        """Returns bioactivity-summary-by-assay-list records for the given CIChem checksum chemical identifier. Supports
        the ``cipher-lst-cov-histo`` (assay-list screening coverage) and ``cipher-lst-active-histo`` (assay-list active
        endpoint counts) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. The uppercase enum names COVERAGE and ACTIVE are also accepted for this
                query parameter, including surrounding whitespace. A whitespace-only projection defaults to detail.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivitySummaryAssayListProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivitySummaryAssayListProjectionResponse],
            error_mapper=hazard_search_bioactivity_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_bioactivity_summary_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: BioactivitySummaryProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[BioactivitySummaryProjectionResponse, HazardSearchBioactivitySummaryByCichemIdErrorBody]:
        """Returns bioactivity summary records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns), 'cipher-ta-exec-sum' (compact executive summary), and 'cipher-assay-summary'
        (chemistry-enriched summary for the Cipher UI) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-ta-exec-sum (compact
                executive summary), cipher-assay-summary (chemistry-enriched summary). The uppercase enum names
                CIPHER_PROJECTION and CIPHER are also accepted for this query parameter, including surrounding
                whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[BioactivitySummaryProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[BioactivitySummaryProjectionResponse],
            error_mapper=hazard_search_bioactivity_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_minimum_bioactivity_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[MinimumBioactivitySearchResponse, HazardSearchMinimumBioactivityByCichemIdErrorBody]:
        """Returns minimum bioactivity records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/minimum/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[MinimumBioactivitySearchResponse],
            error_mapper=hazard_search_minimum_bioactivity_by_cichem_id_error_mapper,
            request_options=request_options,
        )

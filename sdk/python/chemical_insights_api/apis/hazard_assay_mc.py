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
from ..errors.hazard_list_mc_all_data_error import HazardListMcAllDataErrorBody, hazard_list_mc_all_data_error_mapper
from ..errors.hazard_list_mc_representative_sample_error import (
    HazardListMcRepresentativeSampleErrorBody,
    hazard_list_mc_representative_sample_error_mapper,
)
from ..errors.hazard_list_mc_summary_assay_list_error import (
    HazardListMcSummaryAssayListErrorBody,
    hazard_list_mc_summary_assay_list_error_mapper,
)
from ..errors.hazard_list_mc_summary_error import HazardListMcSummaryErrorBody, hazard_list_mc_summary_error_mapper
from ..errors.hazard_search_mc_all_data_by_aeid_error import (
    HazardSearchMcAllDataByAeidErrorBody,
    hazard_search_mc_all_data_by_aeid_error_mapper,
)
from ..errors.hazard_search_mc_all_data_by_cichem_id_error import (
    HazardSearchMcAllDataByCichemIdErrorBody,
    hazard_search_mc_all_data_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_mc_representative_sample_by_aeid_error import (
    HazardSearchMcRepresentativeSampleByAeidErrorBody,
    hazard_search_mc_representative_sample_by_aeid_error_mapper,
)
from ..errors.hazard_search_mc_representative_sample_by_cichem_id_error import (
    HazardSearchMcRepresentativeSampleByCichemIdErrorBody,
    hazard_search_mc_representative_sample_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_mc_summary_assay_list_by_cichem_id_error import (
    HazardSearchMcSummaryAssayListByCichemIdErrorBody,
    hazard_search_mc_summary_assay_list_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_mc_summary_assay_list_by_id_error import (
    HazardSearchMcSummaryAssayListByIdErrorBody,
    hazard_search_mc_summary_assay_list_by_id_error_mapper,
)
from ..errors.hazard_search_mc_summary_assay_list_by_name_error import (
    HazardSearchMcSummaryAssayListByNameErrorBody,
    hazard_search_mc_summary_assay_list_by_name_error_mapper,
)
from ..errors.hazard_search_mc_summary_by_cichem_id_error import (
    HazardSearchMcSummaryByCichemIdErrorBody,
    hazard_search_mc_summary_by_cichem_id_error_mapper,
)
from ..models.enums.mc_representative_sample_projection import McRepresentativeSampleProjectionOrStr
from ..models.enums.mc_summary_projection import McSummaryProjectionOrStr
from ..models.mc_all_data_list_response import McAllDataListResponse
from ..models.mc_all_data_search_response import McAllDataSearchResponse
from ..models.mc_representative_sample_list_response import McRepresentativeSampleListResponse
from ..models.mc_representative_sample_search_response import McRepresentativeSampleSearchResponse
from ..models.mc_summary_assay_list_list_response import McSummaryAssayListListResponse
from ..models.mc_summary_assay_list_search_response import McSummaryAssayListSearchResponse
from ..models.mc_summary_search_response import McSummarySearchResponse
from ..models.unions.mc_representative_sample_projection_response import McRepresentativeSampleProjectionResponse
from ..models.unions.mc_summary_projection_response import McSummaryProjectionResponse
from ..server.server import Server


class HazardAssayMc:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardAssayMcWithRawResponse(client, server, auth)

    def hazard_list_mc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> McAllDataListResponse:
        """Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            self._with_raw_response.hazard_list_mc_all_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_mc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> McRepresentativeSampleListResponse:
        """Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            self._with_raw_response.hazard_list_mc_representative_sample(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_mc_summary(
        self,
        *,
        projection: McSummaryProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> McSummaryProjectionResponse:
        """Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id,
        using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a
        projection parameter is supplied, returns all records without pagination using ``cipher-mc-sum-med-ac50``
        (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

        Args:
            projection: Response projection. When omitted, the paginated full list is returned. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A
                whitespace-only projection is treated as omitted.
            limit: Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.
            next_cursor: Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Keyset page (no projection) or cipher-mc-sum-med-ac50 search result wrapper (with projection)

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_list_mc_summary(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_mc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> McSummaryAssayListListResponse:
        """Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
        pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
        repeats. page, size, sort and projection are not supported.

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
            self._with_raw_response.hazard_list_mc_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_mc_all_data_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> McAllDataSearchResponse:
        """Returns mc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.hazard_search_mc_all_data_by_aeid(aeid, request_options=request_options))

    def hazard_search_mc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> McAllDataSearchResponse:
        """Returns mc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_all_data_by_cichem_id(cichem_id, request_options=request_options)
        )

    def hazard_search_mc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> McRepresentativeSampleSearchResponse:
        """Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_representative_sample_by_aeid(
                aeid, request_options=request_options
            ),
        )

    def hazard_search_mc_representative_sample_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: McRepresentativeSampleProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> McRepresentativeSampleProjectionResponse:
        """Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo
                (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this
                query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_representative_sample_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_mc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
        match).

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_summary_assay_list_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def hazard_search_mc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
        (exact match).

        Args:
            assay_list_id: invitrodb assay list (collection) id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_summary_assay_list_by_id(
                assay_list_id, request_options=request_options
            ),
        )

    def hazard_search_mc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given
        value, using a case-insensitive partial match (ILIKE).

        Args:
            assay_list_name: Assay collection (list) name search term (case-insensitive partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_summary_assay_list_by_name(
                assay_list_name, request_options=request_options
            ),
        )

    def hazard_search_mc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> McSummarySearchResponse:
        """Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_mc_summary_by_cichem_id(cichem_id, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> HazardAssayMcWithRawResponse:
        return self._with_raw_response


class AsyncHazardAssayMc:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardAssayMcWithRawResponse(client, server, auth)

    async def hazard_list_mc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> McAllDataListResponse:
        """Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            await self._with_raw_response.hazard_list_mc_all_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_mc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> McRepresentativeSampleListResponse:
        """Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            await self._with_raw_response.hazard_list_mc_representative_sample(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_mc_summary(
        self,
        *,
        projection: McSummaryProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> McSummaryProjectionResponse:
        """Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id,
        using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a
        projection parameter is supplied, returns all records without pagination using ``cipher-mc-sum-med-ac50``
        (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

        Args:
            projection: Response projection. When omitted, the paginated full list is returned. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A
                whitespace-only projection is treated as omitted.
            limit: Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.
            next_cursor: Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Keyset page (no projection) or cipher-mc-sum-med-ac50 search result wrapper (with projection)

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_list_mc_summary(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_mc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> McSummaryAssayListListResponse:
        """Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
        pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
        repeats. page, size, sort and projection are not supported.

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
            await self._with_raw_response.hazard_list_mc_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_mc_all_data_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McAllDataSearchResponse:
        """Returns mc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_all_data_by_aeid(aeid, request_options=request_options)
        )

    async def hazard_search_mc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McAllDataSearchResponse:
        """Returns mc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_all_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_mc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McRepresentativeSampleSearchResponse:
        """Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_representative_sample_by_aeid(
                aeid, request_options=request_options
            ),
        )

    async def hazard_search_mc_representative_sample_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: McRepresentativeSampleProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> McRepresentativeSampleProjectionResponse:
        """Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo
                (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this
                query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_representative_sample_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_mc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
        match).

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_summary_assay_list_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_mc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
        (exact match).

        Args:
            assay_list_id: invitrodb assay list (collection) id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_summary_assay_list_by_id(
                assay_list_id, request_options=request_options
            ),
        )

    async def hazard_search_mc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McSummaryAssayListSearchResponse:
        """Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given
        value, using a case-insensitive partial match (ILIKE).

        Args:
            assay_list_name: Assay collection (list) name search term (case-insensitive partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_summary_assay_list_by_name(
                assay_list_name, request_options=request_options
            ),
        )

    async def hazard_search_mc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> McSummarySearchResponse:
        """Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_mc_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardAssayMcWithRawResponse:
        return self._with_raw_response


class HazardAssayMcWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_list_mc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[McAllDataListResponse, HazardListMcAllDataErrorBody]:
        """Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McAllDataListResponse],
            error_mapper=hazard_list_mc_all_data_error_mapper,
            request_options=request_options,
        )

    def hazard_list_mc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleErrorBody]:
        """Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/representative"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McRepresentativeSampleListResponse],
            error_mapper=hazard_list_mc_representative_sample_error_mapper,
            request_options=request_options,
        )

    def hazard_list_mc_summary(
        self,
        *,
        projection: McSummaryProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[McSummaryProjectionResponse, HazardListMcSummaryErrorBody]:
        """Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id,
        using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a
        projection parameter is supplied, returns all records without pagination using ``cipher-mc-sum-med-ac50``
        (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

        Args:
            projection: Response projection. When omitted, the paginated full list is returned. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A
                whitespace-only projection is treated as omitted.
            limit: Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.
            next_cursor: Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/summary"),
            query_params=[
                param[McSummaryProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummaryProjectionResponse],
            error_mapper=hazard_list_mc_summary_error_mapper,
            request_options=request_options,
        )

    def hazard_list_mc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[McSummaryAssayListListResponse, HazardListMcSummaryAssayListErrorBody]:
        """Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
        pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
        repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummaryAssayListListResponse],
            error_mapper=hazard_list_mc_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_all_data_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByAeidErrorBody]:
        """Returns mc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McAllDataSearchResponse],
            error_mapper=hazard_search_mc_all_data_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdErrorBody]:
        """Returns mc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McAllDataSearchResponse],
            error_mapper=hazard_search_mc_all_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidErrorBody]:
        """Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}"
            ),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_mc_representative_sample_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_representative_sample_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: McRepresentativeSampleProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdErrorBody]:
        """Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo
                (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this
                query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[McRepresentativeSampleProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McRepresentativeSampleProjectionResponse],
            error_mapper=hazard_search_mc_representative_sample_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdErrorBody]:
        """Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
        match).

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdErrorBody]:
        """Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
        (exact match).

        Args:
            assay_list_id: invitrodb assay list (collection) id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}"
            ),
            path_params=[param[int]("assayListId", assay_list_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameErrorBody]:
        """Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given
        value, using a case-insensitive partial match (ILIKE).

        Args:
            assay_list_name: Assay collection (list) name search term (case-insensitive partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}"
            ),
            path_params=[param[str]("assayListName", assay_list_name)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_name_error_mapper,
            request_options=request_options,
        )

    def hazard_search_mc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[McSummarySearchResponse, HazardSearchMcSummaryByCichemIdErrorBody]:
        """Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[McSummarySearchResponse],
            error_mapper=hazard_search_mc_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardAssayMcWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_list_mc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[McAllDataListResponse, HazardListMcAllDataErrorBody]:
        """Returns full Mc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McAllDataListResponse],
            error_mapper=hazard_list_mc_all_data_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_mc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[McRepresentativeSampleListResponse, HazardListMcRepresentativeSampleErrorBody]:
        """Returns full Mc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/representative"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McRepresentativeSampleListResponse],
            error_mapper=hazard_list_mc_representative_sample_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_mc_summary(
        self,
        *,
        projection: McSummaryProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[McSummaryProjectionResponse, HazardListMcSummaryErrorBody]:
        """Without a projection parameter, returns full mc bioactivity summary records ordered by cichem_id and id,
        using keyset pagination (limit, nextCursor); total is the page size and traversal is not a snapshot. When a
        projection parameter is supplied, returns all records without pagination using ``cipher-mc-sum-med-ac50``
        (cichem/DTXSID, median AC50, log10 median AC50). page, size and sort are not supported.

        Args:
            projection: Response projection. When omitted, the paginated full list is returned. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace. A
                whitespace-only projection is treated as omitted.
            limit: Maximum records per page (1–10000; default 1000). Only applies when projection is not supplied.
            next_cursor: Opaque cursor returned by the preceding page. Only applies when projection is not supplied.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/summary"),
            query_params=[
                param[McSummaryProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummaryProjectionResponse],
            error_mapper=hazard_list_mc_summary_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_mc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[McSummaryAssayListListResponse, HazardListMcSummaryAssayListErrorBody]:
        """Returns full Mc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
        pagination. total is the page size. Traversal is not a snapshot; concurrent changes can cause omissions or
        repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummaryAssayListListResponse],
            error_mapper=hazard_list_mc_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_all_data_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByAeidErrorBody]:
        """Returns mc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McAllDataSearchResponse],
            error_mapper=hazard_search_mc_all_data_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McAllDataSearchResponse, HazardSearchMcAllDataByCichemIdErrorBody]:
        """Returns mc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/mc/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McAllDataSearchResponse],
            error_mapper=hazard_search_mc_all_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McRepresentativeSampleSearchResponse, HazardSearchMcRepresentativeSampleByAeidErrorBody]:
        """Returns mc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/representative/search/by-aeid/{aeid}"
            ),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_mc_representative_sample_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_representative_sample_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: McRepresentativeSampleProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[McRepresentativeSampleProjectionResponse, HazardSearchMcRepresentativeSampleByCichemIdErrorBody]:
        """Returns mc representative sample records for the given CIChem checksum chemical identifier. Supports 'detail'
        (default, all columns) and 'cipher-mbc-dist-histo' (active-hit AC50 potency, compact) projections.

        Args:
            cichem_id: CIChem checksum chemical identifier
            projection: Response projection. Allowed values: detail (default, all columns), cipher-mbc-dist-histo
                (active-hit AC50 potency, compact). The uppercase enum name CIPHER_PROJECTION is also accepted for this
                query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/representative/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[McRepresentativeSampleProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McRepresentativeSampleProjectionResponse],
            error_mapper=hazard_search_mc_representative_sample_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByCichemIdErrorBody]:
        """Returns mc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
        match).

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByIdErrorBody]:
        """Returns mc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
        (exact match).

        Args:
            assay_list_id: invitrodb assay list (collection) id
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-id/{assayListId}"
            ),
            path_params=[param[int]("assayListId", assay_list_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McSummaryAssayListSearchResponse, HazardSearchMcSummaryAssayListByNameErrorBody]:
        """Returns mc bioactivity summary by assay list records whose assay collection (list) name contains the given
        value, using a case-insensitive partial match (ILIKE).

        Args:
            assay_list_name: Assay collection (list) name search term (case-insensitive partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/assay-list/search/by-assay-list-name/{assayListName}"
            ),
            path_params=[param[str]("assayListName", assay_list_name)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummaryAssayListSearchResponse],
            error_mapper=hazard_search_mc_summary_assay_list_by_name_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_mc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[McSummarySearchResponse, HazardSearchMcSummaryByCichemIdErrorBody]:
        """Returns mc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/mc/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[McSummarySearchResponse],
            error_mapper=hazard_search_mc_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

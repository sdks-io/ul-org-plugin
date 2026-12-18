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
from ..errors.hazard_list_sc_all_data_error import HazardListScAllDataErrorBody, hazard_list_sc_all_data_error_mapper
from ..errors.hazard_list_sc_representative_sample_error import (
    HazardListScRepresentativeSampleErrorBody,
    hazard_list_sc_representative_sample_error_mapper,
)
from ..errors.hazard_list_sc_summary_assay_list_error import (
    HazardListScSummaryAssayListErrorBody,
    hazard_list_sc_summary_assay_list_error_mapper,
)
from ..errors.hazard_list_sc_summary_error import HazardListScSummaryErrorBody, hazard_list_sc_summary_error_mapper
from ..errors.hazard_search_sc_all_data_by_aeid_error import (
    HazardSearchScAllDataByAeidErrorBody,
    hazard_search_sc_all_data_by_aeid_error_mapper,
)
from ..errors.hazard_search_sc_all_data_by_cichem_id_error import (
    HazardSearchScAllDataByCichemIdErrorBody,
    hazard_search_sc_all_data_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_sc_representative_sample_by_aeid_error import (
    HazardSearchScRepresentativeSampleByAeidErrorBody,
    hazard_search_sc_representative_sample_by_aeid_error_mapper,
)
from ..errors.hazard_search_sc_representative_sample_by_cichem_id_error import (
    HazardSearchScRepresentativeSampleByCichemIdErrorBody,
    hazard_search_sc_representative_sample_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_sc_summary_assay_list_by_cichem_id_error import (
    HazardSearchScSummaryAssayListByCichemIdErrorBody,
    hazard_search_sc_summary_assay_list_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_sc_summary_assay_list_by_id_error import (
    HazardSearchScSummaryAssayListByIdErrorBody,
    hazard_search_sc_summary_assay_list_by_id_error_mapper,
)
from ..errors.hazard_search_sc_summary_assay_list_by_name_error import (
    HazardSearchScSummaryAssayListByNameErrorBody,
    hazard_search_sc_summary_assay_list_by_name_error_mapper,
)
from ..errors.hazard_search_sc_summary_by_cichem_id_error import (
    HazardSearchScSummaryByCichemIdErrorBody,
    hazard_search_sc_summary_by_cichem_id_error_mapper,
)
from ..models.sc_all_data_list_response import ScAllDataListResponse
from ..models.sc_all_data_search_response import ScAllDataSearchResponse
from ..models.sc_representative_sample_list_response import ScRepresentativeSampleListResponse
from ..models.sc_representative_sample_search_response import ScRepresentativeSampleSearchResponse
from ..models.sc_summary_assay_list_list_response import ScSummaryAssayListListResponse
from ..models.sc_summary_assay_list_search_response import ScSummaryAssayListSearchResponse
from ..models.sc_summary_list_response import ScSummaryListResponse
from ..models.sc_summary_search_response import ScSummarySearchResponse
from ..server.server import Server


class HazardAssaySc:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardAssayScWithRawResponse(client, server, auth)

    def hazard_list_sc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ScAllDataListResponse:
        """Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            self._with_raw_response.hazard_list_sc_all_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_sc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ScRepresentativeSampleListResponse:
        """Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            self._with_raw_response.hazard_list_sc_representative_sample(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_sc_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ScSummaryListResponse:
        """Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is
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
            self._with_raw_response.hazard_list_sc_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_sc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ScSummaryAssayListListResponse:
        """Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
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
            self._with_raw_response.hazard_list_sc_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_sc_all_data_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScAllDataSearchResponse:
        """Returns sc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.hazard_search_sc_all_data_by_aeid(aeid, request_options=request_options))

    def hazard_search_sc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScAllDataSearchResponse:
        """Returns sc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_sc_all_data_by_cichem_id(cichem_id, request_options=request_options)
        )

    def hazard_search_sc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScRepresentativeSampleSearchResponse:
        """Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_sc_representative_sample_by_aeid(
                aeid, request_options=request_options
            ),
        )

    def hazard_search_sc_representative_sample_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScRepresentativeSampleSearchResponse:
        """Returns sc representative sample records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_sc_representative_sample_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def hazard_search_sc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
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
            self._with_raw_response.hazard_search_sc_summary_assay_list_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def hazard_search_sc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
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
            self._with_raw_response.hazard_search_sc_summary_assay_list_by_id(
                assay_list_id, request_options=request_options
            ),
        )

    def hazard_search_sc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given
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
            self._with_raw_response.hazard_search_sc_summary_assay_list_by_name(
                assay_list_name, request_options=request_options
            ),
        )

    def hazard_search_sc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ScSummarySearchResponse:
        """Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_sc_summary_by_cichem_id(cichem_id, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> HazardAssayScWithRawResponse:
        return self._with_raw_response


class AsyncHazardAssaySc:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardAssayScWithRawResponse(client, server, auth)

    async def hazard_list_sc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ScAllDataListResponse:
        """Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            await self._with_raw_response.hazard_list_sc_all_data(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_sc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ScRepresentativeSampleListResponse:
        """Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            await self._with_raw_response.hazard_list_sc_representative_sample(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_sc_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ScSummaryListResponse:
        """Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is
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
            await self._with_raw_response.hazard_list_sc_summary(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_sc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ScSummaryAssayListListResponse:
        """Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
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
            await self._with_raw_response.hazard_list_sc_summary_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_sc_all_data_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScAllDataSearchResponse:
        """Returns sc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_sc_all_data_by_aeid(aeid, request_options=request_options)
        )

    async def hazard_search_sc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScAllDataSearchResponse:
        """Returns sc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_sc_all_data_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_sc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScRepresentativeSampleSearchResponse:
        """Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_sc_representative_sample_by_aeid(
                aeid, request_options=request_options
            ),
        )

    async def hazard_search_sc_representative_sample_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScRepresentativeSampleSearchResponse:
        """Returns sc representative sample records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_sc_representative_sample_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_sc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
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
            await self._with_raw_response.hazard_search_sc_summary_assay_list_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_sc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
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
            await self._with_raw_response.hazard_search_sc_summary_assay_list_by_id(
                assay_list_id, request_options=request_options
            ),
        )

    async def hazard_search_sc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScSummaryAssayListSearchResponse:
        """Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given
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
            await self._with_raw_response.hazard_search_sc_summary_assay_list_by_name(
                assay_list_name, request_options=request_options
            ),
        )

    async def hazard_search_sc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ScSummarySearchResponse:
        """Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_sc_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardAssayScWithRawResponse:
        return self._with_raw_response


class HazardAssayScWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_list_sc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ScAllDataListResponse, HazardListScAllDataErrorBody]:
        """Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScAllDataListResponse],
            error_mapper=hazard_list_sc_all_data_error_mapper,
            request_options=request_options,
        )

    def hazard_list_sc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleErrorBody]:
        """Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/representative"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScRepresentativeSampleListResponse],
            error_mapper=hazard_list_sc_representative_sample_error_mapper,
            request_options=request_options,
        )

    def hazard_list_sc_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ScSummaryListResponse, HazardListScSummaryErrorBody]:
        """Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummaryListResponse],
            error_mapper=hazard_list_sc_summary_error_mapper,
            request_options=request_options,
        )

    def hazard_list_sc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ScSummaryAssayListListResponse, HazardListScSummaryAssayListErrorBody]:
        """Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummaryAssayListListResponse],
            error_mapper=hazard_list_sc_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_all_data_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByAeidErrorBody]:
        """Returns sc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScAllDataSearchResponse],
            error_mapper=hazard_search_sc_all_data_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdErrorBody]:
        """Returns sc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScAllDataSearchResponse],
            error_mapper=hazard_search_sc_all_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidErrorBody]:
        """Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}"
            ),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_sc_representative_sample_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_representative_sample_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdErrorBody]:
        """Returns sc representative sample records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_sc_representative_sample_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdErrorBody]:
        """Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdErrorBody]:
        """Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}"
            ),
            path_params=[param[int]("assayListId", assay_list_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameErrorBody]:
        """Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}"
            ),
            path_params=[param[str]("assayListName", assay_list_name)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_name_error_mapper,
            request_options=request_options,
        )

    def hazard_search_sc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummarySearchResponse, HazardSearchScSummaryByCichemIdErrorBody]:
        """Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ScSummarySearchResponse],
            error_mapper=hazard_search_sc_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardAssayScWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_list_sc_all_data(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ScAllDataListResponse, HazardListScAllDataErrorBody]:
        """Returns full Sc All Data records ordered by cichem_id and id, using keyset pagination. total is the page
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScAllDataListResponse],
            error_mapper=hazard_list_sc_all_data_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_sc_representative_sample(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ScRepresentativeSampleListResponse, HazardListScRepresentativeSampleErrorBody]:
        """Returns full Sc Representative Sample records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/representative"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScRepresentativeSampleListResponse],
            error_mapper=hazard_list_sc_representative_sample_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_sc_summary(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ScSummaryListResponse, HazardListScSummaryErrorBody]:
        """Returns full Sc Bioactivity Summary records ordered by cichem_id and id, using keyset pagination. total is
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/summary"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummaryListResponse],
            error_mapper=hazard_list_sc_summary_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_sc_summary_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ScSummaryAssayListListResponse, HazardListScSummaryAssayListErrorBody]:
        """Returns full Sc Bioactivity Summary By Assay List records ordered by cichem_id and id, using keyset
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
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/summary/assay-list"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummaryAssayListListResponse],
            error_mapper=hazard_list_sc_summary_assay_list_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_all_data_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByAeidErrorBody]:
        """Returns sc all data records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScAllDataSearchResponse],
            error_mapper=hazard_search_sc_all_data_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_all_data_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScAllDataSearchResponse, HazardSearchScAllDataByCichemIdErrorBody]:
        """Returns sc all data records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/bioactivity/sc/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScAllDataSearchResponse],
            error_mapper=hazard_search_sc_all_data_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_representative_sample_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByAeidErrorBody]:
        """Returns sc representative sample records for the given invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/representative/search/by-aeid/{aeid}"
            ),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_sc_representative_sample_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_representative_sample_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScRepresentativeSampleSearchResponse, HazardSearchScRepresentativeSampleByCichemIdErrorBody]:
        """Returns sc representative sample records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/representative/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScRepresentativeSampleSearchResponse],
            error_mapper=hazard_search_sc_representative_sample_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_summary_assay_list_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByCichemIdErrorBody]:
        """Returns sc bioactivity summary by assay list records for the given CIChem checksum chemical identifier (exact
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_summary_assay_list_by_id(
        self, assay_list_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByIdErrorBody]:
        """Returns sc bioactivity summary by assay list records for the given invitrodb assay list (collection) id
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-id/{assayListId}"
            ),
            path_params=[param[int]("assayListId", assay_list_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_summary_assay_list_by_name(
        self, assay_list_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummaryAssayListSearchResponse, HazardSearchScSummaryAssayListByNameErrorBody]:
        """Returns sc bioactivity summary by assay list records whose assay collection (list) name contains the given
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
                "/hazard/targeted-assays/bioactivity/sc/summary/assay-list/search/by-assay-list-name/{assayListName}"
            ),
            path_params=[param[str]("assayListName", assay_list_name)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummaryAssayListSearchResponse],
            error_mapper=hazard_search_sc_summary_assay_list_by_name_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_sc_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ScSummarySearchResponse, HazardSearchScSummaryByCichemIdErrorBody]:
        """Returns sc bioactivity summary records for the given CIChem checksum chemical identifier.

        Args:
            cichem_id: CIChem checksum chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/bioactivity/sc/summary/search/by-cichem-id/{cichemId}"
            ),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ScSummarySearchResponse],
            error_mapper=hazard_search_sc_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

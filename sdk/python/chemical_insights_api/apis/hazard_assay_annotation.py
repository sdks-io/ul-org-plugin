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
from ..errors.hazard_list_assay_annotation_error import (
    HazardListAssayAnnotationErrorBody,
    hazard_list_assay_annotation_error_mapper,
)
from ..errors.hazard_list_assay_list_error import HazardListAssayListErrorBody, hazard_list_assay_list_error_mapper
from ..errors.hazard_search_assay_annotation_by_aeid_error import (
    HazardSearchAssayAnnotationByAeidErrorBody,
    hazard_search_assay_annotation_by_aeid_error_mapper,
)
from ..errors.hazard_search_assay_annotation_by_assay_name_error import (
    HazardSearchAssayAnnotationByAssayNameErrorBody,
    hazard_search_assay_annotation_by_assay_name_error_mapper,
)
from ..errors.hazard_search_assay_annotation_by_ncbi_taxon_id_error import (
    HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody,
    hazard_search_assay_annotation_by_ncbi_taxon_id_error_mapper,
)
from ..errors.hazard_search_assay_annotation_by_official_symbol_error import (
    HazardSearchAssayAnnotationByOfficialSymbolErrorBody,
    hazard_search_assay_annotation_by_official_symbol_error_mapper,
)
from ..errors.hazard_search_assay_annotation_by_tissue_error import (
    HazardSearchAssayAnnotationByTissueErrorBody,
    hazard_search_assay_annotation_by_tissue_error_mapper,
)
from ..errors.hazard_search_assay_list_by_aeid_error import (
    HazardSearchAssayListByAeidErrorBody,
    hazard_search_assay_list_by_aeid_error_mapper,
)
from ..errors.hazard_search_assay_list_by_name_error import (
    HazardSearchAssayListByNameErrorBody,
    hazard_search_assay_list_by_name_error_mapper,
)
from ..models.assay_annotation_list_response import AssayAnnotationListResponse
from ..models.assay_annotation_search_response import AssayAnnotationSearchResponse
from ..models.assay_list_list_response import AssayListListResponse
from ..models.assay_list_search_response import AssayListSearchResponse
from ..server.server import Server


class HazardAssayAnnotation:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardAssayAnnotationWithRawResponse(client, server, auth)

    def hazard_list_assay_annotation(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> AssayAnnotationListResponse:
        """Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size.
        Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection
        are not supported.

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
            self._with_raw_response.hazard_list_assay_annotation(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> AssayListListResponse:
        """Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not
        supported.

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
            self._with_raw_response.hazard_list_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_assay_annotation_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records for an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assay_annotation_by_aeid(aeid, request_options=request_options)
        )

    def hazard_search_assay_annotation_by_assay_name(
        self, assay_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records matching a human-readable assay name (case-insensitive).

        Args:
            assay_name: Human-readable assay name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assay_annotation_by_assay_name(
                assay_name, request_options=request_options
            ),
        )

    def hazard_search_assay_annotation_by_ncbi_taxon_id(
        self, ncbi_taxon_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records for a NCBI taxonomy id of the assay organism.

        Args:
            ncbi_taxon_id: NCBI taxonomy id of the assay organism
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assay_annotation_by_ncbi_taxon_id(
                ncbi_taxon_id, request_options=request_options
            ),
        )

    def hazard_search_assay_annotation_by_official_symbol(
        self, symbol: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given
        symbol (case-insensitive, partial match).

        Args:
            symbol: Official gene symbol to search for within the semicolon-delimited gene symbol list
                (case-insensitive, partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assay_annotation_by_official_symbol(
                symbol, request_options=request_options
            ),
        )

    def hazard_search_assay_annotation_by_tissue(
        self, tissue: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records matching a tissue of origin (case-insensitive).

        Args:
            tissue: Tissue of origin for the assay system (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_assay_annotation_by_tissue(tissue, request_options=request_options)
        )

    def hazard_search_assay_list_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayListSearchResponse:
        """Returns assay list records containing an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.hazard_search_assay_list_by_aeid(aeid, request_options=request_options))

    def hazard_search_assay_list_by_name(
        self, name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> AssayListSearchResponse:
        """Returns assay list records matching an assay collection (list) name (case-insensitive).

        Args:
            name: Assay collection (list) name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.hazard_search_assay_list_by_name(name, request_options=request_options))

    @property
    def with_raw_response(self) -> HazardAssayAnnotationWithRawResponse:
        return self._with_raw_response


class AsyncHazardAssayAnnotation:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardAssayAnnotationWithRawResponse(client, server, auth)

    async def hazard_list_assay_annotation(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AssayAnnotationListResponse:
        """Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size.
        Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection
        are not supported.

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
            await self._with_raw_response.hazard_list_assay_annotation(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AssayListListResponse:
        """Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not
        supported.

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
            await self._with_raw_response.hazard_list_assay_list(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_assay_annotation_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records for an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_annotation_by_aeid(aeid, request_options=request_options)
        )

    async def hazard_search_assay_annotation_by_assay_name(
        self, assay_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records matching a human-readable assay name (case-insensitive).

        Args:
            assay_name: Human-readable assay name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_annotation_by_assay_name(
                assay_name, request_options=request_options
            ),
        )

    async def hazard_search_assay_annotation_by_ncbi_taxon_id(
        self, ncbi_taxon_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records for a NCBI taxonomy id of the assay organism.

        Args:
            ncbi_taxon_id: NCBI taxonomy id of the assay organism
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_annotation_by_ncbi_taxon_id(
                ncbi_taxon_id, request_options=request_options
            ),
        )

    async def hazard_search_assay_annotation_by_official_symbol(
        self, symbol: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given
        symbol (case-insensitive, partial match).

        Args:
            symbol: Official gene symbol to search for within the semicolon-delimited gene symbol list
                (case-insensitive, partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_annotation_by_official_symbol(
                symbol, request_options=request_options
            ),
        )

    async def hazard_search_assay_annotation_by_tissue(
        self, tissue: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayAnnotationSearchResponse:
        """Returns assay annotation records matching a tissue of origin (case-insensitive).

        Args:
            tissue: Tissue of origin for the assay system (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_annotation_by_tissue(
                tissue, request_options=request_options
            ),
        )

    async def hazard_search_assay_list_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayListSearchResponse:
        """Returns assay list records containing an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_list_by_aeid(aeid, request_options=request_options)
        )

    async def hazard_search_assay_list_by_name(
        self, name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> AssayListSearchResponse:
        """Returns assay list records matching an assay collection (list) name (case-insensitive).

        Args:
            name: Assay collection (list) name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_assay_list_by_name(name, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> AsyncHazardAssayAnnotationWithRawResponse:
        return self._with_raw_response


class HazardAssayAnnotationWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_list_assay_annotation(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[AssayAnnotationListResponse, HazardListAssayAnnotationErrorBody]:
        """Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size.
        Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection
        are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationListResponse],
            error_mapper=hazard_list_assay_annotation_error_mapper,
            request_options=request_options,
        )

    def hazard_list_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[AssayListListResponse, HazardListAssayListErrorBody]:
        """Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not
        supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayListListResponse],
            error_mapper=hazard_list_assay_list_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_annotation_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidErrorBody]:
        """Returns assay annotation records for an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_annotation_by_assay_name(
        self, assay_name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameErrorBody]:
        """Returns assay annotation records matching a human-readable assay name (case-insensitive).

        Args:
            assay_name: Human-readable assay name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}"
            ),
            path_params=[param[str]("assayName", assay_name)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_assay_name_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_annotation_by_ncbi_taxon_id(
        self, ncbi_taxon_id: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody]:
        """Returns assay annotation records for a NCBI taxonomy id of the assay organism.

        Args:
            ncbi_taxon_id: NCBI taxonomy id of the assay organism
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}"
            ),
            path_params=[param[int]("ncbiTaxonId", ncbi_taxon_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_ncbi_taxon_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_annotation_by_official_symbol(
        self, symbol: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolErrorBody]:
        """Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given
        symbol (case-insensitive, partial match).

        Args:
            symbol: Official gene symbol to search for within the semicolon-delimited gene symbol list
                (case-insensitive, partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}"
            ),
            path_params=[param[str]("symbol", symbol)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_official_symbol_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_annotation_by_tissue(
        self, tissue: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueErrorBody]:
        """Returns assay annotation records matching a tissue of origin (case-insensitive).

        Args:
            tissue: Tissue of origin for the assay system (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}"),
            path_params=[param[str]("tissue", tissue)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_tissue_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_list_by_aeid(
        self, aeid: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByAeidErrorBody]:
        """Returns assay list records containing an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayListSearchResponse],
            error_mapper=hazard_search_assay_list_by_aeid_error_mapper,
            request_options=request_options,
        )

    def hazard_search_assay_list_by_name(
        self, name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByNameErrorBody]:
        """Returns assay list records matching an assay collection (list) name (case-insensitive).

        Args:
            name: Assay collection (list) name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists/search/by-name/{name}"),
            path_params=[param[str]("name", name)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[AssayListSearchResponse],
            error_mapper=hazard_search_assay_list_by_name_error_mapper,
            request_options=request_options,
        )


class AsyncHazardAssayAnnotationWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_list_assay_annotation(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AssayAnnotationListResponse, HazardListAssayAnnotationErrorBody]:
        """Returns full Assay Annotation records ordered by id, using keyset pagination. total is the page size.
        Traversal is not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection
        are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationListResponse],
            error_mapper=hazard_list_assay_annotation_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_assay_list(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AssayListListResponse, HazardListAssayListErrorBody]:
        """Returns full Assay Lists records ordered by id, using keyset pagination. total is the page size. Traversal is
        not a snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not
        supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayListListResponse],
            error_mapper=hazard_list_assay_list_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_annotation_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAeidErrorBody]:
        """Returns assay annotation records for an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_annotation_by_assay_name(
        self, assay_name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByAssayNameErrorBody]:
        """Returns assay annotation records matching a human-readable assay name (case-insensitive).

        Args:
            assay_name: Human-readable assay name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-assay-name/{assayName}"
            ),
            path_params=[param[str]("assayName", assay_name)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_assay_name_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_annotation_by_ncbi_taxon_id(
        self, ncbi_taxon_id: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByNcbiTaxonIdErrorBody]:
        """Returns assay annotation records for a NCBI taxonomy id of the assay organism.

        Args:
            ncbi_taxon_id: NCBI taxonomy id of the assay organism
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-ncbi-taxon-id/{ncbiTaxonId}"
            ),
            path_params=[param[int]("ncbiTaxonId", ncbi_taxon_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_ncbi_taxon_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_annotation_by_official_symbol(
        self, symbol: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByOfficialSymbolErrorBody]:
        """Returns assay annotation records whose semicolon-delimited official gene symbol list contains the given
        symbol (case-insensitive, partial match).

        Args:
            symbol: Official gene symbol to search for within the semicolon-delimited gene symbol list
                (case-insensitive, partial match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/hazard/targeted-assays/assay-annotation/search/by-official-symbol/{symbol}"
            ),
            path_params=[param[str]("symbol", symbol)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_official_symbol_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_annotation_by_tissue(
        self, tissue: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayAnnotationSearchResponse, HazardSearchAssayAnnotationByTissueErrorBody]:
        """Returns assay annotation records matching a tissue of origin (case-insensitive).

        Args:
            tissue: Tissue of origin for the assay system (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-annotation/search/by-tissue/{tissue}"),
            path_params=[param[str]("tissue", tissue)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayAnnotationSearchResponse],
            error_mapper=hazard_search_assay_annotation_by_tissue_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_list_by_aeid(
        self, aeid: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByAeidErrorBody]:
        """Returns assay list records containing an invitrodb assay endpoint id (aeid).

        Args:
            aeid: invitrodb assay endpoint id (aeid)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists/search/by-aeid/{aeid}"),
            path_params=[param[int]("aeid", aeid)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayListSearchResponse],
            error_mapper=hazard_search_assay_list_by_aeid_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_assay_list_by_name(
        self, name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[AssayListSearchResponse, HazardSearchAssayListByNameErrorBody]:
        """Returns assay list records matching an assay collection (list) name (case-insensitive).

        Args:
            name: Assay collection (list) name (case-insensitive)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/targeted-assays/assay-lists/search/by-name/{name}"),
            path_params=[param[str]("name", name)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[AssayListSearchResponse],
            error_mapper=hazard_search_assay_list_by_name_error_mapper,
            request_options=request_options,
        )

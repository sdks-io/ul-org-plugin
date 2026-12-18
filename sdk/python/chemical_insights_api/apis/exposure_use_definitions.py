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
from ..errors.exposure_list_function_category_definition_error import (
    ExposureListFunctionCategoryDefinitionErrorBody,
    exposure_list_function_category_definition_error_mapper,
)
from ..errors.exposure_list_list_presence_keyword_definition_error import (
    ExposureListListPresenceKeywordDefinitionErrorBody,
    exposure_list_list_presence_keyword_definition_error_mapper,
)
from ..errors.exposure_list_puc_definition_error import (
    ExposureListPucDefinitionErrorBody,
    exposure_list_puc_definition_error_mapper,
)
from ..errors.exposure_search_function_category_definition_by_function_category_error import (
    ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody,
    exposure_search_function_category_definition_by_function_category_error_mapper,
)
from ..errors.exposure_search_list_presence_keyword_definition_by_keyword_error import (
    ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody,
    exposure_search_list_presence_keyword_definition_by_keyword_error_mapper,
)
from ..errors.exposure_search_puc_definition_by_puc_short_error import (
    ExposureSearchPucDefinitionByPucShortErrorBody,
    exposure_search_puc_definition_by_puc_short_error_mapper,
)
from ..models.function_category_definition_detail_search_response import FunctionCategoryDefinitionDetailSearchResponse
from ..models.function_category_definition_list_response import FunctionCategoryDefinitionListResponse
from ..models.list_presence_keyword_definition_detail_search_response import (
    ListPresenceKeywordDefinitionDetailSearchResponse,
)
from ..models.list_presence_keyword_definition_list_response import ListPresenceKeywordDefinitionListResponse
from ..models.puc_definition_detail_search_response import PucDefinitionDetailSearchResponse
from ..models.puc_definition_list_response import PucDefinitionListResponse
from ..server.server import Server


class ExposureUseDefinitions:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureUseDefinitionsWithRawResponse(client, server, auth)

    def exposure_list_function_category_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> FunctionCategoryDefinitionListResponse:
        """Returns function category definition records ordered by id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_function_category_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_list_presence_keyword_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ListPresenceKeywordDefinitionListResponse:
        """Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_list_presence_keyword_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_puc_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> PucDefinitionListResponse:
        """Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot;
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
            self._with_raw_response.exposure_list_puc_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_function_category_definition_by_function_category(
        self, function_category: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> FunctionCategoryDefinitionDetailSearchResponse:
        """Returns function category definition records for a given function category value.

        Args:
            function_category: The chemical function category to search for
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_function_category_definition_by_function_category(
                function_category, request_options=request_options
            ),
        )

    def exposure_search_list_presence_keyword_definition_by_keyword(
        self, keyword: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ListPresenceKeywordDefinitionDetailSearchResponse:
        """Returns list presence keyword definition records for a given list presence keyword value (exact match).

        Args:
            keyword: The list presence keyword to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_list_presence_keyword_definition_by_keyword(
                keyword, request_options=request_options
            ),
        )

    def exposure_search_puc_definition_by_puc_short(
        self, puc_short: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> PucDefinitionDetailSearchResponse:
        """Returns PUC definition records for a given PUC short name value (exact match, uses index).

        Args:
            puc_short: The PUC short name to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_puc_definition_by_puc_short(
                puc_short, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureUseDefinitionsWithRawResponse:
        return self._with_raw_response


class AsyncExposureUseDefinitions:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureUseDefinitionsWithRawResponse(client, server, auth)

    async def exposure_list_function_category_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> FunctionCategoryDefinitionListResponse:
        """Returns function category definition records ordered by id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_function_category_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_list_presence_keyword_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ListPresenceKeywordDefinitionListResponse:
        """Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_list_presence_keyword_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_puc_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> PucDefinitionListResponse:
        """Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot;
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
            await self._with_raw_response.exposure_list_puc_definition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_function_category_definition_by_function_category(
        self, function_category: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> FunctionCategoryDefinitionDetailSearchResponse:
        """Returns function category definition records for a given function category value.

        Args:
            function_category: The chemical function category to search for
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_function_category_definition_by_function_category(
                function_category, request_options=request_options
            ),
        )

    async def exposure_search_list_presence_keyword_definition_by_keyword(
        self, keyword: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ListPresenceKeywordDefinitionDetailSearchResponse:
        """Returns list presence keyword definition records for a given list presence keyword value (exact match).

        Args:
            keyword: The list presence keyword to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_list_presence_keyword_definition_by_keyword(
                keyword, request_options=request_options
            ),
        )

    async def exposure_search_puc_definition_by_puc_short(
        self, puc_short: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> PucDefinitionDetailSearchResponse:
        """Returns PUC definition records for a given PUC short name value (exact match, uses index).

        Args:
            puc_short: The PUC short name to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, and suggestions. Empty matches return data=[].

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_puc_definition_by_puc_short(
                puc_short, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureUseDefinitionsWithRawResponse:
        return self._with_raw_response


class ExposureUseDefinitionsWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_list_function_category_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionErrorBody]:
        """Returns function category definition records ordered by id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/functional/category-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[FunctionCategoryDefinitionListResponse],
            error_mapper=exposure_list_function_category_definition_error_mapper,
            request_options=request_options,
        )

    def exposure_list_list_presence_keyword_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionErrorBody]:
        """Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/list-presence/keyword-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ListPresenceKeywordDefinitionListResponse],
            error_mapper=exposure_list_list_presence_keyword_definition_error_mapper,
            request_options=request_options,
        )

    def exposure_list_puc_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[PucDefinitionListResponse, ExposureListPucDefinitionErrorBody]:
        """Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/exposure/use/puc-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PucDefinitionListResponse],
            error_mapper=exposure_list_puc_definition_error_mapper,
            request_options=request_options,
        )

    def exposure_search_function_category_definition_by_function_category(
        self, function_category: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[
        FunctionCategoryDefinitionDetailSearchResponse,
        ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody,
    ]:
        """Returns function category definition records for a given function category value.

        Args:
            function_category: The chemical function category to search for
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}"
            ),
            path_params=[param[str]("functionCategory", function_category)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[FunctionCategoryDefinitionDetailSearchResponse],
            error_mapper=exposure_search_function_category_definition_by_function_category_error_mapper,
            request_options=request_options,
        )

    def exposure_search_list_presence_keyword_definition_by_keyword(
        self, keyword: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[
        ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody
    ]:
        """Returns list presence keyword definition records for a given list presence keyword value (exact match).

        Args:
            keyword: The list presence keyword to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}"
            ),
            path_params=[param[str]("keyword", keyword)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ListPresenceKeywordDefinitionDetailSearchResponse],
            error_mapper=exposure_search_list_presence_keyword_definition_by_keyword_error_mapper,
            request_options=request_options,
        )

    def exposure_search_puc_definition_by_puc_short(
        self, puc_short: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortErrorBody]:
        """Returns PUC definition records for a given PUC short name value (exact match, uses index).

        Args:
            puc_short: The PUC short name to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/puc-definitions/search/by-puc-short/{pucShort}"),
            path_params=[param[str]("pucShort", puc_short)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[PucDefinitionDetailSearchResponse],
            error_mapper=exposure_search_puc_definition_by_puc_short_error_mapper,
            request_options=request_options,
        )


class AsyncExposureUseDefinitionsWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_list_function_category_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[FunctionCategoryDefinitionListResponse, ExposureListFunctionCategoryDefinitionErrorBody]:
        """Returns function category definition records ordered by id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/functional/category-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[FunctionCategoryDefinitionListResponse],
            error_mapper=exposure_list_function_category_definition_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_list_presence_keyword_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ListPresenceKeywordDefinitionListResponse, ExposureListListPresenceKeywordDefinitionErrorBody]:
        """Returns list presence keyword definitions records ordered by id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/list-presence/keyword-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ListPresenceKeywordDefinitionListResponse],
            error_mapper=exposure_list_list_presence_keyword_definition_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_puc_definition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[PucDefinitionListResponse, ExposureListPucDefinitionErrorBody]:
        """Returns PUC definitions records ordered by id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/exposure/use/puc-definitions"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PucDefinitionListResponse],
            error_mapper=exposure_list_puc_definition_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_function_category_definition_by_function_category(
        self, function_category: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[
        FunctionCategoryDefinitionDetailSearchResponse,
        ExposureSearchFunctionCategoryDefinitionByFunctionCategoryErrorBody,
    ]:
        """Returns function category definition records for a given function category value.

        Args:
            function_category: The chemical function category to search for
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/exposure/use/functional/category-definitions/search/by-function-category/{functionCategory}"
            ),
            path_params=[param[str]("functionCategory", function_category)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[FunctionCategoryDefinitionDetailSearchResponse],
            error_mapper=exposure_search_function_category_definition_by_function_category_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_list_presence_keyword_definition_by_keyword(
        self, keyword: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[
        ListPresenceKeywordDefinitionDetailSearchResponse, ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody
    ]:
        """Returns list presence keyword definition records for a given list presence keyword value (exact match).

        Args:
            keyword: The list presence keyword to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default(
                "/exposure/use/list-presence/keyword-definitions/search/by-keyword/{keyword}"
            ),
            path_params=[param[str]("keyword", keyword)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ListPresenceKeywordDefinitionDetailSearchResponse],
            error_mapper=exposure_search_list_presence_keyword_definition_by_keyword_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_puc_definition_by_puc_short(
        self, puc_short: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[PucDefinitionDetailSearchResponse, ExposureSearchPucDefinitionByPucShortErrorBody]:
        """Returns PUC definition records for a given PUC short name value (exact match, uses index).

        Args:
            puc_short: The PUC short name to search for (exact match)
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/puc-definitions/search/by-puc-short/{pucShort}"),
            path_params=[param[str]("pucShort", puc_short)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[PucDefinitionDetailSearchResponse],
            error_mapper=exposure_search_puc_definition_by_puc_short_error_mapper,
            request_options=request_options,
        )

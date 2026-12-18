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
from ..errors.exposure_batch_search_product_category_by_cichem_id_error import (
    ExposureBatchSearchProductCategoryByCichemIdErrorBody,
    exposure_batch_search_product_category_by_cichem_id_error_mapper,
)
from ..errors.exposure_batch_search_product_composition_by_cichem_id_error import (
    ExposureBatchSearchProductCompositionByCichemIdErrorBody,
    exposure_batch_search_product_composition_by_cichem_id_error_mapper,
)
from ..errors.exposure_list_product_category_error import (
    ExposureListProductCategoryErrorBody,
    exposure_list_product_category_error_mapper,
)
from ..errors.exposure_list_product_composition_error import (
    ExposureListProductCompositionErrorBody,
    exposure_list_product_composition_error_mapper,
)
from ..errors.exposure_search_product_category_by_cichem_id_error import (
    ExposureSearchProductCategoryByCichemIdErrorBody,
    exposure_search_product_category_by_cichem_id_error_mapper,
)
from ..errors.exposure_search_product_composition_by_cichem_id_error import (
    ExposureSearchProductCompositionByCichemIdErrorBody,
    exposure_search_product_composition_by_cichem_id_error_mapper,
)
from ..models.product_category_batch_request import ProductCategoryBatchRequest, ProductCategoryBatchRequestDict
from ..models.product_category_full_search_response import ProductCategoryFullSearchResponse
from ..models.product_category_list_response import ProductCategoryListResponse
from ..models.product_category_response import ProductCategoryResponse
from ..models.product_composition_batch_request import (
    ProductCompositionBatchRequest,
    ProductCompositionBatchRequestDict,
)
from ..models.product_composition_full_search_response import ProductCompositionFullSearchResponse
from ..models.product_composition_list_response import ProductCompositionListResponse
from ..models.product_composition_response import ProductCompositionResponse
from ..server.server import Server


class ExposureProducts:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureProductsWithRawResponse(client, server, auth)

    def exposure_batch_search_product_category_by_cichem_id(
        self,
        body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ProductCategoryFullSearchResponse:
        """Returns product category records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_product_category_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_batch_search_product_composition_by_cichem_id(
        self,
        body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ProductCompositionFullSearchResponse:
        """Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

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
            self._with_raw_response.exposure_batch_search_product_composition_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def exposure_list_product_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ProductCategoryListResponse:
        """Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.exposure_list_product_category(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_list_product_composition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ProductCompositionListResponse:
        """Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is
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
            self._with_raw_response.exposure_list_product_composition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def exposure_search_product_category_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ProductCategoryResponse:
        """Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_product_category_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    def exposure_search_product_composition_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ProductCompositionResponse:
        """Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_product_composition_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureProductsWithRawResponse:
        return self._with_raw_response


class AsyncExposureProducts:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureProductsWithRawResponse(client, server, auth)

    async def exposure_batch_search_product_category_by_cichem_id(
        self,
        body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ProductCategoryFullSearchResponse:
        """Returns product category records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_product_category_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_batch_search_product_composition_by_cichem_id(
        self,
        body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ProductCompositionFullSearchResponse:
        """Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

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
            await self._with_raw_response.exposure_batch_search_product_composition_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def exposure_list_product_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ProductCategoryListResponse:
        """Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.exposure_list_product_category(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_list_product_composition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ProductCompositionListResponse:
        """Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is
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
            await self._with_raw_response.exposure_list_product_composition(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def exposure_search_product_category_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ProductCategoryResponse:
        """Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_product_category_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def exposure_search_product_composition_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ProductCompositionResponse:
        """Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search results. Returns 200 with empty array if no records exist for the CIChem ID.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_product_composition_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureProductsWithRawResponse:
        return self._with_raw_response


class ExposureProductsWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_batch_search_product_category_by_cichem_id(
        self,
        body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdErrorBody]:
        """Returns product category records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/product/category/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ProductCategoryBatchRequest | ProductCategoryBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCategoryFullSearchResponse],
            error_mapper=exposure_batch_search_product_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_batch_search_product_composition_by_cichem_id(
        self,
        body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdErrorBody]:
        """Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/product/composition/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ProductCompositionBatchRequest | ProductCompositionBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCompositionFullSearchResponse],
            error_mapper=exposure_batch_search_product_composition_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_list_product_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCategoryListResponse, ExposureListProductCategoryErrorBody]:
        """Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/product/category"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCategoryListResponse],
            error_mapper=exposure_list_product_category_error_mapper,
            request_options=request_options,
        )

    def exposure_list_product_composition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCompositionListResponse, ExposureListProductCompositionErrorBody]:
        """Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/exposure/use/product/composition"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCompositionListResponse],
            error_mapper=exposure_list_product_composition_error_mapper,
            request_options=request_options,
        )

    def exposure_search_product_category_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdErrorBody]:
        """Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/product/category/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCategoryResponse],
            error_mapper=exposure_search_product_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def exposure_search_product_composition_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdErrorBody]:
        """Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/product/composition/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ProductCompositionResponse],
            error_mapper=exposure_search_product_composition_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureProductsWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_batch_search_product_category_by_cichem_id(
        self,
        body: ProductCategoryBatchRequest | ProductCategoryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCategoryFullSearchResponse, ExposureBatchSearchProductCategoryByCichemIdErrorBody]:
        """Returns product category records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/product/category/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ProductCategoryBatchRequest | ProductCategoryBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCategoryFullSearchResponse],
            error_mapper=exposure_batch_search_product_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_batch_search_product_composition_by_cichem_id(
        self,
        body: ProductCompositionBatchRequest | ProductCompositionBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCompositionFullSearchResponse, ExposureBatchSearchProductCompositionByCichemIdErrorBody]:
        """Returns product composition records for a batch of Chemical Insights Chemical Identifiers.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/exposure/use/product/composition/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ProductCompositionBatchRequest | ProductCompositionBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCompositionFullSearchResponse],
            error_mapper=exposure_batch_search_product_composition_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_product_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCategoryListResponse, ExposureListProductCategoryErrorBody]:
        """Returns full product category records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/exposure/use/product/category"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCategoryListResponse],
            error_mapper=exposure_list_product_category_error_mapper,
            request_options=request_options,
        )

    async def exposure_list_product_composition(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ProductCompositionListResponse, ExposureListProductCompositionErrorBody]:
        """Returns full product composition records ordered by cichem_id and id. total is the page size. Traversal is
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
            url_template=self._server.default("/exposure/use/product/composition"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCompositionListResponse],
            error_mapper=exposure_list_product_composition_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_product_category_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ProductCategoryResponse, ExposureSearchProductCategoryByCichemIdErrorBody]:
        """Returns product categories for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/product/category/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCategoryResponse],
            error_mapper=exposure_search_product_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_product_composition_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ProductCompositionResponse, ExposureSearchProductCompositionByCichemIdErrorBody]:
        """Returns product compositions for a given Chemical Insights Registry of Chemicals Identifier.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/product/composition/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ProductCompositionResponse],
            error_mapper=exposure_search_product_composition_by_cichem_id_error_mapper,
            request_options=request_options,
        )

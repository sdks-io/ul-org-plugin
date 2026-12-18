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
from ..errors.hazard_batch_search_htpp_category_by_cichem_id_error import (
    HazardBatchSearchHtppCategoryByCichemIdErrorBody,
    hazard_batch_search_htpp_category_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_htpp_feature_by_cichem_id_error import (
    HazardBatchSearchHtppFeatureByCichemIdErrorBody,
    hazard_batch_search_htpp_feature_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_htpp_pod_by_cichem_id_error import (
    HazardBatchSearchHtppPodByCichemIdErrorBody,
    hazard_batch_search_htpp_pod_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_htpp_category_error import (
    HazardListHtppCategoryErrorBody,
    hazard_list_htpp_category_error_mapper,
)
from ..errors.hazard_list_htpp_feature_error import (
    HazardListHtppFeatureErrorBody,
    hazard_list_htpp_feature_error_mapper,
)
from ..errors.hazard_list_htpp_pod_error import HazardListHtppPodErrorBody, hazard_list_htpp_pod_error_mapper
from ..errors.hazard_search_htpp_category_by_cichem_id_error import (
    HazardSearchHtppCategoryByCichemIdErrorBody,
    hazard_search_htpp_category_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_htpp_feature_by_cichem_id_error import (
    HazardSearchHtppFeatureByCichemIdErrorBody,
    hazard_search_htpp_feature_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_htpp_pod_by_cichem_id_error import (
    HazardSearchHtppPodByCichemIdErrorBody,
    hazard_search_htpp_pod_by_cichem_id_error_mapper,
)
from ..models.enums.htpp_feature_projection import HtppFeatureProjectionOrStr
from ..models.enums.htpp_pod_projection import HtppPodProjectionOrStr
from ..models.htpp_category_batch_request import HtppCategoryBatchRequest, HtppCategoryBatchRequestDict
from ..models.htpp_category_list_response import HtppCategoryListResponse
from ..models.htpp_category_response import HtppCategoryResponse
from ..models.htpp_feature_batch_request import HtppFeatureBatchRequest, HtppFeatureBatchRequestDict
from ..models.htpp_feature_list_response import HtppFeatureListResponse
from ..models.htpp_pod_batch_request import HtppPodBatchRequest, HtppPodBatchRequestDict
from ..models.htpp_pod_list_response import HtppPodListResponse
from ..models.unions.htpp_feature_projection_response import HtppFeatureProjectionResponse
from ..models.unions.htpp_pod_projection_response import HtppPodProjectionResponse
from ..server.server import Server


class HazardHtpp:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardHtppWithRawResponse(client, server, auth)

    def hazard_batch_search_htpp_category_by_cichem_id(
        self,
        body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HtppCategoryResponse]:
        """Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP category records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_htpp_category_by_cichem_id(
                body, request_options=request_options
            ),
        )

    def hazard_batch_search_htpp_feature_by_cichem_id(
        self,
        body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HtppFeatureProjectionResponse]:
        """Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections:
        detail (default), cipher-htpp-feature.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP feature records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_htpp_feature_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_batch_search_htpp_pod_by_cichem_id(
        self,
        body: HtppPodBatchRequest | HtppPodBatchRequestDict,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HtppPodProjectionResponse]:
        """Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail
        (default), cipher-pod.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP POD records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_htpp_pod_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_list_htpp_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> HtppCategoryListResponse:
        """Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            self._with_raw_response.hazard_list_htpp_category(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_htpp_feature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> HtppFeatureListResponse:
        """Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            self._with_raw_response.hazard_list_htpp_feature(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_htpp_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> HtppPodListResponse:
        """Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            self._with_raw_response.hazard_list_htpp_pod(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_htpp_category_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[HtppCategoryResponse]:
        """Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP category records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_htpp_category_by_cichem_id(cichem_id, request_options=request_options)
        )

    def hazard_search_htpp_feature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HtppFeatureProjectionResponse]:
        """Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP feature records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_htpp_feature_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_htpp_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HtppPodProjectionResponse]:
        """Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION
                is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP POD records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_htpp_pod_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardHtppWithRawResponse:
        return self._with_raw_response


class AsyncHazardHtpp:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardHtppWithRawResponse(client, server, auth)

    async def hazard_batch_search_htpp_category_by_cichem_id(
        self,
        body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HtppCategoryResponse]:
        """Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP category records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_htpp_category_by_cichem_id(
                body, request_options=request_options
            ),
        )

    async def hazard_batch_search_htpp_feature_by_cichem_id(
        self,
        body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HtppFeatureProjectionResponse]:
        """Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections:
        detail (default), cipher-htpp-feature.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP feature records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_htpp_feature_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_batch_search_htpp_pod_by_cichem_id(
        self,
        body: HtppPodBatchRequest | HtppPodBatchRequestDict,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HtppPodProjectionResponse]:
        """Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail
        (default), cipher-pod.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP POD records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_htpp_pod_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_list_htpp_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> HtppCategoryListResponse:
        """Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            await self._with_raw_response.hazard_list_htpp_category(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_htpp_feature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> HtppFeatureListResponse:
        """Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            await self._with_raw_response.hazard_list_htpp_feature(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_htpp_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> HtppPodListResponse:
        """Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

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
            await self._with_raw_response.hazard_list_htpp_pod(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_htpp_category_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[HtppCategoryResponse]:
        """Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP category records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_htpp_category_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    async def hazard_search_htpp_feature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HtppFeatureProjectionResponse]:
        """Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP feature records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_htpp_feature_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_htpp_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HtppPodProjectionResponse]:
        """Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION
                is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTPP POD records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_htpp_pod_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardHtppWithRawResponse:
        return self._with_raw_response


class HazardHtppWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_htpp_category_by_cichem_id(
        self,
        body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppCategoryResponse], HazardBatchSearchHtppCategoryByCichemIdErrorBody]:
        """Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/category/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppCategoryBatchRequest | HtppCategoryBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppCategoryResponse]],
            error_mapper=hazard_batch_search_htpp_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_htpp_feature_by_cichem_id(
        self,
        body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppFeatureProjectionResponse], HazardBatchSearchHtppFeatureByCichemIdErrorBody]:
        """Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections:
        detail (default), cipher-htpp-feature.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/feature/search/by-cichem-id"),
            query_params=[param[HtppFeatureProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppFeatureBatchRequest | HtppFeatureBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppFeatureProjectionResponse]],
            error_mapper=hazard_batch_search_htpp_feature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_htpp_pod_by_cichem_id(
        self,
        body: HtppPodBatchRequest | HtppPodBatchRequestDict,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppPodProjectionResponse], HazardBatchSearchHtppPodByCichemIdErrorBody]:
        """Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail
        (default), cipher-pod.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/pod/search/by-cichem-id"),
            query_params=[param[HtppPodProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppPodBatchRequest | HtppPodBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppPodProjectionResponse]],
            error_mapper=hazard_batch_search_htpp_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_htpp_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppCategoryListResponse, HazardListHtppCategoryErrorBody]:
        """Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/category"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[HtppCategoryListResponse],
            error_mapper=hazard_list_htpp_category_error_mapper,
            request_options=request_options,
        )

    def hazard_list_htpp_feature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppFeatureListResponse, HazardListHtppFeatureErrorBody]:
        """Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/feature"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[HtppFeatureListResponse],
            error_mapper=hazard_list_htpp_feature_error_mapper,
            request_options=request_options,
        )

    def hazard_list_htpp_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppPodListResponse, HazardListHtppPodErrorBody]:
        """Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/pod"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[HtppPodListResponse],
            error_mapper=hazard_list_htpp_pod_error_mapper,
            request_options=request_options,
        )

    def hazard_search_htpp_category_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[HtppCategoryResponse], HazardSearchHtppCategoryByCichemIdErrorBody]:
        """Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppCategoryResponse]],
            error_mapper=hazard_search_htpp_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_htpp_feature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppFeatureProjectionResponse], HazardSearchHtppFeatureByCichemIdErrorBody]:
        """Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HtppFeatureProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppFeatureProjectionResponse]],
            error_mapper=hazard_search_htpp_feature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_htpp_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppPodProjectionResponse], HazardSearchHtppPodByCichemIdErrorBody]:
        """Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION
                is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HtppPodProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HtppPodProjectionResponse]],
            error_mapper=hazard_search_htpp_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardHtppWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_htpp_category_by_cichem_id(
        self,
        body: HtppCategoryBatchRequest | HtppCategoryBatchRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppCategoryResponse], HazardBatchSearchHtppCategoryByCichemIdErrorBody]:
        """Returns HTPP category records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/category/search/by-cichem-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppCategoryBatchRequest | HtppCategoryBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppCategoryResponse]],
            error_mapper=hazard_batch_search_htpp_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_htpp_feature_by_cichem_id(
        self,
        body: HtppFeatureBatchRequest | HtppFeatureBatchRequestDict,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppFeatureProjectionResponse], HazardBatchSearchHtppFeatureByCichemIdErrorBody]:
        """Returns HTPP feature records for a batch of Chemical Insights Unique Chemical IDs. Supported projections:
        detail (default), cipher-htpp-feature.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-htpp-feature. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/feature/search/by-cichem-id"),
            query_params=[param[HtppFeatureProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppFeatureBatchRequest | HtppFeatureBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppFeatureProjectionResponse]],
            error_mapper=hazard_batch_search_htpp_feature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_htpp_pod_by_cichem_id(
        self,
        body: HtppPodBatchRequest | HtppPodBatchRequestDict,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppPodProjectionResponse], HazardBatchSearchHtppPodByCichemIdErrorBody]:
        """Returns HTPP POD records for a batch of Chemical Insights Unique Chemical IDs. Supported projections: detail
        (default), cipher-pod.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/htpp/pod/search/by-cichem-id"),
            query_params=[param[HtppPodProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HtppPodBatchRequest | HtppPodBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppPodProjectionResponse]],
            error_mapper=hazard_batch_search_htpp_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_htpp_category(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppCategoryListResponse, HazardListHtppCategoryErrorBody]:
        """Returns full HTPP category records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/category"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[HtppCategoryListResponse],
            error_mapper=hazard_list_htpp_category_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_htpp_feature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppFeatureListResponse, HazardListHtppFeatureErrorBody]:
        """Returns full HTPP feature records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/feature"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[HtppFeatureListResponse],
            error_mapper=hazard_list_htpp_feature_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_htpp_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[HtppPodListResponse, HazardListHtppPodErrorBody]:
        """Returns full HTPP POD records ordered by cichem_id and id. total is the page size. Traversal is not a
        snapshot; concurrent changes can cause omissions or repeats. page, size, sort and projection are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/pod"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[HtppPodListResponse],
            error_mapper=hazard_list_htpp_pod_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_htpp_category_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[HtppCategoryResponse], HazardSearchHtppCategoryByCichemIdErrorBody]:
        """Returns HTPP category records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/category/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppCategoryResponse]],
            error_mapper=hazard_search_htpp_category_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_htpp_feature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppFeatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppFeatureProjectionResponse], HazardSearchHtppFeatureByCichemIdErrorBody]:
        """Returns HTPP feature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-htpp-feature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/feature/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HtppFeatureProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppFeatureProjectionResponse]],
            error_mapper=hazard_search_htpp_feature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_htpp_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HtppPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HtppPodProjectionResponse], HazardSearchHtppPodByCichemIdErrorBody]:
        """Returns HTPP POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-pod. The uppercase enum name CIPHER_PROJECTION
                is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/htpp/pod/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HtppPodProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HtppPodProjectionResponse]],
            error_mapper=hazard_search_htpp_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

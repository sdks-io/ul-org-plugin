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
from ..errors.hazard_batch_search_httr_pod_by_cichem_id_error import (
    HazardBatchSearchHttrPodByCichemIdErrorBody,
    hazard_batch_search_httr_pod_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_httr_signature_by_cichem_id_error import (
    HazardBatchSearchHttrSignatureByCichemIdErrorBody,
    hazard_batch_search_httr_signature_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_httr_pod_error import HazardListHttrPodErrorBody, hazard_list_httr_pod_error_mapper
from ..errors.hazard_list_httr_signature_error import (
    HazardListHttrSignatureErrorBody,
    hazard_list_httr_signature_error_mapper,
)
from ..errors.hazard_search_httr_pod_by_cichem_id_error import (
    HazardSearchHttrPodByCichemIdErrorBody,
    hazard_search_httr_pod_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_httr_signature_by_cichem_id_error import (
    HazardSearchHttrSignatureByCichemIdErrorBody,
    hazard_search_httr_signature_by_cichem_id_error_mapper,
)
from ..models.enums.httr_pod_projection import HttrPodProjectionOrStr
from ..models.enums.httr_signature_projection import HttrSignatureProjectionOrStr
from ..models.httr_pod_batch_request import HttrPodBatchRequest, HttrPodBatchRequestDict
from ..models.httr_pod_list_response import HttrPodListResponse
from ..models.httr_signature_batch_request import HttrSignatureBatchRequest, HttrSignatureBatchRequestDict
from ..models.httr_signature_list_response import HttrSignatureListResponse
from ..models.unions.httr_pod_projection_response import HttrPodProjectionResponse
from ..models.unions.httr_signature_projection_response import HttrSignatureProjectionResponse
from ..server.server import Server


class HazardHttr:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardHttrWithRawResponse(client, server, auth)

    def hazard_batch_search_httr_pod_by_cichem_id(
        self,
        body: HttrPodBatchRequest | HttrPodBatchRequestDict,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HttrPodProjectionResponse]:
        """Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR POD records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_httr_pod_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_batch_search_httr_signature_by_cichem_id(
        self,
        body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HttrSignatureProjectionResponse]:
        """Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The
        'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase
                enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR signature records or wrapper object for cipher-httr-signature projection

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_httr_signature_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_list_httr_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> HttrPodListResponse:
        """Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.hazard_list_httr_pod(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_httr_signature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> HttrSignatureListResponse:
        """Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            self._with_raw_response.hazard_list_httr_signature(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_httr_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HttrPodProjectionResponse]:
        """Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR POD records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_httr_pod_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_httr_signature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[HttrSignatureProjectionResponse]:
        """Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-signature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR signature records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_httr_signature_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardHttrWithRawResponse:
        return self._with_raw_response


class AsyncHazardHttr:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardHttrWithRawResponse(client, server, auth)

    async def hazard_batch_search_httr_pod_by_cichem_id(
        self,
        body: HttrPodBatchRequest | HttrPodBatchRequestDict,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HttrPodProjectionResponse]:
        """Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR POD records

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_httr_pod_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_batch_search_httr_signature_by_cichem_id(
        self,
        body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HttrSignatureProjectionResponse]:
        """Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The
        'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase
                enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR signature records or wrapper object for cipher-httr-signature projection

        Raises:
            ApiError: Validation error Payload too large Request content type is not supported. Internal server error
                ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_httr_signature_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_list_httr_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> HttrPodListResponse:
        """Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.hazard_list_httr_pod(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_httr_signature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> HttrSignatureListResponse:
        """Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            await self._with_raw_response.hazard_list_httr_signature(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_httr_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HttrPodProjectionResponse]:
        """Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR POD records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_httr_pod_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_httr_signature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[HttrSignatureProjectionResponse]:
        """Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-signature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of HTTR signature records

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_httr_signature_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardHttrWithRawResponse:
        return self._with_raw_response


class HazardHttrWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_httr_pod_by_cichem_id(
        self,
        body: HttrPodBatchRequest | HttrPodBatchRequestDict,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrPodProjectionResponse], HazardBatchSearchHttrPodByCichemIdErrorBody]:
        """Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/httr/pod/search/by-cichem-id"),
            query_params=[param[HttrPodProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HttrPodBatchRequest | HttrPodBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HttrPodProjectionResponse]],
            error_mapper=hazard_batch_search_httr_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_httr_signature_by_cichem_id(
        self,
        body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrSignatureProjectionResponse], HazardBatchSearchHttrSignatureByCichemIdErrorBody]:
        """Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The
        'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase
                enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/httr/signature/search/by-cichem-id"),
            query_params=[param[HttrSignatureProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HttrSignatureBatchRequest | HttrSignatureBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HttrSignatureProjectionResponse]],
            error_mapper=hazard_batch_search_httr_signature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_httr_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[HttrPodListResponse, HazardListHttrPodErrorBody]:
        """Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/profiling/httr/pod"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[HttrPodListResponse],
            error_mapper=hazard_list_httr_pod_error_mapper,
            request_options=request_options,
        )

    def hazard_list_httr_signature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[HttrSignatureListResponse, HazardListHttrSignatureErrorBody]:
        """Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/profiling/httr/signature"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[HttrSignatureListResponse],
            error_mapper=hazard_list_httr_signature_error_mapper,
            request_options=request_options,
        )

    def hazard_search_httr_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrPodProjectionResponse], HazardSearchHttrPodByCichemIdErrorBody]:
        """Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HttrPodProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HttrPodProjectionResponse]],
            error_mapper=hazard_search_httr_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_httr_signature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrSignatureProjectionResponse], HazardSearchHttrSignatureByCichemIdErrorBody]:
        """Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-signature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HttrSignatureProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HttrSignatureProjectionResponse]],
            error_mapper=hazard_search_httr_signature_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardHttrWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_httr_pod_by_cichem_id(
        self,
        body: HttrPodBatchRequest | HttrPodBatchRequestDict,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrPodProjectionResponse], HazardBatchSearchHttrPodByCichemIdErrorBody]:
        """Returns HTTR POD records for a batch of Chemical Insights Unique Chemical IDs.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-pod. The uppercase enum
                name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/httr/pod/search/by-cichem-id"),
            query_params=[param[HttrPodProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HttrPodBatchRequest | HttrPodBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HttrPodProjectionResponse]],
            error_mapper=hazard_batch_search_httr_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_httr_signature_by_cichem_id(
        self,
        body: HttrSignatureBatchRequest | HttrSignatureBatchRequestDict,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrSignatureProjectionResponse], HazardBatchSearchHttrSignatureByCichemIdErrorBody]:
        """Returns HTTR signature records for a batch of Chemical Insights Unique Chemical IDs. The
        'cipher-httr-signature' projection returns a wrapper with signatures and celltype nodes.

        Args:
            body: Batch lookup request by cichem_id values
            projection: Response projection. Allowed values: detail (default) or cipher-httr-signature. The uppercase
                enum name CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/profiling/httr/signature/search/by-cichem-id"),
            query_params=[param[HttrSignatureProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[HttrSignatureBatchRequest | HttrSignatureBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HttrSignatureProjectionResponse]],
            error_mapper=hazard_batch_search_httr_signature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_httr_pod(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[HttrPodListResponse, HazardListHttrPodErrorBody]:
        """Returns full HTTR POD records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/profiling/httr/pod"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[HttrPodListResponse],
            error_mapper=hazard_list_httr_pod_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_httr_signature(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[HttrSignatureListResponse, HazardListHttrSignatureErrorBody]:
        """Returns full HTTR signature records ordered by cichem_id and id. total is the page size. Traversal is not a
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
            url_template=self._server.default("/hazard/profiling/httr/signature"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[HttrSignatureListResponse],
            error_mapper=hazard_list_httr_signature_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_httr_pod_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrPodProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrPodProjectionResponse], HazardSearchHttrPodByCichemIdErrorBody]:
        """Returns HTTR POD records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-pod. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/httr/pod/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HttrPodProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HttrPodProjectionResponse]],
            error_mapper=hazard_search_httr_pod_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_httr_signature_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: HttrSignatureProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[HttrSignatureProjectionResponse], HazardSearchHttrSignatureByCichemIdErrorBody]:
        """Returns HTTR signature records for one Chemical Insights Unique Chemical ID. Empty matches return empty list.

        Args:
            cichem_id: Chemical Insights Unique Chemical ID
            projection: Response projection: detail (default) or cipher-httr-signature. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/profiling/httr/signature/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[HttrSignatureProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HttrSignatureProjectionResponse]],
            error_mapper=hazard_search_httr_signature_by_cichem_id_error_mapper,
            request_options=request_options,
        )

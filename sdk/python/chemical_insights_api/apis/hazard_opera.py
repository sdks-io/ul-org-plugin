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
from ..errors.hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error import (
    HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody,
    hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
)
from ..errors.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error import (
    HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody,
    hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
)
from ..errors.hazard_list_opera_catmos_endpoint_error import (
    HazardListOperaCatmosEndpointErrorBody,
    hazard_list_opera_catmos_endpoint_error_mapper,
)
from ..errors.hazard_list_opera_cerapp_compara_endpoint_error import (
    HazardListOperaCerappComparaEndpointErrorBody,
    hazard_list_opera_cerapp_compara_endpoint_error_mapper,
)
from ..errors.hazard_search_opera_catmos_endpoint_by_cichem_id_error import (
    HazardSearchOperaCatmosEndpointByCichemIdErrorBody,
    hazard_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
)
from ..errors.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error import (
    HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody,
    hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
)
from ..models.enums.opera_catmos_endpoint_projection import OperaCatmosEndpointProjectionOrStr
from ..models.enums.opera_cerapp_compara_endpoint_projection import OperaCerappComparaEndpointProjectionOrStr
from ..models.opera_catmos_endpoint_batch_request import (
    OperaCatmosEndpointBatchRequest,
    OperaCatmosEndpointBatchRequestDict,
)
from ..models.opera_catmos_endpoint_list_response import OperaCatmosEndpointListResponse
from ..models.opera_cerapp_compara_endpoint_batch_request import (
    OperaCerappComparaEndpointBatchRequest,
    OperaCerappComparaEndpointBatchRequestDict,
)
from ..models.opera_cerapp_compara_endpoint_list_response import OperaCerappComparaEndpointListResponse
from ..models.unions.opera_catmos_endpoint_projection_response import OperaCatmosEndpointProjectionResponse
from ..models.unions.opera_cerapp_compara_endpoint_projection_response import (
    OperaCerappComparaEndpointProjectionResponse,
)
from ..server.server import Server


class HazardOpera:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardOperaWithRawResponse(client, server, auth)

    def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
        self,
        body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[OperaCatmosEndpointProjectionResponse]:
        """Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-catmos. Returns an
        empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CatMOS endpoint predictions for the given cichem_id values. Empty list when none found.

        Raises:
            ApiError: Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection.
                Request body exceeds the maximum allowed size. Request content type is not supported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[OperaCerappComparaEndpointProjectionResponse]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
        Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-compara.
        Returns an empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id values. Empty list when none
            found.

        Raises:
            ApiError: Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection.
                Request body exceeds the maximum allowed size. Request content type is not supported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    def hazard_list_opera_catmos_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> OperaCatmosEndpointListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            self._with_raw_response.hazard_list_opera_catmos_endpoint(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_list_opera_cerapp_compara_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> OperaCerappComparaEndpointListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            self._with_raw_response.hazard_list_opera_cerapp_compara_endpoint(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def hazard_search_opera_catmos_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[OperaCatmosEndpointProjectionResponse]:
        """Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional 'projection'
        query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CatMOS endpoint predictions for the given cichem_id. Empty list when not found.

        Raises:
            ApiError: Validation error — invalid projection. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_opera_catmos_endpoint_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[OperaCerappComparaEndpointProjectionResponse]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports optional
        'projection' query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id. Empty list when not found.

        Raises:
            ApiError: Validation error — invalid projection. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardOperaWithRawResponse:
        return self._with_raw_response


class AsyncHazardOpera:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardOperaWithRawResponse(client, server, auth)

    async def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
        self,
        body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[OperaCatmosEndpointProjectionResponse]:
        """Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-catmos. Returns an
        empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CatMOS endpoint predictions for the given cichem_id values. Empty list when none found.

        Raises:
            ApiError: Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection.
                Request body exceeds the maximum allowed size. Request content type is not supported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[OperaCerappComparaEndpointProjectionResponse]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
        Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-compara.
        Returns an empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id values. Empty list when none
            found.

        Raises:
            ApiError: Validation error — empty cichemIds list, batch size exceeds the maximum, or invalid projection.
                Request body exceeds the maximum allowed size. Request content type is not supported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
                body, projection=projection, request_options=request_options
            ),
        )

    async def hazard_list_opera_catmos_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> OperaCatmosEndpointListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            await self._with_raw_response.hazard_list_opera_catmos_endpoint(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_list_opera_cerapp_compara_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> OperaCerappComparaEndpointListResponse:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            await self._with_raw_response.hazard_list_opera_cerapp_compara_endpoint(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def hazard_search_opera_catmos_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[OperaCatmosEndpointProjectionResponse]:
        """Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional 'projection'
        query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CatMOS endpoint predictions for the given cichem_id. Empty list when not found.

        Raises:
            ApiError: Validation error — invalid projection. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_opera_catmos_endpoint_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[OperaCerappComparaEndpointProjectionResponse]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports optional
        'projection' query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            List of OPERA CERAPP/CoMPARA endpoint predictions for the given cichem_id. Empty list when not found.

        Raises:
            ApiError: Validation error — invalid projection. Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardOperaWithRawResponse:
        return self._with_raw_response


class HazardOperaWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
        self,
        body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCatmosEndpointProjectionResponse], HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody
    ]:
        """Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-catmos. Returns an
        empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/catmos/search/by-cichem-id"),
            query_params=[param[OperaCatmosEndpointProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[OperaCatmosEndpointProjectionResponse]],
            error_mapper=hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCerappComparaEndpointProjectionResponse],
        HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody,
    ]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
        Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-compara.
        Returns an empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/compara/search/by-cichem-id"),
            query_params=[param[OperaCerappComparaEndpointProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[OperaCerappComparaEndpointProjectionResponse]],
            error_mapper=hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_list_opera_catmos_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/hazard/models/catmos"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[OperaCatmosEndpointListResponse],
            error_mapper=hazard_list_opera_catmos_endpoint_error_mapper,
            request_options=request_options,
        )

    def hazard_list_opera_cerapp_compara_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/hazard/models/compara"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[OperaCerappComparaEndpointListResponse],
            error_mapper=hazard_list_opera_cerapp_compara_endpoint_error_mapper,
            request_options=request_options,
        )

    def hazard_search_opera_catmos_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardSearchOperaCatmosEndpointByCichemIdErrorBody]:
        """Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional 'projection'
        query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/catmos/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[OperaCatmosEndpointProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[OperaCatmosEndpointProjectionResponse]],
            error_mapper=hazard_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCerappComparaEndpointProjectionResponse], HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody
    ]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports optional
        'projection' query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/compara/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[OperaCerappComparaEndpointProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[OperaCerappComparaEndpointProjectionResponse]],
            error_mapper=hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardOperaWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_batch_search_opera_catmos_endpoint_by_cichem_id(
        self,
        body: OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCatmosEndpointProjectionResponse], HazardBatchSearchOperaCatmosEndpointByCichemIdErrorBody
    ]:
        """Returns all OPERA CatMOS endpoint prediction records for the provided list of cichem_id values. Supports
        optional 'projection' query parameter. Allowed projection values: detail (default), cipher-catmos. Returns an
        empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/catmos/search/by-cichem-id"),
            query_params=[param[OperaCatmosEndpointProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[OperaCatmosEndpointBatchRequest | OperaCatmosEndpointBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[OperaCatmosEndpointProjectionResponse]],
            error_mapper=hazard_batch_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        body: OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCerappComparaEndpointProjectionResponse],
        HazardBatchSearchOperaCerappComparaEndpointByCichemIdErrorBody,
    ]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the provided list of cichem_id values.
        Supports optional 'projection' query parameter. Allowed projection values: detail (default), cipher-compara.
        Returns an empty list when no records match (not an error).

        Args:
            body: Batch lookup request by cichem_id
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/hazard/models/compara/search/by-cichem-id"),
            query_params=[param[OperaCerappComparaEndpointProjectionOrStr | None]("projection", projection)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[OperaCerappComparaEndpointBatchRequest | OperaCerappComparaEndpointBatchRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[OperaCerappComparaEndpointProjectionResponse]],
            error_mapper=hazard_batch_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_opera_catmos_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[OperaCatmosEndpointListResponse, HazardListOperaCatmosEndpointErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/hazard/models/catmos"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[OperaCatmosEndpointListResponse],
            error_mapper=hazard_list_opera_catmos_endpoint_error_mapper,
            request_options=request_options,
        )

    async def hazard_list_opera_cerapp_compara_endpoint(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[OperaCerappComparaEndpointListResponse, HazardListOperaCerappComparaEndpointErrorBody]:
        """Returns full records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/hazard/models/compara"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[OperaCerappComparaEndpointListResponse],
            error_mapper=hazard_list_opera_cerapp_compara_endpoint_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_opera_catmos_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCatmosEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[OperaCatmosEndpointProjectionResponse], HazardSearchOperaCatmosEndpointByCichemIdErrorBody]:
        """Returns all OPERA CatMOS endpoint prediction records for the given cichem_id. Supports optional 'projection'
        query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-catmos: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-catmos. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/catmos/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[OperaCatmosEndpointProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[OperaCatmosEndpointProjectionResponse]],
            error_mapper=hazard_search_opera_catmos_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def hazard_search_opera_cerapp_compara_endpoint_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: OperaCerappComparaEndpointProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[OperaCerappComparaEndpointProjectionResponse], HazardSearchOperaCerappComparaEndpointByCichemIdErrorBody
    ]:
        """Returns all OPERA CERAPP/CoMPARA endpoint prediction records for the given cichem_id. Supports optional
        'projection' query parameter to control response shape:
        - detail (default): all fields including neighbor arrays
        - cipher-compara: optimized fields for Navigator UI (includes neighbor arrays)
        Returns an empty list when no records are found (not an error).

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Response projection. Allowed values: detail (default), cipher-compara. The uppercase enum name
                CIPHER_PROJECTION is also accepted for this query parameter, including surrounding whitespace.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/compara/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[OperaCerappComparaEndpointProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[OperaCerappComparaEndpointProjectionResponse]],
            error_mapper=hazard_search_opera_cerapp_compara_endpoint_by_cichem_id_error_mapper,
            request_options=request_options,
        )

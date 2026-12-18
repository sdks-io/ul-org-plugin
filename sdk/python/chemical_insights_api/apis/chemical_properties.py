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
from ..errors.chemical_list_property_error import ChemicalListPropertyErrorBody, chemical_list_property_error_mapper
from ..errors.chemical_search_property_by_cichem_id_error import (
    ChemicalSearchPropertyByCichemIdErrorBody,
    chemical_search_property_by_cichem_id_error_mapper,
)
from ..models.chemical_property_list_response import ChemicalPropertyListResponse
from ..models.enums.chemical_properties_projection import ChemicalPropertiesProjectionOrStr
from ..models.unions.chemical_property_projection_response import ChemicalPropertyProjectionResponse
from ..server.server import Server


class ChemicalProperties:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalPropertiesWithRawResponse(client, server, auth)

    def chemical_list_property(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalPropertyListResponse:
        """Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            self._with_raw_response.chemical_list_property(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def chemical_search_property_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalPropertiesProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ChemicalPropertyProjectionResponse]:
        """Returns the raw property records for the cichem_id when no projection is supplied. If
        projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records
        are found.

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows
                are returned.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Raw records or grouped aggregate response for the given cichem_id.

        Raises:
            ApiError: Validation error — cichem_id is blank or invalid, or projection is unsupported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_property_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ChemicalPropertiesWithRawResponse:
        return self._with_raw_response


class AsyncChemicalProperties:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalPropertiesWithRawResponse(client, server, auth)

    async def chemical_list_property(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalPropertyListResponse:
        """Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            await self._with_raw_response.chemical_list_property(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def chemical_search_property_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalPropertiesProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ChemicalPropertyProjectionResponse]:
        """Returns the raw property records for the cichem_id when no projection is supplied. If
        projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records
        are found.

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows
                are returned.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Raw records or grouped aggregate response for the given cichem_id.

        Raises:
            ApiError: Validation error — cichem_id is blank or invalid, or projection is unsupported. Unexpected server
                error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_property_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalPropertiesWithRawResponse:
        return self._with_raw_response


class ChemicalPropertiesWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_list_property(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalPropertyListResponse, ChemicalListPropertyErrorBody]:
        """Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/chemical/properties"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalPropertyListResponse],
            error_mapper=chemical_list_property_error_mapper,
            request_options=request_options,
        )

    def chemical_search_property_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalPropertiesProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ChemicalPropertyProjectionResponse], ChemicalSearchPropertyByCichemIdErrorBody]:
        """Returns the raw property records for the cichem_id when no projection is supplied. If
        projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records
        are found.

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows
                are returned.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/properties/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ChemicalPropertiesProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ChemicalPropertyProjectionResponse]],
            error_mapper=chemical_search_property_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalPropertiesWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_list_property(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalPropertyListResponse, ChemicalListPropertyErrorBody]:
        """Returns raw records ordered by cichem_id and id. total is the page size. Traversal is not a snapshot;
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
            url_template=self._server.default("/chemical/properties"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalPropertyListResponse],
            error_mapper=chemical_list_property_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_property_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalPropertiesProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ChemicalPropertyProjectionResponse], ChemicalSearchPropertyByCichemIdErrorBody]:
        """Returns the raw property records for the cichem_id when no projection is supplied. If
        projection=cipher-chem-props, returns grouped aggregate rows for each property name. Empty list when no records
        are found.

        Args:
            cichem_id: Chemical identifier (cichem_id)
            projection: Case-insensitive optional projection. Allowed value: cipher-chem-props. If omitted, the raw rows
                are returned.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/properties/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ChemicalPropertiesProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ChemicalPropertyProjectionResponse]],
            error_mapper=chemical_search_property_by_cichem_id_error_mapper,
            request_options=request_options,
        )

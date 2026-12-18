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
from ..errors.chemical_search_identifier_by_cichem_id_error import (
    ChemicalSearchIdentifierByCichemIdErrorBody,
    chemical_search_identifier_by_cichem_id_error_mapper,
)
from ..models.enums.chemical_identifier_projection import ChemicalIdentifierProjectionOrStr
from ..models.unions.chemical_identifier_response import ChemicalIdentifierResponse
from ..server.server import Server


class ChemicalIdentifiers:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalIdentifiersWithRawResponse(client, server, auth)

    def chemical_search_identifier_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalIdentifierProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[ChemicalIdentifierResponse]:
        """Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header
        (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName,
        typeDescription, value, url; displayInSynonymsList=true; sorted by value).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, header, synonyms.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_identifier_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ChemicalIdentifiersWithRawResponse:
        return self._with_raw_response


class AsyncChemicalIdentifiers:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalIdentifiersWithRawResponse(client, server, auth)

    async def chemical_search_identifier_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalIdentifierProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[ChemicalIdentifierResponse]:
        """Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header
        (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName,
        typeDescription, value, url; displayInSynonymsList=true; sorted by value).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, header, synonyms.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_identifier_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalIdentifiersWithRawResponse:
        return self._with_raw_response


class ChemicalIdentifiersWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_search_identifier_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalIdentifierProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ChemicalIdentifierResponse], ChemicalSearchIdentifierByCichemIdErrorBody]:
        """Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header
        (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName,
        typeDescription, value, url; displayInSynonymsList=true; sorted by value).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, header, synonyms.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/identifiers/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ChemicalIdentifierProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ChemicalIdentifierResponse]],
            error_mapper=chemical_search_identifier_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalIdentifiersWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_search_identifier_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: ChemicalIdentifierProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[ChemicalIdentifierResponse], ChemicalSearchIdentifierByCichemIdErrorBody]:
        """Returns identifier rows for a cichem id. Projection values are case-insensitive: full (all columns), header
        (typeName, typeDescription, value, url; displayInHeaderLinks=true; sorted by typeSortOrder), synonyms (typeName,
        typeDescription, value, url; displayInSynonymsList=true; sorted by value).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, header, synonyms.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/identifiers/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ChemicalIdentifierProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ChemicalIdentifierResponse]],
            error_mapper=chemical_search_identifier_by_cichem_id_error_mapper,
            request_options=request_options,
        )

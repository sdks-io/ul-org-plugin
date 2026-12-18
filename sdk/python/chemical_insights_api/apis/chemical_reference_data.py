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
    unwrap,
)
from ..errors.chemical_list_identifier_type_error import (
    ChemicalListIdentifierTypeErrorBody,
    chemical_list_identifier_type_error_mapper,
)
from ..errors.chemical_list_qc_level_error import ChemicalListQcLevelErrorBody, chemical_list_qc_level_error_mapper
from ..models.identifier_type_response import IdentifierTypeResponse
from ..models.qc_level_response import QcLevelResponse
from ..server.server import Server


class ChemicalReferenceData:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalReferenceDataWithRawResponse(client, server, auth)

    def chemical_list_identifier_type(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[IdentifierTypeResponse]:
        """Returns all records from mv_identifier_types ordered by id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows exist.

        Raises:
            ApiError: Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.chemical_list_identifier_type(request_options=request_options))

    def chemical_list_qc_level(self, *, request_options: RequestOptionsOrDict | None = None) -> list[QcLevelResponse]:
        """Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns 200 with empty array when no rows exist.

        Raises:
            ApiError: Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.chemical_list_qc_level(request_options=request_options))

    @property
    def with_raw_response(self) -> ChemicalReferenceDataWithRawResponse:
        return self._with_raw_response


class AsyncChemicalReferenceData:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalReferenceDataWithRawResponse(client, server, auth)

    async def chemical_list_identifier_type(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[IdentifierTypeResponse]:
        """Returns all records from mv_identifier_types ordered by id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows exist.

        Raises:
            ApiError: Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.chemical_list_identifier_type(request_options=request_options))

    async def chemical_list_qc_level(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[QcLevelResponse]:
        """Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns 200 with empty array when no rows exist.

        Raises:
            ApiError: Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.chemical_list_qc_level(request_options=request_options))

    @property
    def with_raw_response(self) -> AsyncChemicalReferenceDataWithRawResponse:
        return self._with_raw_response


class ChemicalReferenceDataWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_list_identifier_type(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[IdentifierTypeResponse], ChemicalListIdentifierTypeErrorBody]:
        """Returns all records from mv_identifier_types ordered by id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/identifier-types"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[IdentifierTypeResponse]],
            error_mapper=chemical_list_identifier_type_error_mapper,
            request_options=request_options,
        )

    def chemical_list_qc_level(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[QcLevelResponse], ChemicalListQcLevelErrorBody]:
        """Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/qc-level"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[QcLevelResponse]],
            error_mapper=chemical_list_qc_level_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalReferenceDataWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_list_identifier_type(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[IdentifierTypeResponse], ChemicalListIdentifierTypeErrorBody]:
        """Returns all records from mv_identifier_types ordered by id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/identifier-types"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[IdentifierTypeResponse]],
            error_mapper=chemical_list_identifier_type_error_mapper,
            request_options=request_options,
        )

    async def chemical_list_qc_level(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[QcLevelResponse], ChemicalListQcLevelErrorBody]:
        """Returns all records from mv_qc_levels ordered by weight ascending, then id ascending.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/qc-level"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[QcLevelResponse]],
            error_mapper=chemical_list_qc_level_error_mapper,
            request_options=request_options,
        )

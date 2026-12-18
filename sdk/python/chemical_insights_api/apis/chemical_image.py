from __future__ import annotations

from ..core import (
    ApiResult,
    AsyncFileResponse,
    AsyncRawClient,
    AsyncRequestOptionsOrDict,
    BaseRawResponse,
    FileResponse,
    RawClient,
    RequestOptionsOrDict,
    async_file_decoder,
    file_decoder,
    param,
    unwrap,
)
from ..errors.chemical_get_image_by_cichem_id_error import (
    ChemicalGetImageByCichemIdErrorBody,
    chemical_get_image_by_cichem_id_error_mapper,
)
from ..models.enums.image_type import ImageTypeOrStr
from ..server.server import Server


class ChemicalImage:
    def __init__(self, client: RawClient, server: Server) -> None:
        self._with_raw_response = ChemicalImageWithRawResponse(client, server)

    def chemical_get_image_by_cichem_id(
        self,
        cichem_id: str,
        *,
        type_: ImageTypeOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> FileResponse:
        """Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

        Args:
            cichem_id: Chemical Insights Chemical id
            type_: Case-insensitive image type. Allowed values: png, svg.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Chemical structure image

        Raises:
            ApiError: Invalid request parameter Chemical not found SMILES not available for this chemical Image
                rendering failure ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_get_image_by_cichem_id(
                cichem_id, type_=type_, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ChemicalImageWithRawResponse:
        return self._with_raw_response


class AsyncChemicalImage:
    def __init__(self, client: AsyncRawClient, server: Server) -> None:
        self._with_raw_response = AsyncChemicalImageWithRawResponse(client, server)

    async def chemical_get_image_by_cichem_id(
        self,
        cichem_id: str,
        *,
        type_: ImageTypeOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> AsyncFileResponse:
        """Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

        Args:
            cichem_id: Chemical Insights Chemical id
            type_: Case-insensitive image type. Allowed values: png, svg.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Chemical structure image

        Raises:
            ApiError: Invalid request parameter Chemical not found SMILES not available for this chemical Image
                rendering failure ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_get_image_by_cichem_id(
                cichem_id, type_=type_, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalImageWithRawResponse:
        return self._with_raw_response


class ChemicalImageWithRawResponse(BaseRawResponse[RawClient, Server]):
    def chemical_get_image_by_cichem_id(
        self,
        cichem_id: str,
        *,
        type_: ImageTypeOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[FileResponse, ChemicalGetImageByCichemIdErrorBody]:
        """Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

        Args:
            cichem_id: Chemical Insights Chemical id
            type_: Case-insensitive image type. Allowed values: png, svg.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the body unread or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/image/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ImageTypeOrStr | None]("type", type_)],
            decoder=file_decoder,
            error_mapper=chemical_get_image_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalImageWithRawResponse(BaseRawResponse[AsyncRawClient, Server]):
    async def chemical_get_image_by_cichem_id(
        self,
        cichem_id: str,
        *,
        type_: ImageTypeOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[AsyncFileResponse, ChemicalGetImageByCichemIdErrorBody]:
        """Returns a PNG or SVG image of the chemical structure rendered from the SMILES string for the given cichem_id.

        Args:
            cichem_id: Chemical Insights Chemical id
            type_: Case-insensitive image type. Allowed values: png, svg.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the body unread or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/image/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[ImageTypeOrStr | None]("type", type_)],
            decoder=async_file_decoder,
            error_mapper=chemical_get_image_by_cichem_id_error_mapper,
            request_options=request_options,
        )

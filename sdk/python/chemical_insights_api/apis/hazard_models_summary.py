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
from ..errors.hazard_search_models_exec_summary_by_cichem_id_error import (
    HazardSearchModelsExecSummaryByCichemIdErrorBody,
    hazard_search_models_exec_summary_by_cichem_id_error_mapper,
)
from ..models.models_exec_summary_response import ModelsExecSummaryResponse
from ..server.server import Server


class HazardModelsSummary:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = HazardModelsSummaryWithRawResponse(client, server, auth)

    def hazard_search_models_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[ModelsExecSummaryResponse]:
        """Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification
        for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA,
        OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable
        (structure-based models) result is found, otherwise 0.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Hazard models executive summary (always returns 5 rows)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.hazard_search_models_exec_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> HazardModelsSummaryWithRawResponse:
        return self._with_raw_response


class AsyncHazardModelsSummary:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncHazardModelsSummaryWithRawResponse(client, server, auth)

    async def hazard_search_models_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[ModelsExecSummaryResponse]:
        """Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification
        for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA,
        OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable
        (structure-based models) result is found, otherwise 0.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Hazard models executive summary (always returns 5 rows)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.hazard_search_models_exec_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncHazardModelsSummaryWithRawResponse:
        return self._with_raw_response


class HazardModelsSummaryWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def hazard_search_models_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[ModelsExecSummaryResponse], HazardSearchModelsExecSummaryByCichemIdErrorBody]:
        """Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification
        for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA,
        OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable
        (structure-based models) result is found, otherwise 0.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/exec-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ModelsExecSummaryResponse]],
            error_mapper=hazard_search_models_exec_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncHazardModelsSummaryWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def hazard_search_models_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[ModelsExecSummaryResponse], HazardSearchModelsExecSummaryByCichemIdErrorBody]:
        """Returns a fixed-shape executive summary (always 5 rows) indicating data presence and result classification
        for the following hazard models: ToxCast AR pathway model 2017, ToxCast ER pathway model 2017, OPERA COMPARA,
        OPERA CERAPP, and OPERA CATMoS. Each row's 'present' is 1 when a positive (bioactivity models) or reliable
        (structure-based models) result is found, otherwise 0.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/hazard/models/exec-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ModelsExecSummaryResponse]],
            error_mapper=hazard_search_models_exec_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

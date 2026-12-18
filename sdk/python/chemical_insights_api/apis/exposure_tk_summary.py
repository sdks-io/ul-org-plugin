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
from ..errors.exposure_list_tk_exec_summary_error import (
    ExposureListTkExecSummaryErrorBody,
    exposure_list_tk_exec_summary_error_mapper,
)
from ..errors.exposure_search_tk_exec_summary_by_cichem_id_error import (
    ExposureSearchTkExecSummaryByCichemIdErrorBody,
    exposure_search_tk_exec_summary_by_cichem_id_error_mapper,
)
from ..models.httk_metrics_response import HttkMetricsResponse
from ..models.tk_exec_summary_response import TkExecSummaryResponse
from ..server.server import Server


class ExposureTkSummary:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureTkSummaryWithRawResponse(client, server, auth)

    def exposure_list_tk_exec_summary(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[HttkMetricsResponse]:
        """Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human
        and animal), and HTTK measurements (measured and predicted).

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Metrics data retrieved successfully

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.exposure_list_tk_exec_summary(request_options=request_options))

    def exposure_search_tk_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[TkExecSummaryResponse]:
        """Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks
        existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            TK data availability summary (always returns 5 rows)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_tk_exec_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ExposureTkSummaryWithRawResponse:
        return self._with_raw_response


class AsyncExposureTkSummary:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureTkSummaryWithRawResponse(client, server, auth)

    async def exposure_list_tk_exec_summary(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[HttkMetricsResponse]:
        """Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human
        and animal), and HTTK measurements (measured and predicted).

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Metrics data retrieved successfully

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.exposure_list_tk_exec_summary(request_options=request_options))

    async def exposure_search_tk_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[TkExecSummaryResponse]:
        """Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks
        existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            TK data availability summary (always returns 5 rows)

        Raises:
            ApiError: Invalid request parameters Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_tk_exec_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureTkSummaryWithRawResponse:
        return self._with_raw_response


class ExposureTkSummaryWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_list_tk_exec_summary(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[HttkMetricsResponse], ExposureListTkExecSummaryErrorBody]:
        """Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human
        and animal), and HTTK measurements (measured and predicted).

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/tk/exec-summary"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[HttkMetricsResponse]],
            error_mapper=exposure_list_tk_exec_summary_error_mapper,
            request_options=request_options,
        )

    def exposure_search_tk_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[TkExecSummaryResponse], ExposureSearchTkExecSummaryByCichemIdErrorBody]:
        """Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks
        existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[TkExecSummaryResponse]],
            error_mapper=exposure_search_tk_exec_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureTkSummaryWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_list_tk_exec_summary(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[HttkMetricsResponse], ExposureListTkExecSummaryErrorBody]:
        """Returns aggregated metrics across HTTK and IVIVE data including unique chemical counts, in-vivo data (human
        and animal), and HTTK measurements (measured and predicted).

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/tk/exec-summary"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[HttkMetricsResponse]],
            error_mapper=exposure_list_tk_exec_summary_error_mapper,
            request_options=request_options,
        )

    async def exposure_search_tk_exec_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[TkExecSummaryResponse], ExposureSearchTkExecSummaryByCichemIdErrorBody]:
        """Returns a summary of TK data availability for a specific chemical identifier across multiple tables. Checks
        existence in mv_chemicals, mv_httk, mv_invivo (human), mv_invivo (non-human), and mv_ivive tables.

        Args:
            cichem_id: Chemical identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/ivive/tk/exec-summary/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[TkExecSummaryResponse]],
            error_mapper=exposure_search_tk_exec_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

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
from ..errors.exposure_search_use_summary_by_cichem_id_error import (
    ExposureSearchUseSummaryByCichemIdErrorBody,
    exposure_search_use_summary_by_cichem_id_error_mapper,
)
from ..models.use_summary_response import UseSummaryResponse
from ..server.server import Server


class ExposureUseSummary:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureUseSummaryWithRawResponse(client, server, auth)

    def exposure_search_use_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[UseSummaryResponse]:
        """Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals
        Identifier. The summary includes aggregated counts across multiple data sources:
        - Product Use Categories
        - CDR Consumer Categories
        - CDR NAICS Codes
        - Products
        - Reported Functions
        - Predicted Functions (probability > 0.9)
        - List Presence Keywords

        Results are ordered by display_order for consistent UI presentation.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Executive summary statistics. Returns 200 with an array of category counts (may include zero counts).

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.exposure_search_use_summary_by_cichem_id(cichem_id, request_options=request_options)
        )

    @property
    def with_raw_response(self) -> ExposureUseSummaryWithRawResponse:
        return self._with_raw_response


class AsyncExposureUseSummary:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureUseSummaryWithRawResponse(client, server, auth)

    async def exposure_search_use_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[UseSummaryResponse]:
        """Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals
        Identifier. The summary includes aggregated counts across multiple data sources:
        - Product Use Categories
        - CDR Consumer Categories
        - CDR NAICS Codes
        - Products
        - Reported Functions
        - Predicted Functions (probability > 0.9)
        - List Presence Keywords

        Results are ordered by display_order for consistent UI presentation.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Executive summary statistics. Returns 200 with an array of category counts (may include zero counts).

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.exposure_search_use_summary_by_cichem_id(
                cichem_id, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncExposureUseSummaryWithRawResponse:
        return self._with_raw_response


class ExposureUseSummaryWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def exposure_search_use_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[UseSummaryResponse], ExposureSearchUseSummaryByCichemIdErrorBody]:
        """Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals
        Identifier. The summary includes aggregated counts across multiple data sources:
        - Product Use Categories
        - CDR Consumer Categories
        - CDR NAICS Codes
        - Products
        - Reported Functions
        - Predicted Functions (probability > 0.9)
        - List Presence Keywords

        Results are ordered by display_order for consistent UI presentation.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[UseSummaryResponse]],
            error_mapper=exposure_search_use_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )


class AsyncExposureUseSummaryWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def exposure_search_use_summary_by_cichem_id(
        self, cichem_id: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[UseSummaryResponse], ExposureSearchUseSummaryByCichemIdErrorBody]:
        """Returns an executive summary of exposure-use data for a given Chemical Insights Registry of Chemicals
        Identifier. The summary includes aggregated counts across multiple data sources:
        - Product Use Categories
        - CDR Consumer Categories
        - CDR NAICS Codes
        - Products
        - Reported Functions
        - Predicted Functions (probability > 0.9)
        - List Presence Keywords

        Results are ordered by display_order for consistent UI presentation.

        Args:
            cichem_id: Chemical Insights Registry of Chemicals Identifier
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/use/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[UseSummaryResponse]],
            error_mapper=exposure_search_use_summary_by_cichem_id_error_mapper,
            request_options=request_options,
        )

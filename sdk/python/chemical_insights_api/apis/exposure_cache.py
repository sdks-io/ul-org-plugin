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
from ..errors.get_exposure_cache_statuses_error import (
    GetExposureCacheStatusesErrorBody,
    get_exposure_cache_statuses_error_mapper,
)
from ..errors.get_exposure_card_snapshot_error import (
    GetExposureCardSnapshotErrorBody,
    get_exposure_card_snapshot_error_mapper,
)
from ..models.cache_status_response import CacheStatusResponse
from ..models.exposure_card_response import ExposureCardResponse
from ..server.server import Server


class ExposureCache:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ExposureCacheWithRawResponse(client, server, auth)

    def get_exposure_cache_statuses(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[CacheStatusResponse]:
        """Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure cache status list.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.get_exposure_cache_statuses(request_options=request_options))

    def get_exposure_card_snapshot(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[ExposureCardResponse]:
        """Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values.
        During refresh the endpoint returns an empty array.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure card snapshot. Returns an empty array while the cache is loading or not yet ready.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.get_exposure_card_snapshot(request_options=request_options))

    @property
    def with_raw_response(self) -> ExposureCacheWithRawResponse:
        return self._with_raw_response


class AsyncExposureCache:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncExposureCacheWithRawResponse(client, server, auth)

    async def get_exposure_cache_statuses(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[CacheStatusResponse]:
        """Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure cache status list.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.get_exposure_cache_statuses(request_options=request_options))

    async def get_exposure_card_snapshot(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[ExposureCardResponse]:
        """Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values.
        During refresh the endpoint returns an empty array.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Exposure card snapshot. Returns an empty array while the cache is loading or not yet ready.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.get_exposure_card_snapshot(request_options=request_options))

    @property
    def with_raw_response(self) -> AsyncExposureCacheWithRawResponse:
        return self._with_raw_response


class ExposureCacheWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def get_exposure_cache_statuses(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[CacheStatusResponse], GetExposureCacheStatusesErrorBody]:
        """Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/caches"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[CacheStatusResponse]],
            error_mapper=get_exposure_cache_statuses_error_mapper,
            request_options=request_options,
        )

    def get_exposure_card_snapshot(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[ExposureCardResponse], GetExposureCardSnapshotErrorBody]:
        """Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values.
        During refresh the endpoint returns an empty array.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure"),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ExposureCardResponse]],
            error_mapper=get_exposure_card_snapshot_error_mapper,
            request_options=request_options,
        )


class AsyncExposureCacheWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def get_exposure_cache_statuses(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[CacheStatusResponse], GetExposureCacheStatusesErrorBody]:
        """Returns the list of exposure cache names, statuses, and last successful refresh timestamps.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure/caches"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[CacheStatusResponse]],
            error_mapper=get_exposure_cache_statuses_error_mapper,
            request_options=request_options,
        )

    async def get_exposure_card_snapshot(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[ExposureCardResponse], GetExposureCardSnapshotErrorBody]:
        """Returns the current exposure card cache snapshot with per-source cichemCount and global totalCount values.
        During refresh the endpoint returns an empty array.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/exposure"),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ExposureCardResponse]],
            error_mapper=get_exposure_card_snapshot_error_mapper,
            request_options=request_options,
        )

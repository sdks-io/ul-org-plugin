from __future__ import annotations

from uuid import UUID, uuid4

from ..core import (
    ApiResult,
    AsyncRawClient,
    AsyncRequestOptionsOrDict,
    BaseRawResponse,
    RawClient,
    RequestOptionsOrDict,
    async_json_decoder,
    json_body,
    json_decoder,
    param,
    unwrap,
)
from ..errors.request_api_key_error import RequestApiKeyErrorBody, request_api_key_error_mapper
from ..models.api_key_request import ApiKeyRequest, ApiKeyRequestDict
from ..models.api_key_request_response import ApiKeyRequestResponse
from ..server.server import Server


class PlatformApiKeys:
    def __init__(self, client: RawClient, server: Server) -> None:
        self._with_raw_response = PlatformApiKeysWithRawResponse(client, server)

    def request_api_key(
        self, body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiKeyRequestResponse:
        """Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves
        it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint
        does not require an API key.

        Args:
            body: Requester details.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Request recorded.

        Raises:
            ApiError: Validation error — email, name or organization is blank, longer than 100 characters, or the email
                is invalid. Conflict — a request already exists for this email address. Request body exceeds the maximum
                allowed size. Request content type is not supported. Internal server error ``error`` is ``ProblemDetail
                | RawError``."""
        return unwrap(self._with_raw_response.request_api_key(body, request_options=request_options))

    @property
    def with_raw_response(self) -> PlatformApiKeysWithRawResponse:
        return self._with_raw_response


class AsyncPlatformApiKeys:
    def __init__(self, client: AsyncRawClient, server: Server) -> None:
        self._with_raw_response = AsyncPlatformApiKeysWithRawResponse(client, server)

    async def request_api_key(
        self, body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiKeyRequestResponse:
        """Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves
        it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint
        does not require an API key.

        Args:
            body: Requester details.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Request recorded.

        Raises:
            ApiError: Validation error — email, name or organization is blank, longer than 100 characters, or the email
                is invalid. Conflict — a request already exists for this email address. Request body exceeds the maximum
                allowed size. Request content type is not supported. Internal server error ``error`` is ``ProblemDetail
                | RawError``."""
        return unwrap(await self._with_raw_response.request_api_key(body, request_options=request_options))

    @property
    def with_raw_response(self) -> AsyncPlatformApiKeysWithRawResponse:
        return self._with_raw_response


class PlatformApiKeysWithRawResponse(BaseRawResponse[RawClient, Server]):
    def request_api_key(
        self, body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ApiKeyRequestResponse, RequestApiKeyErrorBody]:
        """Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves
        it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint
        does not require an API key.

        Args:
            body: Requester details.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/apikey/request"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ApiKeyRequest | ApiKeyRequestDict](body),
            decoder=json_decoder[ApiKeyRequestResponse],
            error_mapper=request_api_key_error_mapper,
            request_options=request_options,
        )


class AsyncPlatformApiKeysWithRawResponse(BaseRawResponse[AsyncRawClient, Server]):
    async def request_api_key(
        self, body: ApiKeyRequest | ApiKeyRequestDict, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ApiKeyRequestResponse, RequestApiKeyErrorBody]:
        """Records a request in ci_api.api_keys with status submitted. An administrator reviews the request and approves
        it. The key is never returned by this endpoint. Only one request is accepted per email address. This endpoint
        does not require an API key.

        Args:
            body: Requester details.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/apikey/request"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ApiKeyRequest | ApiKeyRequestDict](body),
            decoder=async_json_decoder[ApiKeyRequestResponse],
            error_mapper=request_api_key_error_mapper,
            request_options=request_options,
        )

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
from ..errors.create_columns_error import CreateColumnsErrorBody, create_columns_error_mapper
from ..errors.create_grid_error import CreateGridErrorBody, create_grid_error_mapper
from ..errors.get_all_help_content_error import GetAllHelpContentErrorBody, get_all_help_content_error_mapper
from ..errors.get_all_link_specs_error import GetAllLinkSpecsErrorBody, get_all_link_specs_error_mapper
from ..errors.get_by_grid_key_error import GetByGridKeyErrorBody, get_by_grid_key_error_mapper
from ..models.grid_column_config_request import GridColumnConfigRequest, GridColumnConfigRequestDict
from ..models.grid_column_created_response import GridColumnCreatedResponse
from ..models.grid_config_request import GridConfigRequest, GridConfigRequestDict
from ..models.grid_config_response import GridConfigResponse
from ..models.help_content_response import HelpContentResponse
from ..models.link_spec_response import LinkSpecResponse
from ..server.server import Server


class PlatformUiConfig:
    def __init__(self, client: RawClient, server: Server) -> None:
        self._with_raw_response = PlatformUiConfigWithRawResponse(client, server)

    def create_columns(
        self,
        grid_key: str,
        body: list[GridColumnConfigRequest | GridColumnConfigRequestDict],
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[GridColumnCreatedResponse]:
        """Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column
        definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and
        rowGroupIndex must be unique within the submitted array and across existing columns.

        Args:
            grid_key: Unique logical identifier for the parent grid.
            body: Non-empty array of column definitions to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            All columns created successfully.

        Raises:
            ApiError: Validation error — array is empty, required fields missing, or invalid values. Grid not found —
                the specified gridKey does not exist. Conflict — fieldName, displayOrder, or rowGroupIndex already
                exists in this grid or is duplicated within the request. Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(self._with_raw_response.create_columns(grid_key, body, request_options=request_options))

    def create_grid(
        self, body: GridConfigRequest | GridConfigRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> GridConfigResponse:
        """Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

        Args:
            body: Grid configuration to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Grid created successfully.

        Raises:
            ApiError: Validation error — required fields missing or invalid values. Conflict — a grid with the same
                gridKey already exists. Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.create_grid(body, request_options=request_options))

    def get_all_help_content(self, *, request_options: RequestOptionsOrDict | None = None) -> list[HelpContentResponse]:
        """Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at
        startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns all help content records, or an empty array when none are configured.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.get_all_help_content(request_options=request_options))

    def get_all_link_specs(self, *, request_options: RequestOptionsOrDict | None = None) -> list[LinkSpecResponse]:
        """Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active =
        true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty
        array when no active records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns active link specs ordered by linkKey, or an empty array when none are active.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.get_all_link_specs(request_options=request_options))

    def get_by_grid_key(
        self, grid_key: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> GridConfigResponse:
        """Returns the grid configuration including ordered active column definitions for the given unique grid key.
        Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is
        set, the detail grid is loaded and included one level deep.

        Args:
            grid_key: Unique logical identifier for the grid (ui_grid.grid_key).
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns the grid config, or an empty body when no active grid matches the key.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.get_by_grid_key(grid_key, request_options=request_options))

    @property
    def with_raw_response(self) -> PlatformUiConfigWithRawResponse:
        return self._with_raw_response


class AsyncPlatformUiConfig:
    def __init__(self, client: AsyncRawClient, server: Server) -> None:
        self._with_raw_response = AsyncPlatformUiConfigWithRawResponse(client, server)

    async def create_columns(
        self,
        grid_key: str,
        body: list[GridColumnConfigRequest | GridColumnConfigRequestDict],
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[GridColumnCreatedResponse]:
        """Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column
        definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and
        rowGroupIndex must be unique within the submitted array and across existing columns.

        Args:
            grid_key: Unique logical identifier for the parent grid.
            body: Non-empty array of column definitions to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            All columns created successfully.

        Raises:
            ApiError: Validation error — array is empty, required fields missing, or invalid values. Grid not found —
                the specified gridKey does not exist. Conflict — fieldName, displayOrder, or rowGroupIndex already
                exists in this grid or is duplicated within the request. Request body exceeds the maximum allowed size.
                Request content type is not supported. Internal server error ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(await self._with_raw_response.create_columns(grid_key, body, request_options=request_options))

    async def create_grid(
        self,
        body: GridConfigRequest | GridConfigRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> GridConfigResponse:
        """Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

        Args:
            body: Grid configuration to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Grid created successfully.

        Raises:
            ApiError: Validation error — required fields missing or invalid values. Conflict — a grid with the same
                gridKey already exists. Request body exceeds the maximum allowed size. Request content type is not
                supported. Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.create_grid(body, request_options=request_options))

    async def get_all_help_content(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[HelpContentResponse]:
        """Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at
        startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns all help content records, or an empty array when none are configured.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.get_all_help_content(request_options=request_options))

    async def get_all_link_specs(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[LinkSpecResponse]:
        """Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active =
        true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty
        array when no active records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns active link specs ordered by linkKey, or an empty array when none are active.

        Raises:
            ApiError: Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.get_all_link_specs(request_options=request_options))

    async def get_by_grid_key(
        self, grid_key: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> GridConfigResponse:
        """Returns the grid configuration including ordered active column definitions for the given unique grid key.
        Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is
        set, the detail grid is loaded and included one level deep.

        Args:
            grid_key: Unique logical identifier for the grid (ui_grid.grid_key).
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Successful response. Returns the grid config, or an empty body when no active grid matches the key.

        Raises:
            ApiError: Validation error Internal server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.get_by_grid_key(grid_key, request_options=request_options))

    @property
    def with_raw_response(self) -> AsyncPlatformUiConfigWithRawResponse:
        return self._with_raw_response


class PlatformUiConfigWithRawResponse(BaseRawResponse[RawClient, Server]):
    def create_columns(
        self,
        grid_key: str,
        body: list[GridColumnConfigRequest | GridColumnConfigRequestDict],
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[GridColumnCreatedResponse], CreateColumnsErrorBody]:
        """Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column
        definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and
        rowGroupIndex must be unique within the submitted array and across existing columns.

        Args:
            grid_key: Unique logical identifier for the parent grid.
            body: Non-empty array of column definitions to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/ui-config/grid/{gridKey}/columns"),
            path_params=[param[str]("gridKey", grid_key)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[list[GridColumnConfigRequest | GridColumnConfigRequestDict]](body),
            decoder=json_decoder[list[GridColumnCreatedResponse]],
            error_mapper=create_columns_error_mapper,
            request_options=request_options,
        )

    def create_grid(
        self, body: GridConfigRequest | GridConfigRequestDict, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[GridConfigResponse, CreateGridErrorBody]:
        """Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

        Args:
            body: Grid configuration to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/ui-config/grid"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[GridConfigRequest | GridConfigRequestDict](body),
            decoder=json_decoder[GridConfigResponse],
            error_mapper=create_grid_error_mapper,
            request_options=request_options,
        )

    def get_all_help_content(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[HelpContentResponse], GetAllHelpContentErrorBody]:
        """Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at
        startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/help-content"),
            decoder=json_decoder[list[HelpContentResponse]],
            error_mapper=get_all_help_content_error_mapper,
            request_options=request_options,
        )

    def get_all_link_specs(
        self, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[LinkSpecResponse], GetAllLinkSpecsErrorBody]:
        """Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active =
        true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty
        array when no active records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/link-specs"),
            decoder=json_decoder[list[LinkSpecResponse]],
            error_mapper=get_all_link_specs_error_mapper,
            request_options=request_options,
        )

    def get_by_grid_key(
        self, grid_key: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[GridConfigResponse, GetByGridKeyErrorBody]:
        """Returns the grid configuration including ordered active column definitions for the given unique grid key.
        Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is
        set, the detail grid is loaded and included one level deep.

        Args:
            grid_key: Unique logical identifier for the grid (ui_grid.grid_key).
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/grid/search/by-grid-key/{gridKey}"),
            path_params=[param[str]("gridKey", grid_key)],
            decoder=json_decoder[GridConfigResponse],
            error_mapper=get_by_grid_key_error_mapper,
            request_options=request_options,
        )


class AsyncPlatformUiConfigWithRawResponse(BaseRawResponse[AsyncRawClient, Server]):
    async def create_columns(
        self,
        grid_key: str,
        body: list[GridColumnConfigRequest | GridColumnConfigRequestDict],
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[GridColumnCreatedResponse], CreateColumnsErrorBody]:
        """Creates column definitions in ui.ui_grid_column for the given grid. Accepts a non-empty array of column
        definitions. All columns are validated before any are inserted (all-or-nothing). fieldName, displayOrder, and
        rowGroupIndex must be unique within the submitted array and across existing columns.

        Args:
            grid_key: Unique logical identifier for the parent grid.
            body: Non-empty array of column definitions to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/ui-config/grid/{gridKey}/columns"),
            path_params=[param[str]("gridKey", grid_key)],
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[list[GridColumnConfigRequest | GridColumnConfigRequestDict]](body),
            decoder=async_json_decoder[list[GridColumnCreatedResponse]],
            error_mapper=create_columns_error_mapper,
            request_options=request_options,
        )

    async def create_grid(
        self,
        body: GridConfigRequest | GridConfigRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[GridConfigResponse, CreateGridErrorBody]:
        """Creates a new grid record in ui.ui_grid. Returns the created grid with an empty columns list.

        Args:
            body: Grid configuration to create.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/ui-config/grid"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[GridConfigRequest | GridConfigRequestDict](body),
            decoder=async_json_decoder[GridConfigResponse],
            error_mapper=create_grid_error_mapper,
            request_options=request_options,
        )

    async def get_all_help_content(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[HelpContentResponse], GetAllHelpContentErrorBody]:
        """Returns all help content records from ui.ui_help_content, ordered by lookup_key. The frontend loads this at
        startup and resolves tooltip or panel help by lookupKey. Returns an empty array when no records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/help-content"),
            decoder=async_json_decoder[list[HelpContentResponse]],
            error_mapper=get_all_help_content_error_mapper,
            request_options=request_options,
        )

    async def get_all_link_specs(
        self, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[LinkSpecResponse], GetAllLinkSpecsErrorBody]:
        """Returns all active link specifications from ui.ui_link_spec, ordered by link_key. Only rows where is_active =
        true are returned. The frontend loads this at startup and resolves link behavior by linkKey. Returns an empty
        array when no active records are configured.

        Args:
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/link-specs"),
            decoder=async_json_decoder[list[LinkSpecResponse]],
            error_mapper=get_all_link_specs_error_mapper,
            request_options=request_options,
        )

    async def get_by_grid_key(
        self, grid_key: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[GridConfigResponse, GetByGridKeyErrorBody]:
        """Returns the grid configuration including ordered active column definitions for the given unique grid key.
        Only active grids and active columns are returned. Columns are ordered by display order. When detailGridKey is
        set, the detail grid is loaded and included one level deep.

        Args:
            grid_key: Unique logical identifier for the grid (ui_grid.grid_key).
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/ui-config/grid/search/by-grid-key/{gridKey}"),
            path_params=[param[str]("gridKey", grid_key)],
            decoder=async_json_decoder[GridConfigResponse],
            error_mapper=get_by_grid_key_error_mapper,
            request_options=request_options,
        )

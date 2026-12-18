from __future__ import annotations

from uuid import UUID, uuid4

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
    json_body,
    json_decoder,
    param,
    unwrap,
)
from ..errors.chemical_batch_search_collection_by_id_error import (
    ChemicalBatchSearchCollectionByIdErrorBody,
    chemical_batch_search_collection_by_id_error_mapper,
)
from ..errors.chemical_batch_search_collection_by_name_error import (
    ChemicalBatchSearchCollectionByNameErrorBody,
    chemical_batch_search_collection_by_name_error_mapper,
)
from ..errors.chemical_batch_search_collection_chemical_by_collection_groups_error import (
    ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody,
    chemical_batch_search_collection_chemical_by_collection_groups_error_mapper,
)
from ..errors.chemical_get_collection_by_id_error import (
    ChemicalGetCollectionByIdErrorBody,
    chemical_get_collection_by_id_error_mapper,
)
from ..errors.chemical_list_collection_chemical_error import (
    ChemicalListCollectionChemicalErrorBody,
    chemical_list_collection_chemical_error_mapper,
)
from ..errors.chemical_list_collection_error import (
    ChemicalListCollectionErrorBody,
    chemical_list_collection_error_mapper,
)
from ..errors.chemical_search_collection_by_name_error import (
    ChemicalSearchCollectionByNameErrorBody,
    chemical_search_collection_by_name_error_mapper,
)
from ..errors.chemical_search_collection_chemical_by_cichem_id_error import (
    ChemicalSearchCollectionChemicalByCichemIdErrorBody,
    chemical_search_collection_chemical_by_cichem_id_error_mapper,
)
from ..errors.chemical_search_collection_chemical_by_collection_id_error import (
    ChemicalSearchCollectionChemicalByCollectionIdErrorBody,
    chemical_search_collection_chemical_by_collection_id_error_mapper,
)
from ..models.chemical_collection_by_id_request import ChemicalCollectionByIdRequest, ChemicalCollectionByIdRequestDict
from ..models.chemical_collection_by_name_request import (
    ChemicalCollectionByNameRequest,
    ChemicalCollectionByNameRequestDict,
)
from ..models.chemical_collection_full_response import ChemicalCollectionFullResponse
from ..models.collection_chemical_integrate_request import (
    CollectionChemicalIntegrateRequest,
    CollectionChemicalIntegrateRequestDict,
)
from ..models.collection_chemical_integrate_response import CollectionChemicalIntegrateResponse
from ..models.collection_chemical_list_response import CollectionChemicalListResponse
from ..models.enums.collection_catalog_projection import CollectionCatalogProjectionOrStr
from ..models.enums.collection_chemical_by_cichem_projection import CollectionChemicalByCichemProjectionOrStr
from ..models.enums.collection_chemical_by_collection_projection import CollectionChemicalByCollectionProjectionOrStr
from ..models.unions.chemical_collections_response import ChemicalCollectionsResponse
from ..models.unions.collection_chemical_by_cichem_response import CollectionChemicalByCichemResponse
from ..models.unions.collection_chemical_by_collection_response import CollectionChemicalByCollectionResponse
from ..server.server import Server


class ChemicalCollections:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalCollectionsWithRawResponse(client, server, auth)

    def chemical_batch_search_collection_by_id(
        self,
        body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by the public collection identifier stored in collection_id from the request body.
        Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns
        all columns.

        Args:
            body: By-id search request using the public collection_id value.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the id.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_batch_search_collection_by_id(body, request_options=request_options)
        )

    def chemical_batch_search_collection_by_name(
        self,
        body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by name from request body. Individual collection responses expose the table primary
        key as id and collection_id as collectionId. Returns all columns.

        Args:
            body: By-name search request.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the name.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_batch_search_collection_by_name(body, request_options=request_options)
        )

    def chemical_batch_search_collection_chemical_by_collection_groups(
        self,
        body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalIntegrateResponse]:
        """Returns chemicals from the union of collection ids within each group and the intersection across groups.
        Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups
        and no matches return an empty array.

        Args:
            body: Collection groups. Collection ids are unioned within each group and the resulting groups are
                intersected.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Matching chemical identity rows. Returns an empty array when no effective groups or no rows match.

        Raises:
            ApiError: Validation error: null collections, more than three groups, more than five ids in a group, or null
                group/id values. Request body exceeds the maximum allowed size. Request content type is not supported.
                Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_batch_search_collection_chemical_by_collection_groups(
                body, request_options=request_options
            ),
        )

    def chemical_get_collection_by_id(
        self, id_: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by the public collection identifier stored in collection_id. Individual collection
        responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

        Args:
            id_: Public collection identifier backed by the collection_id column
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the id.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.chemical_get_collection_by_id(id_, request_options=request_options))

    def chemical_list_collection(
        self,
        *,
        projection: CollectionCatalogProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionsResponse:
        """Individual collection responses expose the table primary key as id and collection_id as collectionId. Without
        projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the
        former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot.
        page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing
        unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries
        and do not expose collection identifiers.

        Args:
            projection: Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo,
                cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo,
                cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.
            limit: List branch only: maximum records per page (1–10000; default 1000)
            next_cursor: List branch only: opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Paginated object without projection, or unpaginated array with projection.

        Raises:
            ApiError: Validation error Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_list_collection(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def chemical_list_collection_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> CollectionChemicalListResponse:
        """Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent
        changes can cause omissions or repeats. page, size and sort are not supported.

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
            self._with_raw_response.chemical_list_collection_chemical(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    def chemical_search_collection_by_name(
        self, name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by name. Individual collection responses expose the table primary key as id and
        collection_id as collectionId. Returns all columns.

        Args:
            name: Collection name
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the name.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.chemical_search_collection_by_name(name, request_options=request_options))

    def chemical_search_collection_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: CollectionChemicalByCichemProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalByCichemResponse]:
        """Returns all link rows for a cichem id. Projection controls response shape: full (link row columns),
        chemicaldetails (link row columns plus chemical details fields),
        cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections
        containing the chemical with domain-type tag names aggregated into collectionTypes), or
        cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag
        names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for
        collections with no domain tag).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols,
                cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo,
                cipher-tk-cols, cipher-tk-cols-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_collection_chemical_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    def chemical_search_collection_chemical_by_collection_id(
        self,
        collection_id: int,
        *,
        projection: CollectionChemicalByCollectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalByCollectionResponse]:
        """Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or
        chemicaldetails (link row columns plus chemical identifier fields).

        Args:
            collection_id: Collection id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_collection_chemical_by_collection_id(
                collection_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ChemicalCollectionsWithRawResponse:
        return self._with_raw_response


class AsyncChemicalCollections:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalCollectionsWithRawResponse(client, server, auth)

    async def chemical_batch_search_collection_by_id(
        self,
        body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by the public collection identifier stored in collection_id from the request body.
        Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns
        all columns.

        Args:
            body: By-id search request using the public collection_id value.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the id.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_batch_search_collection_by_id(body, request_options=request_options)
        )

    async def chemical_batch_search_collection_by_name(
        self,
        body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by name from request body. Individual collection responses expose the table primary
        key as id and collection_id as collectionId. Returns all columns.

        Args:
            body: By-name search request.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the name.

        Raises:
            ApiError: Validation error Request body exceeds the maximum allowed size. Request content type is not
                supported. Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_batch_search_collection_by_name(
                body, request_options=request_options
            ),
        )

    async def chemical_batch_search_collection_chemical_by_collection_groups(
        self,
        body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalIntegrateResponse]:
        """Returns chemicals from the union of collection ids within each group and the intersection across groups.
        Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups
        and no matches return an empty array.

        Args:
            body: Collection groups. Collection ids are unioned within each group and the resulting groups are
                intersected.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Matching chemical identity rows. Returns an empty array when no effective groups or no rows match.

        Raises:
            ApiError: Validation error: null collections, more than three groups, more than five ids in a group, or null
                group/id values. Request body exceeds the maximum allowed size. Request content type is not supported.
                Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_batch_search_collection_chemical_by_collection_groups(
                body, request_options=request_options
            ),
        )

    async def chemical_get_collection_by_id(
        self, id_: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by the public collection identifier stored in collection_id. Individual collection
        responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

        Args:
            id_: Public collection identifier backed by the collection_id column
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the id.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(await self._with_raw_response.chemical_get_collection_by_id(id_, request_options=request_options))

    async def chemical_list_collection(
        self,
        *,
        projection: CollectionCatalogProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ChemicalCollectionsResponse:
        """Individual collection responses expose the table primary key as id and collection_id as collectionId. Without
        projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the
        former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot.
        page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing
        unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries
        and do not expose collection identifiers.

        Args:
            projection: Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo,
                cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo,
                cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.
            limit: List branch only: maximum records per page (1–10000; default 1000)
            next_cursor: List branch only: opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Paginated object without projection, or unpaginated array with projection.

        Raises:
            ApiError: Validation error Unexpected server error ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_list_collection(
                projection=projection, limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def chemical_list_collection_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> CollectionChemicalListResponse:
        """Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent
        changes can cause omissions or repeats. page, size and sort are not supported.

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
            await self._with_raw_response.chemical_list_collection_chemical(
                limit=limit, next_cursor=next_cursor, request_options=request_options
            ),
        )

    async def chemical_search_collection_by_name(
        self, name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalCollectionFullResponse:
        """Returns one collection by name. Individual collection responses expose the table primary key as id and
        collection_id as collectionId. Returns all columns.

        Args:
            name: Collection name
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty body if no record exists for the name.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_collection_by_name(name, request_options=request_options)
        )

    async def chemical_search_collection_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: CollectionChemicalByCichemProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalByCichemResponse]:
        """Returns all link rows for a cichem id. Projection controls response shape: full (link row columns),
        chemicaldetails (link row columns plus chemical details fields),
        cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections
        containing the chemical with domain-type tag names aggregated into collectionTypes), or
        cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag
        names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for
        collections with no domain tag).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols,
                cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo,
                cipher-tk-cols, cipher-tk-cols-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_collection_chemical_by_cichem_id(
                cichem_id, projection=projection, request_options=request_options
            ),
        )

    async def chemical_search_collection_chemical_by_collection_id(
        self,
        collection_id: int,
        *,
        projection: CollectionChemicalByCollectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> list[CollectionChemicalByCollectionResponse]:
        """Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or
        chemicaldetails (link row columns plus chemical identifier fields).

        Args:
            collection_id: Collection id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Lookup result. Returns 200 with an empty array when no rows match.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_collection_chemical_by_collection_id(
                collection_id, projection=projection, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalCollectionsWithRawResponse:
        return self._with_raw_response


class ChemicalCollectionsWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_batch_search_collection_by_id(
        self,
        body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdErrorBody]:
        """Returns one collection by the public collection identifier stored in collection_id from the request body.
        Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns
        all columns.

        Args:
            body: By-id search request using the public collection_id value.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collections/search/by-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_batch_search_collection_by_id_error_mapper,
            request_options=request_options,
        )

    def chemical_batch_search_collection_by_name(
        self,
        body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameErrorBody]:
        """Returns one collection by name from request body. Individual collection responses expose the table primary
        key as id and collection_id as collectionId. Returns all columns.

        Args:
            body: By-name search request.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collections/search/by-name"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_batch_search_collection_by_name_error_mapper,
            request_options=request_options,
        )

    def chemical_batch_search_collection_chemical_by_collection_groups(
        self,
        body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict,
        *,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[CollectionChemicalIntegrateResponse], ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody
    ]:
        """Returns chemicals from the union of collection ids within each group and the intersection across groups.
        Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups
        and no matches return an empty array.

        Args:
            body: Collection groups. Collection ids are unioned within each group and the resulting groups are
                intersected.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collection/chemicals/integrate"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[CollectionChemicalIntegrateResponse]],
            error_mapper=chemical_batch_search_collection_chemical_by_collection_groups_error_mapper,
            request_options=request_options,
        )

    def chemical_get_collection_by_id(
        self, id_: int, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalGetCollectionByIdErrorBody]:
        """Returns one collection by the public collection identifier stored in collection_id. Individual collection
        responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

        Args:
            id_: Public collection identifier backed by the collection_id column
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections/search/by-id/{id}"),
            path_params=[param[int]("id", id_)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_get_collection_by_id_error_mapper,
            request_options=request_options,
        )

    def chemical_list_collection(
        self,
        *,
        projection: CollectionCatalogProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionsResponse, ChemicalListCollectionErrorBody]:
        """Individual collection responses expose the table primary key as id and collection_id as collectionId. Without
        projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the
        former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot.
        page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing
        unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries
        and do not expose collection identifiers.

        Args:
            projection: Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo,
                cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo,
                cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.
            limit: List branch only: maximum records per page (1–10000; default 1000)
            next_cursor: List branch only: opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections"),
            query_params=[
                param[CollectionCatalogProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalCollectionsResponse],
            error_mapper=chemical_list_collection_error_mapper,
            request_options=request_options,
        )

    def chemical_list_collection_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[CollectionChemicalListResponse, ChemicalListCollectionChemicalErrorBody]:
        """Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent
        changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[CollectionChemicalListResponse],
            error_mapper=chemical_list_collection_chemical_error_mapper,
            request_options=request_options,
        )

    def chemical_search_collection_by_name(
        self, name: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameErrorBody]:
        """Returns one collection by name. Individual collection responses expose the table primary key as id and
        collection_id as collectionId. Returns all columns.

        Args:
            name: Collection name
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections/search/by-name/{name}"),
            path_params=[param[str]("name", name)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_search_collection_by_name_error_mapper,
            request_options=request_options,
        )

    def chemical_search_collection_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: CollectionChemicalByCichemProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[list[CollectionChemicalByCichemResponse], ChemicalSearchCollectionChemicalByCichemIdErrorBody]:
        """Returns all link rows for a cichem id. Projection controls response shape: full (link row columns),
        chemicaldetails (link row columns plus chemical details fields),
        cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections
        containing the chemical with domain-type tag names aggregated into collectionTypes), or
        cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag
        names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for
        collections with no domain tag).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols,
                cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo,
                cipher-tk-cols, cipher-tk-cols-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[CollectionChemicalByCichemProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[CollectionChemicalByCichemResponse]],
            error_mapper=chemical_search_collection_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    def chemical_search_collection_chemical_by_collection_id(
        self,
        collection_id: int,
        *,
        projection: CollectionChemicalByCollectionProjectionOrStr | None = None,
        request_options: RequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[CollectionChemicalByCollectionResponse], ChemicalSearchCollectionChemicalByCollectionIdErrorBody
    ]:
        """Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or
        chemicaldetails (link row columns plus chemical identifier fields).

        Args:
            collection_id: Collection id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals/search/by-collection-id/{collectionId}"),
            path_params=[param[int]("collectionId", collection_id)],
            query_params=[param[CollectionChemicalByCollectionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[CollectionChemicalByCollectionResponse]],
            error_mapper=chemical_search_collection_chemical_by_collection_id_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalCollectionsWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_batch_search_collection_by_id(
        self,
        body: ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByIdErrorBody]:
        """Returns one collection by the public collection identifier stored in collection_id from the request body.
        Individual collection responses expose the table primary key as id and collection_id as collectionId. Returns
        all columns.

        Args:
            body: By-id search request using the public collection_id value.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collections/search/by-id"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalCollectionByIdRequest | ChemicalCollectionByIdRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_batch_search_collection_by_id_error_mapper,
            request_options=request_options,
        )

    async def chemical_batch_search_collection_by_name(
        self,
        body: ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalBatchSearchCollectionByNameErrorBody]:
        """Returns one collection by name from request body. Individual collection responses expose the table primary
        key as id and collection_id as collectionId. Returns all columns.

        Args:
            body: By-name search request.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collections/search/by-name"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[ChemicalCollectionByNameRequest | ChemicalCollectionByNameRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_batch_search_collection_by_name_error_mapper,
            request_options=request_options,
        )

    async def chemical_batch_search_collection_chemical_by_collection_groups(
        self,
        body: CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict,
        *,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[CollectionChemicalIntegrateResponse], ChemicalBatchSearchCollectionChemicalByCollectionGroupsErrorBody
    ]:
        """Returns chemicals from the union of collection ids within each group and the intersection across groups.
        Supports up to three groups and five collection ids per group. Empty groups are ignored; zero effective groups
        and no matches return an empty array.

        Args:
            body: Collection groups. Collection ids are unioned within each group and the resulting groups are
                intersected.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/collection/chemicals/integrate"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=json_body[CollectionChemicalIntegrateRequest | CollectionChemicalIntegrateRequestDict](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[CollectionChemicalIntegrateResponse]],
            error_mapper=chemical_batch_search_collection_chemical_by_collection_groups_error_mapper,
            request_options=request_options,
        )

    async def chemical_get_collection_by_id(
        self, id_: int, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalGetCollectionByIdErrorBody]:
        """Returns one collection by the public collection identifier stored in collection_id. Individual collection
        responses expose the table primary key as id and collection_id as collectionId. Returns all columns.

        Args:
            id_: Public collection identifier backed by the collection_id column
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections/search/by-id/{id}"),
            path_params=[param[int]("id", id_)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_get_collection_by_id_error_mapper,
            request_options=request_options,
        )

    async def chemical_list_collection(
        self,
        *,
        projection: CollectionCatalogProjectionOrStr | None = None,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[ChemicalCollectionsResponse, ChemicalListCollectionErrorBody]:
        """Individual collection responses expose the table primary key as id and collection_id as collectionId. Without
        projection, returns a keyset page ordered by internal id, with total equal to the page size. This replaces the
        former default unpaginated array; use projection=full for the previous behavior. Traversal is not a snapshot.
        page, size and sort are not supported on the paginated branch. With an explicit projection, returns the existing
        unpaginated projection array; pagination parameters are ignored. Aggregate histogram projections are summaries
        and do not expose collection identifiers.

        Args:
            projection: Case-insensitive response projection. Allowed values: standard, full, cipher-chm-cols-histo,
                cipher-chm-cols, cipher-exp-cols, cipher-exp-cols-histo, cipher-exp-thmb, cipher-hzd-cols-histo,
                cipher-hzd-cols, cipher-hzd-thmb, cipher-tk-cols-histo, cipher-tk-cols, cipher-tk-thmb.
            limit: List branch only: maximum records per page (1–10000; default 1000)
            next_cursor: List branch only: opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections"),
            query_params=[
                param[CollectionCatalogProjectionOrStr | None]("projection", projection),
                param[int | None]("limit", limit),
                param[str | None]("nextCursor", next_cursor),
            ],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalCollectionsResponse],
            error_mapper=chemical_list_collection_error_mapper,
            request_options=request_options,
        )

    async def chemical_list_collection_chemical(
        self,
        *,
        limit: int | None = 1000,
        next_cursor: str | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[CollectionChemicalListResponse, ChemicalListCollectionChemicalErrorBody]:
        """Returns link records ordered by internal id. total is the page size. Traversal is not a snapshot; concurrent
        changes can cause omissions or repeats. page, size and sort are not supported.

        Args:
            limit: Maximum records per page (1–10000; default 1000)
            next_cursor: Opaque cursor returned by the preceding page
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals"),
            query_params=[param[int | None]("limit", limit), param[str | None]("nextCursor", next_cursor)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[CollectionChemicalListResponse],
            error_mapper=chemical_list_collection_chemical_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_collection_by_name(
        self, name: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalCollectionFullResponse, ChemicalSearchCollectionByNameErrorBody]:
        """Returns one collection by name. Individual collection responses expose the table primary key as id and
        collection_id as collectionId. Returns all columns.

        Args:
            name: Collection name
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collections/search/by-name/{name}"),
            path_params=[param[str]("name", name)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalCollectionFullResponse],
            error_mapper=chemical_search_collection_by_name_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_collection_chemical_by_cichem_id(
        self,
        cichem_id: str,
        *,
        projection: CollectionChemicalByCichemProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[list[CollectionChemicalByCichemResponse], ChemicalSearchCollectionChemicalByCichemIdErrorBody]:
        """Returns all link rows for a cichem id. Projection controls response shape: full (link row columns),
        chemicaldetails (link row columns plus chemical details fields),
        cipher-chm-cols/cipher-exp-cols/cipher-hzd-cols/cipher-tk-cols (Chemistry/Exposure/Hazard/TK-cipher collections
        containing the chemical with domain-type tag names aggregated into collectionTypes), or
        cipher-chm-cols-histo/cipher-exp-cols-histo/cipher-hzd-cols-histo/cipher-tk-cols-histo (histogram of domain tag
        names across the corresponding cipher collections containing the chemical, plus an Unspecified bucket for
        collections with no domain tag).

        Args:
            cichem_id: Chemical cichem id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails, cipher-chm-cols,
                cipher-chm-cols-histo, cipher-exp-cols, cipher-exp-cols-histo, cipher-hzd-cols, cipher-hzd-cols-histo,
                cipher-tk-cols, cipher-tk-cols-histo.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals/search/by-cichem-id/{cichemId}"),
            path_params=[param[str]("cichemId", cichem_id)],
            query_params=[param[CollectionChemicalByCichemProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[CollectionChemicalByCichemResponse]],
            error_mapper=chemical_search_collection_chemical_by_cichem_id_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_collection_chemical_by_collection_id(
        self,
        collection_id: int,
        *,
        projection: CollectionChemicalByCollectionProjectionOrStr | None = None,
        request_options: AsyncRequestOptionsOrDict | None = None,
    ) -> ApiResult[
        list[CollectionChemicalByCollectionResponse], ChemicalSearchCollectionChemicalByCollectionIdErrorBody
    ]:
        """Returns all link rows for a collection id. Projection controls response shape: full (link row columns) or
        chemicaldetails (link row columns plus chemical identifier fields).

        Args:
            collection_id: Collection id
            projection: Case-insensitive response projection. Allowed values: full, chemicaldetails.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/collection/chemicals/search/by-collection-id/{collectionId}"),
            path_params=[param[int]("collectionId", collection_id)],
            query_params=[param[CollectionChemicalByCollectionProjectionOrStr | None]("projection", projection)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[CollectionChemicalByCollectionResponse]],
            error_mapper=chemical_search_collection_chemical_by_collection_id_error_mapper,
            request_options=request_options,
        )

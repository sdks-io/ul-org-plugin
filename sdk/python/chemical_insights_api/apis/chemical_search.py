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
    json_decoder,
    param,
    text_body,
    unwrap,
)
from ..errors.chemical_batch_search_chemical_by_equal_error import (
    ChemicalBatchSearchChemicalByEqualErrorBody,
    chemical_batch_search_chemical_by_equal_error_mapper,
)
from ..errors.chemical_search_chemical_by_contain_error import (
    ChemicalSearchChemicalByContainErrorBody,
    chemical_search_chemical_by_contain_error_mapper,
)
from ..errors.chemical_search_chemical_by_equal_error import (
    ChemicalSearchChemicalByEqualErrorBody,
    chemical_search_chemical_by_equal_error_mapper,
)
from ..errors.chemical_search_chemical_by_start_with_error import (
    ChemicalSearchChemicalByStartWithErrorBody,
    chemical_search_chemical_by_start_with_error_mapper,
)
from ..models.chemical_batch_search_response import ChemicalBatchSearchResponse
from ..models.chemical_search_standard_search_response import ChemicalSearchStandardSearchResponse
from ..server.server import Server


class ChemicalSearch:
    def __init__(self, client: RawClient, server: Server, auth: AuthSchemes) -> None:
        self._with_raw_response = ChemicalSearchWithRawResponse(client, server, auth)

    def chemical_batch_search_chemical_by_equal(
        self, body: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> list[ChemicalBatchSearchResponse]:
        """Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines. Uses the
        same normalization and equality lookup as GET equal, with no prefix/contains fallback. The number of nonblank
        terms is limited to the shared batch maximum (see API limits), with 255 characters per trimmed term
        (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup. Returns
        all exact matches, grouped by input order and ordered by rank, search value and id within each term. Repeated
        inputs and duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already returned in
        this request, otherwise false. Each unmatched term returns one row with null chemical fields, the submitted
        searchValue, existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available. Matched rows
        have empty searchMsg and suggestions. No projection, sorting or result truncation.

        Args:
            body: One complete search term per line; UTF-8 plain text
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Flat array of matches, duplicates and no-match rows

        Raises:
            ApiError: Missing/blank body, invalid UTF-8, too many terms or term too long Request body exceeds configured
                byte limit Content-Type must be text/plain Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            self._with_raw_response.chemical_batch_search_chemical_by_equal(body, request_options=request_options)
        )

    def chemical_search_chemical_by_contain(
        self, word: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value contains the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_chemical_by_contain(word, request_options=request_options)
        )

    def chemical_search_chemical_by_equal(
        self, word: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value exactly matches the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(self._with_raw_response.chemical_search_chemical_by_equal(word, request_options=request_options))

    def chemical_search_chemical_by_start_with(
        self, word: str, *, top: int | None = None, request_options: RequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Multi-step chemical search.

        1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and
            numeric values (e.g. partial CASRN ``1912-24``) keep their dashes; unicode dashes are normalized; otherwise
            ``-`` is replaced by a space.
        2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured
            identifier/name types.
        3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a
            CASRN): rows whose modified value starts with the word, limited to ``top``. InChIKey values are included
            only when the word is at least 14 characters long.
        4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to ``top``.

        No match returns ``200`` with empty ``data``, explanatory ``messages`` and optional ``suggestions`` (e.g. a
        formatted CASRN for digits-only input, or related InChIKeys).

        Args:
            word: Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a
                prefix of these. Max 255 characters.
            top: Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, suggestions and messages.

        Raises:
            ApiError: Validation error (blank or too long word, top out of range) Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            self._with_raw_response.chemical_search_chemical_by_start_with(
                word, top=top, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> ChemicalSearchWithRawResponse:
        return self._with_raw_response


class AsyncChemicalSearch:
    def __init__(self, client: AsyncRawClient, server: Server, auth: AsyncAuthSchemes) -> None:
        self._with_raw_response = AsyncChemicalSearchWithRawResponse(client, server, auth)

    async def chemical_batch_search_chemical_by_equal(
        self, body: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> list[ChemicalBatchSearchResponse]:
        """Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines. Uses the
        same normalization and equality lookup as GET equal, with no prefix/contains fallback. The number of nonblank
        terms is limited to the shared batch maximum (see API limits), with 255 characters per trimmed term
        (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup. Returns
        all exact matches, grouped by input order and ordered by rank, search value and id within each term. Repeated
        inputs and duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already returned in
        this request, otherwise false. Each unmatched term returns one row with null chemical fields, the submitted
        searchValue, existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available. Matched rows
        have empty searchMsg and suggestions. No projection, sorting or result truncation.

        Args:
            body: One complete search term per line; UTF-8 plain text
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Flat array of matches, duplicates and no-match rows

        Raises:
            ApiError: Missing/blank body, invalid UTF-8, too many terms or term too long Request body exceeds configured
                byte limit Content-Type must be text/plain Unexpected server error. ``error`` is ``ProblemDetail |
                RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_batch_search_chemical_by_equal(body, request_options=request_options)
        )

    async def chemical_search_chemical_by_contain(
        self, word: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value contains the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_chemical_by_contain(word, request_options=request_options)
        )

    async def chemical_search_chemical_by_equal(
        self, word: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value exactly matches the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total and suggestions.

        Raises:
            ApiError: Validation error Unexpected server error. ``error`` is ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_chemical_by_equal(word, request_options=request_options)
        )

    async def chemical_search_chemical_by_start_with(
        self, word: str, *, top: int | None = None, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ChemicalSearchStandardSearchResponse:
        """Multi-step chemical search.

        1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and
            numeric values (e.g. partial CASRN ``1912-24``) keep their dashes; unicode dashes are normalized; otherwise
            ``-`` is replaced by a space.
        2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured
            identifier/name types.
        3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a
            CASRN): rows whose modified value starts with the word, limited to ``top``. InChIKey values are included
            only when the word is at least 14 characters long.
        4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to ``top``.

        No match returns ``200`` with empty ``data``, explanatory ``messages`` and optional ``suggestions`` (e.g. a
        formatted CASRN for digits-only input, or related InChIKeys).

        Args:
            word: Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a
                prefix of these. Max 255 characters.
            top: Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            Search result wrapper with data, total, suggestions and messages.

        Raises:
            ApiError: Validation error (blank or too long word, top out of range) Unexpected server error. ``error`` is
                ``ProblemDetail | RawError``."""
        return unwrap(
            await self._with_raw_response.chemical_search_chemical_by_start_with(
                word, top=top, request_options=request_options
            ),
        )

    @property
    def with_raw_response(self) -> AsyncChemicalSearchWithRawResponse:
        return self._with_raw_response


class ChemicalSearchWithRawResponse(SecuredRawResponse[RawClient, Server, AuthSchemes]):
    def chemical_batch_search_chemical_by_equal(
        self, body: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[list[ChemicalBatchSearchResponse], ChemicalBatchSearchChemicalByEqualErrorBody]:
        """Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines. Uses the
        same normalization and equality lookup as GET equal, with no prefix/contains fallback. The number of nonblank
        terms is limited to the shared batch maximum (see API limits), with 255 characters per trimmed term
        (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup. Returns
        all exact matches, grouped by input order and ordered by rank, search value and id within each term. Repeated
        inputs and duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already returned in
        this request, otherwise false. Each unmatched term returns one row with null chemical fields, the submitted
        searchValue, existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available. Matched rows
        have empty searchMsg and suggestions. No projection, sorting or result truncation.

        Args:
            body: One complete search term per line; UTF-8 plain text
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/search/equal"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=text_body[str](body),
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[list[ChemicalBatchSearchResponse]],
            error_mapper=chemical_batch_search_chemical_by_equal_error_mapper,
            request_options=request_options,
        )

    def chemical_search_chemical_by_contain(
        self, word: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainErrorBody]:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value contains the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/contain/{word}"),
            path_params=[param[str]("word", word)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_contain_error_mapper,
            request_options=request_options,
        )

    def chemical_search_chemical_by_equal(
        self, word: str, *, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualErrorBody]:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value exactly matches the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/equal/{word}"),
            path_params=[param[str]("word", word)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_equal_error_mapper,
            request_options=request_options,
        )

    def chemical_search_chemical_by_start_with(
        self, word: str, *, top: int | None = None, request_options: RequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithErrorBody]:
        """Multi-step chemical search.

        1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and
            numeric values (e.g. partial CASRN ``1912-24``) keep their dashes; unicode dashes are normalized; otherwise
            ``-`` is replaced by a space.
        2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured
            identifier/name types.
        3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a
            CASRN): rows whose modified value starts with the word, limited to ``top``. InChIKey values are included
            only when the word is at least 14 characters long.
        4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to ``top``.

        No match returns ``200`` with empty ``data``, explanatory ``messages`` and optional ``suggestions`` (e.g. a
        formatted CASRN for digits-only input, or related InChIKeys).

        Args:
            word: Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a
                prefix of these. Max 255 characters.
            top: Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/start-with/{word}"),
            path_params=[param[str]("word", word)],
            query_params=[param[int | None]("top", top)],
            auth_scheme=AnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_start_with_error_mapper,
            request_options=request_options,
        )


class AsyncChemicalSearchWithRawResponse(SecuredRawResponse[AsyncRawClient, Server, AsyncAuthSchemes]):
    async def chemical_batch_search_chemical_by_equal(
        self, body: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[list[ChemicalBatchSearchResponse], ChemicalBatchSearchChemicalByEqualErrorBody]:
        """Accepts UTF-8 newline-separated terms (LF, CRLF or CR). Trims each line and ignores blank lines. Uses the
        same normalization and equality lookup as GET equal, with no prefix/contains fallback. The number of nonblank
        terms is limited to the shared batch maximum (see API limits), with 255 characters per trimmed term
        (configurable) and 1,048,576 request-body bytes (configurable). Validates the whole batch before lookup. Returns
        all exact matches, grouped by input order and ordered by rank, search value and id within each term. Repeated
        inputs and duplicate chemicals are retained. isDuplicate is true if a nonblank cichemId was already returned in
        this request, otherwise false. Each unmatched term returns one row with null chemical fields, the submitted
        searchValue, existing no-match messages in searchMsg and CASRN/InChIKey suggestions when available. Matched rows
        have empty searchMsg and suggestions. No projection, sorting or result truncation.

        Args:
            body: One complete search term per line; UTF-8 plain text
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="POST",
            url_template=self._server.default("/chemical/search/equal"),
            headers=[param[UUID]("Idempotency-Key", uuid4())],
            body=text_body[str](body),
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[list[ChemicalBatchSearchResponse]],
            error_mapper=chemical_batch_search_chemical_by_equal_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_chemical_by_contain(
        self, word: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByContainErrorBody]:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value contains the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/contain/{word}"),
            path_params=[param[str]("word", word)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_contain_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_chemical_by_equal(
        self, word: str, *, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByEqualErrorBody]:
        """Preprocesses the path word (trim + uppercase; EC, CASRN (leading zeros stripped), InChIKey and numeric values
        keep their dashes; unicode dashes normalized; otherwise hyphen replaced with space; LIKE wildcards escaped) and
        returns rows whose modified value exactly matches the normalized word.

        Args:
            word: Search word
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/equal/{word}"),
            path_params=[param[str]("word", word)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_equal_error_mapper,
            request_options=request_options,
        )

    async def chemical_search_chemical_by_start_with(
        self, word: str, *, top: int | None = None, request_options: AsyncRequestOptionsOrDict | None = None
    ) -> ApiResult[ChemicalSearchStandardSearchResponse, ChemicalSearchChemicalByStartWithErrorBody]:
        """Multi-step chemical search.

        1. Pre-processing: trim + uppercase; EC numbers (NNN-NNN-N), CASRN (leading zeros stripped), InChIKeys and
            numeric values (e.g. partial CASRN ``1912-24``) keep their dashes; unicode dashes are normalized; otherwise
            ``-`` is replaced by a space.
        2. Exact step: rows whose modified value equals the word (or the word without spaces) for the configured
            identifier/name types.
        3. Prefix step (skipped for CASRN, CI chemical/compound ids, DTXSID/DTXCID, or when the first exact hit is a
            CASRN): rows whose modified value starts with the word, limited to ``top``. InChIKey values are included
            only when the word is at least 14 characters long.
        4. Post-processing: exact rows first, de-duplicated by chemical (first row wins), limited to ``top``.

        No match returns ``200`` with empty ``data``, explanatory ``messages`` and optional ``suggestions`` (e.g. a
        formatted CASRN for digits-only input, or related InChIKeys).

        Args:
            word: Search word: name, synonym, CASRN, EC number, InChIKey, CI chemical/compound id, DTXSID/DTXCID or a
                prefix of these. Max 255 characters.
            top: Maximum number of records to return. Allowed range: 1..500 (configurable). Default: 100.
            request_options: Per-call overrides for this one request, such as a timeout, extra headers, or its retry
                count and statuses.

        Returns:
            An ``ApiResult`` holding the deserialized response or the error body."""
        return await self._client.execute(
            http_method="GET",
            url_template=self._server.default("/chemical/search/start-with/{word}"),
            path_params=[param[str]("word", word)],
            query_params=[param[int | None]("top", top)],
            auth_scheme=AsyncAnySchemes(self._auth.api_key_header, self._auth.api_key_query),
            decoder=async_json_decoder[ChemicalSearchStandardSearchResponse],
            error_mapper=chemical_search_chemical_by_start_with_error_mapper,
            request_options=request_options,
        )

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchListPresenceKeywordDefinitionByKeywordError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_list_presence_keyword_definition_by_keyword_error_mapper: Final[
    ErrorMapper[ExposureSearchListPresenceKeywordDefinitionByKeywordErrorBody]
] = _ExposureSearchListPresenceKeywordDefinitionByKeywordError()

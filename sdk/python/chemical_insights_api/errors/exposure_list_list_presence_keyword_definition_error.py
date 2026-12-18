from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListListPresenceKeywordDefinitionErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListListPresenceKeywordDefinitionError:
    def map(self, status_code: int, content: bytes) -> ExposureListListPresenceKeywordDefinitionErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_list_presence_keyword_definition_error_mapper: Final[
    ErrorMapper[ExposureListListPresenceKeywordDefinitionErrorBody]
] = _ExposureListListPresenceKeywordDefinitionError()

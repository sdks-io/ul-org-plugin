from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchListPresenceByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchListPresenceByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchListPresenceByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_list_presence_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchListPresenceByCichemIdErrorBody]
] = _ExposureSearchListPresenceByCichemIdError()

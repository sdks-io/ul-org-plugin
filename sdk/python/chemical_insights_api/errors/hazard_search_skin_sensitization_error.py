from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchSkinSensitizationErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchSkinSensitizationError:
    def map(self, status_code: int, content: bytes) -> HazardSearchSkinSensitizationErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_skin_sensitization_error_mapper: Final[
    ErrorMapper[HazardSearchSkinSensitizationErrorBody]
] = _HazardSearchSkinSensitizationError()

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListSkinSensitizationErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListSkinSensitizationError:
    def map(self, status_code: int, content: bytes) -> HazardListSkinSensitizationErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_skin_sensitization_error_mapper: Final[
    ErrorMapper[HazardListSkinSensitizationErrorBody]
] = _HazardListSkinSensitizationError()

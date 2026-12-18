from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchSkinSensitizationByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchSkinSensitizationByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchSkinSensitizationByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_skin_sensitization_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardSearchSkinSensitizationByCichemIdErrorBody]
] = _HazardSearchSkinSensitizationByCichemIdError()

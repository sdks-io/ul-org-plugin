from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchAssessmentByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchAssessmentByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchAssessmentByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_assessment_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardSearchAssessmentByCichemIdErrorBody]
] = _HazardSearchAssessmentByCichemIdError()

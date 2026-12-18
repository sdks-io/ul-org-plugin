from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchScSummaryByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchScSummaryByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchScSummaryByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_sc_summary_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardSearchScSummaryByCichemIdErrorBody]
] = _HazardSearchScSummaryByCichemIdError()

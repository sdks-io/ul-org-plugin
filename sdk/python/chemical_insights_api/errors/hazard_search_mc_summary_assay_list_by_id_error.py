from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchMcSummaryAssayListByIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchMcSummaryAssayListByIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchMcSummaryAssayListByIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_mc_summary_assay_list_by_id_error_mapper: Final[
    ErrorMapper[HazardSearchMcSummaryAssayListByIdErrorBody]
] = _HazardSearchMcSummaryAssayListByIdError()

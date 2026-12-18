from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchMcSummaryAssayListByNameErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchMcSummaryAssayListByNameError:
    def map(self, status_code: int, content: bytes) -> HazardSearchMcSummaryAssayListByNameErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_mc_summary_assay_list_by_name_error_mapper: Final[
    ErrorMapper[HazardSearchMcSummaryAssayListByNameErrorBody]
] = _HazardSearchMcSummaryAssayListByNameError()

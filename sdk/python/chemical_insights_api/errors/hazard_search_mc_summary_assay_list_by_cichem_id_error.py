from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchMcSummaryAssayListByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchMcSummaryAssayListByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchMcSummaryAssayListByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_mc_summary_assay_list_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardSearchMcSummaryAssayListByCichemIdErrorBody]
] = _HazardSearchMcSummaryAssayListByCichemIdError()

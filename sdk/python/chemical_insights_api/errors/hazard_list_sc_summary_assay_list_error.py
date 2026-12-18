from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListScSummaryAssayListErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListScSummaryAssayListError:
    def map(self, status_code: int, content: bytes) -> HazardListScSummaryAssayListErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_sc_summary_assay_list_error_mapper: Final[
    ErrorMapper[HazardListScSummaryAssayListErrorBody]
] = _HazardListScSummaryAssayListError()

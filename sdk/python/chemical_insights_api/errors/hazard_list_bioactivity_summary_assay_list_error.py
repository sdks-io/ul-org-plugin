from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListBioactivitySummaryAssayListErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListBioactivitySummaryAssayListError:
    def map(self, status_code: int, content: bytes) -> HazardListBioactivitySummaryAssayListErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_bioactivity_summary_assay_list_error_mapper: Final[
    ErrorMapper[HazardListBioactivitySummaryAssayListErrorBody]
] = _HazardListBioactivitySummaryAssayListError()

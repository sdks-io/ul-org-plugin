from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardBatchSearchInVivoSummaryByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardBatchSearchInVivoSummaryByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardBatchSearchInVivoSummaryByCichemIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_batch_search_in_vivo_summary_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardBatchSearchInVivoSummaryByCichemIdErrorBody]
] = _HazardBatchSearchInVivoSummaryByCichemIdError()

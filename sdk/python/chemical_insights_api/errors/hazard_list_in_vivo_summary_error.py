from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListInVivoSummaryErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListInVivoSummaryError:
    def map(self, status_code: int, content: bytes) -> HazardListInVivoSummaryErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_in_vivo_summary_error_mapper: Final[
    ErrorMapper[HazardListInVivoSummaryErrorBody]
] = _HazardListInVivoSummaryError()

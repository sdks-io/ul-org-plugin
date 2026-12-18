from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchScRepresentativeSampleByAeidErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchScRepresentativeSampleByAeidError:
    def map(self, status_code: int, content: bytes) -> HazardSearchScRepresentativeSampleByAeidErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_sc_representative_sample_by_aeid_error_mapper: Final[
    ErrorMapper[HazardSearchScRepresentativeSampleByAeidErrorBody]
] = _HazardSearchScRepresentativeSampleByAeidError()

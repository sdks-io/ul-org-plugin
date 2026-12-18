from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListHttrPodErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListHttrPodError:
    def map(self, status_code: int, content: bytes) -> HazardListHttrPodErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_httr_pod_error_mapper: Final[ErrorMapper[HazardListHttrPodErrorBody]] = _HazardListHttrPodError()

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListScAllDataErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListScAllDataError:
    def map(self, status_code: int, content: bytes) -> HazardListScAllDataErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_sc_all_data_error_mapper: Final[ErrorMapper[HazardListScAllDataErrorBody]] = _HazardListScAllDataError()

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListCollectedFunctionalUseErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListCollectedFunctionalUseError:
    def map(self, status_code: int, content: bytes) -> ExposureListCollectedFunctionalUseErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_collected_functional_use_error_mapper: Final[
    ErrorMapper[ExposureListCollectedFunctionalUseErrorBody]
] = _ExposureListCollectedFunctionalUseError()

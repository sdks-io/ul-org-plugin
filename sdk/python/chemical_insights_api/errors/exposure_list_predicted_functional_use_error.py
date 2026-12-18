from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListPredictedFunctionalUseErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListPredictedFunctionalUseError:
    def map(self, status_code: int, content: bytes) -> ExposureListPredictedFunctionalUseErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_predicted_functional_use_error_mapper: Final[
    ErrorMapper[ExposureListPredictedFunctionalUseErrorBody]
] = _ExposureListPredictedFunctionalUseError()

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListIntakeInferenceErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListIntakeInferenceError:
    def map(self, status_code: int, content: bytes) -> ExposureListIntakeInferenceErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_intake_inference_error_mapper: Final[
    ErrorMapper[ExposureListIntakeInferenceErrorBody]
] = _ExposureListIntakeInferenceError()

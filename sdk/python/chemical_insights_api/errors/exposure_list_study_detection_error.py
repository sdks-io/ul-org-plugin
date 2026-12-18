from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListStudyDetectionErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListStudyDetectionError:
    def map(self, status_code: int, content: bytes) -> ExposureListStudyDetectionErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_study_detection_error_mapper: Final[
    ErrorMapper[ExposureListStudyDetectionErrorBody]
] = _ExposureListStudyDetectionError()

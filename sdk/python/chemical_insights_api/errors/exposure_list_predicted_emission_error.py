from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListPredictedEmissionErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListPredictedEmissionError:
    def map(self, status_code: int, content: bytes) -> ExposureListPredictedEmissionErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_predicted_emission_error_mapper: Final[
    ErrorMapper[ExposureListPredictedEmissionErrorBody]
] = _ExposureListPredictedEmissionError()

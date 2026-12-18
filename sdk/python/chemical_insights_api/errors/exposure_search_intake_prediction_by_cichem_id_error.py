from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchIntakePredictionByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchIntakePredictionByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchIntakePredictionByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_intake_prediction_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchIntakePredictionByCichemIdErrorBody]
] = _ExposureSearchIntakePredictionByCichemIdError()

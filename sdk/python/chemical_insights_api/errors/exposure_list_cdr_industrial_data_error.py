from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListCdrIndustrialDataErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListCdrIndustrialDataError:
    def map(self, status_code: int, content: bytes) -> ExposureListCdrIndustrialDataErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_cdr_industrial_data_error_mapper: Final[
    ErrorMapper[ExposureListCdrIndustrialDataErrorBody]
] = _ExposureListCdrIndustrialDataError()

from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchCdrIndustrialDataByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchCdrIndustrialDataByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchCdrIndustrialDataByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_cdr_industrial_data_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchCdrIndustrialDataByCichemIdErrorBody]
] = _ExposureSearchCdrIndustrialDataByCichemIdError()

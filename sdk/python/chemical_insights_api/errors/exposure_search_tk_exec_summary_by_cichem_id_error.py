from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchTkExecSummaryByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchTkExecSummaryByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchTkExecSummaryByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_tk_exec_summary_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchTkExecSummaryByCichemIdErrorBody]
] = _ExposureSearchTkExecSummaryByCichemIdError()

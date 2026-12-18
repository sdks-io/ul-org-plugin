from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListTkExecSummaryErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListTkExecSummaryError:
    def map(self, status_code: int, content: bytes) -> ExposureListTkExecSummaryErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_tk_exec_summary_error_mapper: Final[
    ErrorMapper[ExposureListTkExecSummaryErrorBody]
] = _ExposureListTkExecSummaryError()

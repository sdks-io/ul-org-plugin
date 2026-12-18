from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListCdrConsumerSummaryErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListCdrConsumerSummaryError:
    def map(self, status_code: int, content: bytes) -> ExposureListCdrConsumerSummaryErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_cdr_consumer_summary_error_mapper: Final[
    ErrorMapper[ExposureListCdrConsumerSummaryErrorBody]
] = _ExposureListCdrConsumerSummaryError()

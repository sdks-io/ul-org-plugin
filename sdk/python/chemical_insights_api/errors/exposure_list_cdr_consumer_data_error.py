from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListCdrConsumerDataErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListCdrConsumerDataError:
    def map(self, status_code: int, content: bytes) -> ExposureListCdrConsumerDataErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_cdr_consumer_data_error_mapper: Final[
    ErrorMapper[ExposureListCdrConsumerDataErrorBody]
] = _ExposureListCdrConsumerDataError()

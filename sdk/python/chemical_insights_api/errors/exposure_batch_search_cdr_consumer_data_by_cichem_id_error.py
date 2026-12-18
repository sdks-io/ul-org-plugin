from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureBatchSearchCdrConsumerDataByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_batch_search_cdr_consumer_data_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureBatchSearchCdrConsumerDataByCichemIdErrorBody]
] = _ExposureBatchSearchCdrConsumerDataByCichemIdError()

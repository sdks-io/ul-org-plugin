from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureBatchSearchIntakePathwayByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureBatchSearchIntakePathwayByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureBatchSearchIntakePathwayByCichemIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_batch_search_intake_pathway_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureBatchSearchIntakePathwayByCichemIdErrorBody]
] = _ExposureBatchSearchIntakePathwayByCichemIdError()

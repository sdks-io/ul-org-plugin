from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardBatchSearchSkinSensitizationByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardBatchSearchSkinSensitizationByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardBatchSearchSkinSensitizationByCichemIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_batch_search_skin_sensitization_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardBatchSearchSkinSensitizationByCichemIdErrorBody]
] = _HazardBatchSearchSkinSensitizationByCichemIdError()

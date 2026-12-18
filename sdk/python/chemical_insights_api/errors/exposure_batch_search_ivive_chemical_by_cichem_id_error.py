from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureBatchSearchIviveChemicalByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureBatchSearchIviveChemicalByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureBatchSearchIviveChemicalByCichemIdErrorBody:
        match status_code:
            case 400 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_batch_search_ivive_chemical_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureBatchSearchIviveChemicalByCichemIdErrorBody]
] = _ExposureBatchSearchIviveChemicalByCichemIdError()

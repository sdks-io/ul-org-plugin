from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchIntakePathwayByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchIntakePathwayByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchIntakePathwayByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_intake_pathway_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchIntakePathwayByCichemIdErrorBody]
] = _ExposureSearchIntakePathwayByCichemIdError()

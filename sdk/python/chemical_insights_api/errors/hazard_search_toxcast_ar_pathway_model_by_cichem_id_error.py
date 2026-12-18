from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardSearchToxcastArPathwayModelByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardSearchToxcastArPathwayModelByCichemIdError:
    def map(self, status_code: int, content: bytes) -> HazardSearchToxcastArPathwayModelByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_search_toxcast_ar_pathway_model_by_cichem_id_error_mapper: Final[
    ErrorMapper[HazardSearchToxcastArPathwayModelByCichemIdErrorBody]
] = _HazardSearchToxcastArPathwayModelByCichemIdError()

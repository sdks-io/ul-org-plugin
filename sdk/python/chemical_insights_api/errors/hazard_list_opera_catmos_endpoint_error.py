from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

HazardListOperaCatmosEndpointErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _HazardListOperaCatmosEndpointError:
    def map(self, status_code: int, content: bytes) -> HazardListOperaCatmosEndpointErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


hazard_list_opera_catmos_endpoint_error_mapper: Final[
    ErrorMapper[HazardListOperaCatmosEndpointErrorBody]
] = _HazardListOperaCatmosEndpointError()

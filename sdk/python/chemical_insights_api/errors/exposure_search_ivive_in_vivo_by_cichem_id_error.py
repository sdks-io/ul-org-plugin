from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchIviveInVivoByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchIviveInVivoByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchIviveInVivoByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_ivive_in_vivo_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchIviveInVivoByCichemIdErrorBody]
] = _ExposureSearchIviveInVivoByCichemIdError()

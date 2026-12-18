from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ChemicalGetImageByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ChemicalGetImageByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ChemicalGetImageByCichemIdErrorBody:
        match status_code:
            case 400 | 404 | 422 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


chemical_get_image_by_cichem_id_error_mapper: Final[
    ErrorMapper[ChemicalGetImageByCichemIdErrorBody]
] = _ChemicalGetImageByCichemIdError()

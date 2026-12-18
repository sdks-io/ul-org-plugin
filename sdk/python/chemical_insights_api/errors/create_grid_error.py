from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

CreateGridErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _CreateGridError:
    def map(self, status_code: int, content: bytes) -> CreateGridErrorBody:
        match status_code:
            case 400 | 409 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


create_grid_error_mapper: Final[ErrorMapper[CreateGridErrorBody]] = _CreateGridError()

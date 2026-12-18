from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

CreateColumnsErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _CreateColumnsError:
    def map(self, status_code: int, content: bytes) -> CreateColumnsErrorBody:
        match status_code:
            case 400 | 404 | 409 | 413 | 415 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


create_columns_error_mapper: Final[ErrorMapper[CreateColumnsErrorBody]] = _CreateColumnsError()

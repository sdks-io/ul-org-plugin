from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureListMediaErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureListMediaError:
    def map(self, status_code: int, content: bytes) -> ExposureListMediaErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_list_media_error_mapper: Final[ErrorMapper[ExposureListMediaErrorBody]] = _ExposureListMediaError()

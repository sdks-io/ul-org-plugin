from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

GetExposureCacheStatusesErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _GetExposureCacheStatusesError:
    def map(self, status_code: int, content: bytes) -> GetExposureCacheStatusesErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


get_exposure_cache_statuses_error_mapper: Final[
    ErrorMapper[GetExposureCacheStatusesErrorBody]
] = _GetExposureCacheStatusesError()

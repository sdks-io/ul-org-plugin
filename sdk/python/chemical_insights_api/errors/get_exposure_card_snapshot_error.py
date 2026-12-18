from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

GetExposureCardSnapshotErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _GetExposureCardSnapshotError:
    def map(self, status_code: int, content: bytes) -> GetExposureCardSnapshotErrorBody:
        match status_code:
            case 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


get_exposure_card_snapshot_error_mapper: Final[
    ErrorMapper[GetExposureCardSnapshotErrorBody]
] = _GetExposureCardSnapshotError()

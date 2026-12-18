from __future__ import annotations

from dataclasses import dataclass
from typing import Final, TypeAlias

from ..core import ErrorMapper, RawError, decode_json
from ..models.problem_detail import ProblemDetail

ExposureSearchProductCategoryByCichemIdErrorBody: TypeAlias = ProblemDetail | RawError


@dataclass(frozen=True, slots=True)
class _ExposureSearchProductCategoryByCichemIdError:
    def map(self, status_code: int, content: bytes) -> ExposureSearchProductCategoryByCichemIdErrorBody:
        match status_code:
            case 400 | 500:
                return decode_json[ProblemDetail](content)
            case _:
                return RawError(status_code, content)


exposure_search_product_category_by_cichem_id_error_mapper: Final[
    ErrorMapper[ExposureSearchProductCategoryByCichemIdErrorBody]
] = _ExposureSearchProductCategoryByCichemIdError()

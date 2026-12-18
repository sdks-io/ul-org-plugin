from __future__ import annotations

import os
from collections.abc import Callable, Sequence
from functools import cached_property
from types import TracebackType

from typing_extensions import Self

from .apis.chemical_collections import ChemicalCollections
from .apis.chemical_details import ChemicalDetails
from .apis.chemical_identifiers import ChemicalIdentifiers
from .apis.chemical_image import ChemicalImage
from .apis.chemical_properties import ChemicalProperties
from .apis.chemical_reference_data import ChemicalReferenceData
from .apis.chemical_search import ChemicalSearch
from .apis.exposure_cache import ExposureCache
from .apis.exposure_cdr_consumer import ExposureCdrConsumer
from .apis.exposure_cdr_industrial import ExposureCdrIndustrial
from .apis.exposure_emission import ExposureEmission
from .apis.exposure_functional_use import ExposureFunctionalUse
from .apis.exposure_httk import ExposureHttk
from .apis.exposure_in_vitro_tk import ExposureInVitroTk
from .apis.exposure_intake import ExposureIntake
from .apis.exposure_ivive import ExposureIvive
from .apis.exposure_ivive_in_vivo import ExposureIviveInVivo
from .apis.exposure_list_presence import ExposureListPresence
from .apis.exposure_media import ExposureMedia
from .apis.exposure_products import ExposureProducts
from .apis.exposure_tk_summary import ExposureTkSummary
from .apis.exposure_use_definitions import ExposureUseDefinitions
from .apis.exposure_use_summary import ExposureUseSummary
from .apis.hazard_assay_annotation import HazardAssayAnnotation
from .apis.hazard_assay_bioactivity import HazardAssayBioactivity
from .apis.hazard_assay_mc import HazardAssayMc
from .apis.hazard_assay_sc import HazardAssaySc
from .apis.hazard_assessments import HazardAssessments
from .apis.hazard_htpp import HazardHtpp
from .apis.hazard_httr import HazardHttr
from .apis.hazard_in_vivo import HazardInVivo
from .apis.hazard_models_summary import HazardModelsSummary
from .apis.hazard_opera import HazardOpera
from .apis.hazard_skin_sensitization import HazardSkinSensitization
from .apis.hazard_tox_cast import HazardToxCast
from .apis.platform_api_keys import PlatformApiKeys
from .apis.platform_ui_config import PlatformUiConfig
from .auth import AuthSchemes
from .base_client import DEFAULT_TIMEOUT, BaseChemicalInsightsApiClient
from .core import (
    OPERATING_SYSTEM,
    PYTHON_RUNTIME,
    ApiKeyHeaderScheme,
    ApiKeyQueryScheme,
    HttpClient,
    Httpx2Client,
    LoggingOptionsOrDict,
    RawClient,
    RetryOptionsOrDict,
    SdkHook,
    SdkHooksDict,
    UnconfiguredAuthScheme,
    param,
)
from .server.server_config import ServerConfigOrDict


class ChemicalInsightsApiClient(BaseChemicalInsightsApiClient[RawClient]):
    def __init__(
        self,
        *,
        server_config: ServerConfigOrDict | None = None,
        timeout: float = DEFAULT_TIMEOUT,
        retry_options: int | RetryOptionsOrDict | None = None,
        logging_options: LoggingOptionsOrDict | None = None,
        hooks: Sequence[SdkHook] | SdkHooksDict | None = None,
        custom_http_client: HttpClient | None = None,
        api_key_header: str | Callable[[], str] | None = None,
        api_key_query: str | Callable[[], str] | None = None,
    ) -> None:
        super().__init__(
            server_config=server_config, timeout=timeout, retry_options=retry_options, logging_options=logging_options
        )
        self._raw_client = RawClient(
            http_client=custom_http_client if custom_http_client is not None else Httpx2Client(timeout=timeout),
            retry_options=self._retry_options,
            logging_options=self._logging_options,
            hooks=hooks if hooks is not None else [],
            global_headers=[
                param[str]("User-Agent", "ChemicalInsightsApiClient/1.0.0 Python"),
                param[str]("X-APIMatic-Lang", "Python"),
                param[str]("X-APIMatic-Package-Version", "1.0.0"),
                param[str]("X-APIMatic-Gen-Version", "4.0.0"),
                param[str]("X-APIMatic-OS", OPERATING_SYSTEM),
                param[str]("X-APIMatic-Runtime", PYTHON_RUNTIME),
            ],
        )
        if api_key_header is None:
            api_key_header = os.environ.get("CHEMICAL_INSIGHTS_API_API_KEY_HEADER", "").strip() or None
        if api_key_query is None:
            api_key_query = os.environ.get("CHEMICAL_INSIGHTS_API_API_KEY_QUERY", "").strip() or None
        self._auth = AuthSchemes(
            api_key_header=(
                ApiKeyHeaderScheme("x-api-key", api_key_header)
                if api_key_header is not None
                else UnconfiguredAuthScheme("api_key_header")
            ),
            api_key_query=(
                ApiKeyQueryScheme("api_key", api_key_query)
                if api_key_query is not None
                else UnconfiguredAuthScheme("api_key_query")
            ),
        )

    @cached_property
    def chemical_collections(self) -> ChemicalCollections:
        return ChemicalCollections(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_details(self) -> ChemicalDetails:
        return ChemicalDetails(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_identifiers(self) -> ChemicalIdentifiers:
        return ChemicalIdentifiers(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_image(self) -> ChemicalImage:
        return ChemicalImage(self._raw_client, self._server)

    @cached_property
    def chemical_properties(self) -> ChemicalProperties:
        return ChemicalProperties(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_reference_data(self) -> ChemicalReferenceData:
        return ChemicalReferenceData(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_search(self) -> ChemicalSearch:
        return ChemicalSearch(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cdr_consumer(self) -> ExposureCdrConsumer:
        return ExposureCdrConsumer(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cdr_industrial(self) -> ExposureCdrIndustrial:
        return ExposureCdrIndustrial(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cache(self) -> ExposureCache:
        return ExposureCache(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_emission(self) -> ExposureEmission:
        return ExposureEmission(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_functional_use(self) -> ExposureFunctionalUse:
        return ExposureFunctionalUse(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_httk(self) -> ExposureHttk:
        return ExposureHttk(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_ivive(self) -> ExposureIvive:
        return ExposureIvive(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_ivive_in_vivo(self) -> ExposureIviveInVivo:
        return ExposureIviveInVivo(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_in_vitro_tk(self) -> ExposureInVitroTk:
        return ExposureInVitroTk(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_intake(self) -> ExposureIntake:
        return ExposureIntake(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_list_presence(self) -> ExposureListPresence:
        return ExposureListPresence(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_media(self) -> ExposureMedia:
        return ExposureMedia(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_products(self) -> ExposureProducts:
        return ExposureProducts(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_tk_summary(self) -> ExposureTkSummary:
        return ExposureTkSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_use_definitions(self) -> ExposureUseDefinitions:
        return ExposureUseDefinitions(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_use_summary(self) -> ExposureUseSummary:
        return ExposureUseSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_annotation(self) -> HazardAssayAnnotation:
        return HazardAssayAnnotation(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_bioactivity(self) -> HazardAssayBioactivity:
        return HazardAssayBioactivity(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_mc(self) -> HazardAssayMc:
        return HazardAssayMc(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_sc(self) -> HazardAssaySc:
        return HazardAssaySc(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assessments(self) -> HazardAssessments:
        return HazardAssessments(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_htpp(self) -> HazardHtpp:
        return HazardHtpp(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_httr(self) -> HazardHttr:
        return HazardHttr(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_in_vivo(self) -> HazardInVivo:
        return HazardInVivo(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_models_summary(self) -> HazardModelsSummary:
        return HazardModelsSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_opera(self) -> HazardOpera:
        return HazardOpera(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_skin_sensitization(self) -> HazardSkinSensitization:
        return HazardSkinSensitization(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_tox_cast(self) -> HazardToxCast:
        return HazardToxCast(self._raw_client, self._server, self._auth)

    @cached_property
    def platform_api_keys(self) -> PlatformApiKeys:
        return PlatformApiKeys(self._raw_client, self._server)

    @cached_property
    def platform_ui_config(self) -> PlatformUiConfig:
        return PlatformUiConfig(self._raw_client, self._server)

    def close(self) -> None:
        self._raw_client.http_client.close()

    def __enter__(self) -> Self:
        return self

    def __exit__(
        self, exc_type: type[BaseException] | None, exc: BaseException | None, exc_tb: TracebackType | None
    ) -> None:
        self.close()


Client = ChemicalInsightsApiClient

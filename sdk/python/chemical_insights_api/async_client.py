from __future__ import annotations

import os
from collections.abc import Awaitable, Callable, Sequence
from functools import cached_property
from types import TracebackType

from typing_extensions import Self

from .apis.chemical_collections import AsyncChemicalCollections
from .apis.chemical_details import AsyncChemicalDetails
from .apis.chemical_identifiers import AsyncChemicalIdentifiers
from .apis.chemical_image import AsyncChemicalImage
from .apis.chemical_properties import AsyncChemicalProperties
from .apis.chemical_reference_data import AsyncChemicalReferenceData
from .apis.chemical_search import AsyncChemicalSearch
from .apis.exposure_cache import AsyncExposureCache
from .apis.exposure_cdr_consumer import AsyncExposureCdrConsumer
from .apis.exposure_cdr_industrial import AsyncExposureCdrIndustrial
from .apis.exposure_emission import AsyncExposureEmission
from .apis.exposure_functional_use import AsyncExposureFunctionalUse
from .apis.exposure_httk import AsyncExposureHttk
from .apis.exposure_in_vitro_tk import AsyncExposureInVitroTk
from .apis.exposure_intake import AsyncExposureIntake
from .apis.exposure_ivive import AsyncExposureIvive
from .apis.exposure_ivive_in_vivo import AsyncExposureIviveInVivo
from .apis.exposure_list_presence import AsyncExposureListPresence
from .apis.exposure_media import AsyncExposureMedia
from .apis.exposure_products import AsyncExposureProducts
from .apis.exposure_tk_summary import AsyncExposureTkSummary
from .apis.exposure_use_definitions import AsyncExposureUseDefinitions
from .apis.exposure_use_summary import AsyncExposureUseSummary
from .apis.hazard_assay_annotation import AsyncHazardAssayAnnotation
from .apis.hazard_assay_bioactivity import AsyncHazardAssayBioactivity
from .apis.hazard_assay_mc import AsyncHazardAssayMc
from .apis.hazard_assay_sc import AsyncHazardAssaySc
from .apis.hazard_assessments import AsyncHazardAssessments
from .apis.hazard_htpp import AsyncHazardHtpp
from .apis.hazard_httr import AsyncHazardHttr
from .apis.hazard_in_vivo import AsyncHazardInVivo
from .apis.hazard_models_summary import AsyncHazardModelsSummary
from .apis.hazard_opera import AsyncHazardOpera
from .apis.hazard_skin_sensitization import AsyncHazardSkinSensitization
from .apis.hazard_tox_cast import AsyncHazardToxCast
from .apis.platform_api_keys import AsyncPlatformApiKeys
from .apis.platform_ui_config import AsyncPlatformUiConfig
from .auth import AsyncAuthSchemes
from .base_client import DEFAULT_TIMEOUT, BaseChemicalInsightsApiClient
from .core import (
    OPERATING_SYSTEM,
    PYTHON_RUNTIME,
    AsyncApiKeyHeaderScheme,
    AsyncApiKeyQueryScheme,
    AsyncHttpClient,
    AsyncHttpx2Client,
    AsyncRawClient,
    AsyncSdkHook,
    AsyncSdkHooksDict,
    LoggingOptionsOrDict,
    RetryOptionsOrDict,
    UnconfiguredAuthScheme,
    param,
)
from .server.server_config import ServerConfigOrDict


class AsyncChemicalInsightsApiClient(BaseChemicalInsightsApiClient[AsyncRawClient]):
    def __init__(
        self,
        *,
        server_config: ServerConfigOrDict | None = None,
        timeout: float = DEFAULT_TIMEOUT,
        retry_options: int | RetryOptionsOrDict | None = None,
        logging_options: LoggingOptionsOrDict | None = None,
        hooks: Sequence[AsyncSdkHook] | AsyncSdkHooksDict | None = None,
        custom_async_http_client: AsyncHttpClient | None = None,
        api_key_header: str | Callable[[], Awaitable[str]] | None = None,
        api_key_query: str | Callable[[], Awaitable[str]] | None = None,
    ) -> None:
        super().__init__(
            server_config=server_config, timeout=timeout, retry_options=retry_options, logging_options=logging_options
        )
        self._raw_client = AsyncRawClient(
            http_client=(
                custom_async_http_client if custom_async_http_client is not None else AsyncHttpx2Client(timeout=timeout)
            ),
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
        self._auth = AsyncAuthSchemes(
            api_key_header=(
                AsyncApiKeyHeaderScheme("x-api-key", api_key_header)
                if api_key_header is not None
                else UnconfiguredAuthScheme("api_key_header")
            ),
            api_key_query=(
                AsyncApiKeyQueryScheme("api_key", api_key_query)
                if api_key_query is not None
                else UnconfiguredAuthScheme("api_key_query")
            ),
        )

    @cached_property
    def chemical_collections(self) -> AsyncChemicalCollections:
        return AsyncChemicalCollections(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_details(self) -> AsyncChemicalDetails:
        return AsyncChemicalDetails(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_identifiers(self) -> AsyncChemicalIdentifiers:
        return AsyncChemicalIdentifiers(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_image(self) -> AsyncChemicalImage:
        return AsyncChemicalImage(self._raw_client, self._server)

    @cached_property
    def chemical_properties(self) -> AsyncChemicalProperties:
        return AsyncChemicalProperties(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_reference_data(self) -> AsyncChemicalReferenceData:
        return AsyncChemicalReferenceData(self._raw_client, self._server, self._auth)

    @cached_property
    def chemical_search(self) -> AsyncChemicalSearch:
        return AsyncChemicalSearch(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cdr_consumer(self) -> AsyncExposureCdrConsumer:
        return AsyncExposureCdrConsumer(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cdr_industrial(self) -> AsyncExposureCdrIndustrial:
        return AsyncExposureCdrIndustrial(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_cache(self) -> AsyncExposureCache:
        return AsyncExposureCache(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_emission(self) -> AsyncExposureEmission:
        return AsyncExposureEmission(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_functional_use(self) -> AsyncExposureFunctionalUse:
        return AsyncExposureFunctionalUse(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_httk(self) -> AsyncExposureHttk:
        return AsyncExposureHttk(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_ivive(self) -> AsyncExposureIvive:
        return AsyncExposureIvive(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_ivive_in_vivo(self) -> AsyncExposureIviveInVivo:
        return AsyncExposureIviveInVivo(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_in_vitro_tk(self) -> AsyncExposureInVitroTk:
        return AsyncExposureInVitroTk(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_intake(self) -> AsyncExposureIntake:
        return AsyncExposureIntake(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_list_presence(self) -> AsyncExposureListPresence:
        return AsyncExposureListPresence(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_media(self) -> AsyncExposureMedia:
        return AsyncExposureMedia(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_products(self) -> AsyncExposureProducts:
        return AsyncExposureProducts(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_tk_summary(self) -> AsyncExposureTkSummary:
        return AsyncExposureTkSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_use_definitions(self) -> AsyncExposureUseDefinitions:
        return AsyncExposureUseDefinitions(self._raw_client, self._server, self._auth)

    @cached_property
    def exposure_use_summary(self) -> AsyncExposureUseSummary:
        return AsyncExposureUseSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_annotation(self) -> AsyncHazardAssayAnnotation:
        return AsyncHazardAssayAnnotation(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_bioactivity(self) -> AsyncHazardAssayBioactivity:
        return AsyncHazardAssayBioactivity(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_mc(self) -> AsyncHazardAssayMc:
        return AsyncHazardAssayMc(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assay_sc(self) -> AsyncHazardAssaySc:
        return AsyncHazardAssaySc(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_assessments(self) -> AsyncHazardAssessments:
        return AsyncHazardAssessments(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_htpp(self) -> AsyncHazardHtpp:
        return AsyncHazardHtpp(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_httr(self) -> AsyncHazardHttr:
        return AsyncHazardHttr(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_in_vivo(self) -> AsyncHazardInVivo:
        return AsyncHazardInVivo(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_models_summary(self) -> AsyncHazardModelsSummary:
        return AsyncHazardModelsSummary(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_opera(self) -> AsyncHazardOpera:
        return AsyncHazardOpera(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_skin_sensitization(self) -> AsyncHazardSkinSensitization:
        return AsyncHazardSkinSensitization(self._raw_client, self._server, self._auth)

    @cached_property
    def hazard_tox_cast(self) -> AsyncHazardToxCast:
        return AsyncHazardToxCast(self._raw_client, self._server, self._auth)

    @cached_property
    def platform_api_keys(self) -> AsyncPlatformApiKeys:
        return AsyncPlatformApiKeys(self._raw_client, self._server)

    @cached_property
    def platform_ui_config(self) -> AsyncPlatformUiConfig:
        return AsyncPlatformUiConfig(self._raw_client, self._server)

    async def aclose(self) -> None:
        await self._raw_client.http_client.aclose()

    async def __aenter__(self) -> Self:
        return self

    async def __aexit__(
        self, exc_type: type[BaseException] | None, exc: BaseException | None, exc_tb: TracebackType | None
    ) -> None:
        await self.aclose()


AsyncClient = AsyncChemicalInsightsApiClient

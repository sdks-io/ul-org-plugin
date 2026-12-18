using System;
using System.Text.Json.Serialization;
using ChemicalInsightsApi.Core.Models;

namespace ChemicalInsightsApi.Models;

/// <summary>
/// In vivo summary record - filtered projection (human, dose-response, endocrine-screening, mortality-response)
/// </summary>
public record InVivoSummaryProjectionResponse
{
    /// <summary>
    /// Date when data was exported from database version
    /// </summary>
    [JsonPropertyName("exportDate")]
    public required DateTimeOffset ExportDate { get; init; }

    /// <summary>
    /// Database version
    /// </summary>
    [JsonPropertyName("dataVersion")]
    public required string DataVersion
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// DSSTox generic substance ID
    /// </summary>
    [JsonPropertyName("dtxsid")]
    public required string Dtxsid
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Originator of source data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("source")]
    public string? Source { get; init; }

    /// <summary>
    /// Originator subgroup of source data
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subSource")]
    public string? SubSource { get; init; }

    /// <summary>
    /// Effect level type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseType")]
    public string? ResponseType { get; init; }

    /// <summary>
    /// Effect level subtype
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseTypeModifier")]
    public string? ResponseTypeModifier { get; init; }

    /// <summary>
    /// Categorization of effect level type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseTypeSupercategory")]
    public string? ResponseTypeSupercategory { get; init; }

    /// <summary>
    /// Qualifier on the numeric value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseQualifier")]
    public string? ResponseQualifier { get; init; }

    /// <summary>
    /// Numeric value of the record, corresponding to the toxval_type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseValue")]
    public double? ResponseValue { get; init; }

    /// <summary>
    /// Units of the numeric value
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseUnits")]
    public string? ResponseUnits { get; init; }

    /// <summary>
    /// Study category based on exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyType")]
    public string? StudyType { get; init; }

    /// <summary>
    /// Categorical description of exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationClass")]
    public string? DurationClass { get; init; }

    /// <summary>
    /// Numeric length of exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationValue")]
    public double? DurationValue { get; init; }

    /// <summary>
    /// Units of the numeric exposure duration
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationUnits")]
    public string? DurationUnits { get; init; }

    /// <summary>
    /// Common name of the studied species
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("speciesCommon")]
    public string? SpeciesCommon { get; init; }

    /// <summary>
    /// Strain of the studied species
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("strain")]
    public string? Strain { get; init; }

    /// <summary>
    /// Sex of the studied species
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sex")]
    public string? Sex { get; init; }

    /// <summary>
    /// Generation in which the observation was made
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("generation")]
    public string? Generation { get; init; }

    /// <summary>
    /// Lifestage in which the observation was made
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureLifestage")]
    public string? ExposureLifestage { get; init; }

    /// <summary>
    /// Exposure route to the test chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureRoute")]
    public string? ExposureRoute { get; init; }

    /// <summary>
    /// Method through which test chemical exposure occurred
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureMethod")]
    public string? ExposureMethod { get; init; }

    /// <summary>
    /// Form or vehicle of test chemical exposure
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("vehicle")]
    public string? Vehicle { get; init; }

    /// <summary>
    /// Test chemical vehicle
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("media")]
    public string? Media { get; init; }

    /// <summary>
    /// Treatment-related effect observed within the study group
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("toxicologicalEffect")]
    public string? ToxicologicalEffect { get; init; }

    /// <summary>
    /// A flag of whether the record represents data from an experimental study for the test chemical
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("testType")]
    public string? TestType { get; init; }

    /// <summary>
    /// A group of records within a source from the same study
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyGroup")]
    public string? StudyGroup { get; init; }

    /// <summary>
    /// Long form of the reference
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("citation")]
    public string? Citation { get; init; }

    /// <summary>
    /// The reference Digital Object Identifier
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doi")]
    public string? Doi { get; init; }

    /// <summary>
    /// Report year
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reportYear")]
    public string? ReportYear { get; init; }

    /// <summary>
    /// Study guideline reported by the data source for the record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("testGuideline")]
    public string? TestGuideline { get; init; }

    /// <summary>
    /// Unique identifier for a record based on select record field values
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceHash")]
    public string? SourceHash { get; init; }

    /// <summary>
    /// URL for the source
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("sourceUrl")]
    public string? SourceUrl { get; init; }

    /// <summary>
    /// URL for the subsource
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("subsourceUrl")]
    public string? SubsourceUrl { get; init; }

    /// <summary>
    /// Clowder document link
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("storedSourceRecord")]
    public string? StoredSourceRecord { get; init; }

    /// <summary>
    /// Tag for if the document is where the record was extracted or an additional reference document
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("recordSourceLevel")]
    public string? RecordSourceLevel { get; init; }

    /// <summary>
    /// Age at exposure (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureAge")]
    public string? ExposureAge { get; init; }

    /// <summary>
    /// Units of exposure age (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureAgeUnits")]
    public string? ExposureAgeUnits { get; init; }

    /// <summary>
    /// The year in which the observation was made
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("studyYear")]
    public string? StudyYear { get; init; }

    /// <summary>
    /// Study population (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("population")]
    public string? Population { get; init; }

    /// <summary>
    /// Key finding (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("keyFinding")]
    public string? KeyFinding { get; init; }

    /// <summary>
    /// Limit test indicator (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("limitTest")]
    public string? LimitTest { get; init; }

    /// <summary>
    /// Doses tested (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("dosesTested")]
    public string? DosesTested { get; init; }

    /// <summary>
    /// Dose frequency (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("doseFrequency")]
    public string? DoseFrequency { get; init; }

    /// <summary>
    /// Number of individuals per sex per dose (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("numberIndividualsPerSexPerDose")]
    public string? NumberIndividualsPerSexPerDose { get; init; }

    /// <summary>
    /// Outcome lifestage (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("outcomeLifestage")]
    public string? OutcomeLifestage { get; init; }

    /// <summary>
    /// Organ system (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("organSystem")]
    public string? OrganSystem { get; init; }

    /// <summary>
    /// Reliability score (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("reliabilityScore")]
    public string? ReliabilityScore { get; init; }

    /// <summary>
    /// Chemical form (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalForm")]
    public string? ChemicalForm { get; init; }

    /// <summary>
    /// Application site (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("applicationSite")]
    public string? ApplicationSite { get; init; }

    /// <summary>
    /// Skin preparation (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("skinPreparation")]
    public string? SkinPreparation { get; init; }

    /// <summary>
    /// Clipped fur (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("clippedFur")]
    public string? ClippedFur { get; init; }

    /// <summary>
    /// Coverage area (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coverageArea")]
    public string? CoverageArea { get; init; }

    /// <summary>
    /// Coverage area units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("coverageAreaUnits")]
    public string? CoverageAreaUnits { get; init; }

    /// <summary>
    /// Applied dose (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("appliedDose")]
    public string? AppliedDose { get; init; }

    /// <summary>
    /// Applied dose units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("appliedDoseUnits")]
    public string? AppliedDoseUnits { get; init; }

    /// <summary>
    /// Concentration (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("concentration")]
    public string? Concentration { get; init; }

    /// <summary>
    /// Concentration units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("concentrationUnits")]
    public string? ConcentrationUnits { get; init; }

    /// <summary>
    /// Exposure duration per application (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureDurationPerApplication")]
    public string? ExposureDurationPerApplication { get; init; }

    /// <summary>
    /// Exposure duration per application units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("exposureDurationPerApplicationUnits")]
    public string? ExposureDurationPerApplicationUnits { get; init; }

    /// <summary>
    /// Chemical phase (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("chemicalPhase")]
    public string? ChemicalPhase { get; init; }

    /// <summary>
    /// Particle diameter (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("particleDiameter")]
    public string? ParticleDiameter { get; init; }

    /// <summary>
    /// Particle diameter units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("particleDiameterUnits")]
    public string? ParticleDiameterUnits { get; init; }

    /// <summary>
    /// Injection site (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("injectionSite")]
    public string? InjectionSite { get; init; }

    /// <summary>
    /// Injection volume (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("injectionVolume")]
    public string? InjectionVolume { get; init; }

    /// <summary>
    /// Injection volume units (informational)
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("injectionVolumeUnits")]
    public string? InjectionVolumeUnits { get; init; }

    /// <summary>
    /// Autoincrement unique record identifier column
    /// </summary>
    [JsonPropertyName("id")]
    public required int Id { get; init; }

    /// <summary>
    /// Chemical Insights Unique Chemical ID
    /// </summary>
    [JsonPropertyName("cichemId")]
    public required string CichemId
    {
        get;
        init => field = value ?? throw new ArgumentNullException(nameof(value));
    }

    /// <summary>
    /// Autoincremented database identifier for a unique ToxValDB (tamdb) record
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("tamdbId")]
    public int? TamdbId { get; init; }

    /// <summary>
    /// Assay family classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("assayFamily")]
    public string? AssayFamily { get; init; }

    /// <summary>
    /// Adjustment applied to the response type classification
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseTypeAdjustment")]
    public string? ResponseTypeAdjustment { get; init; }

    /// <summary>
    /// Category of the response type
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("responseTypeCategory")]
    public string? ResponseTypeCategory { get; init; }

    /// <summary>
    /// Exposure duration expressed in days
    /// </summary>
    [JsonIgnore(Condition = JsonIgnoreCondition.WhenWritingNull)]
    [JsonPropertyName("durationDays")]
    public double? DurationDays { get; init; }

    [JsonExtensionData]
    public AdditionalProperties AdditionalProperties { get; init; } = [];
}

library MedicationSafetyRules version '1.0.0'

using FHIR version '4.0.1'
include FHIRHelpers version '4.0.1'

codesystem "RiskClassificationSystem": 'http://example.org/fhir/CodeSystem/risk-classification-system'
code "UnlikelyHighCertainty": '1' from "RiskClassificationSystem"
code "UnlikelyLowCertainty": '2' from "RiskClassificationSystem"
code "PotentialRiskLowCertainty": '3' from "RiskClassificationSystem"
code "PotentialRiskModerateToHighCertainty": '4' from "RiskClassificationSystem"
code "IdentifiedRisk": '5' from "RiskClassificationSystem"

context Patient

define function GetMedicationSafety(medication Medication):
  let riskClassification = GetRiskClassification(medication)
  return {
    medication: medication,
    riskLevel: riskClassification,
    recommendation: GetRecommendation(riskClassification),
    advice: GetPregnancyAdvice(medication)
  }

define function GetRiskClassification(medication Medication):
  medication.extension.where(url = 'http://example.org/fhir/StructureDefinition/risk-classification').value as CodeableConcept

define function GetRecommendation(riskClassification CodeableConcept):
  case
    when riskClassification ~ "UnlikelyHighCertainty" then 'Safe to use during pregnancy'
    when riskClassification ~ "UnlikelyLowCertainty" then 'Likely safe to use during pregnancy, but limited data available'
    when riskClassification ~ "PotentialRiskLowCertainty" then 'Use with caution during pregnancy, limited safety data available'
    when riskClassification ~ "PotentialRiskModerateToHighCertainty" then 'Avoid use during pregnancy unless benefits outweigh risks'
    when riskClassification ~ "IdentifiedRisk" then 'Contraindicated during pregnancy'
    else 'Unknown risk level'
  end

define function GetPregnancyAdvice(medication Medication):
  medication.extension.where(url = 'http://example.org/fhir/StructureDefinition/pregnancy-advice').value as string

define function GetReferenceInformation(medication Medication):
  medication.extension.where(url = 'http://example.org/fhir/StructureDefinition/reference-information').extension

define function HasHighRisk(medication Medication):
  let riskClassification = GetRiskClassification(medication)
  return riskClassification ~ "PotentialRiskModerateToHighCertainty" or riskClassification ~ "IdentifiedRisk"

define function RequiresCaution(medication Medication):
  let riskClassification = GetRiskClassification(medication)
  return riskClassification ~ "PotentialRiskLowCertainty" 
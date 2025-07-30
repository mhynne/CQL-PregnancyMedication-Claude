library MedicationSafetyRules version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1'

codesystem "SNOMEDCT": 'http://snomed.info/sct'
codesystem "RiskClassification": 'http://example.org/fhir/CodeSystem/risk-classification'
codesystem "LOINC": 'http://loinc.org'

valueset "Medicines": 'http://example.org/fhir/ValueSet/medicines'
valueset "Risk Classifications": 'http://example.org/fhir/ValueSet/risk-classification'

context Patient

// Identify if the patient is pregnant
// Looks for a Condition or Observation indicating pregnancy
// LOINC 21006-3 = "Pregnancy status" (value pregnant = SNOMED 77386006)
define "Is Pregnant":
  exists (
    [Observation: Code '21006-3' from "LOINC"] O
      where O.value is CodeableConcept
        and exists (O.value.coding C where C.code = '77386006' and C.system = 'http://snomed.info/sct')
  )
  or
  exists (
    [Condition: Code '77386006' from "SNOMEDCT"]
  )

// Get all medications for the patient
// Handles FHIR R4: medication as CodeableConcept or Reference (only CodeableConcept supported here)
define "Patient Medications":
  ( [MedicationRequest] MR
      where MR.status in { 'active', 'completed' }
      return
        case
          when MR.medication is CodeableConcept then MR.medication as CodeableConcept
          else null
        end
  )
  union
  ( [MedicationStatement] MS
      where MS.status in { 'active', 'completed' }
      return
        case
          when MS.medication is CodeableConcept then MS.medication as CodeableConcept
          else null
        end
  )

// Check if any medication is high risk (risk classification 4 or 5)
define "High Risk Medication Requested":
  exists (
    "Patient Medications" M
      where exists (M.coding C where C in "Medicines")
        and (
          GetRiskClassification(M) = '4' or GetRiskClassification(M) = '5'
        )
  )

// Get risk classification for a medication
define function GetRiskClassification(medication CodeableConcept):
  case
    when exists (medication.coding C where C.code = '774427000') then '5' // Acitretin
    when exists (medication.coding C where C.code = '774656009') then '4' // Acetylsalisylsyre
    when exists (medication.coding C where C.code = '775149006') then '2' // Cetylpyridin
    else null
  end

// Get advice for a medication
define function GetAdvice(medication CodeableConcept):
  case
    when exists (medication.coding C where C.code = '774427000') then 'High risk of malformations. Discontinue 2 years before pregnancy.'
    when exists (medication.coding C where C.code = '774656009') then 'NSAIDs may increase risk of malformations. Use with caution.'
    when exists (medication.coding C where C.code = '775149006') then 'Limited data, likely low systemic absorption.'
    else null
  end

// Main rule: If pregnant and high-risk medication requested, return advice and risk classification
define "Medication Safety Advice":
  if "Is Pregnant" and "High Risk Medication Requested" then
    (
      "Patient Medications" M
        where exists (M.coding C where C in "Medicines")
          and (GetRiskClassification(M) = '4' or GetRiskClassification(M) = '5')
        return {
          medication: M,
          riskClassification: GetRiskClassification(M),
          advice: GetAdvice(M)
        }
    )
  else null

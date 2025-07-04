library MedicationSafetyRules version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1'

codesystem "SNOMEDCT": 'http://snomed.info/sct'
codesystem "RiskClassification": 'http://example.org/fhir/CodeSystem/risk-classification'

valueset "High Risk Medications": 'http://example.org/fhir/ValueSet/high-risk-medications'
valueset "All Risk Classifications": 'http://example.org/fhir/ValueSet/all-risk-classifications'

context Patient

// Identify if the patient is pregnant
// Looks for a Condition or Observation indicating pregnancy
// SNOMED CT code 77386006 = "Pregnant"
define "Is Pregnant":
  exists (
    [Observation: Code '77386006' from "SNOMEDCT"]
      union
    [Condition: Code '77386006' from "SNOMEDCT"]
  )

// Get all medications for the patient
// Assumes MedicationRequest or MedicationStatement resources are available
// Error handling: returns empty if no medications found
define "Patient Medications":
  ( [MedicationRequest] MR
      where MR.status in { 'active', 'completed' }
      return MR.medication as CodeableConcept
  )
  union
  ( [MedicationStatement] MS
      where MS.status in { 'active', 'completed' }
      return MS.medication as CodeableConcept
  )

// Check if any medication is high risk
define "High Risk Medication Requested":
  exists (
    "Patient Medications" M
      where M in "High Risk Medications"
  )

// Get risk classification and advice for each high-risk medication
// This would typically be implemented via a lookup table or terminology service
// Here, we use a placeholder function
// Error handling: returns null if not found
define function GetRiskClassification(medication CodeableConcept):
  // Placeholder: Replace with actual mapping logic or terminology lookup
  case
    when medication.coding[0].code = '774427000' then '5. Identified risk'
    when medication.coding[0].code = '774656009' then '4. Potential risk – moderate to high certainty'
    when medication.coding[0].code = '775149006' then '2. Unlikely – low certainty'
    else null
  end

define function GetAdvice(medication CodeableConcept):
  // Placeholder: Replace with actual mapping logic or terminology lookup
  case
    when medication.coding[0].code = '774427000' then 'High risk of malformations. Discontinue 2 years before pregnancy.'
    when medication.coding[0].code = '774656009' then 'NSAIDs may increase risk of malformations. Use with caution.'
    when medication.coding[0].code = '775149006' then 'Limited data, likely low systemic absorption.'
    else null
  end

// Main rule: If pregnant and high-risk medication requested, return advice and risk classification
define "Medication Safety Advice":
  if "Is Pregnant" and "High Risk Medication Requested" then
    (
      "Patient Medications" M
        where M in "High Risk Medications"
        return {
          medication: M,
          riskClassification: GetRiskClassification(M),
          advice: GetAdvice(M)
        }
    )
  else null

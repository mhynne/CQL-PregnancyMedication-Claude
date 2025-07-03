library MedicationSafetyRules version '1.0.0'

using FHIR version '4.0.1'

include PregnancyMedicationRisk as ValueSet

context Patient

// Define logic to identify pregnant patients based on the pregnancy status extension
// The extension uses SNOMED CT code '77386006' to indicate pregnancy
define "PregnantPatients":
  Patient.extension.where(
    extension.url = 'http://hl7.org/fhir/StructureDefinition/patient-pregnancyStatus' and
    extension.valueCodeableConcept.coding.where(
      coding.system = 'http://snomed.info/sct' and
      coding.code = '77386006'
    ).exists()
  )

// Define logic to assess the risk of medications during pregnancy
// The logic uses SNOMED CT codes to match medications in the PregnancyMedicationRisk ValueSet
// Returns the medication name and its associated risk classification
define "MedicationRiskAssessment":
  [MedicationRequest] R
    where R.medicationCodeableConcept.coding in "PregnancyMedicationRisk"
    return {
      medication: R.medicationCodeableConcept.text,
      risk: case
        when R.medicationCodeableConcept.coding.code = '772187006' then '4. Potential risk – moderate to high certainty'
        when R.medicationCodeableConcept.coding.code = '774424007' then '1. Unlikely – high certainty'
        when R.medicationCodeableConcept.coding.code = '774656009' then '4. Potential risk – moderate to high certainty'
        when R.medicationCodeableConcept.coding.code = '774427000' then '5. Identified risk'
        when R.medicationCodeableConcept.coding.code = '773368003' then '5. Identified risk'
        when R.medicationCodeableConcept.coding.code = '777037006' then '1. Unlikely – high certainty'
        when R.medicationCodeableConcept.coding.code = '775082006' then '3. Potential risk – low certainty'
        when R.medicationCodeableConcept.coding.code = '775149006' then '2. Unlikely – low certainty'
        when R.medicationCodeableConcept.coding.code = '776474006' then '3. Potential risk – low certainty'
        when R.medicationCodeableConcept.coding.code = '776554001' then '4. Potential risk – moderate to high certainty'
        else 'Unknown risk'
      end
    }
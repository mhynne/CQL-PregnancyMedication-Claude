library MedicationPregnancyLogic version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1'

valueset "Medicines": 'http://example.org/fhir/ValueSet/medicines'
valueset "RiskClassification": 'http://example.org/fhir/ValueSet/risk-classification'

context Patient

/*
  Logic to identify medications using the Medicines value set.
*/
define "Medications in Medicines ValueSet":
  [MedicationRequest] M
    where M.medication as FHIR.CodeableConcept in "Medicines"

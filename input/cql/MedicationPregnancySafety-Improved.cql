/*
 * MedicationPregnancySafety.cql
 * 
 * Clinical Quality Language (CQL) Library for Medication Pregnancy Safety Decision Support
 * 
 * Purpose: Assess medication safety for pregnant patients by:
 * 1. Detecting if a patient is pregnant
 * 2. Identifying active medications with pregnancy risk classifications
 * 3. Providing risk classifications and advice for risky medications
 * 
 * Compliance: HL7 CQL 1.5 specification and FHIR R4
 * Created: September 13, 2025
 * Version: 1.0.1 (Improved formatting and best practices)
 */

library MedicationPregnancySafety version '1.0.1'

using FHIR version '4.0.1'

// Include required FHIR helpers for FHIR data type operations
include FHIRHelpers version '4.0.1' called FHIRHelpers

// Include the medication risk mapping library
include MedicationRiskMapping version '1.0.0' called MRM

// ValueSet references using canonical URLs as specified
valueset "Medicines ValueSet": 'http://example.org/fhir/ValueSet/medicines'
valueset "Risk Classification ValueSet": 'http://example.org/fhir/ValueSet/risk-classification'

// Code systems
codesystem "LOINC": 'http://loinc.org'
codesystem "SNOMED": 'http://snomed.info/sct'

// Pregnancy detection codes
code "Pregnancy Status": '21006-3' from "LOINC" display 'Pregnancy status'
code "Pregnant": '77386006' from "SNOMED" display 'Pregnant'
code "Not Pregnant": '60001007' from "SNOMED" display 'Not pregnant'

// Context: This library operates on individual patients
context Patient

/*
 * DATA RETRIEVAL FUNCTIONS
 */

/*
 * Determines if the current patient is pregnant based on active pregnancy observations
 * Returns: true if patient has a final pregnancy observation with "Pregnant" status
 */
define "IsPatientPregnant":
  exists(
    [Observation: "Pregnancy Status"] PregnancyObs
      where PregnancyObs.status = 'final'
        and PregnancyObs.value is not null
        and (PregnancyObs.value as CodeableConcept) ~ "Pregnant"
  )

/*
 * Retrieves all active medication requests for the current patient
 * Returns: List of active MedicationRequest resources
 */
define "ActiveMedicationRequests":
  [MedicationRequest] MedReq
    where MedReq.status = 'active'
      and MedReq.intent = 'order'

/*
 * Filters active medications to only those in the medicines valueset
 * Returns: List of MedicationRequest resources for medicines with known classifications
 */
define "ActiveMedicationsInMedicinesValueSet":
  "ActiveMedicationRequests" MedReq
    where (MedReq.medication as CodeableConcept) in "Medicines ValueSet"

/*
 * Gets medications that have pregnancy risk information available
 * Returns: List of MedicationRequest resources with pregnancy risk data
 */
define "MedicationsWithPregnancyRiskInfo":
  "ActiveMedicationsInMedicinesValueSet" MedReq
    let medicationCode: (MedReq.medication as CodeableConcept).coding[0]
    where MRM."HasPregnancyRiskInformation"(medicationCode)

/*
 * ASSESSMENT FUNCTIONS
 */

/*
 * Determines the highest risk level among all active medications
 * Returns: The highest risk level as integer, or null if no risky medications
 */
define "HighestRiskLevel":
  if "IsPatientPregnant" and exists("MedicationsWithPregnancyRiskInfo") then
    Max(
      "MedicationsWithPregnancyRiskInfo" MedReq
        let medicationCode: (MedReq.medication as CodeableConcept).coding[0],
            riskLevel: MRM."GetMedicationRiskLevel"(medicationCode)
        return 
          case riskLevel
            when MRM."Risk5" then 5
            when MRM."Risk4" then 4
            when MRM."Risk3" then 3
            when MRM."Risk2" then 2
            when MRM."Risk1" then 1
            else 0
          end
    )
  else
    null

/*
 * ALERT GENERATION FUNCTIONS
 */

/*
 * Generates pregnancy medication alerts for pregnant patients
 * This is the main function that combines pregnancy detection with medication risk assessment
 * Returns: List of medication alerts with risk classifications and advice
 */
define "PregnancyMedicationAlerts":
  if "IsPatientPregnant" then
    "MedicationsWithPregnancyRiskInfo" MedReq
      let medicationCode: (MedReq.medication as FHIR.CodeableConcept).coding[0],
          riskLevel: MRM."GetMedicationRiskLevel"(medicationCode),
          riskDisplay: MRM."GetRiskClassificationDisplay"(riskLevel),
          advice: MRM."GetMedicationAdvice"(medicationCode),
          alertLevel: case
            when riskLevel = MRM."Risk5" then 'CRITICAL'
            when riskLevel = MRM."Risk4" then 'HIGH'
            when riskLevel = MRM."Risk3" then 'MODERATE'
            when riskLevel = MRM."Risk2" then 'LOW'
            when riskLevel = MRM."Risk1" then 'INFO'
            else 'UNKNOWN'
          end
      return Tuple {
        medicationRequestId: MedReq.id,
        medicationCode: medicationCode.code,
        medicationDisplay: medicationCode.display,
        riskLevel: riskLevel.code,
        riskClassification: riskDisplay,
        advice: advice,
        alertLevel: alertLevel
      }
  else
    {} as List<Tuple {
      medicationRequestId: System.String,
      medicationCode: System.String,
      medicationDisplay: System.String,
      riskLevel: System.String,
      riskClassification: System.String,
      advice: System.String,
      alertLevel: System.String
    }>

/*
 * Generates a clinical recommendation based on the medication risk assessment
 * Returns: Text recommendation for clinical decision making
 */
define "ClinicalRecommendation":
  case "HighestRiskLevel"
    when 5 then 
      'URGENT: Patient is pregnant and taking medication(s) with identified risk. ' +
      'Review immediately and consider discontinuation or alternative therapy.'
    when 4 then 
      'HIGH PRIORITY: Patient is pregnant and taking medication(s) with potential ' +
      'moderate to high risk. Review benefit-risk ratio and consider alternatives.'
    when 3 then 
      'MONITOR: Patient is pregnant and taking medication(s) with potential low ' +
      'certainty risk. Monitor closely and review if safer alternatives are available.'
    when 2 then 
      'LOW CONCERN: Patient is pregnant and taking medication(s) with unlikely ' +
      'low certainty risk. Continue monitoring.'
    when 1 then 
      'MINIMAL CONCERN: Patient is pregnant and taking medication(s) with unlikely ' +
      'high certainty risk. Continue current therapy with routine monitoring.'
    else 
      if "IsPatientPregnant" and exists("ActiveMedicationRequests") then
        'Patient is pregnant. Review all medications for pregnancy safety - ' +
        'some medications may not have established safety profiles.'
      else if "IsPatientPregnant" then
        'Patient is pregnant with no active medications documented.'
      else
        'Patient is not pregnant. No pregnancy-related medication concerns at this time.'
  end

/*
 * UTILITY FUNCTIONS
 */

/*
 * Checks if patient has any medications without pregnancy safety information
 * Returns: List of medications lacking pregnancy risk data
 */
define "MedicationsWithoutPregnancyInfo":
  if "IsPatientPregnant" then
    "ActiveMedicationRequests" MedReq
      let medicationCode: (MedReq.medication as FHIR.CodeableConcept).coding[0]
      where not MRM."HasPregnancyRiskInformation"(medicationCode)
      return Tuple {
        medicationRequestId: MedReq.id,
        medicationCode: medicationCode.code,
        medicationDisplay: medicationCode.display,
        note: 'No pregnancy safety information available - consult clinical resources'
      }
  else
    {} as List<Tuple {
      medicationRequestId: System.String,
      medicationCode: System.String,
      medicationDisplay: System.String,
      note: System.String
    }>

/*
 * SUMMARY FUNCTIONS
 */

/*
 * Provides a summary of the patient's pregnancy status and medication safety assessment
 * Returns: Tuple with patient summary information
 */
define "PatientPregnancySafetySummary":
  Tuple {
    patientId: Patient.id,
    isPregnant: "IsPatientPregnant",
    totalActiveMedications: Count("ActiveMedicationRequests"),
    medicationsWithRiskInfo: Count("MedicationsWithPregnancyRiskInfo"),
    medicationsWithoutRiskInfo: Count("MedicationsWithoutPregnancyInfo"),
    highestRiskLevel: "HighestRiskLevel",
    alertsGenerated: Count("PregnancyMedicationAlerts")
  }

/*
 * Final assessment that combines all alerts and recommendations
 * This is the primary output for clinical decision support systems
 */
define "FinalAssessment":
  Tuple {
    summary: "PatientPregnancySafetySummary",
    alerts: "PregnancyMedicationAlerts",
    medicationsWithoutInfo: "MedicationsWithoutPregnancyInfo",
    recommendation: "ClinicalRecommendation",
    assessmentDate: Today()
  }

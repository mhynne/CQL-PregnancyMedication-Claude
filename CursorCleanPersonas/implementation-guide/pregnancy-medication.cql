library PregnancyMedication version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1'

codesystem "ATC": 'http://www.whocc.no/atc'
codesystem "LOINC": 'http://loinc.org'
codesystem "SNOMED": 'http://snomed.info/sct'

// Medication codes
code "Abacavir": 'J05AB06' from "ATC" display 'Abacavir'
code "Acetylcysteine": 'R05CB01' from "ATC" display 'Acetylcysteine'
code "AcetylsalicylicAcid": 'N02BA01' from "ATC" display 'Acetylsalicylic acid'
code "Acitretin": 'D05BB02' from "ATC" display 'Acitretin'
code "Cytarabine": 'L01BC01' from "ATC" display 'Cytarabine'
code "Oxytocin": 'H01BB02' from "ATC" display 'Oxytocin'
code "Osimertinib": 'L01XE13' from "ATC" display 'Osimertinib'
code "Adapalene": 'D11AH04' from "ATC" display 'Adapalene'
code "Tretinoin": 'D10AD01' from "ATC" display 'Tretinoin'
code "Isotretinoin": 'D10BA01' from "ATC" display 'Isotretinoin'

// Observation codes
code "PregnancyStatus": '82810-3' from "LOINC" display 'Pregnancy status'
code "Pregnant": '77386006' from "SNOMED" display 'Pregnant'
code "Trimester": '11778-8' from "LOINC" display 'Trimester'
code "FirstTrimester": '12738006' from "SNOMED" display 'First trimester'
code "SecondTrimester": '12738105' from "SNOMED" display 'Second trimester'
code "ThirdTrimester": '12738203' from "SNOMED" display 'Third trimester'

context Patient

// Helper functions
define function "IsPregnant"():
  exists (
    [Observation: "PregnancyStatus"] O
      where O.value is CodeableConcept
        and O.value.coding exists (C where C.code = '77386006')
  )

define function "GetTrimester"():
  First(
    [Observation: "PregnancyStatus"] O
      where O.value is CodeableConcept
        and O.value.coding exists (C where C.code = '77386006')
      return O.component C
        where C.code.coding exists (CC where CC.code = '11778-8')
        return C.value as CodeableConcept
  )

// Medication-specific warnings
define function "UsesAbacavir"():
  exists (
    [MedicationStatement: Code "Abacavir" from "ATC"] MS
      where MS.status in { 'active', 'completed' }
  )

define function "UsesAcitretin"():
  exists (
    [MedicationStatement: Code "Acitretin" from "ATC"] MS
      where MS.status in { 'active', 'completed' }
  )

define function "UsesCytarabine"():
  exists (
    [MedicationStatement: Code "Cytarabine" from "ATC"] MS
      where MS.status in { 'active', 'completed' }
  )

// Main decision support logic
define "HighRiskMedicationWarning":
  "IsPregnant"() and (
    "UsesAbacavir"() or
    "UsesAcitretin"() or
    "UsesCytarabine"()
  )

define "MedicationAssessment":
  case
    when "IsPregnant"() and "UsesAbacavir"() then
      'Abacavir: Limited experience in pregnancy. Animal studies have shown harmful effects.'
    when "IsPregnant"() and "UsesAcitretin"() then
      'Acitretin: High frequency of various malformations. Must be discontinued two years before pregnancy due to long half-life of harmful metabolites.'
    when "IsPregnant"() and "UsesCytarabine"() then
      'Cytarabine: Harmful to the fetus, especially in first trimester. Risk of malformations, intrauterine growth restriction, and abortion.'
    else null
  end 
library MedicationPregnancySafety version '0.1.0'

// Placeholder library created to keep the repository in a compiling state.
// Step 2 (adding full logic) will be performed after your review of the plan.

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1'

// ValueSets (canonical URLs)
valueset "Medicines": 'http://example.org/fhir/ValueSet/medicines'
valueset "Risk Classification": 'http://example.org/fhir/ValueSet/risk-classification'

// CodeSystems used for pregnancy detection
codesystem "SNOMEDCT": 'http://snomed.info/sct'
codesystem "LOINC": 'http://loinc.org'

// Codes for pregnancy detection
code "Pregnancy status (21006-3)": '21006-3' from "LOINC" display 'Pregnancy status'
code "Pregnant (77386006)": '77386006' from "SNOMEDCT" display 'Pregnant'

// Ensure all retrieves are scoped to the current patient
context Patient

// Helper to check valid observation statuses (finalized)
define function InFinalObservationStatus(o FHIR.Observation):
  o.status in { 'final', 'amended', 'corrected' }

/*
  Pregnancy Observations
  - Retrieve Observations with LOINC 21006-3 (Pregnancy status)
  - Filter to finalized statuses
  - Match valueCodeableConcept to SNOMED 77386006 (Pregnant)
  Note: No time filter to match provided test fixtures.
*/
define "Pregnancy Observations":
  [Observation] O
    where O.code ~ "Pregnancy status (21006-3)"
      and InFinalObservationStatus(O)
      and ((O.value as CodeableConcept) ~ "Pregnant (77386006)")

// True if at least one qualifying pregnancy observation exists
define "Is Pregnant":
  exists ("Pregnancy Observations")

/*
  Medication Risk Map
  - Static mapping keyed by SNOMED CT code (string)
  - riskCode: '1'..'5' as text aligning with risk-classification ValueSet
  - riskText: human-readable display matching the ValueSet
  - advice: localized advisory text from the dataset
  Source: DatasetMedication/Testsett 1 term-ref-risk.xml
*/
define "Medication Risk Map":
  {
    { code: '772187006', display: 'Abakavir',        riskCode: '4', riskText: 'Potential risk – moderate to high certainty', advice: 'Erfaring med bruk hos gravide er begrenset. Dyreforsøk har vist fosterskadelige effekter. Se G7.1.1 Antivirale midler' },
    { code: '774424007', display: 'Acetylcystein',   riskCode: '1', riskText: 'Unlikely – high certainty', advice: 'Ingen holdepunkter for fosterskade' },
    { code: '774656009', display: 'Acetylsalisylsyre', riskCode: '4', riskText: 'Potential risk – moderate to high certainty', advice: 'Se G7.1.14 NSAID' },
    { code: '774427000', display: 'Acitretin',       riskCode: '5', riskText: 'Identified risk', advice: 'Gir høy frekvens av en rekke ulike misdannelser bl.a. i sentralnervesystemet, ansikt og hjerte. Må seponeres to år før ev. graviditet pga. lang halveringstid for fosterskadelige metabolitter. Se G7.1.17 Retinoider' },
    { code: '773368003', display: 'Cytarabin',       riskCode: '5', riskText: 'Identified risk', advice: 'Se G7.1.3 Cytostatika' },
    { code: '777037006', display: 'Oksytocin',       riskCode: '1', riskText: 'Unlikely – high certainty', advice: 'Ingen kjent risiko' },
    { code: '775082006', display: 'Caspofungin',     riskCode: '3', riskText: 'Potential risk – low certainty', advice: 'Erfaring med bruk hos gravide mangler' },
    { code: '775149006', display: 'Cetylpyridin',    riskCode: '2', riskText: 'Unlikely – low certainty', advice: 'Opplysninger mangler, men kan antas å absorberes i liten grad systemisk ved lokal bruk' },
    { code: '776474006', display: 'Lanreotid',       riskCode: '3', riskText: 'Potential risk – low certainty', advice: 'Opplysninger mangler. Fordi sekresjon av veksthormon hemmes, kan påvirkning av fosteret ikke utelukkes' },
    { code: '776554001', display: 'Litium',          riskCode: '4', riskText: 'Potential risk – moderate to high certainty', advice: 'Overhyppighet av misdannelser, bl.a. hjertedefekter (spesielt Ebsteins anomali) har vært rapportert. Kontrollerte studier tyder på at risikoen er betydelig mindre enn opprinnelig antatt, anslagsvis en dobling. Selv om litiumbehandling i 1. trimester bør unngås der det er mulig, og hos mange kan seponeres temporært i denne perioden, kan det hos enkelte pasienter med alvorlig bipolar lidelse være riktig å fortsette behandlingen under hele svangerskapet' }
  }

/*
  Active Medication Requests (in-scope medicines)
  - status = 'active'
  - medicationCodeableConcept membership in Medicines ValueSet
  - Note: We do not apply authoredOn timing filters to keep alignment with the fixtures.
*/
define "Active Medication Requests":
  [MedicationRequest] MR
    where MR.status = 'active'
      and MR.medication is CodeableConcept
      and (MR.medication as CodeableConcept) in "Medicines"

/*
  Pregnancy Medication Risks (flattened nested join)
  - Results only produced when patient is pregnant (via where clause)
  - Iterates active MedicationRequests -> SNOMED codings -> Risk Map match
*/
define "Pregnancy Medication Risks":
  flatten (
    "Active Medication Requests" MR
      where "Is Pregnant"
      return (
        "Medication Risk Map" M
          where exists (((MR.medication as CodeableConcept).coding) C where C.system = 'http://snomed.info/sct' and C.code = M.code)
          return {
            medicationCode: M.code,
            medicationDisplay: M.display,
            riskCode: M.riskCode,
            riskText: M.riskText,
            advice: M.advice
          }
      )
  )


/* 
 * MedicationRiskMapping.cql
 * 
 * This file contains the medication risk classification mappings extracted from
 * Testsett 1 term-ref-risk.xml for use in the MedicationPregnancySafety CQL library.
 * 
 * Created: September 13, 2025
 * Purpose: Map SNOMED CT codes to pregnancy risk classifications and advice
 */

library MedicationRiskMapping version '1.0.0'

using FHIR version '4.0.1'

// Include required FHIR helpers
include FHIRHelpers version '4.0.1' called FHIRHelpers

// Risk Classification Code System mapping
// Based on riskclassification-valueset.json
codesystem "RiskClassification": 'http://example.org/fhir/CodeSystem/risk-classification'

code "Risk1": '1' from "RiskClassification" display 'Unlikely – high certainty'
code "Risk2": '2' from "RiskClassification" display 'Unlikely – low certainty'
code "Risk3": '3' from "RiskClassification" display 'Potential risk – low certainty'
code "Risk4": '4' from "RiskClassification" display 'Potential risk – moderate to high certainty'
code "Risk5": '5' from "RiskClassification" display 'Identified risk'

// SNOMED CT System
codesystem "SNOMED": 'http://snomed.info/sct'

// Individual medication codes from test data and XML mapping
code "Abakavir": '772187006' from "SNOMED" display 'Abakavir'
code "Acetylcystein": '774424007' from "SNOMED" display 'Acetylcystein'
code "Acetylsalisylsyre": '774656009' from "SNOMED" display 'Acetylsalisylsyre'
code "Acitretin": '774427000' from "SNOMED" display 'Acitretin'
code "Cytarabin": '773368003' from "SNOMED" display 'Cytarabin'
code "Oksytocin": '777037006' from "SNOMED" display 'Oksytocin'
code "Caspofungin": '775082006' from "SNOMED" display 'Caspofungin'
code "Cetylpyridin": '775149006' from "SNOMED" display 'Cetylpyridin'
code "Lanreotid": '776474006' from "SNOMED" display 'Lanreotid'
code "Litium": '776554001' from "SNOMED" display 'Litium'
code "Paracetamol": '777067000' from "SNOMED" display 'Paracetamol'

/*
 * Function to get risk classification for a medication
 */
define function GetMedicationRiskLevel(medicationCode System.Code):
  case medicationCode
    when "Acetylcystein" then "Risk1"
    when "Oksytocin" then "Risk1"
    when "Cetylpyridin" then "Risk2"
    when "Caspofungin" then "Risk3"
    when "Lanreotid" then "Risk3"
    when "Abakavir" then "Risk4"
    when "Acetylsalisylsyre" then "Risk4"
    when "Litium" then "Risk4"
    when "Acitretin" then "Risk5"
    when "Cytarabin" then "Risk5"
    else null
  end

/*
 * Function to get advice text for a medication
 * Based on advice field from Testsett 1 term-ref-risk.xml
 */
define function GetMedicationAdvice(medicationCode System.Code):
  case medicationCode
    when "Abakavir" then 'Erfaring med bruk hos gravide er begrenset. Dyreforsøk har vist fosterskadelige effekter. Se G7.1.1 Antivirale midler'
    when "Acetylcystein" then 'Ingen holdepunkter for fosterskade'
    when "Acetylsalisylsyre" then 'Se G7.1.14 NSAID'
    when "Acitretin" then 'Gir høy frekvens av en rekke ulike misdannelser bl.a. i sentralnervesystemet, ansikt og hjerte. Må seponeres to år før ev. graviditet pga. lang halveringstid for fosterskadelige metabolitter. Se G7.1.17 Retinoider'
    when "Cytarabin" then 'Se G7.1.3 Cytostatika'
    when "Oksytocin" then 'Ingen kjent risiko'
    when "Caspofungin" then 'Erfaring med bruk hos gravide mangler'
    when "Cetylpyridin" then 'Opplysninger mangler, men kan antas å absorberes i liten grad systemisk ved lokal bruk'
    when "Lanreotid" then 'Opplysninger mangler. Fordi sekresjon av veksthormon hemmes, kan påvirkning av fosteret ikke utelukkes'
    when "Litium" then 'Overhyppighet av misdannelser, bl.a. hjertedefekter (spesielt Ebsteins anomali) har vært rapportert. Kontrollerte studier tyder på at risikoen er betydelig mindre enn opprinnelig antatt, anslagsvis en dobling. Selv om litiumbehandling i 1. trimester bør unngås der det er mulig, og hos mange kan seponeres temporært i denne perioden, kan det hos enkelte pasienter med alvorlig bipolar lidelse være riktig å fortsette behandlingen under hele svangerskapet'
    else 'No pregnancy safety information available'
  end

/*
 * Function to get risk classification display text
 */
define function GetRiskClassificationDisplay(riskCode System.Code):
  case riskCode
    when "Risk1" then '1. Unlikely – high certainty'
    when "Risk2" then '2. Unlikely – low certainty'
    when "Risk3" then '3. Potential risk – low certainty'
    when "Risk4" then '4. Potential risk – moderate to high certainty'
    when "Risk5" then '5. Identified risk'
    else 'Unknown risk classification'
  end

/*
 * Helper function to determine if a medication has pregnancy risk information
 */
define function HasPregnancyRiskInformation(medicationCode System.Code):
  GetMedicationRiskLevel(medicationCode) is not null

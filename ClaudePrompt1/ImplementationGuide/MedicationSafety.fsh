Profile: MedicationSafety
Parent: Medication
Id: medication-safety
Title: "Medication Safety Profile"
Description: "Profile for medication safety information during pregnancy"
* ^version = "1.0.0"
* ^status = #active
* ^publisher = "Norwegian Medicines Agency"
* ^contact.name = "Norwegian Medicines Agency"
* ^contact.telecom.system = #email
* ^contact.telecom.value = "info@legemiddelverket.no"

* code.coding ^slicing.discriminator.type = #value
* code.coding ^slicing.discriminator.path = "system"
* code.coding ^slicing.rules = #open
* code.coding contains
    snomed 1..1 and
    atc 1..1

* code.coding[snomed].system = "http://snomed.info/sct"
* code.coding[snomed].code from http://snomed.info/sct (required)
* code.coding[atc].system = "http://www.whocc.no/atc"
* code.coding[atc].code from http://www.whocc.no/atc (required)

* extension contains
    RiskClassification named riskClassification 1..1 and
    PregnancyAdvice named pregnancyAdvice 1..1 and
    ReferenceInformation named referenceInformation 0..*

Extension: RiskClassification
Id: risk-classification
Title: "Risk Classification"
Description: "Classification of risk during pregnancy"
* value[x] only CodeableConcept
* valueCodeableConcept from RiskClassificationValueSet (required)

Extension: PregnancyAdvice
Id: pregnancy-advice
Title: "Pregnancy Advice"
Description: "Advice regarding use during pregnancy"
* value[x] only string

Extension: ReferenceInformation
Id: reference-information
Title: "Reference Information"
Description: "Reference to related medication information"
* extension contains
    referenceId named referenceId 1..1 and
    referenceName named referenceName 1..1 and
    referenceAdvice named referenceAdvice 1..1

* extension[referenceId].value[x] only string
* extension[referenceName].value[x] only string
* extension[referenceAdvice].value[x] only string

ValueSet: RiskClassificationValueSet
Id: risk-classification-valueset
Title: "Risk Classification Value Set"
Description: "Value set for risk classification during pregnancy"
* ^version = "1.0.0"
* ^status = #active
* ^publisher = "Norwegian Medicines Agency"
* include codes from system RiskClassificationSystem

CodeSystem: RiskClassificationSystem
Id: risk-classification-system
Title: "Risk Classification System"
Description: "Code system for risk classification during pregnancy"
* ^version = "1.0.0"
* ^status = #active
* ^publisher = "Norwegian Medicines Agency"
* ^content = #complete
* #1 "Unlikely – high certainty"
* #2 "Unlikely – low certainty"
* #3 "Potential risk – low certainty"
* #4 "Potential risk – moderate to high certainty"
* #5 "Identified risk" 
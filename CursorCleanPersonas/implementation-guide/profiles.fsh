Profile: PregnancyMedicationStatement
Parent: MedicationStatement
Id: pregnancy-medication-statement
Title: "Pregnancy Medication Statement"
Description: "Profile for medication statements with pregnancy assessment"
* medication[x] only CodeableConcept
* medicationCodeableConcept from PregnancyMedicationVS (required)
* status 1..1
* subject 1..1
* subject only Reference(Patient)
* effective[x] 1..1
* note 0..* MS
* note.text 1..1
* note.text ^short = "Pregnancy assessment note"

Profile: PregnancyObservation
Parent: Observation
Id: pregnancy-observation
Title: "Pregnancy Status Observation"
Description: "Profile for pregnancy status observation"
* status 1..1
* code = http://loinc.org#82810-3 "Pregnancy status"
* subject 1..1
* subject only Reference(Patient)
* effective[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept from http://snomed.info/sct where concept is-a #77386006 "Pregnant"
* component 0..* MS
* component.code = http://loinc.org#11778-8 "Trimester"
* component.value[x] only CodeableConcept
* component.valueCodeableConcept from http://snomed.info/sct where concept is-a #12738006 "First trimester" or concept is-a #12738105 "Second trimester" or concept is-a #12738203 "Third trimester" 
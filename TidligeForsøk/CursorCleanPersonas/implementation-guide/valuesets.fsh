ValueSet: PregnancyMedicationVS
Id: pregnancy-medication-vs
Title: "Pregnancy Medications"
Description: "ValueSet containing medications with pregnancy assessments"
* include codes from system http://www.whocc.no/atc where concept is-a #L "Antineoplastic and immunomodulating agents"
* include codes from system http://www.whocc.no/atc where concept is-a #J "Antiinfectives for systemic use"
* include codes from system http://www.whocc.no/atc where concept is-a #M "Musculo-skeletal system"
* include codes from system http://www.whocc.no/atc where concept is-a #D "Dermatologicals"

// Individual medications
* include codes from system http://www.whocc.no/atc with codes
  J05AB06 // Abacavir
  R05CB01 // Acetylcysteine
  N02BA01 // Acetylsalicylic acid
  D05BB02 // Acitretin
  L01BC01 // Cytarabine
  H01BB02 // Oxytocin
  L01XE13 // Osimertinib
  D11AH04 // Adapalene
  D10AD01 // Tretinoin
  D10BA01 // Isotretinoin

ValueSet: PregnancyAssessmentVS
Id: pregnancy-assessment-vs
Title: "Pregnancy Assessment Categories"
Description: "Categories for pregnancy medication assessments"
* include codes from system http://snomed.info/sct where concept is-a #373067005 "No known risk"
* include codes from system http://snomed.info/sct where concept is-a #373068000 "Limited experience"
* include codes from system http://snomed.info/sct where concept is-a #373069008 "Risk of harm"
* include codes from system http://snomed.info/sct where concept is-a #373070009 "Contraindicated" 
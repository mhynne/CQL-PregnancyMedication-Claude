library PregnancyCheck version '1.0.0'

using FHIR version '4.0.1'

include FHIRHelpers version '4.0.1' called FHIRHelpers

context Patient

// Check if patient is biologically capable of pregnancy (female)
define "Patient Is Female":
  Patient.gender = 'female'

define "Patient Can Get Pregnant":
  "Patient Is Female"
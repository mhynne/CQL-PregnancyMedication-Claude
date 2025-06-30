Instance: MedicationSafetyIG
InstanceOf: ImplementationGuide
Usage: #definition
* url = "http://example.org/fhir/ImplementationGuide/medication-safety-ig"
* version = "1.0.0"
* name = "MedicationSafetyIG"
* title = "Medication Safety Implementation Guide"
* status = #active
* experimental = true
* publisher = "Norwegian Medicines Agency"
* contact.name = "Norwegian Medicines Agency"
* contact.telecom.system = #email
* contact.telecom.value = "info@legemiddelverket.no"
* description = "Implementation guide for medication safety during pregnancy"
* jurisdiction = urn:iso:std:iso:3166#NO "Norway"
* fhirVersion = #4.0.1

* definition.resource[+].reference = Reference(MedicationSafety)
* definition.resource[=].name = "MedicationSafety"
* definition.resource[=].description = "Profile for medication safety information"
* definition.resource[=].exampleBoolean = false

* definition.resource[+].reference = Reference(MedicationSafetyRules)
* definition.resource[=].name = "MedicationSafetyRules"
* definition.resource[=].description = "CQL library for medication safety rules"
* definition.resource[=].exampleBoolean = false

* definition.page[+].nameUrl = "index.html"
* definition.page[=].title = "Home Page"
* definition.page[=].generation = #html

* definition.page[+].nameUrl = "profiles.html"
* definition.page[=].title = "Profiles"
* definition.page[=].generation = #html

* definition.page[+].nameUrl = "extensions.html"
* definition.page[=].title = "Extensions"
* definition.page[=].generation = #html

* definition.page[+].nameUrl = "terminology.html"
* definition.page[=].title = "Terminology"
* definition.page[=].generation = #html

* definition.page[+].nameUrl = "cql.html"
* definition.page[=].title = "CQL"
* definition.page[=].generation = #html 
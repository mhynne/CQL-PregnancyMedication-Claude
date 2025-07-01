# FHIR Implementation Guide: Pregnancy Medication Decision Support

## Overview
This implementation guide (IG) provides decision support for medication use during pregnancy based on the Norwegian Medicines Agency's guidelines. It includes FHIR profiles, value sets, and Clinical Quality Language (CQL) logic to support clinical decision making.

## Background
The IG is based on the Norwegian Medicines Agency's guidelines for medication use during pregnancy, as documented in the Norwegian Pharmaceutical Product Compendium (Felleskatalogen).

## Scope
This IG covers:
- Pregnancy status observation
- Medication statements with pregnancy assessments
- Decision support for high-risk medications during pregnancy

## FHIR Resources

### Profiles
- [PregnancyMedicationStatement](StructureDefinition-pregnancy-medication-statement.html)
- [PregnancyObservation](StructureDefinition-pregnancy-observation.html)
- [PregnancyMedicationPlanDefinition](StructureDefinition-pregnancy-medication-plandefinition.html)

### Value Sets
- [PregnancyMedicationVS](ValueSet-pregnancy-medication-vs.html)
- [PregnancyAssessmentVS](ValueSet-pregnancy-assessment-vs.html)

### CQL Library
- [PregnancyMedication](Library-pregnancy-medication.html)

## Implementation
To implement this IG:

1. Use the provided FHIR profiles to structure pregnancy status observations and medication statements
2. Implement the CQL logic to evaluate medication safety during pregnancy
3. Use the PlanDefinition to trigger decision support alerts

## Examples

### Pregnancy Status Observation
```json
{
  "resourceType": "Observation",
  "id": "pregnancy-status",
  "meta": {
    "profile": ["http://example.org/fhir/StructureDefinition/pregnancy-observation"]
  },
  "status": "final",
  "code": {
    "coding": [{
      "system": "http://loinc.org",
      "code": "82810-3",
      "display": "Pregnancy status"
    }]
  },
  "subject": {
    "reference": "Patient/example"
  },
  "effectiveDateTime": "2024-03-20",
  "valueCodeableConcept": {
    "coding": [{
      "system": "http://snomed.info/sct",
      "code": "77386006",
      "display": "Pregnant"
    }]
  },
  "component": [{
    "code": {
      "coding": [{
        "system": "http://loinc.org",
        "code": "11778-8",
        "display": "Trimester"
      }]
    },
    "valueCodeableConcept": {
      "coding": [{
        "system": "http://snomed.info/sct",
        "code": "12738006",
        "display": "First trimester"
      }]
    }
  }]
}
```

### Medication Statement
```json
{
  "resourceType": "MedicationStatement",
  "id": "medication-statement",
  "meta": {
    "profile": ["http://example.org/fhir/StructureDefinition/pregnancy-medication-statement"]
  },
  "status": "active",
  "medicationCodeableConcept": {
    "coding": [{
      "system": "http://www.whocc.no/atc",
      "code": "D05BB02",
      "display": "Acitretin"
    }]
  },
  "subject": {
    "reference": "Patient/example"
  },
  "effectiveDateTime": "2024-03-20",
  "note": [{
    "text": "High risk medication during pregnancy"
  }]
}
```

## Security Considerations
- Ensure proper access control for pregnancy status information
- Follow local regulations for handling sensitive health information
- Implement appropriate audit logging for decision support alerts

## Contact Information
For questions or support regarding this implementation guide, please contact the Norwegian Medicines Agency. 
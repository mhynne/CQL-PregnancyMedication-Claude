# HL7 FHIR Implementation Guide: Medication Safety During Pregnancy

## Overview
This implementation guide provides decision support for healthcare professionals prescribing medications during pregnancy. It includes:
- Risk classifications for medications.
- Rules for identifying pregnant patients.
- Test cases to validate decision support logic.

## Structure
### 1. ValueSets
- `valuesets.fsh`: Contains the ValueSet for pregnancy medication risks.

### 2. CQL Logic
- `MedicationSafetyRules.cql`: Defines rules for assessing medication risks during pregnancy.

### 3. Test Cases
- `testcases.json`: Includes scenarios to validate decision support logic.

## How to Use
1. **Setup**:
   - Import the ValueSet and CQL logic into your FHIR server.
2. **Run Tests**:
   - Use the test cases to validate the decision support logic.
3. **Integrate**:
   - Deploy the logic in clinical systems to provide real-time decision support.

## References
- [HL7 FHIR](https://hl7.org/fhir/)
- [Clinical Quality Language (CQL)](https://cql.hl7.org/)
- [CQF-CCC Implementation Guide](https://github.com/cqframework/cqf-ccc)
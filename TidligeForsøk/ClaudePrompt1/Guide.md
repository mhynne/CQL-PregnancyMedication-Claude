# FHIR Implementation Guide for Medication Safety During Pregnancy

This guide outlines the steps to create a FHIR implementation guide for medication safety during pregnancy based on the Norwegian Medicines Manual.

## 1. Create FHIR Profiles

### 1.1 Medication Safety Profile
- Create a profile for medication safety information
- Include elements for:
  - SNOMED CT code
  - ATC code
  - Substance name
  - Risk classification
  - Pregnancy advice
  - Reference information

### 1.2 Risk Classification Profile
- Create a profile for risk classification
- Define risk levels:
  1. Unlikely – high certainty
  2. Unlikely – low certainty
  3. Potential risk – low certainty
  4. Potential risk – moderate to high certainty
  5. Identified risk

## 2. Create CQL Libraries

### 2.1 Medication Safety Rules
- Create CQL library for medication safety rules
- Define functions to:
  - Check medication safety during pregnancy
  - Evaluate risk levels
  - Provide safety recommendations

### 2.2 Risk Classification Rules
- Create CQL library for risk classification rules
- Define functions to:
  - Determine risk level
  - Provide risk-based recommendations

## 3. Create Implementation Guide Structure

### 3.1 Implementation Guide Configuration
- Create IG configuration file
- Define dependencies
- Set up resource organization

### 3.2 Documentation
- Create documentation for:
  - Profile usage
  - CQL implementation
  - Risk classification system
  - Integration guidelines

## 4. File Organization

### 4.1 FHIR Profiles (.fsh files)
- MedicationSafety.fsh
- RiskClassification.fsh

### 4.2 CQL Libraries (.cql files)
- MedicationSafetyRules.cql
- RiskClassificationRules.cql

### 4.3 Configuration Files
- ImplementationGuide.fsh
- package-list.json

## 5. Implementation Steps

1. Create the ImplementationGuide directory
2. Create FHIR profiles using SUSHI
3. Create CQL libraries
4. Configure the implementation guide
5. Generate documentation
6. Test the implementation
7. Package the implementation guide 
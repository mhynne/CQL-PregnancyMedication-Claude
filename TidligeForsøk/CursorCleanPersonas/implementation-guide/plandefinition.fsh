Profile: PregnancyMedicationPlanDefinition
Parent: PlanDefinition
Id: pregnancy-medication-plandefinition
Title: "Pregnancy Medication Decision Support"
Description: "PlanDefinition for pregnancy medication decision support"
* action 1..*
* action.title 1..1
* action.description 1..1
* action.trigger 1..*
* action.trigger.type = #event
* action.trigger.name = "medication-prescribe"
* action.condition 1..*
* action.condition.kind = #applicability
* action.condition.expression.language = #text/cql
* action.condition.expression.expression 1..1
* action.documentation 0..*
* action.documentation.type = #documentation
* action.documentation.document.contentType = #text/markdown
* action.documentation.document.content 1..1

Instance: PregnancyMedicationPlanDefinition
InstanceOf: PregnancyMedicationPlanDefinition
Title: "Pregnancy Medication Decision Support Plan"
Description: "PlanDefinition for pregnancy medication decision support"
* name = "PregnancyMedicationDecisionSupport"
* title = "Pregnancy Medication Decision Support"
* status = #active
* date = "2024-03-20"
* publisher = "Norwegian Medicines Agency"
* action[+].title = "High Risk Medication Warning"
* action[=].description = "Warning for medications with high risk during pregnancy"
* action[=].trigger[0].type = #event
* action[=].trigger[0].name = "medication-prescribe"
* action[=].condition[0].kind = #applicability
* action[=].condition[0].expression.language = #text/cql
* action[=].condition[0].expression.expression = "HighRiskMedicationWarning"
* action[=].documentation[0].type = #documentation
* action[=].documentation[0].document.contentType = #text/markdown
* action[=].documentation[0].document.content = "This medication has been identified as high risk during pregnancy. Please review the pregnancy assessment and consider alternative treatments if available." 
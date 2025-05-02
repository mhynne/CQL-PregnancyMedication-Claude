# Guide for Creating a FHIR Implementation Guide for Pregnancy Medication Decision Support

## 1. Forstå oppgaven og rammeverket
- Identifiser kildedata (f.eks. G7_Utvalg_2.xml med vurderinger av legemidler under graviditet)
- Forstå FHIR-standarden og CQL (Clinical Quality Language)
- Definer omfanget av beslutningsstøtten

## 2. Analyser og strukturer kildedata
- Gå gjennom kildedata og identifiser:
  - Alle relevante legemidler og legemiddelgrupper
  - Vurderinger/råd for hvert legemiddel
  - Eventuelle spesielle forhold (f.eks. trimester, dose)
- Lag en strukturert oversikt over dataene

## 3. Definer kliniske scenarier og beslutningspunkter
- Identifiser typiske bruksscenarier:
  - Forskrivning av legemiddel til gravid pasient
  - Vurdering av eksisterende medikamenter ved graviditet
- Definer beslutningspunkter:
  - Når skal advarsler vises?
  - Hvilken informasjon skal presenteres?

## 4. Modeller relevante FHIR-profiler i FSH
- Identifiser nødvendige FHIR-ressurser:
  - Patient (med graviditetsstatus)
  - Medication (legemiddel)
  - MedicationStatement/MedicationRequest (bruk/forskrivning)
  - Observation (graviditet)
- Lag FSH-profiler som sikrer at nødvendig informasjon er tilgjengelig

## 5. Lag kodeverk (ValueSets)
- Definer ValueSets for:
  - Legemidler/legemiddelgrupper
  - Vurderingskategorier (f.eks. "trygt", "bør unngås", etc.)
  - Graviditetsstatus og trimestre

## 6. Utform CQL-logikk
- Lag CQL-regler som:
  - Sjekker graviditetsstatus
  - Evaluerer legemiddelbruk
  - Returnerer riktig beslutningsstøtte
- Implementer logikk for ulike risikonivåer

## 7. Lag PlanDefinition for beslutningsstøtte
- Definer hvordan beslutningsstøtten skal utløses
- Koble CQL-logikk til PlanDefinition
- Definer hvordan resultater skal presenteres

## 8. Test og valider logikken
- Lag testcaser med syntetiske FHIR-eksempler
- Test ulike scenarier:
  - Gravid pasient med ulike legemidler
  - Ulike trimestre
  - Kombinasjoner av legemidler

## 9. Dokumenter og publiser som FHIR IG
- Skriv veiledning for bruk av implementasjonsguiden
- Beskriv hvordan FHIR-profiler, ValueSets og CQL-regler henger sammen
- Inkluder eksempler på FHIR-ressurser
- Dokumenter sikkerhetshensyn

## 10. Implementer i klinisk praksis
- Integrer med eksisterende systemer
- Test i reelle kliniske situasjoner
- Samle tilbakemeldinger og forbedre

## Eksempel på filstruktur
```
implementation-guide/
├── valuesets.fsh           # Definisjon av ValueSets
├── profiles.fsh            # FHIR-profiler
├── plandefinition.fsh      # Beslutningsstøtte-definisjoner
├── pregnancy-medication.cql # CQL-logikk
└── index.md                # IG-dokumentasjon
```

## Nøkkelkomponenter i hver fil

### valuesets.fsh
```fsh
ValueSet: PregnancyMedicationVS
Id: pregnancy-medication-vs
Title: "Pregnancy Medications"
* include codes from system http://www.whocc.no/atc where concept is-a #L
```

### profiles.fsh
```fsh
Profile: PregnancyMedicationStatement
Parent: MedicationStatement
* medicationCodeableConcept from PregnancyMedicationVS
```

### pregnancy-medication.cql
```cql
define "HighRiskMedicationWarning":
  "IsPregnant"() and "UsesHighRiskMedication"()
```

### plandefinition.fsh
```fsh
Instance: PregnancyMedicationPlanDefinition
* action[+].title = "High Risk Medication Warning"
* action[=].condition[0].expression.expression = "HighRiskMedicationWarning"
```

## Sikkerhetshensyn
- Beskyttelse av sensitiv helseinformasjon
- Tilgangskontroll for graviditetsstatus
- Audit logging av beslutningsstøttehendelser

## Vedlikehold og oppdateringer
- Regelmessig oppdatering av legemiddelvurderinger
- Revisjon av CQL-logikk ved behov
- Dokumentasjon av endringer 
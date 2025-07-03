# HL7 FHIR Implementasjonsguide for Beslutningsstøtte

## Steg 1: Definer mål og omfang
- Beslutningsstøtten skal gi råd om bruk av legemidler under graviditet.
- Implementasjonsguiden skal være i henhold til HL7 FHIR og CQL spesifikasjoner.
- Teste funksjonaliteten til beslutningsstøtten med realistiske testpasienter.

## Steg 2: Bruk innholdet i "Testsett 1 term-ref-risk.xml"
- Analyser innholdet i filen "Testsett 1 term-ref-risk.xml" for å identifisere relevante råd og risikoklassifiseringer.
- Bruk denne informasjonen som basis for å utvikle CQL-logikk og verdimengder.

## Steg 3: Opprett HL7 FHIR profiler og verdimengder
- Lag FHIR-profiler for pasienter, legemidler, og graviditetsstatus.
- Opprett verdimengder for legemidler basert på datasett i "DatasetMedication".

## Steg 4: Utvikle CQL-logikk
- Bruk CQL til å definere regler for risikoklassifisering av legemidler under graviditet.
- Implementer logikk for å identifisere gravide pasienter og deres legemiddelbruk.

## Steg 5: Implementasjonsguide struktur
- Følg strukturen fra CQF-CCC implementasjonsguiden.
- Inkluder en "plandefinition" for beslutningsstøtte.
- Lag en "valueset" for legemidler og graviditetsstatus.

## Steg 6: Testing og validering
- Test beslutningsstøtten med testpasienter.
- Valider at logikken gir korrekte råd basert på pasientens status og legemiddelbruk.

## Steg 7: Dokumentasjon
- Dokumenter alle profiler, verdimengder, og CQL-logikk.
- Beskriv hvordan beslutningsstøtten kan integreres i kliniske systemer.

## Steg 8: Publisering
- Publiser implementasjonsguiden i henhold til HL7 FHIR spesifikasjoner.
- Sørg for at guiden er tilgjengelig for helsepersonell og utviklere.
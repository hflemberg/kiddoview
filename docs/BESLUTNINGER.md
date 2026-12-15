# Beslutninger

**Aftalt** følger brugerens produktvalg. **Foreslået** er udgangspunktet for første implementering. **Åben** kræver et forsøg eller et valg.

| ID | Status | Beslutning og begrundelse |
| --- | --- | --- |
| B01 | Aftalt | **Skoleoverblik** er appen. **Aula** er den officielle datakilde. Appen er mobilvenlig og skal fungere med udviklerens pc slukket. |
| B02 | Foreslået | Start med privat GitHub-repository og ét GitHub Project. Vurdér offentlig kildekode, når delingsformålet er klart. |
| B03 | Foreslået | Start med ejer/projektleder, én udvikler og afgrænset test/review. Tilføj agentautomatisering, hvis manuelle overdragelser bliver tidskrævende. |
| B04 | Foreslået | ASP.NET Core med Blazor og Azure Container Apps Consumption. Bekræft den konkrete .NET-version og cloudopsætning i første implementerings-PR. |
| B05 | Foreslået | Entra ID til den personlige apps adgang. Interaktiv MitID-godkendelse bruges til selve Aula-forbindelsen. |
| B06 | Åben | Om Aula-sessionen kan bruges og fornyes praktisk fra Azure, og hvilke lektie- og ugeplankilder der kan hentes for skolen. |
| B07 | Foreslået | Microsoft Foundry til svar. Start med enkel søgning og syntetiske evalueringscases, før der tilføjes en dedikeret søgetjeneste. |
| B08 | Åben | Retention, sletning og passende modelbehandling for faktiske skoledata og samtaler. Afklares før personlig drift. |
| B09 | Foreslået | Lokalt og CI først. DEV til syntetiske demonstrationer. TEST etableres ved behov. PROD bruger en godkendt release og særskilte identiteter. |
| B10 | Valgt | 2026-12-05 · Appskallen bruger .NET 10 LTS og Blazor med serverrendering. CI bygger appen og tester den gennem en lokal HTTP-forespørgsel. Se [issue #1](https://github.com/hflemberg/kiddoview/issues/1). |

Ved ændring tilføjes dato, beslutning, kort begrundelse og link til issue eller PR. Opdatér samtidig de krav og arkitekturafsnit, ændringen berører.

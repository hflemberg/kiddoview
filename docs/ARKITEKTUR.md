# Arkitektur

## Foreslået startpunkt

| Del | Ansvar |
| --- | --- |
| ASP.NET Core med Blazor | Visning, app-login, adgangskontrol, læsning af overblik og chat fra serveren |
| Azure Container Apps på Consumption | Host webappen med mulighed for at skalere til nul. Kør synkronisering som separat planlagt job, når Aula-adgang er verificeret. |
| Privat Azure Blob Storage | Gem seneste gyldige overblik og et afgrænset datasæt med kilde-ID'er. Start småt og vælg søgelagring efter målinger. |
| MCP-adapter | Et internt .NET-interface til Aula-opslag med en syntetisk implementering og senere en implementering mod det valgte MCP-projekt. |
| Microsoft Foundry | Host en model på forbrugsafregning. Backenden kalder modellens endpoint, fx via Azure OpenAI Responses API. |

Webapp og synkronisering kan dele .NET-kode og containerimage i de første iterationer. Jobbet og webappen får hver sin identitet og kun adgang til de nødvendige ressourcer. MCP kører internt i synkroniseringsjobbet. Browseren taler med Skoleoverblik over HTTPS.

[Azure Container Apps Jobs](https://learn.microsoft.com/azure/container-apps/jobs) · [Forbrugsafregning i Container Apps](https://learn.microsoft.com/azure/container-apps/billing) · [Azure OpenAI Responses API](https://learn.microsoft.com/azure/foundry/openai/how-to/responses)

## Login og Aula-forbindelse

1. **Login til Skoleoverblik.** Start med Entra ID og begræns adgang til den tiltænkte konto. Luk uautoriseret adgang til både UI og API. Et eventuelt krav om MitID som egentlig app-identitet kræver en separat brokerintegration og er et senere produktvalg.
2. **Forbindelse til Aula.** Afprøv først `goaula-mcp` med brugerens interaktive MitID-godkendelse. Gentag kald fra Azure efter container-genstart og senere igen med samme beskyttede session. Mål hvor ofte brugeren skal godkende på ny, og hvilke kalender-, opslag-, tråd- og skolewidget-data der faktisk kan læses. Hold sessionen i et separat beskyttet lager med adgang begrænset til synkroniseringsjobbet. Appens login er uafhængigt af Aula-sessionen.
3. **Udløb eller manglende data.** Behold seneste gyldige overblik og vis synkroniseringsstatus. En udløbet Aula-session kræver fornyet brugerhandling. Afprøv genforbindelse fra mobil før personlig drift. Hvis Aula-login fra Azure viser sig ustabilt, fortsæt udviklingen mod syntetiske data, mens hosting og den understøttede adgang revurderes.

[Login i Aula](https://aulainfo.dk/hjaelp-og-vejledninger/login) · [goaula-mcp](https://github.com/ripdajacker/goaula-mcp) · [Godkendte MitID-brokere](https://digst.dk/it-loesninger/mitid/til-brokere/liste-over-godkendte-brokere/)

## Data og chat

- Bevar stabile kilde-ID'er for tråde, opslag og kalenderposter. Registrér afsendelsestid og aktivitetens dato særskilt. Modellér gentagelser og relationer med kildebelæg. Bevar uafklarede relationer som uafklarede.
- Fra synkronisering til UI. Normalisér til Skema, Hjemmearbejde og Opmærksomhedspunkter. Publicér et sammenhængende snapshot, når det er valideret. Brug stabile kilde-ID'er til at undgå dubletter ved genkørsel.
- Fra spørgsmål til svar. .NET-backenden søger i det autoriserede datasæt på dato, tråd, navn og relevante ord. Hent hele relevante tråde, når spørgsmålet kræver sammenhæng. Send kun nødvendige uddrag og den relevante del af samtalen til modellen. Modellen får kilde-ID'er, som backenden kontrollerer mod de faktisk leverede kilder før visning.
- Start med en simpel søgning. Test især en invitation sendt måneder før begivenheden, relative datoer, tilbagevendende beskeder og debatter med flere svar pr. afsender. Overvej Azure AI Search eller en mere avanceret retrieval-strategi, hvis disse evalueringer viser et behov.
- Giv modellen en fast struktureret svarform med tekst, valgfri tabel og kilde-ID'er. Render kilder og tabel sikkert i Blazor og vis ufuldstændig dækning tydeligt.

## Pris og data

Start med forbrugsafregnet hosting og model samt syntetiske data i DEV. Brug en EU Data Zone Standard-deployment, hvis den valgte model og region tilbyder det, og forudsætningerne for brug af de konkrete skoledata er afklaret. Registrér antal modelkald, input- og outputtokens, latenstid og fejl uden at logge beskedindhold. Budgettér separat med compute, storage, register, logning og modelkald. Beregn modeludgiften som antal input- og outputtokens ganget med hver sin aktuelle takst for det konkrete Azure-deployment. Medregn også modelkald under eventuel automatisk indeksering. Konkrete tal tilføjes, når region, model og deployment er valgt.

Gem kun nødvendige data i første version, og træf en eksplicit beslutning om retention, sletning og modelbehandling, inden rigtige data tages i brug. Produktionsdata og samtalehistorik må aldrig være demo- eller testmateriale.

[Foundry-deploymenttyper](https://learn.microsoft.com/azure/ai-foundry/foundry-models/concepts/deployment-types) · [Microsofts datapolitik for Foundry-modeller](https://learn.microsoft.com/en-us/legal/cognitive-services/openai/data-privacy) · [RAG i Foundry](https://learn.microsoft.com/azure/ai-studio/concepts/retrieval-augmented-generation)

# ALM og samarbejde

## Repository og GitHub Project

Start med et privat GitHub-repository. Standard GitHub-hosted runners er gratis i offentlige repositories. GitHub Free har aktuelt 2.000 inkluderede Actions-minutter pr. måned i private repositories, så en lille .NET-pipeline kan begynde privat. AI-agentkørsler har deres egne brugsgrænser og afregningsvilkår. GitHub Actions' minutkvote giver ingen modelkreditter. Offentliggørelse giver mening, hvis du vil dele koden. Beslut i så fald licens, og gennemgå også Git-historik, issues og billeder før offentliggørelse.

[GitHub Actions-brug](https://docs.github.com/en/actions/concepts/billing-and-usage) · [Inkluderede minutter](https://docs.github.com/en/billing/concepts/product-billing/github-actions) · [Codex GitHub Action](https://developers.openai.com/codex/github-action/)

### Board i første sprint

Brug ét GitHub Project med boardvisning, GitHub Issues til arbejdet og disse statusser:

| Status | Hvornår flyttes et issue hertil? |
| --- | --- |
| Backlog | Idé eller identificeret arbejde, som endnu mangler afgrænsning |
| Klar | Ejeren har afgrænset opgaven og skrevet konkrete acceptkriterier |
| I gang | Én udvikler eller agent har taget opgaven |
| Til review | PR er klar, og de relevante automatiske checks er kørt |
| Færdig | PR er merget, acceptkriterier er verificeret, og aftalt demo eller deploy er bekræftet |

Brug feltet **Iteration**, når du vil planlægge et sprint. Et issue med tjekliste er nok til små opgaver. Brug et overordnet issue med underopgaver til større features, når det gør arbejdet nemmere at følge. Slå kun automatisk **Færdig** ved lukning til, hvis dit team også lukker issuet efter den aftalte demo eller deploy. Tilføj projektets indbyggede automationer efter behov. [Indbyggede GitHub Projects-automatiseringer](https://docs.github.com/en/issues/planning-and-tracking-with-projects/automating-your-project/using-the-built-in-automations)

## Fra Klar til godkendt ændring

1. **Ejer/projektleder** sætter issuet til **Klar** og starter en udviklertråd med issue-link og acceptkriterier.
2. **Udvikleren** arbejder på en kortlivet branch og åbner en PR. CI bygger projektet og kører relevante tests uden Azure- eller Aula-adgang. Udvikleren skriver, hvad der er testet, og hvad der stadig er usikkert.
3. **Tester/reviewer** læser PR'en og kører accepttesten. Når DEV er etableret, deployes en godkendt version til DEV, og tester eller ejer kan åbne linket. I første iteration er en lokal demo også en gyldig leverance.
4. **Ejeren** vurderer PR og demo. Et lille objektivt CI-resultat må gerne automatiseres. Ejerens beslutning om personlige data, skytilladelser og produktionsrelease forbliver eksplicit.
5. **Status og besked**. Læg resultat, commit eller image-digest samt demo- eller DEV-link i PR'en. Brug GitHubs PR-notifikationer, fx med ejeren som reviewer. Hvis verifikation kræver personlige Aula-data, dokumenteres resultatet med en kort, anonymiseret beskrivelse.

Hold kun ét udviklingsissue aktivt i starten. Først når to opgaver kan gennemføres uafhængigt, giver det mening at køre to udviklertråde i egne branches eller worktrees.

## Miljøer og deploy

| Miljø | Hvad køres der? | Hvordan deployes det? |
| --- | --- | --- |
| Lokalt og CI | Syntetiske data og en deterministisk modeladapter til tests | Ved lokal kørsel og ved relevante PR-kørsler |
| DEV | Syntetisk demo. En særskilt Foundry-test kan aktiveres med syntetiske data. | Først manuelt fra en kendt commit på `main`. Automatisér deployment af `main`, når første release er afprøvet. |
| TEST | Valgfrit. Opret først ved behov for samtidig udvikling og en stabil acceptversion. | Promovér samme image-digest som i DEV med særskilt miljøkonfiguration. |
| PROD | Privat personlig drift efter accept, login og dataafklaringer. | Manuelt igangsat release med godkendt image-digest og eksplicit ejerbeslutning. |

Ved deploy dokumenteres image-digest, miljø og resultat af en smoke-test, som mindst kontrollerer appens svar og adgangskontrol. Ved fejl genaktivér den sidst kendte gode version. Produktionsdeploy skal ikke komme fra en vilkårlig PR-branch. GitHubs tilgængelige miljøregler og obligatoriske reviewers afhænger af plan og repositorysynlighed. På et privat Free-repository kan en manuel, udtrykkeligt autoriseret deploy fra `main` bruges som start, uden at gøre processen afhængig af en betalt godkendelsesfunktion. [GitHub-regler for deploymentgodkendelse](https://docs.github.com/en/actions/how-tos/deploy/configure-and-manage-deployments/review-deployments)

## Azure-adgang og automatisering

- Beskriv Azure-ressourcer i Bicep og deploy med Azure CLI. Den første opsætning af identiteter og rettigheder kan foretages i Azure Portal eller med CLI. Hold DEV og senere PROD i adskilte ressourcegrupper med egne identiteter og data.
- Brug GitHub Actions med Azure OIDC og en Microsoft Entra-identitet, når CI/CD forbindes til Azure. Bind identiteten til det relevante repository og den betroede branch eller miljøkontekst. Tildel snævre rettigheder. En sekretløs OIDC-forbindelse til deploy er adskilt fra appens managed identity til storage og Foundry.
- CI for almindelige PR'er får kun de tilladelser, den behøver. Azure-rettigheder gives til deployments på en betroet ref. Opbevar ikke skynøgler i repoet, og kør ikke ubetroet PR-kode i et job med deployadgang.
- Azure MCP er valgfrit. GitHub Actions, Bicep og Azure CLI kan stå for hele deploymentforløbet. En eventuel MCP-forbindelse kan bruges som hjælp til fx læsning af metadata og fejlsøgning.

[Azure Login med GitHub OIDC](https://learn.microsoft.com/en-us/azure/developer/github/connect-from-azure) · [Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/overview)

## Hvornår automatisk agentstart giver mening

ChatGPT-trådene bruges til afgrænsede roller og fælles dokumentation. Et statusskift i boardet starter ikke i sig selv en samtaletråd. Første skridt er, at du manuelt beder Udvikler-tråden om at tage et issue. GitHub kan allerede automatisere pipeline, statusser og notifikationer uden en AI-projektleder.

Når manuelle overdragelser er den konkrete flaskehals, prøv først en ejerstyret issue-label som trigger til én afgrænset agentkørsel. Brug en separat workflow-identitet uden adgang til Aula-sessioner eller produktion, kontrollér hvem der må sætte processen i gang, og deduplikér kørsler pr. issue. Behold PR-review som overdragelse til test. En reel Projects-status-trigger kan afprøves senere. GitHubs Projects-webhooks er dokumenteret i preview for organisationsprojekter og skal verificeres for det valgte setup. [GitHub Projects-webhooks](https://docs.github.com/en/webhooks/webhook-events-and-payloads#projects_v2_item) · [Codex GitHub Action](https://developers.openai.com/codex/github-action/)

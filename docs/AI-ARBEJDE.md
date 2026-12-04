# Arbejde med AI og læringsmål

## Tråde

| Tråd | Rolle i første sprint | Leverance |
| --- | --- | --- |
| Projektoverblik | Hjælper ejeren med at afgrænse issues og prioritere boardet efter behov | Små issues, acceptkriterier og beslutninger |
| Udvikler | Implementerer ét afgrænset issue ad gangen | Lille PR med verificerbare ændringer |
| Tester | Finder huller i acceptkriterier, tester en ændring og rapporterer resultatet | Beståede scenarier, fund og reproduktion |

Tilføj **Udvikler 2**, når et issue kan løses parallelt uden at ændre de samme filer. Overdrag dit issue, den relevante commit og det relevante dokument, også hvis du starter en ny tråd. Gem beslutninger i Git, så de kan læses uafhængigt af trådens historik.

### Startprompt til projektoverblik

> Læs repositoryets AGENTS.md og det aktuelle issue. Skær opgaven ned til en demonstrerbar ændring, og foreslå acceptkriterier. Forklar eventuelle afvejninger. Lad mig godkende opgaven, før du starter anden automation.

### Startprompt til udvikler

> Arbejd på det angivne issue. Læs AGENTS.md og de relevante dokumenter. Brug syntetiske data og den normale indgang til funktionen. Vis hvilke checks der kan gentages, og gør mig opmærksom på eventuelle afvigelser fra acceptkriterierne.

### Startprompt til tester

> Test PR eller den oplyste DEV-version mod acceptkriterierne. Begynd med det forventede brugerflow og de mest sandsynlige fejlsituationer. Angiv version, forventet resultat, faktisk resultat og en kort reproduktion for hvert fund.

## Læringsmål gennem appen

| Øvelse | Det kan du selv verificere |
| --- | --- |
| Gennemfør ét issue fra board til PR | Forklar hvad build, test og review hver især fanger. Se forskellen på en fejlet og bestået CI-kørsel. |
| Skift datakilde via en .NET-adapter | Kør samme dagsvisning med to syntetiske datasæt og find det sted, hvor MCP senere kobles på. |
| Kald en Foundry-model med kilder | Se hvilke uddrag og kilde-ID'er der sendes i et syntetisk testkald. Find input- og outputtokens og regn modelprisen selv. |
| Evaluer RAG | Sammenlign gamle invitationer, relative datoer, modstridende beskeder og opfølgende spørgsmål. Kontrollér både om kilderne blev fundet, og om svaret gengav dem korrekt. |
| Deploy og rul tilbage | Følg en commit frem til en containerrevision i DEV, og verificér at den forrige revision kan genaktiveres. |

Hold en lille samling syntetiske spørgsmål med forventede facts og kilde-ID'er. Vurdér indholdet og dokumentationen frem for den præcise formulering. Kør hurtige deterministiske tests i CI. Kør de omkostningsbærende modelevalueringer separat efter behov.

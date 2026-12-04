# Første backlog

Overskrifterne kan kopieres til GitHub Issues. ID'erne nedenfor er arbejds-ID'er, som kan erstattes af GitHubs issue-numre efter oprettelse.

## Sprint 1 · Fra specifikation til første demo

**Sprintmål:** Gennemfør ét fuldt PR-forløb, og vis dags- og ugeoverblikket med syntetiske data. Azure, MCP og Foundry er ikke nødvendige for at afslutte sprintet.

### S1-01 · Opret .NET-repository og CI

- [ ] Et nyt checkout kan bygge og køre appskallen med dokumenterede kommandoer.
- [ ] En PR udløser build og relevante tests. Resultatet ses på PR'en.
- [ ] Appskallen og CI bruger ingen credentials og kan køre med syntetiske data.

### S1-02 · Implementér Dag og Uge

- [ ] Dag viser Skema med start- og sluttid, Hjemmearbejde og Vær opmærksom på.
- [ ] En time i dagens visning testes før start, undervejs og efter slut. En anden dato viser ingen progressbarer.
- [ ] Uge åbner den valgte dag, og tryk på Skoleoverblik går til i dag fra alle visninger.
- [ ] Accept verificeres på mobilbredde med et fast testtidspunkt. Angiv om Safari på iPhone er afprøvet eller kun simuleret.

## Klar efter første demo

### S2-01 · Opret DEV og deploy den syntetiske app

- [ ] DEV er beskrevet i Bicep og kan deployes med en dokumenteret kommando eller GitHub-workflow.
- [ ] Ejer kan logge ind over HTTPS, og en ikke-godkendt konto afvises ved UI og API.
- [ ] Demo-link og version registreres. Ejer kan følge vejen fra commit til containerrevision og tilbage til en tidligere version.

### S2-02 · Afklar Aula-adgang fra Azure

- [ ] Bekræft interaktiv godkendelse og genbrug af en session efter en ny jobkørsel. Afprøv igen efter en pause, fx næste dag.
- [ ] Dokumentér, hvilke operationer og skolewidgets der virker. Log kun testresultater og fejltyper.
- [ ] Vurder om login og genforbindelse er praktisk på mobilen, inden vi gør personlig drift afhængig af løsningen. Dokumentér eventuelle blokeringer.

### S2-03 · Lav en rigtig chat mod syntetiske kilder

- [ ] Fritekst og opfølgende spørgsmål giver genererede svar fra Foundry.
- [ ] En invitation sendt måneder før en begivenhed findes på den omtalte dato. Et spørgsmål om Mark kan hente begge kilder og vise den udledte dato.
- [ ] En simuleret mobildebat giver klassifikation med belæg og mulighed for betingede eller uafklarede udsagn.
- [ ] Når relevant belæg mangler, gør svaret det tydeligt. Tests viser, at svarenes kilde-ID'er svarer til ID'er, backenden faktisk leverede.
- [ ] Mål tokenforbrug, latenstid og fejl på syntetiske testspørgsmål.

### S2-04 · Synkronisér, og vis seneste gyldige data

- [ ] Jobbet kan køres gentagne gange uden dubletter.
- [ ] Fejlet eller delvist resultat overskriver ikke det seneste komplette overblik.
- [ ] Overblikket viser tid for sidste vellykkede synkronisering og en tydelig status ved udløbet Aula-session.

## Senere, hvis der er behov

Stabilt TEST-miljø, bedre søgning, politik for retention og sletning, samtalehistorik på tværs af enheder, yderligere skolewidgets og automation fra GitHub-boardet. Afklar retention og sletning, før vedvarende drift med rigtige data eller rigtige chats.

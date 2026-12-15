# Kiddoview App

Kiddoview er en mobilvenlig og responsiv web applikation. Aula er den officielle tjeneste, som leverer oplysninger om skoledagen. Projektet starter med én forælder, ét barn og syntetiske data.

## Kør appen lokalt

Installér [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0). Kør derefter fra repoets rod.

```powershell
dotnet run --project src/Kiddoview -- --urls http://localhost:5080
```

Åbn [localhost:5080](http://localhost:5080) i browseren, og vælg **Simulér MitID-login**. Skift mellem **Dag** og **Uge**, og vælg en dato fra ugen. Tryk på **Kiddoview** i topbjælken for at vende tilbage til demodagen, mandag den 7. december 2026 kl. 09.22. Stop appen med `Ctrl+C`.

## Byg og test

Kør disse kommandoer fra repoets rod i PowerShell 7 (`pwsh`). GitHub Actions kører de samme checks ved en pull request.

```powershell
dotnet build src/Kiddoview --configuration Release
./tests/Test-AppShell.ps1
```

Testen starter den byggede app og kontrollerer login, styles, dags- og ugevisning, navigation og progression via HTTP.

## Dokumenter

| Fil                                     | Formål                                              |     |
| --------------------------------------- | --------------------------------------------------- | --- |
| [AGENTS.md](AGENTS.md)                  | Korte spilleregler til Codex i repositoryet         |     |
| [Produktspecifikation](docs/PRODUKT.md) | Brugerflows, krav og kriterier for første version   |     |
| [Arkitektur](docs/ARKITEKTUR.md)        | .NET, Azure, Aula-integration, data og Foundry-chat |     |
| [ALM](docs/ALM.md)                      | Board, pull requests, test, deploy og release       |     |
| [Backlog](docs/BACKLOG.md)              | Første issues, acceptkriterier og rækkefølge        |     |
| [AI-arbejde](docs/AI-ARBEJDE.md)        | Roller, startprompter og læringsøvelser             |     |
| [Beslutninger](docs/BESLUTNINGER.md)    | Foreløbige valg, alternativer og åbne spørgsmål     |     |

## Projektinstruktioner

> Vi bygger **Kiddoview**, en .NET-app, som bruger **Aula** som datakilde. Brug repositoryets Markdown-filer som grundlag. Arbejd ud fra ét GitHub-issue ad gangen. Når en instruktion har en konkret ulempe, forklar konsekvensen og foreslå den enkleste bedre løsning. Brug syntetiske data i repository, CI og DEV. Lever små ændringer med verificerbare acceptkriterier. Forklar afgørende valg, så jeg selv kan bygge, teste og fejlfinde. Brug dansk i dialog og krav og læsbar engelsk i kode.

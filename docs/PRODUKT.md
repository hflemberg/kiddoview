# Produktspecifikation

## Formål og første målgruppe

En forælder skal hurtigt kunne se barnets skoledag på en iPhone og stille frie spørgsmål til de skoleoplysninger, som forælderen har adgang til. Den første version understøtter én familieprofil og ét barn. Udvikling og demonstration bruger syntetiske data.

## Navigation og login

- **Skoleoverblik** vises på loginsiden og i topbjælken. **Aula** er den officielle datakilde.
- Tryk på Skoleoverblik øverst til venstre for at åbne dagsvisningen for i dag fra alle visninger i appen. Et profilbillede vises, når appen har et billede. Ellers vises initialer.
- Burgermenuen åbner **Overblik**, **Chat** eller **Log ud**. Overblik har **Dag** og **Uge**. Chat åbner samtalen direkte.
- Prototypens login er simuleret. Minimumskravet for den hostede app er et rigtigt, adgangsbegrænset app-login. Godkendelse med MitID til Aula håndteres som en separat forbindelse. Identitetsvalg er beskrevet i [Arkitektur](ARKITEKTUR.md).

## Overblik

### Dag

| Sektion | Indhold |
| --- | --- |
| **Skema** | Fag i tidsrækkefølge med start- og sluttid og ikon. Progression vises kun for dagens dato. Kommende timer starter ved 0 %, aktuelle timer viser andelen af timen, der er gået, og afsluttede timer viser 100 %. |
| **Hjemmearbejde** | Hvad der skal læses, laves eller forberedes til dagen. Vis fag og kilde, når de er kendt. Sektionen har lysegrøn baggrund og ikon. |
| **Vær opmærksom på** | Forældrerelevante punkter som gymnastiktøj, ture, fødselsdage og særlige beskeder. Vis tidspunkt eller dato, når kilden angiver det. Sektionen har ikon. |

Brug dato og tid i `Europe/Copenhagen`. Produktion bruger den faktiske dato. En test eller demo må bruge et fast tidspunkt, når det fremgår af visningen. Vis tydeligt, om oplysninger mangler, eller om synkroniseringen er forældet.

### Uge

Vis mandag til søndag som en lodret liste. Hver dag giver et kort overblik over kendte fag, hjemmearbejde og opmærksomhedspunkter. Tryk på en dag for at åbne den i dagsvisningen. Dags- og ugevisning skal vise konsistente oplysninger fra samme synkronisering.

## Chat

- Understøt en enkelt samtale med fritekst, opfølgende spørgsmål og historik. Historikken skal bevares, når brugeren skifter visning. Den varige lagring og slettefunktion afklares, før rigtige samtaler gemmes.
- Brug en model til at generere svar fra relevante kilder. Vis kilder for væsentlige Aula-påstande. Vis usikkerhed, hvis kilder mangler eller modsiger hinanden.
- Eksempel **Hvad skal der ske i morgen?** Svaret samler kalender, en tidligere invitation, tilbagevendende gymnastiktøj og eventuelt hjemmearbejde. Datoen for en besked og datoen for det, beskeden handler om, skal håndteres særskilt.
- Eksempel **Hvornår deler Mark flødeboller ud?** Svaret kan udlede en dato fra en anden besked om en fødselsdag. Vis grundlaget, og markér datoen som udledt.
- Eksempel **Hvem er for og imod mobiler i skoletiden?** Returnér en læsbar tabel, når det hjælper. Brug udsagn i den relevante tråd. Skeln mellem for, imod, betingede synspunkter og ingen udtrykt holdning. Vis kilden for hver klassifikation.

## Grænser for første version

Første version læser Aula-data. Ændringer eller beskeder tilbage til Aula, flerbrugersupport, pushnotifikationer og automatisk tildeling af agentopgaver ligger uden for de første leverancer. Den hostede løsning skal kunne fungere med pc'en slukket.

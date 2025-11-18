# Stopwatch
Una semplice applicazione Flutter che implementa un cronometro.
Ha due stream, giusto per complicarsi la vita. Ma la consegna era questa, quindi va bene così.

## Funzionalità
- Avvio, pausa e reset del cronometro.
- Visualizzazione del tempo trascorso in formato ore:minuti:secondi.

## Struttura
Due stream sono utilizzati per generare i tick.
- Il primo stream genera i decimi con un periodic.
- Il secondo stream genera i secondi basandosi sui decimi ricevuti dal primo stream.
- L'ora viene ricavata memorizzando il tick di inizio e calcolando la differenza con il tick corrente.
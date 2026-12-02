<a id="top"></a>
# Autopilot Companion – Manuale utente

| | |
|---|---|
| **Prodotto** | Autopilot Companion App (Android, iOS, Windows) |
| **Versione** | 1.1.0 |
| **Lingue** | 30 lingue, vedere [Lingua](#sec-9) e le [traduzioni](../README.md) |
| **Originale inglese** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Tutte le lingue** | [README.md](../README.md) |

**Cronologia del documento**

| Versione | Data | Autore | Modifica |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traduzione del manuale inglese, versione 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Aggiornato per la scheda Registra, versione 1.5.0 del manuale inglese. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Coda di registrazione: scansione di più dispositivi, avvio simultaneo, stato per dispositivo, salto dell’attesa, rimozione dei dispositivi (sezione 5.2, schermate 33–38); nuova scheda Recenti con i dispositivi registrati negli ultimi 30 minuti fino a 24 ore o in un numero di ore personalizzato (sezione 5.3, schermate 39–40); utente demo Peter Parker (peter@contoso.com) e tag di gruppo Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Aggiornato per la versione 1.7.0 del manuale inglese. Scheda Recenti: toccando un dispositivo si vedono tag di gruppo, utente assegnato e gruppi (sezione 5.3, schermata 41). |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Aggiornato per la versione 1.9.0 del manuale inglese. Scanner per i codici QR a rotazione: panoramica delle parti, parti mancanti, durata di un giro, ricomincia, acquisizione automatica su Windows (sezione 5.2). |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Aggiornato per la versione 1.11.0 del manuale inglese. L’accesso tramite browser richiede solo il nome utente; la registrazione app propria è una sezione facoltativa (sezione 3.1). |

Salvo diversa indicazione, le schermate mostrano l’interfaccia inglese su uno smartphone. Vengono generate dall’app
stessa (`tool/generate_manual_screenshots.ps1`) e corrispondono quindi alla versione attuale.
Le schermate mostrano l’interfaccia in inglese; i nomi dei pulsanti e dei campi nel testo sono indicati in italiano, come nell’app.

---

<a id="sec-contents"></a>
## Indice

1. [Cosa fa l’app](#sec-1)
2. [Installazione](#sec-2)
3. [Accesso](#sec-3)
4. [Impostazioni](#sec-4)
5. [Workspace](#sec-5)
6. [Scansione di un codice](#sec-6)
7. [Configurazione di un dispositivo](#sec-7)
8. [Modalità demo](#sec-8)
9. [Lingua](#sec-9)
10. [Privacy e sicurezza](#sec-10)
11. [Risoluzione dei problemi](#sec-11)

---

<a id="sec-1"></a>
## 1. Cosa fa l’app

Autopilot Companion supporta il personale IT nella preparazione dei dispositivi Windows durante il **pre-provisioning
di Windows Autopilot (White Glove)**. Lei identifica un dispositivo tramite il suo codice QR, il codice a barre o il
numero di serie e può poi, in Microsoft Intune / Autopilot:

- modificare il **nome pianificato del dispositivo** (nome del computer),
- modificare il **tag di gruppo**,
- **assegnare o rimuovere l’utente Autopilot**,
- consultare lo stato **Intune ed Entra ID** del dispositivo in sola lettura.

L’app non avvia mai una distribuzione, un reseal o un riavvio e un codice scansionato non modifica mai nulla da solo.
Ogni modifica richiede la Sua conferma.

**Requisiti**

- Un account aziendale Microsoft nel tenant che possiede i dispositivi, con un ruolo Intune autorizzato a gestire i
  dispositivi Windows Autopilot.
- Per il metodo di accesso tramite app aziendale: l’ID tenant e l’ID applicazione (client) di una registrazione dell’app
  (vedere [ENTRA_SETUP.md](ENTRA_SETUP.md)). Gli accessi utente (browser, codice, password) non richiedono né l’uno né
  l’altro.

**Confronto con le due app su cui si basa questa**

L’app è il successore dell’esempio Xamarin archiviato
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) di Microsoft e riprende le
funzioni del
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
di Mike’s MDM Blog. «–» significa che la funzione non è descritta in tale fonte.

| Funzione | Esempio Microsoft | Power Apps companion | Questa app |
|---|:---:|:---:|:---:|
| Accesso al proprio tenant | ✔ | ✔ | ✔ (4 metodi, MFA) |
| Lavorare in un altro tenant (guest / partner) | ✔ (ID tenant) | – | ✔ |
| Ricerca dei dispositivi per numero di serie | ✔ | ✔ | ✔ |
| Scansione del codice QR di pre-provisioning | ✔ | ✔ | ✔ |
| Scansione del codice a barre del numero di serie | – | ✔ | ✔ (anche etichette con il nome del dispositivo) |
| Modifica del tag di gruppo | ✔ | ✔ | ✔ |
| Scelta del tag di gruppo da un elenco | – | ✔ | ✔ (elenco a discesa dei tag utilizzati in Intune, nuovi tag con conferma, [7.1](#sec-7-1)) |
| Modifica del nome pianificato del dispositivo | ✔ | – | ✔ |
| Assegnazione, modifica o rimozione dell’utente | ✔ | ✔ | ✔ |
| Visualizzazione dei dettagli del dispositivo in Intune / Entra | – | ✔ | ✔ |
| Ricerca di un’app Intune tramite ID (risoluzione dei problemi ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), anche per nome |
| Registrazione di un nuovo dispositivo (hash hardware) con tag di gruppo, utente e gruppi | Solo lo script `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), tramite codici QR, attende il completamento |
| Android, iOS e Windows da un’unica base di codice | Xamarin (non più supportato) | Power Apps | ✔ Flutter |
| Blocco dell’app, 30 lingue, demo offline | – | – | ✔ |

<a id="sec-2"></a>
## 2. Installazione

| Piattaforma | Come procedere |
|---|---|
| **Windows 10/11 (x64)** | Esegua `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, oppure decomprima `AutopilotCompanion-1.1.0-Windows-x64.zip` e avvii `autopilot_companion.exe`. |
| **Android 7.0+** | Copi `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` sullo smartphone, lo apra e consenta «Installa app sconosciute» per il Suo gestore di file. Consenta la fotocamera quando lo scanner lo richiede. |
| **iOS** | Compilata con Xcode su un Mac e distribuita tramite TestFlight o l’App Store. |

I file si trovano nella cartella `dist`, insieme a `SHA256SUMS.txt` per verificare i download.

<a id="sec-3"></a>
## 3. Accesso

La pagina di accesso richiede i dati del metodo selezionato. **Esplora la demo offline** funziona senza un
account Microsoft ([modalità demo](#sec-8)). I due pulsanti in alto a destra permettono di cambiare la
[lingua](#sec-9) e di aprire le [impostazioni](#sec-4).

| 1. Browser (consigliato) | 2. Codice (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nome utente e password** | **4. App aziendale** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

La riga **Autenticazione: …** mostra il metodo attuale. **Modifica** apre le impostazioni.

La scheda inizia con il titolo **App companion per Microsoft Intune Autopilot**. In fondo, **Basata su** rimanda
all’app di esempio Microsoft e al Power Apps companion su cui si basa questa app (si aprono nel browser). Si tratta di
un’app indipendente di Carecon e non è affiliata a Microsoft.

<a id="sec-3-1"></a>
### 3.1 Accesso utente (browser) – consigliato

Supporta MFA e Conditional Access. **Non sono necessari né un ID tenant né un ID app.**

1. Inserisca il Suo **Nome utente (UPN)**, ad esempio `alex@contoso.com`. Il tenant viene ricavato dal dominio.
2. Tocchi **Accedi con Microsoft**. La pagina Microsoft si apre nel browser con il Suo nome già compilato; inserisca la
   password e approvi la MFA.
3. Il browser torna all’app, che apre il workspace.

Il primo accesso in un tenant richiede una sola volta il consenso dell’amministratore, vedere
[Configurazione di Entra](ENTRA_SETUP.md). Solo se la Sua organizzazione blocca il client Microsoft integrato: apra
**Registrazione app propria (facoltativa)** e inserisca l’**ID directory (tenant)** e l’**ID applicazione (client)**
della Sua registrazione dell’app. Questi ID vengono memorizzati su questo dispositivo (non sono segreti); **Cancella
configurazione** li rimuove.

<a id="sec-3-2"></a>
### 3.2 Accesso utente con codice (MFA)

Il modo più semplice per gli account con MFA. **Non sono necessari né l’ID tenant né l’ID app.**

1. Inserisca il Suo **Nome utente (UPN)**, ad esempio `alex@contoso.com`, e tocchi **Accedi con codice**.
2. Una finestra di dialogo mostra un breve codice e la pagina Microsoft.
3. Tocchi **Apri pagina di accesso**, oppure apra la pagina su un altro dispositivo, ad esempio il Suo smartphone.
   Inserisca il codice, acceda e approvi la MFA. **Copia codice** copia il codice negli appunti.
4. L’app esegue l’accesso da sola non appena Lei ha terminato. **Annulla** interrompe l’attesa. Il codice è valido
   per 15 minuti.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Nome utente e password

Per tenant di test e account senza MFA. **Non sono necessari né l’ID tenant né l’ID app.**

1. Inserisca il **Nome utente (UPN)** (`name@company.com`) e la **Password**. L’icona a forma di occhio mostra o
   nasconde la password.
2. Tocchi **Accedi con Microsoft**.

**Se l’account richiede la MFA, l’app prosegue automaticamente con l’accesso tramite codice** e ne spiega il motivo:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft sconsiglia l’uso delle password nelle app. Conditional Access può bloccare questo metodo; in tal caso
utilizzi l’accesso tramite browser.

<a id="sec-3-4"></a>
### 3.4 App aziendale (segreto client)

L’app agisce come la registrazione dell’app stessa, senza un utente connesso.

1. Inserisca l’**ID tenant**, l’**ID applicazione (client)** e il **Valore del segreto client** (non l’ID del segreto).
2. Tocchi **Connetti con app aziendale**.

Utilizzi una registrazione dedicata con privilegi minimi e ruoti regolarmente il segreto.

<a id="sec-3-5"></a>
### 3.5 Errori di inserimento

I campi mancanti o errati vengono contrassegnati prima che venga inviato qualcosa a Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Su un desktop o un tablet la pagina mostra un pannello aggiuntivo accanto al modulo:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Impostazioni

Apra le impostazioni con l’icona a forma di ingranaggio nella pagina di accesso (oppure con **Modifica** nella riga *Autenticazione*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Metodo di autenticazione** – selezioni uno dei quattro metodi. La scelta viene salvata subito e utilizzata dalla
pagina di accesso. Alcuni metodi mostrano un’avvertenza, ad esempio che Microsoft sconsiglia le password. Con l’accesso
tramite browser, l’interruttore **Aggiungi nuovi dispositivi ai gruppi** richiede anche le autorizzazioni
`Group.Read.All` e `GroupMember.ReadWrite.All` (richiede il consenso dell’amministratore; disattivato per impostazione
predefinita, in modo che gli accessi esistenti continuino a funzionare).

**Credenziali**

- **Salva credenziali su questo dispositivo** è **disattivato per impostazione predefinita**. Quando è attivo e un
  accesso è riuscito, l’app memorizza il Suo nome utente, la password o il segreto client in forma crittografata
  nell’archivio chiavi del sistema (Keychain su iOS, Keystore su Android, Gestione credenziali su Windows). Al
  successivo avvio vengono inseriti di nuovo.
- Con l’accesso tramite codice viene memorizzato solo il nome utente. L’accesso tramite browser non memorizza mai una password.
- **Elimina credenziali salvate** rimuove tutto. Anche disattivando l’opzione i dati vengono eliminati.

**Lingua** – scelga la lingua dell’app (vedere [Lingua](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Protezione dell’app (sblocco biometrico)

Può richiedere un’impronta digitale, il riconoscimento del volto o il PIN del dispositivo ogni volta che l’app viene
aperta. Le credenziali salvate restano così protette dall’identità del Suo dispositivo, anche se un’altra persona ha
in mano lo smartphone o il PC sbloccato.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Apra **Impostazioni → Protezione dell’app** e attivi **Sblocco con dati biometrici**. Il sistema Le chiede di
   confermare una volta la Sua identità. Per **disattivare** il blocco è necessaria la stessa conferma.
2. Scelga **Blocca l’app**: *Subito all’uscita dall’app*, *Dopo 1 minuto* (predefinito), *Dopo 5 minuti* oppure
   *Dopo 15 minuti*. L’app si blocca di nuovo quando vi ritorna dopo questo intervallo.
3. Quando il blocco è attivo, l’app si avvia con la **schermata di blocco**. La richiesta del sistema compare da sola;
   tocchi **Sblocca** per visualizzarla di nuovo. Prima dello sblocco non viene caricato nulla dell’app, comprese le
   credenziali salvate.
4. Su Android e iOS il contenuto dell’app viene nascosto mentre l’app è in background o nel selettore delle app.
   Su Windows l’app si blocca quando rimane ridotta a icona per più del tempo scelto.

Note:

- Il blocco funziona con **Face ID / Touch ID** (iOS), **impronta digitale / volto / PIN / sequenza** (Android) e
  **Windows Hello** (Windows). Il PIN o la password del dispositivo è sempre accettato come alternativa, così un sensore
  difettoso non La esclude mai. Se sul dispositivo non è configurato alcun blocco schermo né dati biometrici,
  l’interruttore mostra un messaggio.
- L’app non vede né memorizza mai dati biometrici. La verifica viene eseguita dal sistema operativo.
- L’accesso, la richiesta di autorizzazione per la fotocamera e il selettore di immagini non attivano il blocco.
- Se non riesce più a sbloccare l’app (ad esempio perché il blocco schermo del dispositivo è stato rimosso), tocchi
  **Impossibile sbloccare? Reimposti l’app** nella schermata di blocco. Dopo una conferma, questa azione **elimina** le
  credenziali salvate, gli ID tenant e app salvati e l’impostazione del blocco. Non li apre mai. Lingua e metodo di
  accesso vengono mantenuti.
- Il blocco protegge dagli accessi occasionali. Non protegge da un dispositivo con root o jailbreak.
- Suggerimento: quando attiva **Salva credenziali**, la pagina delle impostazioni Le ricorda di attivare anche il blocco dell’app.

<a id="sec-5"></a>
## 5. Workspace

Dopo l’accesso il workspace mostra i dispositivi Autopilot del Suo tenant.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Intestazione**: menu della lingua, informativa sulla privacy e **Termina sessione app** (l’icona a forma di freccia).
  Terminando la sessione, i token vengono eliminati dalla memoria. Questa azione **non** La disconnette da Windows né dal
  Suo account Microsoft nel browser.
- **Scansiona codice dispositivo** avvia lo [scanner](#sec-6).
- **Dispositivi Autopilot**: tocchi un dispositivo per [configurarlo](#sec-7). **Ricarica dispositivi** (freccia
  circolare) oppure trascini l’elenco verso il basso per aggiornarlo. **Carica altri dispositivi** carica la pagina successiva.
- **Cerca numero di serie**: digiti una parte del numero di serie e prema la freccia o Invio.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Il workspace ha cinque schede: **Workspace** (dispositivi), **Registra** (nuovi dispositivi, vedere [5.2](#sec-5-2)),
**Recenti** (dispositivi registrati di recente, vedere [5.3](#sec-5-3)), **App** (ricerca delle app, vedere più avanti) e **Connessione**.

<a id="sec-5-1"></a>
### 5.1 App: ricerca di un’app Intune

La scheda **App** risponde alla domanda «quale app si cela dietro questo ID?». Il log di Intune Management Extension e la
risoluzione dei problemi dell’Enrollment Status Page (ESP) indicano le app solo tramite il loro ID, ad esempio quando
l’installazione di un’app non riesce durante Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Digiti o incolli un **ID app** (GUID) oppure una parte del **nome dell’app** o dell’editore. L’icona degli appunti incolla il testo
   e avvia subito la ricerca. Se incolla un’intera riga di log, viene utilizzato il primo GUID in essa contenuto.
2. Tocchi la freccia o prema Invio. Un ID mostra quell’unica app. Un nome mostra fino a 50 app corrispondenti, ordinate per nome.
3. Ogni risultato mostra il nome, l’editore, il tipo (ad esempio `win32LobApp`), se è assegnata, il suo stato, l’ID
   dell’app (selezioni il testo o tocchi **Copia ID app**), le date e l’inizio della descrizione.

La ricerca è in sola lettura. Richiede l’autorizzazione Intune per la lettura delle app
(`DeviceManagementApps.Read.All`, vedere [ENTRA_SETUP.md](ENTRA_SETUP.md)). La modalità demo contiene tre app fittizie,
ad esempio con l’ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

La scheda **Connessione** mostra tenant, account e ciò che l’app può e non può fare:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Su uno schermo ampio le schede si spostano in una barra laterale:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>
### 5.2 Registrazione di nuovi dispositivi

La scheda **Registra** registra un dispositivo nuovo in Windows Autopilot, come `Get-WindowsAutopilotInfo -Online`, ma
senza accedere sul nuovo dispositivo: il dispositivo mostra il proprio hash hardware sotto forma di codici QR e l’app li legge con la
fotocamera, importa il dispositivo in Intune e attende che tutto sia completato.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

La scheda contiene le istruzioni passo dopo passo, con comandi copiabili:

1. **Aprire una finestra di comando sul nuovo dispositivo**. Durante la configurazione di Windows (OOBE) prema Shift+F10, poi digiti
   `powershell`. Su un dispositivo già in esecuzione apra Windows PowerShell come amministratore.
2. **Installare lo script**. Esegua `Set-ExecutionPolicy Bypass -Scope Process -Force` e
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Generare l’hash hardware**. Esegua
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Lo script legge l’hash e lo mostra come serie di codici QR in una finestra. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` e `-AddToGroup` sono facoltativi e vengono inseriti nei codici QR; può sceglierli anche
   nell’app. Il parametro `-QRCode` è una novità dello script della community
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Finché non è pubblicato nella PowerShell Gallery, scarichi
   lo script `Community Version/get-windowsautopilotinfocommunity.ps1` dal ramo `feature/qrcode-for-companion-app`
   di `wbaeck/WindowsAutopilotInfo` e lo esegua dal file.
4. **Scansionare l’hash hardware**. Tocchi **Scansiona hash hardware** e inquadri i codici con la fotocamera. Un hash hardware non
   sta in un solo codice QR, perciò la finestra mostra le parti una dopo l’altra. L’ordine non è importante e i codici
   ripetuti vengono ignorati; una barra di avanzamento mostra quante parti sono state lette.
5. **Assegnare tag di gruppo, utente principale e gruppi** (vedere più avanti) e toccare **Aggiungi alla coda**. Ripeta i passaggi da 3 a 5 per ogni
   altro dispositivo: la **coda** raccoglie tutti i dispositivi scansionati.
6. **Avviare la coda e attendere il completamento**. Tutti i dispositivi della coda vengono importati e registrati contemporaneamente.
   La coda mostra lo stato di ogni dispositivo (vedere più avanti). Può saltare l’attesa o lasciare la pagina.
7. **Riavviare e proseguire con Autopilot**. Quando la coda indica **Pronto** per un dispositivo, riavvii quel dispositivo
   (`Restart-Computer` / `shutdown /r /t 0`) e prosegua con la distribuzione Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Un hash hardware (hardware hash) è composto da circa 4.000 caratteri o più, quindi lo script mostra fino a circa undici codici QR uno dopo l’altro, ciascuno per 1 secondo per impostazione predefinita (`-QRDelay`), in un ciclo continuo. Tenga la fotocamera puntata sullo schermo finché tutte le parti non sono state raccolte. Lo scanner mostra una panoramica numerata delle parti (le parti raccolte diventano verdi), elenca i numeri ancora mancanti e indica quanto dura un giro (ad esempio 11 codici richiedono circa 11 secondi alla velocità predefinita). Può iniziare da qualsiasi codice, l’ordine non è importante. Su Windows la fotocamera scatta da sola circa ogni secondo; sui telefoni una breve vibrazione conferma ogni nuova parte. **Ricomincia** dimentica le parti raccolte (questo avviene automaticamente anche quando scansiona i codici di un altro dispositivo).

Lo scanner offre gli stessi input della [scansione di un codice](#sec-6): fotocamera dal vivo su Android e iOS, acquisizione di
un’immagine su Windows, **Importa immagine** e testo digitato con la tastiera o incollato. Inoltre **Importa file CSV** legge il file che
`Get-WindowsAutopilotInfo -OutputFile` scrive (con o senza intestazione, anche le colonne **Group Tag** e **Assigned User**), e può
incollare il testo CSV.

**Impostazioni del nuovo dispositivo**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Tag di gruppo**: l’elenco a discesa dei tag utilizzati in Intune, esattamente come in [7.1](#sec-7-1). Un tag di gruppo
  arrivato con i codici QR e nuovo per il tenant **non** viene selezionato automaticamente: tocchi **Controlla nuovo tag di gruppo** e
  lo confermi.
- **Utente principale**: **Seleziona utente** cerca nel tenant. Un utente indicato nei codici QR viene cercato tramite il suo UPN.
- **Gruppi**: **Aggiungi gruppo** cerca i gruppi di sicurezza per nome. Il dispositivo viene aggiunto ad essi dopo la registrazione.
  I gruppi con appartenenza dinamica e i gruppi Microsoft 365 non vengono proposti, perché non possono accettare dispositivi direttamente.
- Il nome pianificato del dispositivo indicato con `-AssignedComputerName` viene mostrato e impostato dopo la registrazione.
- I nomi dei codici QR che non esistono nel tenant vengono elencati e può sceglierli di nuovo.

Tocchi **Aggiungi alla coda**. Per ora non viene inviato nulla a Microsoft: il dispositivo resta soltanto in attesa nella coda. Un messaggio conferma che il
dispositivo è stato aggiunto e la scheda **Registra** mostra la coda con il numero di dispositivi per stato. Un numero di serie può essere
presente nella coda una sola volta.

**La coda di registrazione**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Scansioni tutti i dispositivi che desidera e li aggiunga alla coda. **Apri coda** mostra tutti i dispositivi; **Avvia tutti (n)** avvia
i dispositivi in attesa.

- **Avvia**: una finestra di dialogo chiede conferma (schermata 35). Solo dopo gli hash hardware vengono importati in Windows
  Autopilot del tenant. I dispositivi vengono elaborati **in parallelo**, al massimo dieci alla volta; gli altri attendono
  un posto libero.
- **Stato per dispositivo**: ogni dispositivo mostra il proprio stato – *In coda*, *In corso* con il passaggio attuale
  («Passaggio 2 di 7: Importa l’hash hardware» e una barra di avanzamento), *Pronto*, *Registrato*, *Richiede attenzione*, *Non riuscito* o
  *Interrotto*. Tocchi un dispositivo per vedere tag di gruppo, utente, gruppi e tutti e sette i passaggi con il loro stato e i problemi.
  Un riepilogo in alto conta i dispositivi per stato.
- **Saltare l’attesa**: **Attendi il profilo di distribuzione** (interruttore) stabilisce se un dispositivo attende finché il
  profilo di distribuzione non è assegnato. Se è disattivato, un dispositivo risulta **Registrato** non appena è importato e le Sue scelte
  sono applicate. **Non attendere oltre** (per dispositivo) e **Non attendere oltre (tutti i dispositivi)** terminano l’attesa
  dell’oggetto Entra o del profilo dei dispositivi che stanno attendendo in quel momento. Può anche lasciare la pagina della coda e continuare a lavorare:
  le registrazioni proseguono in background finché l’app resta aperta.
- **Rimuovere**: l’icona del cestino rimuove un dispositivo, **Rimuovi tutti** svuota la coda. Entrambi chiedono conferma
  (schermata 38). Una registrazione in corso viene interrotta dopo la richiesta corrente; un dispositivo già importato resta
  registrato in Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

I passaggi di un dispositivo sono: verifica che il numero di serie non sia ancora registrato, importazione dell’hash hardware, attesa della
registrazione Autopilot, impostazione del tag di gruppo e del nome del dispositivo, assegnazione dell’utente, aggiunta del dispositivo ai gruppi e attesa del
profilo di distribuzione. I primi tre passaggi devono riuscire; se un dispositivo fallisce in uno di essi, viene contrassegnato come **Non riuscito** e gli altri
dispositivi proseguono. Se un passaggio successivo non riesce (ad esempio un gruppo), il problema viene mostrato in quel passaggio e il dispositivo termina come
**Richiede attenzione**.

Quando tutti i dispositivi sono completati e ciascuno è **Pronto** o **Registrato**, la coda indica **Tutti i dispositivi sono pronti**: riavvii
i nuovi dispositivi e prosegua con Autopilot. In caso contrario indica **Registrazione terminata con problemi**; apra i dispositivi
che richiedono attenzione, usi **Apri pagina dispositivo** per correggere il resto e **Attendi di nuovo il profilo** per attendere di nuovo
(il profilo può richiedere più tempo per i gruppi dinamici). L’importazione e le assegnazioni sono processi lenti
presso Microsoft; tempi di diversi minuti sono normali. La coda è conservata solo in memoria: è di nuovo vuota dopo che termina la sessione
dell’app e gli hash hardware non vengono mai scritti su disco.

Autorizzazioni: l’importazione richiede `DeviceManagementServiceConfig.ReadWrite.All`. Per cercare i gruppi e aggiungervi dispositivi,
l’accesso tramite browser richiede inoltre `Group.Read.All` e `GroupMember.ReadWrite.All`; vengono richieste solo quando attiva
**Impostazioni → Aggiungi nuovi dispositivi ai gruppi**, perché necessitano del consenso dell’amministratore (vedere [ENTRA_SETUP.md](ENTRA_SETUP.md)).
La modalità demo ha un pulsante **Usa un hash hardware di esempio (demo)** che aggiunge alla coda un dispositivo fittizio (utente Peter Parker,
peter@contoso.com, tag di gruppo Bern_DE); lo prema più volte per mettere in coda più dispositivi.

<a id="sec-5-3"></a>
### 5.3 Dispositivi registrati di recente

La scheda **Recenti** elenca i dispositivi che si sono registrati in Intune in un periodo, dal più recente. Aiuta a verificare che
i dispositivi di un gruppo siano davvero arrivati, ad esempio dopo averli riavviati per Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Scelga **30 min**, **1 h**, **4 h**, **12 h** o **24 h**, oppure **Personalizzato**, digiti un numero intero di ore (da 1 a 720) e
  tocchi **Mostra**. **Aggiorna** (freccia circolare) ricarica l’elenco.
- Ogni dispositivo mostra nome, numero di serie, utente, produttore, modello, versione del sistema operativo, ora di registrazione
  (ad esempio «12 min fa») e stato di conformità.
- Se il periodo contiene troppi dispositivi, ne viene letta solo una parte e un avviso chiede di scegliere un periodo più breve.
- Tocchi un dispositivo per aprirne i **Dettagli del dispositivo** (schermata 41): numero di serie, hardware, sistema operativo e ora di registrazione da Intune e, da Autopilot, il **Tag di gruppo** e l’utente assegnato (l’utente principale di Intune se Autopilot non ne ha uno), oltre ai **Gruppi** di cui il dispositivo è membro. Un dispositivo non registrato in Autopilot viene segnalato come tale. La lettura dei gruppi richiede l’autorizzazione Graph `Group.Read.All` (vedere **Impostazioni → Aggiungi nuovi dispositivi ai gruppi**); senza di essa la pagina mostra un suggerimento e il resto dei dettagli.

<a id="sec-6"></a>
## 6. Scansione di un codice

Lo scanner legge i codici QR (ad esempio il codice di pre-provisioning di Autopilot), i codici a barre (numero di serie) e
le etichette con il nome del dispositivo.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Origine | Come procedere |
|---|---|
| **Fotocamera** | Tocchi **Avvia fotocamera** e consenta l’uso della fotocamera. Su Android e iOS il codice viene rilevato automaticamente. Su Windows tocchi **Acquisisci e decodifica**. **Arresta fotocamera** la spegne. |
| **Immagine** | **Importa immagine** legge un file PNG o JPEG (fino a 20 MB). |
| **Scanner hardware / tastiera** | Gli scanner USB e Bluetooth digitano nel campo **Contenuto del codice** e di solito terminano con Invio. Può anche digitare il testo e toccare **Usa testo**. |

Le immagini vengono decodificate sul dispositivo e non vengono mai caricate. La fotocamera si avvia solo dopo che Lei ha toccato il pulsante.

**Dopo una scansione dal workspace**, l’app mostra ciò che ha trovato e chiede conferma prima di cercare:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Tocchi **Trova dispositivo**. Un codice con un ID Autopilot apre quel dispositivo. Un numero di serie apre il dispositivo con
esattamente quel numero di serie. Un codice di un altro tenant viene rifiutato. Gli indirizzi web contenuti nei codici non vengono mai aperti.

<a id="sec-7"></a>
## 7. Configurazione di un dispositivo

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nome dispositivo Windows pianificato** – il nome assegnato al dispositivo durante la distribuzione. Se vuoto, è il
   profilo di distribuzione ad assegnare il nome al dispositivo. Da 1 a 15 lettere, cifre o trattini, non solo cifre.
   L’icona QR nel campo legge il nome da un’etichetta.
2. **Tag di gruppo** – un elenco a discesa. Vedere [Tag di gruppo](#sec-7-1) più avanti.
3. Tocchi **Verifica e salva le modifiche**. Un riepilogo mostra i valori precedenti e quelli nuovi. Confermi con **Conferma modifica**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft applica le modifiche di Autopilot con un certo ritardo. I campi restano bloccati; dopo una breve attesa tocchi
   **Ricarica stato cloud** e controlli i valori. Se nel frattempo qualcun altro ha modificato il dispositivo, l’app si
   ferma e Le chiede di ricaricare.

<a id="sec-7-1"></a>
### 7.1 Tag di gruppo

Il tag di gruppo non si digita. Il campo **Tag di gruppo** è un elenco a discesa con i tag di gruppo che i dispositivi
Autopilot del Suo tenant utilizzano già in Intune (caricati all’apertura della pagina, ordinati per nome). L’elenco mostra
anche il tag del dispositivo stesso.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Selezioni un tag** dall’elenco. Possono essere selezionati solo i tag già in uso.
- **Cancelli il tag** con la prima voce, **Nessun tag di gruppo**.
- **Aggiunga un nuovo tag** con **Aggiungi nuovo tag …**. Inserisca il nome (fino a 128 caratteri, senza caratteri di controllo)
  e tocchi **Continua**. L’app chiede quindi **Creare un nuovo tag di gruppo?** e indica il tag. Solo dopo che Lei ha confermato con
  **Crea tag**, il tag viene selezionato. Fino al salvataggio appare come *nome (nuovo)*. Se il nome esiste già (anche con
  maiuscole e minuscole diverse), viene selezionato il tag esistente e non viene posta alcuna domanda.
- Per ora non viene scritto nulla. La modifica, compreso un nuovo tag, viene applicata solo con **Verifica e salva le modifiche** e la relativa conferma.
- Durante il caricamento dell’elenco il campo è disattivato. Se non è possibile caricarlo, l’errore viene mostrato con **Ricarica tag di gruppo**;
  può comunque cancellare il tag o aggiungerne uno nuovo con conferma.

Controlli con attenzione l’ortografia di un nuovo tag: i gruppi di dispositivi dinamici e le assegnazioni Autopilot dipendono da esso.
Chi può modificare quali dispositivi è stabilito dai ruoli Intune e dai tag di ambito del Suo account, non da questo elenco.

**Utente Autopilot** – **Seleziona utente** cerca nel tenant per nome o per prefisso dell’UPN (al massimo 25 risultati). **Rimuovi assegnazione**
cancella l’utente. Entrambe le azioni richiedono una conferma.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identità e stato di gestione corrente** mostra l’ID Autopilot, il numero di serie (in sola lettura) e, se disponibili,
i record di Intune ed Entra ID. Durante il pre-provisioning possono mancare, il che è normale.

Le modifiche effettuate qui non rinominano un dispositivo Windows già gestito e non modificano l’utente principale di Intune.

<a id="sec-8"></a>
## 8. Modalità demo

**Esplora la demo offline** apre il workspace con due dispositivi fittizi. Non viene inviato nulla a Microsoft e
le modifiche restano in memoria finché Lei non esce dalla demo. La utilizzi per provare l’app, per la formazione o per la verifica da parte dello store.
Le schermate della demo riportano un banner **DEMO**.

<a id="sec-9"></a>
## 9. Lingua

L’app segue la lingua del dispositivo e supporta 30 lingue: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română e ਪੰਜਾਬੀ.
Le altre lingue mostrano l’inglese. L’arabo, il persiano e l’urdu si scrivono da destra a sinistra e l’intero layout viene specchiato.
Cambi la lingua con l’icona di traduzione (oppure nelle impostazioni). L’elenco scorre:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Predefinita di sistema** ripristina la lingua del dispositivo. La scelta viene memorizzata. Su Android 13+ e iOS può anche
impostare la lingua per singola app nelle impostazioni di sistema.

<a id="sec-10"></a>
## 10. Privacy e sicurezza

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Le immagini vengono elaborate sul dispositivo e non vengono mai caricate. Nessuna pubblicità, nessuna analisi.
- I dati dei dispositivi vengono scambiati solo con Microsoft Graph nel tenant al quale ha effettuato l’accesso. L’hash
  hardware di un nuovo dispositivo viene inviato a Microsoft Graph solo quando Lei avvia la coda di registrazione.
- I token e i dati dei dispositivi rimangono in memoria e vengono eliminati al termine della sessione dell’app.
- Solo l’ID tenant, l’ID app e la lingua vengono memorizzati in chiaro. Le password e i segreti client vengono memorizzati
  solo se attiva **Salva credenziali**, e in tal caso solo nell’archivio chiavi del sistema operativo.
- Il **blocco dell’app** facoltativo ([4.1](#sec-4-1)) fa sì che il sistema operativo La verifichi tramite
  impronta digitale, volto o PIN del dispositivo prima che l’app si apra. I dati biometrici non raggiungono mai l’app.
- L’accesso utilizza le pagine di Microsoft (browser o codice). La pagina del codice viene aperta solo per indirizzi HTTPS di Microsoft.
- **Privacy** mostra l’informativa in qualsiasi momento, insieme alle licenze open source.

<a id="sec-11"></a>
## 11. Risoluzione dei problemi

| Messaggio | Cosa fare |
|---|---|
| Nome utente o password non validi. | Controlli l’account. Provi l’accesso tramite browser o tramite codice. |
| Questo account richiede l’autenticazione a più fattori… | Utilizzi **Accesso utente con codice (MFA)** oppure l’accesso tramite browser. |
| Un criterio di Conditional Access ha bloccato l’accesso. | La Sua organizzazione blocca questo metodo. Utilizzi l’accesso tramite browser con la Sua registrazione dell’app. |
| L’app di accesso non è disponibile in questo tenant. | L’app Microsoft Graph Command Line Tools non è consentita nel tenant. Si rivolga al Suo amministratore oppure utilizzi l’accesso tramite browser. |
| Manca il consenso per le autorizzazioni dell’applicazione. | Un amministratore deve concedere il consenso dell’amministratore. |
| Il tenant non è stato trovato. | Controlli il dominio del nome utente o l’ID tenant. |
| Inserisca il nome utente nel formato name@company.com… | Il tenant viene individuato dal dominio del nome utente. |
| Il codice è scaduto… / L’accesso è stato rifiutato. | Avvii di nuovo l’accesso tramite codice. |
| Il segreto client non è valido / è scaduto. | Inserisca il **valore** del segreto, non l’ID del segreto, oppure crei un nuovo segreto. |
| HTTP 403: Autorizzazione mancante… | All’account manca un ruolo Intune oppure manca il consenso dell’amministratore. |
| HTTP 404: Dispositivo non trovato… | Codice errato o tenant errato. |
| HTTP 429: Microsoft sta limitando le richieste… | Attenda il numero di secondi indicato e riprovi. |
| Questo codice QR appartiene a un altro tenant. | Ha effettuato l’accesso a un tenant diverso da quello indicato nel codice QR. |
| Nessun codice QR o codice a barre leggibile trovato. | Si avvicini, eviti i riflessi oppure digiti il numero di serie. |
| Fotocamera non disponibile. | Consenta la fotocamera nelle impostazioni di sistema oppure utilizzi **Importa immagine** / l’inserimento manuale. |
| Non è stato possibile salvare o leggere le credenziali in modo sicuro su questo dispositivo. | L’archivio chiavi del dispositivo è bloccato o non disponibile. Disattivi **Salva credenziali** oppure sblocchi il dispositivo. |
| Sul dispositivo non è configurata alcuna impronta digitale, alcun riconoscimento del volto né alcun blocco schermo… | Configuri un blocco schermo o i dati biometrici nelle impostazioni del dispositivo, quindi attivi di nuovo il blocco dell’app. |
| Troppi tentativi non riusciti… | Attenda un momento oppure sblocchi il dispositivo con il PIN, quindi tocchi di nuovo **Sblocca**. |
| Non è stato possibile verificare l’identità. | Tocchi **Sblocca** e riprovi. Utilizzi il PIN del dispositivo se il sensore continua a non funzionare. |
| Inserisca un ID app (GUID) oppure almeno due caratteri del nome dell’app. | La ricerca delle app richiede un GUID completo oppure due o più caratteri del nome. |
| Nessuna app trovata / Non è stata trovata alcuna app Intune con questo ID. | Controlli l’ID e il tenant. I nomi vengono cercati nel nome dell’app e nell’editore. |
| HTTP 403 nella scheda **App**. | All’account o alla registrazione dell’app manca `DeviceManagementApps.Read.All` oppure un ruolo Intune autorizzato a leggere le app. |
| Impossibile caricare i tag di gruppo (errore con **Ricarica tag di gruppo**). | Controlli la connessione e l’autorizzazione Intune, quindi tocchi **Ricarica tag di gruppo**. Cancellare il tag o aggiungerne uno nuovo continua a funzionare. |
| Non riesco più a sbloccare l’app. | Tocchi **Impossibile sbloccare? Reimposti l’app** nella schermata di blocco (elimina le credenziali e gli ID salvati). |
| Questi non sono dati dell’hash hardware di Get-WindowsAutopilotInfo. / L’hash hardware è incompleto… | Il testo non è una parte di un codice QR né un CSV dello script. Scansioni i codici QR mostrati da `-QRCode` oppure importi il CSV di `-OutputFile`. |
| Le parti scansionate non corrispondono. | Un codice era danneggiato oppure appartiene a un altro dispositivo. Scansioni di nuovo la serie dall’inizio. |
| Un dispositivo con numero di serie … è già registrato in Autopilot. | Il dispositivo esiste già. Lo apra nell’elenco dei dispositivi invece di registrarlo di nuovo. |
| Il dispositivo … è già in coda. | Ogni numero di serie può essere presente nella coda una sola volta. Apra la coda per vederlo oppure lo rimuova prima. |
| Inserisca un numero intero di ore da 1 a 720. | Il periodo personalizzato della scheda **Recenti** deve essere compreso tra 1 e 720 ore. |
| Microsoft ha rifiutato l’hash hardware… (codice …) | Microsoft ha rifiutato l’importazione, ad esempio perché l’hash appartiene a un altro tenant. Controlli il codice nella documentazione di Microsoft. |
| L’operazione ha richiesto troppo tempo. L’importazione potrebbe comunque concludersi… | Microsoft è lenta. Controlli l’elenco dei dispositivi dopo alcuni minuti. |
| Impossibile aggiungere il dispositivo al gruppo… | Il gruppo è dinamico, oppure all’accesso manca `GroupMember.ReadWrite.All` (attivi **Aggiungi nuovi dispositivi ai gruppi** nelle impostazioni e acceda di nuovo), oppure Lei non può modificare questo gruppo. |
| L’oggetto dispositivo Entra non esiste ancora… | La registrazione non è ancora terminata. Aggiunga i gruppi più tardi nella pagina del dispositivo o in Entra. |

Se il problema persiste, annoti l’**ID richiesta** mostrato con gli errori HTTP e lo comunichi al Suo amministratore.
La configurazione della registrazione dell’app è descritta in [ENTRA_SETUP.md](ENTRA_SETUP.md).

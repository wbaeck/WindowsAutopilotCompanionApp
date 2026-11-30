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
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Traduzione del manuale inglese, versione 1.4.0. |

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
- Per i metodi di accesso tramite browser e tramite app aziendale: l’ID tenant e l’ID applicazione (client) di una
  registrazione dell’app (vedere [ENTRA_SETUP.md](ENTRA_SETUP.md)). Gli altri metodi non richiedono né l’uno né l’altro.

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
| Android, iOS e Windows da un’unica base di codice | Xamarin (non più supportato) | Power Apps | ✔ Flutter |
| Blocco dell’app, 30 lingue, demo offline | – | – | ✔ |

<a id="sec-2"></a>
## 2. Installazione

| Piattaforma | Come procedere |
|---|---|
| **Windows 10/11 (x64)** | Esegua `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, oppure decomprima `AutopilotCompanion-1.1.0-Windows-x64.zip` e avvii `autopilot_companion.exe`. |
| **Android 7.0+** | Copi `AutopilotCompanion-1.1.0-Android-debug.apk` sullo smartphone, lo apra e consenta «Installa app sconosciute» per il Suo gestore di file. Consenta la fotocamera quando lo scanner lo richiede. |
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

Supporta MFA e Conditional Access.

1. Inserisca l’**ID directory (tenant)** e l’**ID applicazione (client)** della Sua registrazione dell’app.
2. Tocchi **Accedi con Microsoft**. Si apre il browser di sistema; acceda e approvi la MFA.
3. Il browser torna all’app, che apre il workspace.

I due ID vengono memorizzati su questo dispositivo (non sono segreti). **Cancella configurazione** li rimuove.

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
pagina di accesso. Alcuni metodi mostrano un’avvertenza, ad esempio che Microsoft sconsiglia le password.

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

Il workspace ha tre schede: **Workspace** (dispositivi), **App** (ricerca delle app, vedere più avanti) e **Connessione**.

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
- I dati dei dispositivi vengono scambiati solo con Microsoft Graph nel tenant al quale ha effettuato l’accesso.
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
| L’app di accesso non è disponibile in questo tenant. | L’app Microsoft Intune PowerShell non è consentita nel tenant. Si rivolga al Suo amministratore oppure utilizzi l’accesso tramite browser. |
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

Se il problema persiste, annoti l’**ID richiesta** mostrato con gli errori HTTP e lo comunichi al Suo amministratore.
La configurazione della registrazione dell’app è descritta in [ENTRA_SETUP.md](ENTRA_SETUP.md).

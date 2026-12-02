<a id="top"></a>
# Configurazione di Microsoft Entra per Autopilot Companion

Originale inglese: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Cronologia del documento**

| Versione | Data | Autore | Modifica |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Versione iniziale: metodi di accesso, autorizzazioni, credenziali salvate. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Blocco dell’app, autorizzazione per la ricerca delle app Intune, nota sull’autorizzazione per il tag di gruppo. Tradotto in 30 lingue (`translations/`). |
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traduzione della guida inglese, versione 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Aggiornato per la versione 1.2.0 della guida inglese (registrazione di nuovi dispositivi, autorizzazioni per i gruppi). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Aggiornato per la versione 1.4.0 della guida inglese (l’accesso tramite browser richiede solo il nome utente; registrazione app propria facoltativa). |

L’app può connettersi a un tenant in quattro modi. Scelga il metodo in **Impostazioni → Metodo di autenticazione**.
Gli accessi utente (browser, codice, password) utilizzano il client pubblico integrato e non richiedono ID, ma solo il
nome utente. L’app aziendale utilizza sempre la Sua registrazione dell’app; l’accesso tramite browser può utilizzarne
una facoltativamente.

| Metodo | Concessione | ID necessari | Autorizzazioni | Richiede un segreto | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Accesso utente (browser)** – consigliato | Codice di autorizzazione + PKCE | Nessuno (nome utente); registrazione app propria facoltativa | Delegate | No | Supportato |
| **Accesso utente con codice (MFA)** | Codice dispositivo | Nessuno (nome utente) | Delegate | No | **Supportato** |
| **Nome utente e password** | Password del proprietario della risorsa (ROPC) | Nessuno (nome utente) | Delegate | No | Prosegue come accesso con codice quando è richiesta la MFA |
| **App aziendale (segreto client)** | Credenziali client | ID tenant + ID app | Applicazione | Sì | n/d (nessun utente) |

<a id="common"></a>
## Passaggi comuni (registrazione app propria)

Solo per l’app aziendale, oppure per l’accesso tramite browser se la Sua organizzazione blocca il client integrato.

1. Interfaccia di amministrazione di Entra → **Registrazioni app** → **Nuova registrazione** (tenant singolo).
2. Copi l’**ID directory (tenant)** e l’**ID applicazione (client)** nella pagina di accesso
   (accesso tramite browser: **Registrazione app propria (facoltativa)**).

<a id="browser"></a>
## Accesso utente (browser)

Consigliato. Supporta MFA, passkey e Conditional Access. **Non sono necessari né un ID tenant, né un ID app, né una
registrazione dell’app**:

1. Inserisca il Suo nome utente (`alex@contoso.com`). Il tenant viene ricavato dal dominio; la pagina Microsoft si apre
   con il nome già compilato.
2. Inserisca la password e la MFA nella pagina Microsoft (browser in-app su Android/iOS, browser di sistema su Windows).
3. L’app accede con il client pubblico Microsoft *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) e il relativo URI di reindirizzamento registrato `http://localhost`: l’app
   resta in ascolto su una porta locale casuale e riceve lì la risposta.
4. Le autorizzazioni delegate indicate di seguito richiedono una sola volta il **consenso dell’amministratore**
   (*Consenso per conto dell’organizzazione* al primo accesso di un amministratore, oppure *Applicazioni aziendali →
   Microsoft Graph Command Line Tools → Autorizzazioni*).

### Facoltativo: registrazione app propria

Necessaria solo se la Sua organizzazione blocca il client integrato. Apra **Registrazione app propria (facoltativa)**
nella pagina di accesso e inserisca l’ID tenant e l’ID app; vengono memorizzati su questo dispositivo. Configuri la
registrazione:

- **Autenticazione → Aggiungi una piattaforma → Applicazioni per dispositivi mobili e desktop**. Aggiunga questi URI di reindirizzamento:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Consenti flussi client pubblici**: non necessario.
- **Autorizzazioni API → Microsoft Graph → Delegate**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (solo per la ricerca in **App**), `Device.Read.All`. Conceda il consenso dell’amministratore.
- L’utente connesso deve disporre di un ruolo Intune autorizzato a gestire i dispositivi Windows Autopilot. Lo stesso ruolo e la
  stessa autorizzazione (`DeviceManagementServiceConfig.ReadWrite.All`) vengono utilizzati per leggere i tag di gruppo che la
  pagina del dispositivo offre nel proprio elenco a discesa **Tag di gruppo** (i tag di tutti i dispositivi Autopilot del tenant) e per
  **registrare nuovi dispositivi** (importazione dell’hash hardware con l’importazione di dispositivi Autopilot).
- Per aggiungere nuovi dispositivi ai gruppi nella scheda **Registra** (ricerca dei gruppi, aggiunta di membri), l’accesso richiede
  inoltre le autorizzazioni delegate `Group.Read.All` e `GroupMember.ReadWrite.All`. Le aggiunga alla registrazione dell’app, conceda il
  consenso dell’amministratore e attivi **Impostazioni → Aggiungi nuovi dispositivi ai gruppi**. L’interruttore è disattivato per impostazione
  predefinita, perché un consenso mancante blocca l’accesso tramite browser. L’utente connesso deve poter modificare l’appartenenza ai gruppi
  (ad esempio come proprietario del gruppo o con un ruolo come *Amministratore dei gruppi*). I gruppi con appartenenza dinamica non possono accettare dispositivi
  direttamente e non vengono proposti.

Le autorizzazioni e il ruolo Intune indicati sopra valgono anche per il client integrato.

<a id="device-code"></a>
## Accesso utente con codice (MFA)

Lo utilizzi quando l’account richiede l’autenticazione a più fattori (MFA). È il modo più semplice per accedere
con la MFA, perché non richiede **né ID tenant, né ID app, né registrazione dell’app**.

1. Scelga **Impostazioni → Metodo di autenticazione → Accesso utente con codice (MFA)** e inserisca il Suo nome utente
   (`alex@contoso.com`). Il tenant viene ricavato dal suo dominio.
2. L’app mostra un breve codice e la pagina Microsoft (`microsoft.com/devicelogin`). Tocchi **Apri pagina di
   accesso**, oppure apra la pagina su un altro dispositivo qualsiasi (ad esempio il Suo smartphone).
3. Inserisca il codice, acceda e approvi la MFA. L’app prosegue da sola.

Note:

- L’app accede con il client pubblico *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), come faceva il Windows Autopilot Companion originale.
  Il tenant deve consentire questa app (*Applicazioni aziendali → Microsoft Graph Command Line Tools*).
  Se non è disponibile, l’app segnala *“L’app di accesso non è disponibile in questo tenant”*;
  in tal caso utilizzi l’accesso tramite browser con la Sua registrazione dell’app.
- Conditional Access può bloccare il flusso con codice dispositivo (condizione *Flussi di autenticazione*). L’app mostra allora
  *“Un criterio di Conditional Access ha bloccato l’accesso”*; utilizzi l’accesso tramite browser.
- Il codice è valido per 15 minuti. Annulla chiude la finestra di dialogo e interrompe l’attesa.
- Vengono mostrate o aperte solo pagine HTTPS di Microsoft. Nell’app non viene inserita alcuna password.
- Con **Salva credenziali** viene memorizzato solo il nome utente.

<a id="password"></a>
## Nome utente e password

Solo per tenant di test o account di servizio esenti dalla MFA. Microsoft sconsiglia questo flusso.

**Se l’account richiede la MFA, l’app prosegue automaticamente con l’accesso tramite codice descritto sopra**, così gli
account con MFA possono comunque accedere.

**Non sono necessari né una registrazione dell’app, né l’ID tenant, né l’ID app.** L’app si comporta come il Windows Autopilot
Companion originale:

- Il tenant viene ricavato dal dominio del nome utente (`alex@contoso.com` → `contoso.com`).
- L’app accede con il client pubblico *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) e richiede le autorizzazioni per le quali è stato concesso il consenso
  (`https://graph.microsoft.com/.default`). Per utilizzare un altro client pubblico, compili con
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. La registrazione di nuovi dispositivi nei gruppi funziona solo se le autorizzazioni per i gruppi
  indicate sopra sono state concesse per tale client.
- Il tenant deve consentire tale app (consenso dell’utente o dell’amministratore per l’applicazione aziendale Microsoft Graph Command Line Tools) e
  l’utente deve disporre di un ruolo Intune autorizzato a gestire i dispositivi Windows Autopilot.
- L’account non deve richiedere la MFA, una passkey o un criterio di Conditional Access che blocchi questo flusso.
  In caso contrario l’app mostra *“Questo account richiede l’autenticazione a più fattori”* oppure
  *“Un criterio di Conditional Access ha bloccato l’accesso”*. In tal caso utilizzi l’accesso tramite browser.
- Account guest: utilizzi l’accesso tramite browser, oppure acceda con il nome utente del tenant di destinazione.

<a id="enterprise"></a>
## App aziendale (segreto client)

L’app agisce come la registrazione dell’app stessa, senza un utente connesso.

- **Certificati e segreti → Nuovo segreto client**. Inserisca nell’app il **valore** del segreto (non l’ID del segreto).
  Imposti una scadenza breve e lo ruoti regolarmente.
- **Autorizzazioni API → Microsoft Graph → Applicazione**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (solo per la ricerca in **App**),
  `Device.Read.All`, `User.Read.All` e, per aggiungere nuovi dispositivi ai gruppi, `Group.Read.All` e
  `GroupMember.ReadWrite.All`. Conceda il consenso dell’amministratore.
- Utilizzi una registrazione dedicata con i privilegi minimi. Il segreto concede l’accesso a livello di tenant a
  chiunque lo possieda.
- L’app richiede l’ambito `https://graph.microsoft.com/.default`, quindi si applicano esattamente le autorizzazioni
  dell’applicazione concesse.

<a id="saving"></a>
## Salvataggio delle credenziali

Per impostazione predefinita non viene memorizzato nulla di segreto. In **Impostazioni → Credenziali** può attivare
**Salva credenziali su questo dispositivo**:

- Nome utente, password e segreto client vengono scritti nell’archivio del sistema operativo dopo un accesso
  riuscito: Keychain (iOS), crittografia basata su Keystore (Android), Gestione credenziali (Windows).
- Non vengono mai memorizzati nelle preferenze, nei log o nei backup (il backup di Android è disattivato).
- Disattivando l’opzione, con **Elimina credenziali salvate** e con **Cancella configurazione** nella pagina di accesso
  vengono eliminati. I token restano sempre in memoria e vengono eliminati al termine della sessione dell’app.
- L’accesso tramite browser non memorizza mai una password; è Microsoft a mantenere tale sessione.

<a id="lock"></a>
### Protezione delle credenziali salvate con il blocco dell’app

Le credenziali salvate sono memorizzate in forma crittografata, ma sono leggibili da chiunque possa aprire l’app su un dispositivo sbloccato.
Per i dispositivi condivisi o mobili attivi **Impostazioni → Protezione dell’app → Sblocco con dati biometrici**:

- L’app si apre solo dopo che il sistema operativo ha verificato l’utente tramite impronta digitale, volto o PIN del dispositivo
  (BiometricPrompt su Android, Face ID / Touch ID su iOS, Windows Hello su Windows). L’app non riceve mai
  dati biometrici.
- Dopo un avvio a freddo il contenuto dell’app, e con esso le credenziali salvate, non viene nemmeno caricato prima dello sblocco.
- Il blocco si attiva di nuovo dopo il tempo scelto trascorso in background (subito, 1, 5 o 15 minuti). L’accesso nel
  browser, la richiesta di autorizzazione per la fotocamera e il selettore di immagini non lo attivano.
- L’attivazione o la disattivazione del blocco richiede una verifica riuscita. **Impossibile sbloccare? Reimposti l’app** nella schermata di blocco elimina le
  credenziali salvate, gli ID salvati e l’impostazione del blocco invece di aggirare il blocco.
- L’impostazione del blocco è una normale preferenza dell’app: protegge dagli accessi occasionali, non da un dispositivo con root o
  jailbreak. Per questo scopo utilizzi la gestione dei dispositivi (conformità Intune, criterio PIN del dispositivo).
- Suggerimento Intune/MDM: un criterio per il PIN o i dati biometrici del dispositivo è un prerequisito. Senza un blocco schermo l’app rifiuta di
  attivare il blocco.

<a id="errors"></a>
## Messaggi di errore

| Messaggio | Causa tipica |
|---|---|
| Nome utente o password non validi | Credenziali errate (AADSTS50126) |
| Richiede l’autenticazione a più fattori | MFA obbligatoria (AADSTS50076/50079): utilizzi l’accesso tramite browser |
| Conditional Access ha bloccato l’accesso | AADSTS53003 e codici correlati |
| Manca il consenso dell’amministratore | AADSTS65001: conceda il consenso dell’amministratore |
| Il segreto client non è valido / è scaduto | AADSTS7000215 / 7000222: inserisca il valore del segreto oppure ne crei uno nuovo |
| ID applicazione non trovato in questo tenant | AADSTS700016: controlli l’ID client e il tenant |
| Attivi "Consenti flussi client pubblici" | AADSTS7000218: il client pubblico del tenant non consente nome utente e password |
| Impossibile aggiungere il dispositivo al gruppo | Il gruppo è dinamico, oppure `GroupMember.ReadWrite.All` non è concesso / non è richiesto (interruttore nelle impostazioni), oppure l’utente non può modificare il gruppo |

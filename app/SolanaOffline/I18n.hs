module SolanaOffline.I18n
  ( Copy (..), tr
  , navHome, navDownload, navHowItWorks, navTechnology, navHackathon, navGitHub
  , switchLanguage, paperMode, nocturneMode
  , previewDevnet, heroKicker, heroTitle, heroDescription, heroAbstract
  , downloadWallet, howItWorks, viewGitHub, deploymentStatus
  , settlementMeta, authorizationMeta, transportMeta, cryptoMeta
  , downloadsKicker, downloadsTitle, downloadsBody, pendingPublication
  , verifiedArtifact, releaseVersion, compatibility, instructions, integrityHash, artifactAction, androidReleaseAction
  , windowsPortable, linuxDeb, linuxPortable, androidApk, windowsPortableNotes, linuxDebNotes, linuxPortableNotes, androidApkNotes
  , noInstaller, noSignedApk, noReleaseLink
  , visualizationKicker, visualizationTitle, visualizationBody, visualizationNote
  , stagePrepared, stageAuthorization, stageBluetooth, stageSettlement
  , stagePreparedBody, stageAuthorizationBody, stageBluetoothBody, stageSettlementBody
  , receivedState, confirmedState
  , lifecycleKicker, lifecycleTitle, lifecycleBody, prepareTitle, prepareBody
  , sendTitle, sendBody, connectTitle, connectBody, settleTitle, settleBody
  , rolesKicker, rolesTitle, rolesBody, privateNode, privateNodeBody
  , communityNode, communityNodeBody, gatewayNode, gatewayNodeBody, roleWarning
  , applicationsKicker, applicationsTitle, applicationsBody, desktopSurface, androidSurface
  , screenshotPending, desktopSurfaceBody, androidSurfaceBody
  , architectureKicker, architectureTitle, architectureBody, techComponent, techTechnology, techRole
  , evidenceKicker, evidenceTitle, evidenceBody, contractDeployment, reserveEvidence
  , independentSettle, antiReplayEvidence, physicalFlow, physicalFlowBody, verifyBeforePublishing
  , hackathonKicker, hackathonTitle, hackathonBody, track, knownRequirements, productFit
  , evidence, missingIntegration, eligibility, recommendation
  , securityKicker, securityTitle, securityBody, securityDevnet, securityReserve, securityCrypto
  , securityConfirmation, securityPublic, securityConflicts, securityAudit, securityPending
  , footerStatement, footerMadeWith
  ) where

import SolanaOffline.Types (Language (..))

data Copy = Copy { english :: String, spanish :: String }

tr :: Language -> Copy -> String
tr English = english
tr Spanish = spanish

navHome = Copy "Home" "Inicio"; navDownload = Copy "Download" "Descargas"; navHowItWorks = Copy "How it works" "Cómo funciona"; navTechnology = Copy "Technology" "Tecnología"; navHackathon = Copy "Hackathon" "Hackathon"; navGitHub = Copy "GitHub" "GitHub"
switchLanguage = Copy "ES" "EN"; paperMode = Copy "Paper" "Papel"; nocturneMode = Copy "Nocturne" "Nocturno"

previewDevnet = Copy "Hackathon preview · Solana Devnet" "Vista previa de hackathon · Solana Devnet"
heroKicker = Copy "SOLANA OFFLINE · SATOSHI MONOGRAPH" "SOLANA OFFLINE · MONOGRAFÍA SATOSHI"
heroTitle = Copy "Payments beyond connectivity." "Pagos más allá de la conexión."
heroDescription = Copy "Prepare funds online, send a signed payment over Bluetooth without internet, and settle on Solana through a connected community node." "Prepara fondos en línea, envía un pago firmado por Bluetooth sin internet y liquídalo en Solana mediante un nodo comunitario conectado."
heroAbstract = Copy "Offline authorization is not on-chain finality. The receiver can verify and store the exact signed payload offline; a connected gateway later submits settlement to Devnet." "La autorización offline no es finalidad on-chain. El receptor puede verificar y guardar el payload firmado exacto sin conexión; un gateway conectado liquida después en Devnet."
downloadWallet = Copy "Download wallet" "Descargar wallet"; howItWorks = Copy "How it works" "Cómo funciona"; viewGitHub = Copy "View GitHub" "Ver GitHub"; deploymentStatus = Copy "Deployment evidence" "Evidencia de despliegue"
settlementMeta = Copy "Settlement · Devnet / FINALIZED" "Liquidación · Devnet / FINALIZED"; authorizationMeta = Copy "Authorization · canonical SOPAY001" "Autorización · SOPAY001 canónico"; transportMeta = Copy "Transport · Bluetooth on supported clients" "Transporte · Bluetooth en clientes compatibles"; cryptoMeta = Copy "Crypto · Ed25519 + SHA-256 + CRC32" "Cripto · Ed25519 + SHA-256 + CRC32"

downloadsKicker = Copy "01 · VERIFIED PREVIEW ARTIFACTS" "01 · ARTEFACTOS DE PREVIEW VERIFICADOS"
downloadsTitle = Copy "Wallet packages, with publication status made explicit." "Paquetes de wallet, con estado de publicación explícito."
downloadsBody = Copy "Desktop v0.1.0 packages are published with direct download links and checksums. The Android v0.1.0 release page is public, but its APK asset is not exposed yet." "Los paquetes Desktop v0.1.0 están publicados con enlaces directos y checksums. La página Android v0.1.0 es pública, pero su asset APK todavía no está expuesto."
pendingPublication = Copy "Public release published" "Release público publicado"
verifiedArtifact = Copy "Verified artifact" "Artefacto verificado"; releaseVersion = Copy "Version" "Versión"; compatibility = Copy "Compatibility" "Compatibilidad"; instructions = Copy "Install / run" "Instalar / ejecutar"; integrityHash = Copy "SHA-256" "SHA-256"; artifactAction = Copy "Download artifact" "Descargar artefacto"; androidReleaseAction = Copy "Open Android release page" "Abrir release Android"
windowsPortable = Copy "Windows x64 portable ZIP" "ZIP portátil Windows x64"; linuxDeb = Copy "Linux x64 .deb" "Linux x64 .deb"; linuxPortable = Copy "Linux x64 portable tar.gz" "tar.gz portátil Linux x64"; androidApk = Copy "Android companion APK" "APK compañero Android"
windowsPortableNotes = Copy "Windows 10/11 x64; bundled BLE helper. Extract, then run SolanaOffline." "Windows 10/11 x64; incluye helper BLE. Extrae y ejecuta SolanaOffline."
linuxDebNotes = Copy "Debian/Ubuntu x64; installs under /opt. Native Windows WinRT BLE is not available on Linux." "Debian/Ubuntu x64; instala en /opt. BLE WinRT nativo no está disponible en Linux."
linuxPortableNotes = Copy "Linux x64; requires Java/JavaFX. Use .sopay files; native BLE is not available on Linux." "Linux x64; requiere Java/JavaFX. Usa archivos .sopay; BLE nativo no está disponible en Linux."
androidApkNotes = Copy "Android 8.0+; BLE GATT companion for SOPAY001 verification and pending-settlement state." "Android 8.0+; compañero BLE GATT para verificación SOPAY001 y estado de liquidación pendiente."
noInstaller = Copy "Windows installer (.exe) is not published yet (WiX pending); use the portable ZIP above." "El instalador Windows (.exe) aún no está publicado (WiX pendiente); usa el ZIP portátil de arriba."; noSignedApk = Copy "Android v0.1.0 release is published, but GitHub currently exposes zero APK assets." "El release Android v0.1.0 está publicado, pero GitHub actualmente expone cero assets APK."; noReleaseLink = Copy "Verify SHA-256 after downloading a desktop package. Do not treat the Android release description as an APK download until the asset is visible." "Verifica SHA-256 después de descargar un paquete Desktop. No trates la descripción Android como descarga APK hasta que el asset sea visible."

visualizationKicker = Copy "02 · EXPLANATORY VISUALIZATION" "02 · VISUALIZACIÓN EXPLICATIVA"
visualizationTitle = Copy "An authorization changes state; the wallet never leaves the owner." "Una autorización cambia de estado; la wallet nunca sale del dueño."
visualizationBody = Copy "Select a state to inspect the product flow. This illustration is controlled by Miso state and represents the protocol, not a live wallet session." "Selecciona un estado para inspeccionar el flujo del producto. Esta ilustración está controlada por estado Miso y representa el protocolo, no una sesión de wallet real."
visualizationNote = Copy "Explanatory visualization · no credentials, balances, or transfers are handled here." "Visualización explicativa · aquí no se manejan credenciales, balances ni transferencias."
stagePrepared = Copy "Funds prepared" "Fondos preparados"; stageAuthorization = Copy "Offline authorization" "Autorización offline"; stageBluetooth = Copy "Bluetooth transfer" "Transferencia Bluetooth"; stageSettlement = Copy "Solana settlement" "Liquidación en Solana"
stagePreparedBody = Copy "Funds are reserved online in OfflineVault before the payment goes offline." "Los fondos se reservan online en OfflineVault antes de que el pago pase a estar offline."
stageAuthorizationBody = Copy "The owner signs the canonical authorization locally; no RPC call is required for this step." "El dueño firma localmente la autorización canónica; este paso no requiere una llamada RPC."
stageBluetoothBody = Copy "Supported Windows and Android clients can carry opaque frames over Bluetooth; .sopay remains the Linux path." "Clientes Windows y Android compatibles pueden transportar frames opacos por Bluetooth; .sopay sigue siendo la ruta Linux."
stageSettlementBody = Copy "A connected gateway submits the exact accepted authorization; only a finalized transaction confirms the payment." "Un gateway conectado envía la autorización exacta aceptada; solo una transacción finalizada confirma el pago."
receivedState = Copy "Received ≠ confirmed" "Recibido ≠ confirmado"; confirmedState = Copy "Confirmed only after Devnet FINALIZED" "Confirmado solo después de FINALIZED en Devnet"

lifecycleKicker = Copy "03 · PAYMENT LIFECYCLE" "03 · CICLO DE VIDA DEL PAGO"; lifecycleTitle = Copy "Four deliberate stages from preparation to finality." "Cuatro etapas deliberadas desde la preparación hasta la finalidad."; lifecycleBody = Copy "The protocol separates what can happen offline from what must be observed on-chain." "El protocolo separa lo que puede suceder offline de lo que debe observarse on-chain."
prepareTitle = Copy "Prepare" "Preparar"; prepareBody = Copy "While connected, reserve funds in the OfflineVault PDA with recipient, amount, authority, expiration, and replay state." "Con conexión, reserva fondos en el PDA OfflineVault con destinatario, monto, autoridad, expiración y estado anti-replay."
sendTitle = Copy "Send" "Enviar"; sendBody = Copy "Create and sign one canonical SOPAY001 authorization locally. The receiver can validate its bytes without internet." "Crea y firma localmente una autorización SOPAY001 canónica. El receptor puede validar sus bytes sin internet."
connectTitle = Copy "Connect" "Conectar"; connectBody = Copy "Transfer opaque frames over Bluetooth where supported, or hand off a .sopay file on Linux. A receipt means received, not settled." "Transfiere frames opacos por Bluetooth donde sea compatible, o entrega un archivo .sopay en Linux. Un recibo significa recibido, no liquidado."
settleTitle = Copy "Settle" "Liquidar"; settleBody = Copy "A connected community node or gateway verifies, submits, and waits for Devnet FINALIZED. Only then is the payment confirmed." "Un nodo comunitario o gateway conectado verifica, envía y espera FINALIZED en Devnet. Solo entonces el pago está confirmado."

rolesKicker = Copy "04 · ROLES & TRUST BOUNDARIES" "04 · ROLES Y LÍMITES DE CONFIANZA"; rolesTitle = Copy "Flexible roles, explicit trust boundaries." "Roles flexibles, límites de confianza explícitos."; rolesBody = Copy "A person or deployment may perform more than one role, but the protocol assigns each responsibility a clear boundary." "Una persona o despliegue puede realizar más de un rol, pero el protocolo asigna a cada responsabilidad un límite claro."
privateNode = Copy "Private Node" "Nodo Privado"; privateNodeBody = Copy "Self-custody wallet owner. Prepares reservations and signs offline authorizations locally." "Propietario de la wallet autocustodiada. Prepara reservas y firma autorizaciones offline de forma local."
communityNode = Copy "Community Node" "Nodo Comunitario"; communityNodeBody = Copy "A connected participant that can relay an accepted authorization to a settlement path; it does not obtain the owner’s private key." "Participante conectado que puede retransmitir una autorización aceptada hacia una ruta de liquidación; no obtiene la clave privada del dueño."
gatewayNode = Copy "Gateway" "Gateway"; gatewayNodeBody = Copy "Pays network fees and submits settlement when online. Its availability is separate from the receiver’s offline verification." "Paga las comisiones de red y envía la liquidación cuando tiene conexión. Su disponibilidad es independiente de la verificación offline del receptor."
roleWarning = Copy "No anonymity claim: Solana addresses and settled amounts are public on-chain." "Sin afirmación de anonimato: las direcciones de Solana y los montos liquidados son públicos on-chain."

applicationsKicker = Copy "05 · PRODUCT SURFACES" "05 · SUPERFICIES DE PRODUCTO"; applicationsTitle = Copy "Desktop and Android, described without fabricated screens." "Desktop y Android, descritos sin pantallas fabricadas."; applicationsBody = Copy "Current workspace evidence does not contain publishable product screenshots. These surfaces describe implemented scope; screenshots remain pending review." "La evidencia actual del workspace no contiene capturas publicables del producto. Estas superficies describen el alcance implementado; las capturas siguen pendientes de revisión."
desktopSurface = Copy "Desktop wallet" "Wallet de escritorio"; androidSurface = Copy "Android companion" "Compañero Android"; screenshotPending = Copy "Screenshots pending" "Capturas pendientes"
desktopSurfaceBody = Copy "Java 25 + JavaFX + Sava desktop wallet for encrypted local storage, reservation, offline authorization, and gateway-assisted settlement." "Wallet de escritorio Java 25 + JavaFX + Sava para almacenamiento local cifrado, reserva, autorización offline y liquidación asistida por gateway."
androidSurfaceBody = Copy "Java Android SDK + BouncyCastle companion for BLE GATT handling, SOPAY001 verification, and local pending-settlement state." "Compañero Java Android SDK + BouncyCastle para manejo BLE GATT, verificación SOPAY001 y estado local de liquidación pendiente."

architectureKicker = Copy "06 · TECHNOLOGY" "06 · TECNOLOGÍA"; architectureTitle = Copy "A separated stack: wallet UX, opaque transport, settlement contract, and explanation layer." "Un stack separado: UX de wallet, transporte opaco, contrato de liquidación y capa explicativa."; architectureBody = Copy "Each layer has a bounded role. The landing is an informational Miso/WASM client and does not perform payment operations." "Cada capa tiene un rol acotado. La landing es un cliente informativo Miso/WASM y no realiza operaciones de pago."
techComponent = Copy "Component" "Componente"; techTechnology = Copy "Technology" "Tecnología"; techRole = Copy "Bounded role" "Rol acotado"

evidenceKicker = Copy "07 · DEVNET EVIDENCE" "07 · EVIDENCIA DEVNET"; evidenceTitle = Copy "Evidence is linked to the public ledger, not to a marketing counter." "La evidencia se vincula al ledger público, no a un contador de marketing."; evidenceBody = Copy "The contract evidence records deployment, a reservation, an independent gateway settlement, finality, and rejection of a repeated settlement attempt." "La evidencia del contrato registra despliegue, una reserva, liquidación por un gateway independiente, finalidad y el rechazo de un intento de liquidación repetido."
contractDeployment = Copy "OfflineVault program deployed on Devnet" "Programa OfflineVault desplegado en Devnet"; reserveEvidence = Copy "Reserve transaction recorded" "Transacción de reserva registrada"; independentSettle = Copy "Independent gateway settlement recorded" "Liquidación por gateway independiente registrada"; antiReplayEvidence = Copy "Second settlement rejected by reservation state" "Segunda liquidación rechazada por el estado de reserva"
physicalFlow = Copy "Desktop–Android physical handoff" "Entrega física Desktop–Android"; physicalFlowBody = Copy "The workspace documents a manual BLE validation procedure. It is not substituted here for the public on-chain evidence above." "El workspace documenta un procedimiento manual de validación BLE. No se sustituye aquí por la evidencia on-chain pública anterior."
verifyBeforePublishing = Copy "Verify signatures and artifacts before publishing or distributing any package." "Verifica firmas y artefactos antes de publicar o distribuir cualquier paquete."

hackathonKicker = Copy "08 · HACKATHON READINESS" "08 · PREPARACIÓN HACKATHON"; hackathonTitle = Copy "A candid matrix for tracks, evidence, and open requirements." "Una matriz franca de tracks, evidencia y requisitos abiertos."; hackathonBody = Copy "Track fit is not a submission or eligibility confirmation. The detailed matrix is maintained in project documentation." "El encaje con tracks no es una postulación ni una confirmación de elegibilidad. La matriz detallada se mantiene en la documentación del proyecto."
track = Copy "Track" "Track"; knownRequirements = Copy "Known requirements" "Requisitos conocidos"; productFit = Copy "Product fit" "Encaje del producto"; evidence = Copy "Existing evidence" "Evidencia existente"; missingIntegration = Copy "Missing / pending" "Falta / pendiente"; eligibility = Copy "Eligibility" "Elegibilidad"; recommendation = Copy "Recommendation" "Recomendación"

securityKicker = Copy "09 · SECURITY & LIMITS" "09 · SEGURIDAD Y LÍMITES"; securityTitle = Copy "Useful offline payments require visible boundaries." "Los pagos offline útiles requieren límites visibles."; securityBody = Copy "This preview communicates protocol behavior, not investment, privacy, or security guarantees." "Esta preview comunica comportamiento del protocolo, no garantías de inversión, privacidad o seguridad."
securityDevnet = Copy "Devnet only. Do not use mainnet funds." "Solo Devnet. No uses fondos de mainnet."; securityReserve = Copy "Funds must be reserved online before an offline authorization can be created." "Los fondos deben reservarse online antes de crear una autorización offline."; securityCrypto = Copy "Offline verification checks cryptographic authorization; it cannot replace current chain state." "La verificación offline revisa la autorización criptográfica; no puede reemplazar el estado actual de la cadena."; securityConfirmation = Copy "A payment is confirmed only after on-chain settlement reaches FINALIZED." "Un pago se confirma solo cuando la liquidación on-chain llega a FINALIZED."; securityPublic = Copy "Addresses and settled amounts are public on Solana." "Las direcciones y los montos liquidados son públicos en Solana."; securityConflicts = Copy "Offline conflict, expiration, or insufficient-funding cases remain possible until settlement is observed online." "Conflictos offline, expiración o falta de fondos siguen siendo posibles hasta observar la liquidación online."; securityAudit = Copy "No formal security audit is claimed." "No se afirma una auditoría formal de seguridad."; securityPending = Copy "Linux native Bluetooth and multi-hop transport are pending; use the supported .sopay path on Linux." "Bluetooth nativo en Linux y transporte multi-hop están pendientes; usa la ruta .sopay compatible en Linux."

footerStatement = Copy "Solana Offline · Dev3Pack Hackathon · Devnet preview" "Solana Offline · Dev3Pack Hackathon · Preview Devnet"; footerMadeWith = Copy "Built with Haskell + Miso (WASM)" "Construido con Haskell + Miso (WASM)"

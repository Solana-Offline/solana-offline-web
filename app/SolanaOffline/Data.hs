module SolanaOffline.Data
  ( Artifact (..), TrackInfo (..), releaseArtifacts, trackMatrix
  , programId, programExplorerUrl, reserveExplorerUrl, settleExplorerUrl, githubUrl
  ) where

import SolanaOffline.I18n

data Artifact = Artifact
  { artifactName :: Copy
  , artifactFilename :: String
  , artifactSize :: String
  , artifactSha256 :: String
  , artifactNotes :: Copy
  , artifactUrl :: String
  }

-- Direct download URLs for v0.1.0 GitHub Release assets.
releaseArtifacts :: [Artifact]
releaseArtifacts =
  [ Artifact windowsPortable "SolanaOffline-0.1.0-windows-x64-portable.zip" "59.94 MiB" "94b15aba601b6434ebce03811b367e47ace64865d47ed7d7946897913af7e481" windowsPortableNotes (desktopDownloadBase ++ "SolanaOffline-0.1.0-windows-x64-portable.zip")
  , Artifact linuxDeb "SolanaOffline-0.1.0-linux-x64.deb" "59.48 MiB" "105220818b8fd559cef19dd70e586f3eb4d3d551b26d490aba6ed9f59e552f06" linuxDebNotes (desktopDownloadBase ++ "SolanaOffline-0.1.0-linux-x64.deb")
  , Artifact linuxPortable "SolanaOffline-0.1.0-linux-x64-portable.tar.gz" "63.24 MiB" "057aa73700344e91cf62cc7a5e4f94d50a9423c107f42486443e40d321543565" linuxPortableNotes (desktopDownloadBase ++ "SolanaOffline-0.1.0-linux-x64-portable.tar.gz")
  , Artifact androidApk "SolanaOffline-0.1.0-android.apk" "Android 8.0+ (APK)" "See SHA256SUMS.txt in release" androidApkNotes (androidDownloadBase ++ "SolanaOffline-0.1.0-android.apk")
  ]

data TrackInfo = TrackInfo
  { trackName :: String
  , trackRequirements :: Copy
  , trackFit :: Copy
  , trackEvidence :: Copy
  , trackMissing :: Copy
  , trackEligibility :: Copy
  , trackRecommendation :: Copy
  }

trackMatrix :: [TrackInfo]
trackMatrix =
  [ TrackInfo "Solana Overall"
      (Copy "Open source requirement is recorded; full qualification conditions remain to be checked." "Se registra requisito open source; quedan condiciones completas por revisar.")
      (Copy "Strong: OfflineVault Devnet flow and cross-platform payment product." "Fuerte: flujo OfflineVault en Devnet y producto de pago multiplataforma.")
      (Copy "Program, reserve, settlement, and replay-protection evidence are documented." "Se documentan programa, reserva, liquidación y evidencia anti-replay.")
      (Copy "Publish release assets and complete submission checklist." "Publicar assets de release y completar checklist de postulación.")
      (Copy "Unverified" "Sin verificar")
      (Copy "Recommend after evidence and repository review." "Recomendar tras revisar evidencia y repositorio.")
  , TrackInfo "Solana DeFi"
      (Copy "Specific judging requirements are not recorded in the current track source." "Los requisitos específicos de evaluación no están registrados en la fuente actual de tracks.")
      (Copy "Possible: reservation and settlement are on-chain financial primitives." "Posible: reserva y liquidación son primitivas financieras on-chain.")
      (Copy "OfflineVault reserve/settle lifecycle on Devnet." "Ciclo reserve/settle de OfflineVault en Devnet.")
      (Copy "Confirm DeFi scope and required integrations." "Confirmar alcance DeFi e integraciones requeridas.")
      (Copy "Unverified" "Sin verificar")
      (Copy "Apply only if the published rules accept this scope." "Postular solo si las reglas publicadas aceptan este alcance.")
  , TrackInfo "Solana Mobile"
      (Copy "Mobile Wallet Adapter and dApp Store expectations must be verified with organizers." "Las expectativas de Mobile Wallet Adapter y dApp Store deben verificarse con organizadores.")
      (Copy "Android companion exists, but it is not an MWA/dApp Store integration." "Existe compañero Android, pero no es una integración MWA/dApp Store.")
      (Copy "Android BLE GATT and offline verification scope are documented." "Se documenta el alcance Android BLE GATT y verificación offline.")
      (Copy "MWA and dApp Store integration are absent." "Faltan integración MWA y dApp Store.")
      (Copy "Unverified" "Sin verificar")
      (Copy "Do not position as compliant without those integrations." "No posicionar como compatible sin esas integraciones.")
  , TrackInfo "Bolivia"
      (Copy "Local eligibility conditions need organizer confirmation." "Las condiciones de elegibilidad local necesitan confirmación del organizador.")
      (Copy "Regional product narrative may fit." "La narrativa regional del producto puede encajar.")
      (Copy "Bolivia track is recorded in the hackathon source." "El track Bolivia está registrado en la fuente de hackathon.")
      (Copy "Eligibility proof and rules verification." "Prueba de elegibilidad y verificación de reglas.")
      (Copy "Unverified" "Sin verificar")
      (Copy "Confirm eligibility before investing submission work." "Confirmar elegibilidad antes de invertir trabajo de postulación.")
  , TrackInfo "Pollar"
      (Copy "Future integration discussion only; no current product requirement is fulfilled." "Solo discusión de integración futura; ningún requisito actual de producto está cumplido.")
      (Copy "No current fit claim." "Sin afirmación de encaje actual.")
      (Copy "No integration evidence." "Sin evidencia de integración.")
      (Copy "Product integration is pending." "La integración de producto está pendiente.")
      (Copy "Unverified" "Sin verificar")
      (Copy "Do not apply under this track yet." "No postular a este track todavía.")
  ]

programId = "J7GRo2SjJnTwwvKaGyp7LhRzCBC2HKG3y14koXF49KZk"
programExplorerUrl = "https://explorer.solana.com/address/J7GRo2SjJnTwwvKaGyp7LhRzCBC2HKG3y14koXF49KZk?cluster=devnet"
reserveExplorerUrl = "https://explorer.solana.com/tx/3WkDUEJzzR6fobBa27zsRQebHhygPS7NoU1AkuVai661yZGJLdArzq4SknNdxtRLLdh1Q4CytwGLUQHcbx7vriDT?cluster=devnet"
settleExplorerUrl = "https://explorer.solana.com/tx/556qsRWVD3qVcUgXdPkjfzn3QSDkYgJDrm1b7FeKriEMj6viMRPQ7rxKEZZucrWMNUm18pB8AbDSUPkr4bRcoktC?cluster=devnet"
githubUrl = "https://github.com/Solana-Offline/solana-offline-web"
desktopDownloadBase = "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/"
androidDownloadBase = "https://github.com/Solana-Offline/solana-offline-android/releases/download/v0.1.0/"

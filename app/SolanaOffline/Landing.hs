{-# LANGUAGE OverloadedStrings #-}

module SolanaOffline.Landing (viewLanding) where

import Miso (View, text)
import qualified Miso.Html.Element as H
import qualified Miso.Html.Event as E
import qualified Miso.Html.Property as P
import Miso.String (ms)

import SolanaOffline.Data
import SolanaOffline.I18n
import SolanaOffline.Types

type LandingView context props = View context props Model Action

viewLanding :: Model -> LandingView context props
viewLanding model =
  H.div_
    [ P.class_ (ms ("root " ++ themeClass (modelTheme model)))
    , P.lang_ (ms (languageToken (modelLanguage model)))
    ]
    [ snowField
    , navigation model
    , heroSection model
    , downloadsSection (modelLanguage model)
    , visualizationSection model
    , lifecycleSection (modelLanguage model)
    , rolesSection (modelLanguage model)
    , applicationsSection (modelLanguage model)
    , architectureSection (modelLanguage model)
    , evidenceSection (modelLanguage model)
    , hackathonSection (modelLanguage model)
    , securitySection (modelLanguage model)
    , footerSection (modelLanguage model)
    ]

navigation :: Model -> LandingView context props
navigation model =
  H.header_
    [P.class_ "bar"]
    [ H.div_
        [P.class_ "container bar-inner"]
        [ H.a_
            [P.class_ "brand", P.href_ "#home"]
            [ H.img_ [P.src_ "/logo.png", P.alt_ "Solana Offline"]
            , H.span_ [P.class_ "brand-t"] [literal "SOLANA OFFLINE"]
            ]
        , H.nav_
            [P.class_ "controls", P.aria_ "label" "Primary navigation"]
            [ navLink "#home" navHome
            , navLink "#downloads" navDownload
            , navLink "#how-it-works" navHowItWorks
            , navLink "#technology" navTechnology
            , navLink "#hackathon" navHackathon
            , H.a_ ([P.class_ "nav-link"] ++ external githubUrl) [copyText lang navGitHub]
            , H.button_
                [P.class_ "compact-control", E.onClick ToggleLanguage, P.aria_ "label" "Switch language"]
                [copyText lang switchLanguage]
            , H.button_
                [P.class_ "compact-control", E.onClick ToggleTheme, P.aria_ "label" "Switch theme"]
                [copyText lang (if modelTheme model == Nocturne then paperMode else nocturneMode)]
            ]
        ]
    ]
  where
    lang = modelLanguage model
    navLink anchor key = H.a_ [P.class_ "nav-link", P.href_ anchor] [copyText lang key]

heroSection :: Model -> LandingView context props
heroSection model =
  H.section_
    [P.id_ "home", P.class_ "hero sec"]
    [ H.div_
        [P.class_ "container hero-grid"]
        [ H.div_
            [P.class_ "hero-copy"]
            [ H.span_ [P.class_ "badge"] [copyText lang previewDevnet]
            , H.span_ [P.class_ "sec-num"] [copyText lang heroKicker]
            , H.h1_ [] [copyText lang heroTitle]
            , H.p_ [P.class_ "hero-lead"] [copyText lang heroDescription]
            , H.blockquote_ [P.class_ "abstract"] [copyText lang heroAbstract]
            , H.div_
                [P.class_ "cta-row"]
                [ H.a_ [P.class_ "b-btn primary", P.href_ "#downloads"] [copyText lang downloadWallet]
                , H.a_ [P.class_ "b-btn", P.href_ "#how-it-works"] [copyText lang howItWorks]
                , H.a_ ([P.class_ "b-btn"] ++ external githubUrl) [copyText lang viewGitHub]
                ]
            , H.div_
                [P.class_ "meta-strip"]
                [ metaItem lang "01" settlementMeta
                , metaItem lang "02" authorizationMeta
                , metaItem lang "03" transportMeta
                , metaItem lang "04" cryptoMeta
                ]
            ]
        , H.aside_
            [P.class_ "sigil-frame"]
            [ H.img_ [P.src_ "/logo.png", P.alt_ "Solana Offline sigil"]
            , H.span_ [P.class_ "sigil-caption"] [copyText lang deploymentStatus]
            , H.a_ ([P.class_ "mono-link"] ++ external programExplorerUrl) [literal programId]
            ]
        ]
    ]
  where
    lang = modelLanguage model

downloadsSection :: Language -> LandingView context props
downloadsSection lang =
  H.section_
    [P.id_ "downloads", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang downloadsKicker downloadsTitle downloadsBody
        , H.div_ [P.class_ "artifact-grid"] (map (artifactCard lang) releaseArtifacts)
        , H.div_
            [P.class_ "release-notes"]
            [ H.p_ [] [copyText lang noInstaller]
            , H.p_ [] [copyText lang noSignedApk]
            , H.a_ ([P.class_ "b-btn", P.class_ "artifact-link"] ++ external androidReleaseUrl) [copyText lang androidReleaseAction]
            , H.p_ [] [copyText lang noReleaseLink]
            ]
        ]
    ]

artifactCard :: Language -> Artifact -> LandingView context props
artifactCard lang artifact =
  H.div_
    [P.class_ "artifact-card"]
    [ H.div_ [P.class_ "artifact-status"] [copyText lang verifiedArtifact, H.span_ [P.class_ "pending-label"] [copyText lang pendingPublication]]
    , H.h3_ [] [copyText lang (artifactName artifact)]
    , H.p_ [P.class_ "filename"] [literal (artifactFilename artifact)]
    , artifactField lang releaseVersion "v0.1.0 · Hackathon Preview · Devnet"
    , artifactField lang compatibility (artifactSize artifact)
    , artifactField lang instructions (tr lang (artifactNotes artifact))
    , artifactField lang integrityHash (artifactSha256 artifact)
    , H.a_ ([P.class_ "b-btn", P.class_ "artifact-link"] ++ external (artifactUrl artifact)) [copyText lang (if artifactFilename artifact == "v0.1.0 release page" then androidReleaseAction else artifactAction)]
    ]

artifactField :: Language -> Copy -> String -> LandingView context props
artifactField lang fieldName value =
  H.div_
    [P.class_ "artifact-field"]
    [ H.span_ [P.class_ "field-label"] [copyText lang fieldName]
    , H.span_ [P.class_ "field-value"] [literal value]
    ]

visualizationSection :: Model -> LandingView context props
visualizationSection model =
  H.section_
    [P.class_ "sec visualization"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang visualizationKicker visualizationTitle visualizationBody
        , H.div_
            [P.class_ "stage-layout"]
            [ H.div_
                [P.class_ "stage-frame"]
                [ stageImage stage FundsPrepared "/char-rest-v2.png" "Prepared funds illustration"
                , stageImage stage OfflineAuthorization "/char-open.png" "Offline authorization illustration"
                , stageImage stage BluetoothTransfer "/char-link-v2.png" "Bluetooth transfer illustration"
                , stageImage stage SolanaSettlement "/char-final-v2.png" "Solana settlement illustration"
                ]
            , H.div_
                [P.class_ "stage-panel"]
                [ H.div_ [P.class_ "stage-controls"] (map (stageButton lang stage) [minBound .. maxBound])
                , H.div_
                    [P.class_ "stage-copy"]
                    [ H.span_ [P.class_ "sec-num"] [copyText lang (stageTitle stage)]
                    , H.p_ [] [copyText lang (stageBody stage)]
                    , H.p_ [P.class_ "state-note"] [copyText lang (if stage == SolanaSettlement then confirmedState else receivedState)]
                    ]
                ]
            ]
        , H.p_ [P.class_ "disclosure"] [copyText lang visualizationNote]
        ]
    ]
  where
    lang = modelLanguage model
    stage = modelStage model

stageImage :: Stage -> Stage -> String -> String -> LandingView context props
stageImage selected stage source description =
  H.img_
    [ P.class_ (ms ("stage-img " ++ stageClass stage ++ activeClass (selected == stage)))
    , P.src_ (ms source)
    , P.alt_ (ms description)
    ]

stageButton :: Language -> Stage -> Stage -> LandingView context props
stageButton lang selected stage =
  H.button_
    [ P.class_ (ms ("stage-select" ++ activeClass (selected == stage)))
    , E.onClick (SelectStage stage)
    , P.aria_ "pressed" (if selected == stage then "true" else "false")
    ]
    [ H.span_ [P.class_ "stage-index"] [literal (show (fromEnum stage + 1))]
    , H.span_ [P.class_ "stage-label"] [copyText lang (stageTitle stage)]
    ]

stageTitle :: Stage -> Copy
stageTitle FundsPrepared = stagePrepared
stageTitle OfflineAuthorization = stageAuthorization
stageTitle BluetoothTransfer = stageBluetooth
stageTitle SolanaSettlement = stageSettlement

stageBody :: Stage -> Copy
stageBody FundsPrepared = stagePreparedBody
stageBody OfflineAuthorization = stageAuthorizationBody
stageBody BluetoothTransfer = stageBluetoothBody
stageBody SolanaSettlement = stageSettlementBody

lifecycleSection :: Language -> LandingView context props
lifecycleSection lang =
  H.section_
    [P.id_ "how-it-works", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang lifecycleKicker lifecycleTitle lifecycleBody
        , H.div_
            [P.class_ "grid-4 lifecycle-grid"]
            [ infoCard lang "01" prepareTitle prepareBody
            , infoCard lang "02" sendTitle sendBody
            , infoCard lang "03" connectTitle connectBody
            , infoCard lang "04" settleTitle settleBody
            ]
        ]
    ]

rolesSection :: Language -> LandingView context props
rolesSection lang =
  H.section_
    [P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang rolesKicker rolesTitle rolesBody
        , H.div_
            [P.class_ "grid-3"]
            [ infoCard lang "A" privateNode privateNodeBody
            , infoCard lang "B" communityNode communityNodeBody
            , infoCard lang "C" gatewayNode gatewayNodeBody
            ]
        , H.p_ [P.class_ "notice"] [copyText lang roleWarning]
        ]
    ]

applicationsSection :: Language -> LandingView context props
applicationsSection lang =
  H.section_
    [P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang applicationsKicker applicationsTitle applicationsBody
        , H.div_
            [P.class_ "grid-2"]
            [ productSurface lang desktopSurface desktopSurfaceBody
            , productSurface lang androidSurface androidSurfaceBody
            ]
        ]
    ]

productSurface :: Language -> Copy -> Copy -> LandingView context props
productSurface lang name body =
  H.div_
    [P.class_ "product-surface"]
    [ H.div_ [P.class_ "surface-header"] [H.h3_ [] [copyText lang name], H.span_ [P.class_ "pending-label"] [copyText lang screenshotPending]]
    , H.div_ [P.class_ "surface-placeholder"] [literal "// PRODUCT SURFACE"]
    , H.p_ [P.class_ "card-p"] [copyText lang body]
    ]

architectureSection :: Language -> LandingView context props
architectureSection lang =
  H.section_
    [P.id_ "technology", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang architectureKicker architectureTitle architectureBody
        , H.div_
            [P.class_ "t-wrap"]
            [ H.table_
                []
                [ H.thead_ [] [H.tr_ [] [H.th_ [] [copyText lang techComponent], H.th_ [] [copyText lang techTechnology], H.th_ [] [copyText lang techRole]]]
                , H.tbody_ []
                    [ techRow lang "Desktop wallet" "Java 25 · JavaFX · Sava" (Copy "Self-custody, local encryption, reservation, offline signing, and settlement controls." "Autocustodia, cifrado local, reserva, firma offline y controles de liquidación.")
                    , techRow lang "Android companion" "Java Android SDK · BouncyCastle" (Copy "BLE GATT handling, SOPAY001 verification, and pending-settlement persistence." "Manejo BLE GATT, verificación SOPAY001 y persistencia de liquidación pendiente.")
                    , techRow lang "Native transport" "Rust · WinRT" (Copy "Opaque Bluetooth transport on supported Windows clients." "Transporte Bluetooth opaco en clientes Windows compatibles.")
                    , techRow lang "OfflineVault" "Rust · Anchor · Solana Devnet" (Copy "Reserve, verify Ed25519 authorization, settle once, or refund after expiry." "Reservar, verificar autorización Ed25519, liquidar una vez o reembolsar tras expirar.")
                    , techRow lang "Product landing" "Haskell · Miso · WASM" (Copy "Bilingual MVU explanation layer; no signing, wallet access, or settlement." "Capa explicativa MVU bilingüe; sin firma, acceso a wallet ni liquidación.")
                    ]
                ]
            ]
        ]
    ]

techRow :: Language -> String -> String -> Copy -> LandingView context props
techRow lang component technology role =
  H.tr_ [] [H.td_ [] [H.strong_ [] [literal component]], H.td_ [] [literal technology], H.td_ [] [copyText lang role]]

evidenceSection :: Language -> LandingView context props
evidenceSection lang =
  H.section_
    [P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang evidenceKicker evidenceTitle evidenceBody
        , H.div_
            [P.class_ "evidence-grid"]
            [ evidenceLink lang contractDeployment programExplorerUrl programId
            , evidenceLink lang reserveEvidence reserveExplorerUrl "reserve transaction"
            , evidenceLink lang independentSettle settleExplorerUrl "settlement transaction"
            , evidenceStatic lang antiReplayEvidence "InvalidReservationState"
            , evidenceStatic lang physicalFlow (tr lang physicalFlowBody)
            ]
        , H.p_ [P.class_ "notice"] [copyText lang verifyBeforePublishing]
        ]
    ]

evidenceLink :: Language -> Copy -> String -> String -> LandingView context props
evidenceLink lang title url detail =
  H.a_
    ([P.class_ "evidence-card"] ++ external url)
    [ H.h3_ [] [copyText lang title]
    , H.span_ [P.class_ "mono-link"] [literal detail]
    ]

evidenceStatic :: Language -> Copy -> String -> LandingView context props
evidenceStatic lang title detail =
  H.div_ [P.class_ "evidence-card"] [H.h3_ [] [copyText lang title], H.p_ [P.class_ "card-p"] [literal detail]]

hackathonSection :: Language -> LandingView context props
hackathonSection lang =
  H.section_
    [P.id_ "hackathon", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang hackathonKicker hackathonTitle hackathonBody
        , H.div_
            [P.class_ "t-wrap track-table"]
            [ H.table_
                []
                [ H.thead_ [] [H.tr_ [] (map (H.th_ [] . (: []) . copyText lang) [track, knownRequirements, productFit, evidence, missingIntegration, eligibility, recommendation])]
                , H.tbody_ [] (map (trackRow lang) trackMatrix)
                ]
            ]
        ]
    ]

trackRow :: Language -> TrackInfo -> LandingView context props
trackRow lang entry =
  H.tr_
    []
    [ H.td_ [] [H.strong_ [] [literal (trackName entry)]]
    , H.td_ [] [copyText lang (trackRequirements entry)]
    , H.td_ [] [copyText lang (trackFit entry)]
    , H.td_ [] [copyText lang (trackEvidence entry)]
    , H.td_ [] [copyText lang (trackMissing entry)]
    , H.td_ [] [copyText lang (trackEligibility entry)]
    , H.td_ [] [copyText lang (trackRecommendation entry)]
    ]

securitySection :: Language -> LandingView context props
securitySection lang =
  H.section_
    [P.class_ "sec security-section"]
    [ H.div_
        [P.class_ "container"]
        [ sectionHeading lang securityKicker securityTitle securityBody
        , H.ul_
            [P.class_ "security-list"]
            (map (H.li_ [] . (: []) . copyText lang)
              [ securityDevnet, securityReserve, securityCrypto, securityConfirmation
              , securityPublic, securityConflicts, securityAudit, securityPending
              ])
        ]
    ]

footerSection :: Language -> LandingView context props
footerSection lang =
  H.footer_
    [P.class_ "footer"]
    [ H.div_
        [P.class_ "container footer-inner"]
        [ H.span_ [] [copyText lang footerStatement]
        , H.span_ [] [copyText lang footerMadeWith]
        ]
    ]

sectionHeading :: Language -> Copy -> Copy -> Copy -> LandingView context props
sectionHeading lang kicker title body =
  H.div_
    [P.class_ "section-heading"]
    [ H.span_ [P.class_ "sec-num"] [copyText lang kicker]
    , H.h2_ [] [copyText lang title]
    , H.p_ [P.class_ "sub"] [copyText lang body]
    ]

infoCard :: Language -> String -> Copy -> Copy -> LandingView context props
infoCard lang index title body =
  H.div_
    [P.class_ "card"]
    [ H.span_ [P.class_ "sec-num"] [literal index]
    , H.h3_ [] [copyText lang title]
    , H.p_ [P.class_ "card-p"] [copyText lang body]
    ]

metaItem :: Language -> String -> Copy -> LandingView context props
metaItem lang index value =
  H.div_
    [P.class_ "meta-item"]
    [ H.span_ [P.class_ "meta-k"] [literal index]
    , H.span_ [P.class_ "meta-v"] [copyText lang value]
    ]

snowField :: LandingView context props
snowField =
  H.div_
    [P.class_ "snow-field"]
    [H.span_ [P.class_ (ms ("snowflake snow-" ++ show n))] [] | n <- [1 .. 18 :: Int]]

copyText :: Language -> Copy -> LandingView context props
copyText lang = literal . tr lang

literal :: String -> LandingView context props
literal = text . ms

external url = [P.href_ (ms url), P.target_ "_blank", P.rel_ "noreferrer"]

themeClass :: Theme -> String
themeClass Nocturne = "nocturne"
themeClass Paper = "paper"

stageClass :: Stage -> String
stageClass FundsPrepared = "stage-prepared"
stageClass OfflineAuthorization = "stage-authorization"
stageClass BluetoothTransfer = "stage-bluetooth"
stageClass SolanaSettlement = "stage-settlement"

activeClass :: Bool -> String
activeClass True = " is-active"
activeClass False = ""

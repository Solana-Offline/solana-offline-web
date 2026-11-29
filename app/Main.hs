{-# LANGUAGE CPP #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Miso
import Miso.Lens
import qualified Miso.CSS as CSS
import qualified Miso.Html.Element as H
import qualified Miso.Html.Event as E
import qualified Miso.Html.Property as P
import Miso.Subscription.RAF (rAFSubElapsed)

#ifdef WASM
foreign export javascript "hs_start" main :: IO ()
#endif

main :: IO ()
main = startApp defaultEvents app

data Theme = Nocturne | Paper
  deriving (Eq, Show)

data Model = Model
  { modelTheme :: Theme
  , modelStageProgress :: Double
  }
  deriving (Eq, Show)

data Action
  = ToggleTheme
  | Tick Double
  | ReadStageProgress Double
  deriving (Eq, Show)

app :: App Model Action
app = (component (Model Nocturne 0) updateModel viewModel)
  { subs = [rAFSubElapsed 32 Tick] }

updateModel :: Action -> Effect context props Model Action
updateModel = \case
  ToggleTheme -> this %= toggle
  Tick _ -> io (ReadStageProgress <$> readScrollProgress)
  ReadStageProgress progress -> this %= setStageProgress progress
  where
    toggle (Model Nocturne progress) = Model Paper progress
    toggle (Model Paper progress)    = Model Nocturne progress

    setStageProgress progress model =
      model { modelStageProgress = clamp 0 1 progress }

    clamp lo hi = max lo . min hi

viewModel :: Model -> View context props Model Action
viewModel (Model theme progress) =
  H.div_
    [P.class_ (if theme == Paper then "root paper" else "root")]
    [ snowField
    , topBar theme
    , heroSection
    , scrollStageSection progress
    , systemSection
    , howItWorksSection
    , stackSection
    , footerSection
    ]

topBar :: Theme -> View context props Model Action
topBar theme =
  H.header_
    [P.class_ "bar"]
    [ H.div_
        [P.class_ "container bar-inner"]
        [ H.a_
            [P.class_ "brand", P.href_ "#top"]
            [ H.img_ [P.src_ "/logo.png", P.alt_ "Solana Offline"]
            , H.span_ [P.class_ "brand-t"] [label "SOLANA OFFLINE"]
            ]
        , H.nav_
            [P.class_ "controls"]
            [ H.a_ [P.class_ "nav-link", P.href_ "#protocol"] [label "01 // PROTOCOL"]
            , H.a_ [P.class_ "nav-link", P.href_ "#stack"] [label "02 // STACK"]
            , H.button_
                [E.onClick ToggleTheme, P.class_ "b-btn"]
                [label (if theme == Nocturne then "PAPER MODE" else "NOCTURNE MODE")]
            ]
        ]
    ]

heroSection :: View context props Model Action
heroSection =
  H.section_
    [P.id_ "top", P.class_ "sec"]
    [ H.div_
        [P.class_ "container mono-hero"]
        [ H.div_
            []
            [ H.span_ [P.class_ "sec-num"] [label "DEV3PACK HACKATHON // MONOGRAPH 01"]
            , H.h1_ [] [label "Solana, without an internet connection."]
            , H.p_
                [P.class_ "sub"]
                [ label "A self-custody payment system for interchangeable roles: a sender signs offline, a receiver verifies opaque bytes, and any authorized gateway can settle on Solana when connectivity returns."
                ]
            , H.blockquote_
                [P.class_ "abstract"]
                [ label "ABSTRACT — Traditional blockchain payments assume both parties are online. Solana Offline decouples authorization from settlement: Alice signs a canonical 175-byte message offline, streams opaque bytes over BLE, and Bob verifies and persists the exact authorization until a gateway settles it on Devnet."
                ]
            , H.div_
                [P.class_ "cta-row"]
                [ H.a_ [P.class_ "b-btn active", P.href_ "#protocol"] [label "READ PROTOCOL"]
                , H.a_ [P.class_ "b-btn", P.href_ "#stack"] [label "INSPECT STACK"]
                ]
            , H.div_
                [P.class_ "meta-strip"]
                [ metaItem "SETTLEMENT" "Solana Devnet / FINALIZED"
                , metaItem "AUTHORIZATION" "Canonical 175-byte message"
                , metaItem "TRANSPORT" "BLE GATT / TCP Fallback"
                , metaItem "CRYPTO" "Ed25519 + SHA-256 + CRC32"
                ]
            ]
        , H.aside_
            [P.class_ "sigil-frame"]
            [ H.img_ [P.src_ "/logo.png", P.alt_ "Solana Offline Sigil"]
            , H.span_ [P.class_ "sigil-caption"] [label "FIG 01 — SATOSHI MONOGRAPH"]
            ]
        ]
    ]

metaItem :: String -> String -> View context props model action
metaItem k v =
  H.div_
    [P.class_ "meta-item"]
    [ H.span_ [P.class_ "meta-k"] [label k]
    , H.span_ [P.class_ "meta-v"] [label v]
    ]

scrollStageSection :: Double -> View context props Model Action
scrollStageSection progress =
  H.section_
    [P.id_ "scroll-stage", P.class_ "scroll-stage-wrap"]
    [ H.div_
        [P.class_ "container scroll-stage-sticky"]
        [ H.div_
            [P.class_ "stage-header"]
            [ H.span_ [P.class_ "sec-num"] [label "INTERACTIVE // NODE STATE TRANSITION"]
            , H.h2_ [] [label "From cold storage to live BLE channel."]
            ]
        , H.div_
            [P.class_ "stage-frame"]
            [ H.img_ [P.id_ "img-rest", P.class_ "stage-img", P.src_ "/char-rest.png", P.alt_ "Offline node at rest", CSS.styleInline_ (ms (restImageStyle progress))]
            , H.img_ [P.id_ "img-open", P.class_ "stage-img", P.src_ "/char-open.png", P.alt_ "Offline node opening BLE channel", CSS.styleInline_ (ms (openImageStyle progress))]
            ]
        , H.div_
            [P.class_ "stage-hud"]
            [ H.div_ [P.class_ "stage-bar-track"] [H.div_ [P.id_ "stage-bar", P.class_ "stage-bar-fill", CSS.styleInline_ (ms ("width:" ++ show (round (progress * 100) :: Int) ++ "%"))] []]
            , H.div_
                [P.class_ "stage-phases"]
                [ H.span_ [P.id_ "phase-1", P.class_ (phaseClass progress 0)] [label "01 COLD SIGN"]
                , H.span_ [P.id_ "phase-2", P.class_ (phaseClass progress 1)] [label "02 BLE LINK"]
                , H.span_ [P.id_ "phase-3", P.class_ (phaseClass progress 2)] [label "03 DEVNET FINAL"]
                ]
            , H.span_ [P.id_ "stage-caption-live", P.class_ "stage-caption"] [label (stageCaption progress)]
            ]
        ]
    ]

systemSection :: View context props Model Action
systemSection =
  H.section_
    [P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ H.span_ [P.class_ "sec-num"] [label "01 // SYSTEM MAP"]
        , H.h2_ [] [label "The payment is split into four trust boundaries."]
        , H.p_ [P.class_ "sub"] [label "Alice and Bob are only illustrative names. Any sender, receiver, and authorized gateway can take these roles; the browser explains the system but never handles wallet keys or settlement funds."]
        , H.div_
            [P.class_ "grid-4"]
            [ stepCard "SENDER" "Authorize" "A desktop or mobile owner reserves funds and signs one deterministic authorization offline."
            , stepCard "RECEIVER" "Verify" "A nearby Android or desktop node receives opaque bytes, verifies them without RPC, and persists the result."
            , stepCard "GATEWAY" "Relay" "A gateway pays the transaction fee and submits only the exact authorization accepted by the receiver."
            , stepCard "DEVNET" "Finalize" "OfflineVault verifies the Ed25519 precompile, transitions the PDA once, and settles or refunds on-chain."
            ]
        ]
    ]

howItWorksSection :: View context props Model Action
howItWorksSection =
  H.section_
    [P.id_ "protocol", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ H.span_ [P.class_ "sec-num"] [label "02 // PAYMENT LIFECYCLE"]
        , H.h2_ [] [label "From reservation to finalized settlement."]
        , H.p_
            [P.class_ "sub"]
            [ label "Transport acceptance never equals blockchain finality. The receiver verifies the exact authorization, persists it locally, and only an explicit gateway action can submit settlement to Devnet."
            ]
        , H.div_
            [P.class_ "grid-4"]
            [ stepCard "01 // RESERVE" "Lock the funds" "Alice creates a reservation PDA on OfflineVault while online. Recipient, amount, authority, expiration, and replay state are fixed on-chain."
            , stepCard "02 // AUTHORIZE" "Sign 175 bytes" "Alice builds the canonical 175-byte authorization and signs it with Ed25519 with zero RPC calls."
            , stepCard "03 // TRANSFER" "Opaque BLE payload" "Desktop sends bytes through the Rust WinRT adapter. Android reassembles frames, checks SHA-256, verifies policy, persists, and returns ACK."
            , stepCard "04 // SETTLE" "Finalize or refund" "Bob or a gateway submits Ed25519SigVerify + settle_payment and waits for FINALIZED. Expired reservations can be refunded."
            ]
        ]
    ]

stepCard :: String -> String -> String -> View context props model action
stepCard num title desc =
  H.div_
    [P.class_ "card"]
    [ H.span_ [P.class_ "sec-num"] [label num]
    , H.h3_ [] [label title]
    , H.p_ [P.class_ "card-p"] [label desc]
    ]

stackSection :: View context props Model Action
stackSection =
  H.section_
    [P.id_ "stack", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ H.span_ [P.class_ "sec-num"] [label "03 // ARCHITECTURE & EVIDENCE"]
        , H.h2_ [] [label "Multi-platform, strictly decoupled."]
        , H.div_
            [P.class_ "t-wrap"]
            [ H.table_
                []
                [ H.thead_
                    []
                    [ H.tr_
                        []
                        [ H.th_ [] [label "COMPONENT"]
                        , H.th_ [] [label "TECHNOLOGY"]
                        , H.th_ [] [label "ROLE"]
                        ]
                    ]
                , H.tbody_
                    []
                    [ stackRow "Desktop Wallet" "Java 25 + JavaFX + Sava" "Self-custody reservation, offline authorization, encrypted local storage, and gateway settlement."
                    , stackRow "Android Receiver" "Java 17 + BouncyCastle" "BLE Central, offline Ed25519 verification, persistence, and optional Devnet gateway."
                    , stackRow "Native Transport" "Rust + WinRT BLE" "Opaque byte transport over GATT with deterministic SOLANA_BLE_IPC/1 integration."
                    , stackRow "OfflineVault" "Rust + Anchor" "Canonical 175-byte authorization, Ed25519 sysvar verification, PDA replay protection, settle and refund."
                    , stackRow "Web Landing" "Haskell + Miso (WASM)" "A visual protocol map for the complete offline-to-finalized lifecycle."
                    ]
                ]
            ]
        ]
    ]

stackRow :: String -> String -> String -> View context props model action
stackRow comp tech role =
  H.tr_
    []
    [ H.td_ [] [H.strong_ [] [label comp]]
    , H.td_ [] [label tech]
    , H.td_ [] [label role]
    ]

footerSection :: View context props Model Action
footerSection =
  H.footer_
    [P.class_ "footer"]
    [ H.div_
        [P.class_ "container footer-inner"]
        [ H.span_ [] [label "SOLANA OFFLINE // DEV3PACK HACKATHON"]
        , H.span_ [] [label "BUILT WITH HASKELL & MISO (WASM)"]
        ]
    ]

label :: String -> View context props model action
label = text . ms

snowField :: View context props Model Action
snowField =
  H.div_
    [P.class_ "snow-field"]
    [ H.span_ [P.class_ (ms ("snowflake snow-" ++ show n))] []
    | n <- [1 .. 18 :: Int]
    ]

restImageStyle :: Double -> String
restImageStyle progress =
  "opacity:" ++ show (1 - progress)
    ++ ";transform:scale(" ++ show (1 + progress * 0.04) ++ ")"
    ++ ";filter:blur(" ++ show (progress * 2.5) ++ "px)"

openImageStyle :: Double -> String
openImageStyle progress =
  "opacity:" ++ show progress
    ++ ";transform:scale(" ++ show (1.04 - progress * 0.04) ++ ")"
    ++ ";filter:blur(" ++ show ((1 - progress) * 2.5) ++ "px)"

phaseClass :: Double -> Int -> String
phaseClass progress phase
  | phase == 0 && progress < 0.35 = "phase-pill active"
  | phase == 1 && progress >= 0.35 && progress < 0.8 = "phase-pill active"
  | phase == 2 && progress >= 0.8 = "phase-pill active"
  | otherwise = "phase-pill"

stageCaption :: Double -> String
stageCaption progress
  | progress < 0.35 = pct ++ " · Cold repository: Ed25519 offline authorization"
  | progress < 0.8 = pct ++ " · Opening BLE channel: HELLO + [SL][v1][FRAGMENT][CRC32]"
  | otherwise = pct ++ " · Verified & persisted: ready for Solana Devnet FINALIZED settlement"
  where
    pct = show (round (progress * 100) :: Int) ++ "%"

#ifdef WASM
foreign import javascript unsafe
  "(function(){const e=document.getElementById('scroll-stage');if(!e)return 0;const r=e.getBoundingClientRect();const d=Math.max(1,e.offsetHeight-window.innerHeight);return Math.max(0,Math.min(1,(-r.top)/d));})()"
  readScrollProgress :: IO Double
#else
readScrollProgress :: IO Double
readScrollProgress = pure 0
#endif

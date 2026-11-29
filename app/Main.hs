{-# LANGUAGE CPP #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Miso
import Miso.Lens
import qualified Miso.Html.Element as H
import qualified Miso.Html.Event as E
import qualified Miso.Html.Property as P

#ifdef WASM
foreign export javascript "hs_start" main :: IO ()
#endif

main :: IO ()
main = startApp defaultEvents app

data Theme = Nocturne | Paper
  deriving (Eq, Show)

newtype Model = Model { modelTheme :: Theme }
  deriving (Eq, Show)

data Action
  = ToggleTheme
  deriving (Eq, Show)

app :: App Model Action
app = component (Model Nocturne) updateModel viewModel

updateModel :: Action -> Effect context props Model Action
updateModel = \case
  ToggleTheme -> this %= toggle
  where
    toggle (Model Nocturne) = Model Paper
    toggle (Model Paper)    = Model Nocturne

viewModel :: Model -> View context props Model Action
viewModel (Model theme) =
  H.div_
    [P.class_ (if theme == Paper then "root paper" else "root")]
    [ topBar theme
    , heroSection
    , scrollStageSection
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
                [ label "Air-gapped SOL transfers signed offline with Durable Nonces, fragmented over Bluetooth Low Energy, verified with Ed25519 on the receiver, and settled on Devnet when connectivity returns."
                ]
            , H.blockquote_
                [P.class_ "abstract"]
                [ label "ABSTRACT — Traditional blockchain payments assume both parties are online. Solana Offline decouples signing from settlement: Alice signs an AdvanceNonceAccount + Transfer transaction offline, streams opaque binary frames over BLE, and Bob verifies and persists the exact signed bytes until Devnet settlement."
                ]
            , H.div_
                [P.class_ "cta-row"]
                [ H.a_ [P.class_ "b-btn active", P.href_ "#protocol"] [label "READ PROTOCOL"]
                , H.a_ [P.class_ "b-btn", P.href_ "#stack"] [label "INSPECT STACK"]
                ]
            , H.div_
                [P.class_ "meta-strip"]
                [ metaItem "SETTLEMENT" "Solana Devnet (FINALIZED)"
                , metaItem "NONCE" "Durable Nonce (1 tx / nonce)"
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

scrollStageSection :: View context props Model Action
scrollStageSection =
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
            [ H.img_ [P.id_ "img-rest", P.class_ "stage-img", P.src_ "/char-rest.png", P.alt_ "Offline node at rest"]
            , H.img_ [P.id_ "img-open", P.class_ "stage-img", P.src_ "/char-open.png", P.alt_ "Offline node opening BLE channel"]
            ]
        , H.div_
            [P.class_ "stage-hud"]
            [ H.div_ [P.class_ "stage-bar-track"] [H.div_ [P.id_ "stage-bar", P.class_ "stage-bar-fill"] []]
            , H.div_
                [P.class_ "stage-phases"]
                [ H.span_ [P.id_ "phase-1", P.class_ "phase-pill active"] [label "01 COLD SIGN"]
                , H.span_ [P.id_ "phase-2", P.class_ "phase-pill"] [label "02 BLE LINK"]
                , H.span_ [P.id_ "phase-3", P.class_ "phase-pill"] [label "03 DEVNET FINAL"]
                ]
            , H.span_ [P.id_ "stage-caption", P.class_ "stage-caption"] [label "0% · Cold repository: Ed25519 offline signing with Durable Nonce"]
            ]
        ]
    ]

howItWorksSection :: View context props Model Action
howItWorksSection =
  H.section_
    [P.id_ "protocol", P.class_ "sec"]
    [ H.div_
        [P.class_ "container"]
        [ H.span_ [P.class_ "sec-num"] [label "01 // OFFLINE TRANSFER PROTOCOL"]
        , H.h2_ [] [label "Four stages from air-gap to finality."]
        , H.p_
            [P.class_ "sub"]
            [ label "Transport acceptance never equals blockchain finality. Every frame is bounded, checksummed with CRC32, and reassembled with end-to-end SHA-256 verification before an ACK is emitted."
            ]
        , H.div_
            [P.class_ "grid-4"]
            [ stepCard "01 // PREPARE" "Durable Nonce" "Initialize and cache a Durable Nonce account on Solana Devnet while online. Enforces at most one pending offline transaction per cached nonce."
            , stepCard "02 // SIGN" "Zero-RPC Signing" "Build a legacy transaction with SystemProgram.AdvanceNonceAccount at index 0 and SystemProgram.Transfer at index 1. Sign offline with Ed25519."
            , stepCard "03 // STREAM" "Binary BLE Framing" "Fragment into [SL][v1][FRAGMENT][len][body][CRC32] frames over GATT (7A914E00-...) with dynamic ATT MaxPduSize negotiation."
            , stepCard "04 // SETTLE" "Verify & Finalize" "Receiver verifies Ed25519 signatures and policy offline, persists .tx.bin, emits ACK, and submits raw bytes to Devnet when online."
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
        [ H.span_ [P.class_ "sec-num"] [label "02 // ARCHITECTURE & STACK"]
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
                    [ stackRow "Desktop Wallet" "Java 25 + JavaFX + Sava" "Offline transaction builder, Durable Nonce cache, and Devnet gateway."
                    , stackRow "Android Receiver" "Java 17 + BouncyCastle" "BLE GATT Central, Ed25519 offline verifier, and Devnet settlement."
                    , stackRow "Native BLE Bridge" "Windows WinRT / Rust" "GATT Server, advertising, and ATT MaxPduSize negotiation."
                    , stackRow "Smart Contracts" "Rust / Anchor" "On-chain escrow and batch settlement primitives."
                    , stackRow "Web Landing" "Haskell + Miso (WASM)" "This monograph interface compiled to WebAssembly."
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

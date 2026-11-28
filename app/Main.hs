{-# LANGUAGE CPP #-}
{-# LANGUAGE LambdaCase #-}
{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Miso
import Miso.Lens
import qualified Miso.CSS as CSS
import Miso.CSS (StyleSheet)
import qualified Miso.Html.Element as H
import qualified Miso.Html.Event as E
import qualified Miso.Html.Property as P

#ifdef WASM
foreign export javascript "hs_start" main :: IO ()
#endif

main :: IO ()
main = startApp defaultEvents app

data Model = Model Bool
  deriving (Eq, Show)

data Action
  = GetStarted
  deriving (Eq, Show)

app :: App Model Action
app = (component (Model False) updateModel viewModel)
  { styles = [Sheet landingStyles]
  }

updateModel :: Action -> Effect context props Model Action
updateModel = \case
  GetStarted -> this .= Model True

viewModel :: Model -> View context props Model Action
viewModel (Model started) =
  H.div_
    [P.class_ "page"]
    [ H.div_
        [P.class_ "topbar"]
        [H.div_ [P.class_ "brand"] [label "SOLANA OFFLINE"]]
    , H.div_
        [P.class_ "hero"]
        [ H.div_
            [P.class_ "hero-content"]
            [ H.span_ [P.class_ "badge"] [label "PROYECTO INICIAL"]
            , H.h1_ [] [label "Solana, sin conexión."]
            , H.p_
                [P.class_ "description"]
                [label "Una base sencilla para preparar tu experiencia Solana offline."]
            , H.button_
                [E.onClick GetStarted, P.class_ "cta"]
                [label "Comenzar"]
            , if started
                then
                  H.p_
                    [P.class_ "status"]
                    [label "La interfaz inicial está lista."]
                else H.div_ [] []
            ]
        ]
    , H.div_
        [P.class_ "footer"]
        [label "Interfaz inicial construida con Haskell y Miso."]
    ]

label :: String -> View context props model action
label = text . ms

landingStyles :: StyleSheet
landingStyles =
  CSS.sheet_
    [ CSS.selector_
        "body"
        [ CSS.margin "0"
        , CSS.fontFamily "system-ui, sans-serif"
        , CSS.backgroundColor (CSS.hex "0b1220")
        , CSS.color (CSS.hex "f8fafc")
        ]
    , CSS.selector_
        ".page"
        [ CSS.display "flex"
        , CSS.flexDirection "column"
        , CSS.height "100vh"
        ]
    , CSS.selector_
        ".topbar"
        [ CSS.padding "1.25rem 8%"
        , CSS.borderBottom "1px solid #243047"
        ]
    , CSS.selector_
        ".brand"
        [ CSS.fontSize "0.9rem"
        , CSS.fontWeight "700"
        , CSS.letterSpacing "0.12em"
        ]
    , CSS.selector_
        ".hero"
        [ CSS.display "flex"
        , CSS.alignItems "center"
        , CSS.justifyContent "center"
        , CSS.height "100%"
        , CSS.padding "0 1.5rem"
        ]
    , CSS.selector_
        ".hero-content"
        [ CSS.textAlign "center"
        , CSS.maxWidth "680px"
        ]
    , CSS.selector_
        ".badge"
        [ CSS.color (CSS.hex "a78bfa")
        , CSS.fontSize "0.8rem"
        , CSS.fontWeight "700"
        , CSS.letterSpacing "0.16em"
        ]
    , CSS.selector_
        "h1"
        [ CSS.fontSize "clamp(2.5rem, 8vw, 4.5rem)"
        , CSS.margin "1rem 0"
        ]
    , CSS.selector_
        ".description"
        [ CSS.color (CSS.hex "cbd5e1")
        , CSS.fontSize "1.1rem"
        , CSS.lineHeight "1.7"
        , CSS.margin "0 auto 2rem"
        ]
    , CSS.selector_
        ".cta"
        [ CSS.backgroundColor (CSS.hex "8b5cf6")
        , CSS.color (CSS.hex "ffffff")
        , CSS.padding "0.9rem 1.5rem"
        , CSS.border "none"
        , CSS.borderRadius "999px"
        , CSS.cursor "pointer"
        , CSS.fontSize "1rem"
        , CSS.fontWeight "600"
        ]
    , CSS.selector_
        ".status"
        [ CSS.color (CSS.hex "86efac")
        , CSS.marginTop "1.5rem"
        ]
    , CSS.selector_
        ".footer"
        [ CSS.color (CSS.hex "94a3b8")
        , CSS.fontSize "0.85rem"
        , CSS.padding "1.5rem"
        , CSS.textAlign "center"
        ]
    ]

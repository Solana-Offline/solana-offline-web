{-# LANGUAGE OverloadedStrings #-}

module SolanaOffline.App (app) where

import Miso
import Miso.Effect (io_)
import Miso.Lens (this, (%=))
import Miso.Storage (getLocalStorage, setLocalStorage)
import Miso.String (fromMisoString, ms)

import SolanaOffline.Landing (viewLanding)
import SolanaOffline.Types

app :: App Model Action
app = (component initialModel updateModel viewLanding)
  { hydrateModel = Just hydratePreferences }

updateModel :: Action -> Effect context props Model Action
updateModel ToggleLanguage = do
  this %= \model -> model { modelLanguage = nextLanguage (modelLanguage model) }
  language <- gets modelLanguage
  io_ (setLocalStorage "solana-offline.language" (ms (languageToken language)))
updateModel ToggleTheme = do
  this %= \model -> model { modelTheme = nextTheme (modelTheme model) }
  theme <- gets modelTheme
  io_ (setLocalStorage "solana-offline.theme" (ms (themeToken theme)))
updateModel (SelectStage stage) =
  this %= \model -> model { modelStage = stage }

hydratePreferences :: IO Model
hydratePreferences = do
  storedLanguage <- getLocalStorage "solana-offline.language"
  storedTheme <- getLocalStorage "solana-offline.theme"
  let language = maybe English (fallback English . parseLanguage . fromMisoString) storedLanguage
      theme = maybe Nocturne (fallback Nocturne . parseTheme . fromMisoString) storedTheme
  pure initialModel { modelLanguage = language, modelTheme = theme }
  where
    fallback defaultValue = maybe defaultValue id

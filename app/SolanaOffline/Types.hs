module SolanaOffline.Types
  ( Language (..)
  , Theme (..)
  , Stage (..)
  , Model (..)
  , Action (..)
  , initialModel
  , languageToken
  , themeToken
  , parseLanguage
  , parseTheme
  , nextLanguage
  , nextTheme
  ) where

-- | Preferences and explanatory state are deliberately small: the landing
-- never receives keys, payment payloads, or wallet balances.
data Language = English | Spanish
  deriving (Eq, Show)

data Theme = Nocturne | Paper
  deriving (Eq, Show)

data Stage = FundsPrepared | OfflineAuthorization | BluetoothTransfer | SolanaSettlement
  deriving (Eq, Show, Enum, Bounded)

data Model = Model
  { modelLanguage :: Language
  , modelTheme :: Theme
  , modelStage :: Stage
  }
  deriving (Eq, Show)

data Action
  = ToggleLanguage
  | ToggleTheme
  | SelectStage Stage
  deriving (Eq, Show)

initialModel :: Model
initialModel = Model English Nocturne FundsPrepared

languageToken :: Language -> String
languageToken English = "en"
languageToken Spanish = "es"

themeToken :: Theme -> String
themeToken Nocturne = "nocturne"
themeToken Paper = "paper"

parseLanguage :: String -> Maybe Language
parseLanguage "en" = Just English
parseLanguage "es" = Just Spanish
parseLanguage _ = Nothing

parseTheme :: String -> Maybe Theme
parseTheme "nocturne" = Just Nocturne
parseTheme "paper" = Just Paper
parseTheme _ = Nothing

nextLanguage :: Language -> Language
nextLanguage English = Spanish
nextLanguage Spanish = English

nextTheme :: Theme -> Theme
nextTheme Nocturne = Paper
nextTheme Paper = Nocturne

{-# LANGUAGE NoRebindableSyntax #-}
{-# OPTIONS_GHC -fno-warn-missing-import-lists #-}
{-# OPTIONS_GHC -w #-}
module PackageInfo_solana_offline_web (
    name,
    version,
    synopsis,
    copyright,
    homepage,
  ) where

import Data.Version (Version(..))
import Prelude

name :: String
name = "solana_offline_web"
version :: Version
version = Version [0,1,0,0] []

synopsis :: String
synopsis = "Offline Solana web frontend built with Haskell and Miso"
copyright :: String
copyright = ""
homepage :: String
homepage = ""

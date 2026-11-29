{-# LANGUAGE CPP #-}

module Main (main) where

import Miso (defaultEvents, startApp)
import SolanaOffline.App (app)

#ifdef WASM
foreign export javascript "hs_start" main :: IO ()
#endif

main :: IO ()
main = startApp defaultEvents app

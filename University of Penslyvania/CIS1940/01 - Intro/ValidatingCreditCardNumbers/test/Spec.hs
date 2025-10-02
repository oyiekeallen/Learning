import Test.Hspec

import qualified LibSpec

main :: IO ()
main = hspec spec

spec :: Spec
spec = do 
    describe "LibSpec" LibSpec.spec
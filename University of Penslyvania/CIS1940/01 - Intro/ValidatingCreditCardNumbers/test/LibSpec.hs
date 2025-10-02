module LibSpec (spec) where
  
import Test.Hspec (Spec, describe, it, shouldBe)
import Lib 

spec :: Spec
spec = describe "LibSpec" $ do 
      it "converts a integer to a list of integers" $ do
        toDigits 54321 `shouldBe` [5,4,3,2,1]

      it "if value passed is 0 return empty list" $ do  
        toDigits 0 `shouldBe` []

      it "if value passed is less than 0 return empty list" $ do  
        toDigits (-1) `shouldBe` []

      it "converts a integer to a list of reversed integers" $ do
        toDigitsReverse 54321 `shouldBe` [1,2,3,4,5]
        toDigitsReverseEfficient 54321 `shouldBe` [1,2,3,4,5]

      it "doubles every other second int except last value" $ do
        doubleEveryOther [1,2,3] `shouldBe` [1,4,3]
        doubleEveryOther [11,2,31] `shouldBe` [11,4,31]

      it "returns sum of digits in a list" $ do
        sumDigits [1,2,3] `shouldBe` 6

      it "validates if a credit card number is valid succeeds with valid input" $ do
        validate 5555 `shouldBe` True
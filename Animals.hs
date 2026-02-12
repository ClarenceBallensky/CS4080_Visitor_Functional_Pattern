class Animals a where
    favoriteFood :: a -> String
    favoriteToy  :: a -> String

newtype Dog = Dog String
newtype Cat = Cat String

instance Animals Dog where
    favoriteFood _ = "Bone"
    favoriteToy  _ = "Ball"

instance Animals Cat where
    favoriteFood _ = "Fish"
    favoriteToy  _ = "Mouse"

main :: IO ()
main = do
    let d = Dog "Buddy"
    let c = Cat "Whiskers"
    print (favoriteFood d)
    print (favoriteToy c)

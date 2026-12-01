(ns elyses-destructured-enchantments)

(defn first-card
  "Returns the first card from deck."
  [[a & _]]
  a
)

(defn second-card
  "Returns the second card from deck."
  [[_ b & _]]
  b
)

(defn swap-top-two-cards
  "Returns the deck with first two items reversed."
  [[a b & c]]
  (concat [b a] c)
)

(defn discard-top-card
  "Returns a sequence containing the first card and
   a sequence of the remaining cards in the deck."
  [[a & b]]
  [a b]
)

(def face-cards
  ["jack" "queen" "king"])

(defn insert-face-cards
  "Returns the deck with face cards between its head and tail."
  [[a & b]]
  (filterv some? (concat [a] face-cards b))
)

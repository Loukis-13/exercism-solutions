(ns bob)

(defn response-for [s]
  (cond
    (re-matches #"^[^a-z]+[A-Z][^a-z?]+\?$" s) "Calm down, I know what I'm doing!"
    (re-find #".+\?\s*$" s) "Sure."
    (re-find #"^[^a-z]+[A-Z][^a-z?]+$" s) "Whoa, chill out!"
    (re-matches #"^\s*$" s) "Fine. Be that way!"
    :else "Whatever.")
)

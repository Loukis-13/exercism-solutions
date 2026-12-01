(ns octal)

(defn to-decimal [number]
  (if (re-matches #"^[0-7]+$" number)
   (int (reduce + (map-indexed #(* (Character/digit %2 8) (Math/pow 8 %1)) (reverse number))))
   0))

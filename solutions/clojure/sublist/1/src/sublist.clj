(ns sublist)

(defn classify [list1 list2]
  (cond
    (= list1 list2) :equal
    (some true? (for [i (range (inc (- (count list2) (count list1))))] (= (subvec list2 i (+ (count list1) i)) list1))) :sublist
    (some true? (for [i (range (inc (- (count list1) (count list2))))] (= (subvec list1 i (+ (count list2) i)) list2))) :superlist
    :else :unequal
  )
)

(ns interest-is-interesting)

(defn interest-rate
  "TODO: add docstring"
  [balance]
  (cond
    (< balance 0) -3.213
    (< balance 1000) 0.5
    (< balance 5000) 1.621
    :else 2.475))

(defn annual-balance-update
  "TODO: add docstring"
  [balance]
  ((if (pos? balance) + -) balance (*' balance (bigdec (/ (interest-rate balance) 100)))))

(defn amount-to-donate
  "TODO: add docstring"
  [balance tax-free-percentage]
   (if (pos? balance) (int (* balance (/ (* 2 tax-free-percentage) 100))) 0))
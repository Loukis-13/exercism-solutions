(ns protein-translation)

(def translate-codon {"AUG" "Methionine",
                       "UUU" "Phenylalanine",
                       "UUC" "Phenylalanine",
                       "UUA" "Leucine",
                       "UUG" "Leucine",
                       "UCU" "Serine",
                       "UCC" "Serine",
                       "UCA" "Serine",
                       "UCG" "Serine",
                       "UAU" "Tyrosine",
                       "UAC" "Tyrosine",
                       "UGU" "Cysteine",
                       "UGC" "Cysteine",
                       "UGG" "Tryptophan",
                       "UAA" "STOP",
                       "UAG" "STOP",
                       "UGA" "STOP"})

(defn translate-rna [rna]
  (for [i (partition 3 rna)
        :let [codon (clojure.string/join i)]
        :while (not= "STOP" (translate-codon codon))] 
    (translate-codon codon)))

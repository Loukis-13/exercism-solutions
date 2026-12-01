def translations:
  {
    AUG: "Methionine",
    UUC: "Phenylalanine",
    UUU: "Phenylalanine",
    UUA: "Leucine",
    UUG: "Leucine",
    UCU: "Serine",
    UCC: "Serine",
    UCA: "Serine",
    UCG: "Serine",
    UAC: "Tyrosine",
    UAU: "Tyrosine",
    UGC: "Cysteine",
    UGU: "Cysteine",
    UGG: "Tryptophan",
    UAG: "STOP",
    UAA: "STOP",
    UGA: "STOP"
  };

.strand as $strand
| [range(0; $strand | length; 3)]
| map($strand[. : .+3] | translations[.])
| .[ : index("STOP")]
| if index(null) then "Invalid codon" | halt_error end

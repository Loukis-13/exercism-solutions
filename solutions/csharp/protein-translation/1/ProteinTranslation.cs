using System;
using System.Collections.Generic;

public static class ProteinTranslation
{
    private static String translateCodon(String codon) => codon switch
    {
        "AUG" => "Methionine",
        "UUU" or "UUC" => "Phenylalanine",
        "UUA" or "UUG" => "Leucine",
        "UCU" or "UCC" or "UCA" or "UCG" => "Serine",
        "UAU" or "UAC" => "Tyrosine",
        "UGU" or "UGC" => "Cysteine",
        "UGG" => "Tryptophan",
        "UAA" or "UAG" or "UGA" => "STOP"
    };

    public static string[] Proteins(string strand)
    {
        List<String> aminoacids = new List<String>();

        for (int i = 0; i < strand.Length; i += 3)
        {
            String aminoacid = translateCodon(strand[i..(i + 3)]);
            if (aminoacid == "STOP") break;
            aminoacids.Add(aminoacid);
        }

        return aminoacids.ToArray();
    }
}
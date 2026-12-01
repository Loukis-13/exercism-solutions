using System;
using System.Text.RegularExpressions;

public static class PigLatin
{
    public static string Translate(string word)
    {
        return Regex.Replace(word, "\\b(x(?!r)|y(?!t)|[^aeiouqxy\\s]*(?:qu?)?)(\\S+)\\b", "$2$1ay");
    }
}
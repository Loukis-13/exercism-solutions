defmodule HighSchoolSweetheart do
  def first_letter(name) do
    name |> String.trim_leading() |> String.first()
  end

  def initial(name) do
    first_letter(name) <> "." |> String.upcase()
  end

  def initials(full_name) do
    Regex.replace(~r/\b\w+\b/, full_name, &(initial(&1)))
  end

  def pair(full_name1, full_name2) do
    """
         ******       ******
       **      **   **      **
     **         ** **         **
    **            *            **
    **                         **
    **     #{initials(full_name1)}  +  #{initials(full_name2)}     **
     **                       **
       **                   **
         **               **
           **           **
             **       **
               **   **
                 ***
                  *
    """
  end
end

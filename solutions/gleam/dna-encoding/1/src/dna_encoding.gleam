import gleam/list
import gleam/bit_array
import gleam/result

pub type Nucleotide {
  Adenine
  Cytosine
  Guanine
  Thymine
}

pub fn encode_nucleotide(nucleotide: Nucleotide) -> Int {
  case nucleotide {
    Adenine  -> 0
    Cytosine -> 1
    Guanine  -> 2
    Thymine  -> 3
  }
}

pub fn decode_nucleotide(nucleotide: Int) -> Result(Nucleotide, Nil) {
  case nucleotide {
    0 -> Ok(Adenine)
    1 -> Ok(Cytosine)
    2 -> Ok(Guanine)
    3 -> Ok(Thymine)
    _ -> Error(Nil)
  }
}

pub fn encode(dna: List(Nucleotide)) -> BitArray {
  dna
  |> list.map(fn(x) { <<encode_nucleotide(x):2>> })
  |> bit_array.concat()
}

fn do_decode(dna: BitArray, result: List(Result(Nucleotide, Nil))) -> Result(List(Nucleotide), Nil) {
  case dna {
    <<value:2, rest:bits>> -> do_decode(rest, [decode_nucleotide(value), ..result])
    <<>> -> result |> list.reverse() |> result.all()
    _ -> Error(Nil)
  }
}

pub fn decode(dna: BitArray) -> Result(List(Nucleotide), Nil) {
  do_decode(dna, [])
}

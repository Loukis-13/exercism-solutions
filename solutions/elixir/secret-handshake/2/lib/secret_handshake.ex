defmodule SecretHandshake do
  import Bitwise

  @doc """
  Determine the actions of a secret handshake based on the binary
  representation of the given `code`.

  If the following bits are set, include the corresponding action in your list
  of commands, in order from lowest to highest.

  1 = wink
  10 = double blink
  100 = close your eyes
  1000 = jump

  10000 = Reverse the order of the operations in the secret handshake
  """
  @spec commands(code :: integer) :: list(String.t())
  def commands(code) do
    <<_::3, r::1, a::1, b::1, c::1, d::1>> = <<code::8>>
    
    com = [
      if(d==1, do: "wink"),
      if(c==1, do: "double blink"),
      if(b==1, do: "close your eyes"),
      if(a==1, do: "jump"),
    ]
    |> Enum.filter(& &1)

    if r == 1, do: Enum.reverse(com), else: com
  end
end

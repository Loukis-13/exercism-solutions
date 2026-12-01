defmodule TakeANumber do
  defp machine(x \\ 0) do
    receive do
      {:report_state, sender_pid} ->
        send(sender_pid, x)
        machine(x)
      {:take_a_number, sender_pid} -> 
        x = x + 1
        send(sender_pid, x)
        machine(x)
      :stop -> 
        nil
      _ ->
        machine(x)
    end
  end

  def start() do
    spawn(fn -> machine() end)
  end
end

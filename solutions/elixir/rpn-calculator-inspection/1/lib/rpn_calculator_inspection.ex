defmodule RPNCalculatorInspection do
  def start_reliability_check(calculator, input) do
    %{input: input, pid: spawn_link(fn -> calculator.(input) end)}
  end

  def await_reliability_check_result(%{pid: pid, input: input}, results) do
    result = receive do
      {:EXIT, ^pid, :normal} -> :ok
      {:EXIT, ^pid, _} -> :error
    after
      100 -> :timeout
    end
      
    Map.put(results, input, result)
  end

  def reliability_check(calculator, inputs) do
    original_flag = Process.flag(:trap_exit, true)
        
    res = Enum.map(inputs, & start_reliability_check(calculator, &1))
      |> Enum.reduce(%{}, & await_reliability_check_result(&1, &2))
    
    Process.flag(:trap_exit, original_flag)

    res
  end

  def correctness_check(calculator, inputs) do
    Enum.map(inputs, fn input -> Task.async(fn -> calculator.(input) end) end)
    |> Enum.map(& Task.await(&1, 100))
  end
end

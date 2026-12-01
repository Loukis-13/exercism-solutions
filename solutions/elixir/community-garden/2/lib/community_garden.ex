# Use the Plot struct as it is provided
defmodule Plot do
  @enforce_keys [:plot_id, :registered_to]
  defstruct [:plot_id, :registered_to]
end

defmodule CommunityGarden do
  def start(opts \\ []) do
    Agent.start(fn -> %{id_count: 1, plots: opts} end)
  end

  def list_registrations(pid) do
    Agent.get(pid, & &1.plots)
  end

  def register(pid, register_to) do
    Agent.get_and_update(
      pid,
      fn %{id_count: count, plots: plots} ->
        plot = %Plot{plot_id: count, registered_to: register_to}
        {plot, %{id_count: count+1, plots: [plot | plots]}}
      end
    )
  end

  def release(pid, plot_id) do
    Agent.update(
      pid,
      fn state ->
        Map.update!(state, :plots, &(Enum.filter(&1, fn %Plot{plot_id: id} -> id != plot_id end)))
      end
    )
  end

  def get_registration(pid, plot_id) do
    Enum.find(
      list_registrations(pid),
      {:not_found, "plot is unregistered"},
      fn %Plot{plot_id: id} -> id == plot_id end
    )
  end
end

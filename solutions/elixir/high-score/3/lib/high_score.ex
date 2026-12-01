defmodule HighScore do
  @initial_score 0

  defdelegate new(), to: Map, as: :new

  defdelegate add_player(scores, name, score \\ @initial_score), to: Map, as: :put_new

  defdelegate remove_player(scores, name), to: Map, as: :delete

  def reset_score(scores, name), do: Map.put(scores, name, @initial_score)

  def update_score(scores, name, score), do: Map.update(scores, name, score, &(&1 + score))

  defdelegate get_players(scores), to: Map, as: :keys
end

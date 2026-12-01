defmodule TwoBucket do
  defstruct [:bucket_one, :bucket_two, :moves]
  @type t :: %TwoBucket{bucket_one: integer, bucket_two: integer, moves: integer}

  @doc """
  Find the quickest way to fill a bucket with some amount of water from two buckets of specific sizes.
  """
  @spec measure(
          size_one :: integer,
          size_two :: integer,
          goal :: integer,
          start_bucket :: :one | :two
        ) :: {:ok, TwoBucket.t()} | {:error, :impossible}
  def measure(size_one, size_two, goal, start_bucket) do
    {buckets, visited} = if start_bucket == :one do
      {{size_one, 0}, [{0, size_two}]}
    else
      {{0, size_two}, [{size_one, 0}]}
    end
    do_measure(size_one, size_two, goal, 1, buckets, visited) || {:error, :impossible}
  end

  defp do_measure(_size_one, _size_two, goal, steps, {b1, b2}, _visited) when b1 == goal or b2 == goal do
    {:ok, %TwoBucket{bucket_one: b1, bucket_two: b2, moves: steps}}
  end
  defp do_measure(size_one, size_two, goal, steps, {b1, b2} = buckets, visited) do
    if buckets not in visited do
      steps = steps + 1
      visited = [buckets | visited]

      fill_one = min(b1+b2, size_one)
      fill_two = min(b1+b2, size_two)
  
      do_measure(size_one, size_two, goal, steps, {size_one, b2}, visited)
      || do_measure(size_one, size_two, goal, steps, {b1, size_two}, visited)
      || do_measure(size_one, size_two, goal, steps, {fill_one, b1+b2-fill_one}, visited)
      || do_measure(size_one, size_two, goal, steps, {b1+b2-fill_two, fill_two}, visited)
      || do_measure(size_one, size_two, goal, steps, {0, b2}, visited)
      || do_measure(size_one, size_two, goal, steps, {b1, 0}, visited)
    end
  end
end

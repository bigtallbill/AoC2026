defmodule D2.P1 do
  @map "roygbv"

  def run(input) do
    program =
      input
      |> String.trim()
      |> String.graphemes()

    program
    |> Enum.reduce({String.graphemes(@map), 0}, fn target, {map, moves} ->
      IO.inspect(target, label: "target")
      IO.inspect(map, label: "new map")
      {tail, _target, count} = walk_count(map, target)
      {tail, moves + count}
    end)

    program
    |> Enum.scan({String.graphemes(@map), 0}, fn target, {map, dist} ->
      {tail, _target, count} = walk_count(map, target)
      {tail, dist + count}
    end)
  end

  def walk_count(map, target) do
    walk_count(map, target, 0)
  end

  def walk_count([], target, count) do
    # not found yet so reset the map and start search again
    walk_count(String.graphemes(@map), target, count)
  end

  def walk_count([head | tail], target, count) do
    if head == target do
      walk_count(:found, tail, target, count)
    else
      walk_count(tail, target, count + 1)
    end
  end

  def walk_count(:found, tail, target, count) do
    IO.inspect({tail, target, count}, label: "found")

    # found so just return the results
    {tail, target, count}
  end
end

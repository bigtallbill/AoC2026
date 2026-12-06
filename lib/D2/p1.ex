defmodule D2.P1 do
  @map "roygbv"

  def run(input) do
    {_endmap, result} =
      input
      |> String.trim()
      |> String.graphemes()
      |> Enum.reduce({String.graphemes(@map), 0}, fn target, {map, moves} ->
        {tail, _target, count} = walk_count(map, target)
        {tail, moves + count}
      end)

    result
  end

  @doc """
  Finds the distance between the start of map and target
  Wait isnt this just an index? can i just use like an index_of(char)?
  """
  def walk_count(map = [head | tail], target) do
    # if the head is the target then we just
    # advance and search for the NEXT occurence
    if head == target do
      walk_count(tail, target, 1)
    else
      walk_count(map, target, 0)
    end
  end

  def walk_count(map = [head | tail], target, count) do
    # if the head is the target then call end clause, else continue
    if head == target do
      walk_count(:found, map, target, count)
    else
      walk_count(tail, target, count + 1)
    end
  end

  def walk_count([], target, count) do
    # not found yet so reset the map and start search again
    walk_count(String.graphemes(@map), target, count)
  end

  def walk_count(:found, tail, target, count) do
    # found so just return the results
    {tail, target, count}
  end
end

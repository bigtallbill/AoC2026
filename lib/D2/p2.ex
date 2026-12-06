defmodule D2.P2 do
  @map "roygbv"

  def run(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> find_longest_available()

    # |> Enum.reduce({String.graphemes(@map), 0}, fn target, {map, moves} ->
    #   {tail, _target, count} = D2.P1.walk_count(map, target)
    #   {tail, moves + count}
    # end)
  end

  def find_longest_available([curr | remaining]) do
    scores =
      Enum.map(remaining, fn ele ->
        D2.P1.walk_count(String.graphemes(@map), ele)
      end)
  end
end

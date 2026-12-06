defmodule D2.P2 do
  @map "roygbv"

  def run(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> find_longest_available()
    |> Enum.reduce({String.graphemes(@map), 0}, fn target, {map, moves} ->
      {tail, _target, count} = D2.P1.walk_count(map, target)
      {tail, moves + count}
    end)
    |> elem(1)
  end

  def find_longest_available(program) do
    find_longest_available(program, [])
  end

  def find_longest_available([], acc) do
    acc |> Enum.reverse()
  end

  def find_longest_available(remaining, acc) do
    # score each possible move
    scores =
      Enum.map(remaining, fn ele ->
        D2.P1.walk_count(String.graphemes(@map), ele)
      end)

    # sort by best and take best
    best =
      Enum.sort(scores, fn a, b ->
        elem(a, 2) >= elem(b, 2)
      end)
      |> List.first()
      |> elem(1)

    # add to rebuilt program
    acc = [best | acc]

    remaining = remaining |> List.delete_at(Enum.find_index(remaining, fn a -> a == best end))

    find_longest_available(remaining, acc)
  end
end

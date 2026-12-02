defmodule D1.P1 do
  def run(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer(&1))
    |> Enum.frequencies()
    |> Enum.sort_by(fn e -> elem(e, 1) end, :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.reduce(&(&1 * &2))
  end
end

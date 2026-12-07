defmodule Aoc26 do
  @days [
    {"D1", "P1", D1.P1},
    {"D1", "P2", D1.P2},
    {"D2", "P1", D2.P1},
    {"D2", "P2", D2.P2},
    {"D3", "P1", D3.P1}
  ]

  def run(kind) when is_atom(kind) do
    Enum.map(@days, fn {day, part, mod} ->
      {day, part, load(kind, day) |> mod.run()}
    end)
  end

  def load(:input, day), do: Path.join(__DIR__, day) |> Path.join("input.txt") |> load()
  def load(:test, day), do: Path.join(__DIR__, day) |> Path.join("test.txt") |> load()

  def load(path) do
    {:ok, str} = File.read(path)

    str
  end
end

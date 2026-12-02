defmodule Aoc26 do
  alias D1.P1, as: D1p1

  @days [{"D1", D1p1}]

  def run(kind) when is_atom(kind) do
    Enum.map(@days, fn {day, mod} -> load(kind, day) |> mod.run() end)
  end

  def load(:input, day), do: Path.join(__DIR__, day) |> Path.join("input.txt") |> load()
  def load(:test, day), do: Path.join(__DIR__, day) |> Path.join("test.txt") |> load()

  def load(path) do
    {:ok, str} = File.read(path)

    str
  end
end

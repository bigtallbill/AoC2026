defmodule D3.P1 do
  def run(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&String.graphemes(&1))
    |> D3.Grid.new()
  end
end

defmodule D3.Grid do
  alias __MODULE__, as: Grid
  defstruct map: %{}, w: 0, h: 0

  def new(list) when is_list(list) do
    map =
      list
      |> Enum.with_index()
      |> Enum.reduce(%{}, fn {input_row, y}, acc ->
        row =
          input_row
          |> Enum.with_index()
          |> Enum.reduce(%{}, fn {val, x}, row ->
            Map.put(row, x, val)
          end)

        acc |> Map.put(y, row)
      end)

    %Grid{map: map, w: Enum.count(map[0]), h: Enum.count(map)}
  end

  def new(%{w: w, h: h}) do
    map =
      Enum.reduce(0..(h - 1), %{}, fn y, acc ->
        row =
          Enum.reduce(0..(w - 1), %{}, fn x, row ->
            Map.put(row, x, "")
          end)

        acc |> Map.put(y, row)
      end)

    %Grid{map: map, w: Enum.count(map[0]), h: Enum.count(map)}
  end

  def find_values(grid = %Grid{}, )

  def find_squares(grid = %Grid{}, %{sx: sx, sy: sy}, value) do
    # do expanding search
  end
end

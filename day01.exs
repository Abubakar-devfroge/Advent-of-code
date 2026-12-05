defmodule Day01 do
  def solve(path) do
    path
    |> File.read!()
    |> String.split(~r/\R/, trim: true)
    |> Enum.map(&String.to_integer(String.trim(&1)))
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_id, count} -> count end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end
end

IO.puts(Day01.solve("input.txt"))

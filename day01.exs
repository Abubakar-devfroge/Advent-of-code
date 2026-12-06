defmodule Day01 do
  def part1(frequencies) do
    frequencies
    |> Enum.sort_by(fn {id, count} -> {count, id} end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end

  def part2(frequencies) do
    frequencies
    |> Enum.sort_by(fn {id, count} -> {count, id} end, :asc)
    |> Enum.take(3)
    |> Enum.map(fn {id, _count} -> id end)
    |> Enum.product()
  end
end

frequencies =
  File.read!("input.txt")
  |> String.split("\n", trim: true)
  |> Enum.map(&String.to_integer(String.trim(&1)))
  |> Enum.frequencies()

IO.puts("Part 1: #{Day01.part1(frequencies)}")
IO.puts("Part 2: #{Day01.part2(frequencies)}")

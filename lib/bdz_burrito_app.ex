defmodule BdzBurritoApp do
  @moduledoc """
  Documentation for `BdzBurritoApp`.
  """

  def start(_, _) do
    IO.puts("adding 2 and 3")

    result = sum(2, 3)

    IO.puts("result: #{result}")

    System.halt(0)
  end

  def sum(x,y) do
    BdzBurritoDep.Math.sum(x,y)
  end
end

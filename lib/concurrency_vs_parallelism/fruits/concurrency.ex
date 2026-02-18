defmodule ConcurrencyVsParallelism.Fruits.Concurrency do
  alias ConcurrencyVsParallelism.Fruits.Fruit
  alias ConcurrencyVsParallelism.Repo

  @database_limit 65535

  def call(how_many) when how_many <= @database_limit do
    :timer.tc(fn -> do_call(how_many) end)
  end

  defp do_call(how_many) do
    Enum.each(1..15, fn _ ->
      params =
        Enum.map(1..how_many, fn x ->
          %{name: "melancia_#{x}"}
        end)

      Repo.insert_all(Fruit, params)
    end)
  end
end

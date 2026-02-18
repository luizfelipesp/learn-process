defmodule ConcurrencyVsParallelism.Fruits.Parallelism do
  alias ConcurrencyVsParallelism.Fruits.Fruit
  alias ConcurrencyVsParallelism.Repo

  @database_limit 65535

  def call(how_many) when how_many <= @database_limit or how_many == 983_025 do
    :timer.tc(fn -> do_call(how_many) end)
  end

  defp do_call(how_many) do
    1..how_many
    |> Stream.map(fn x -> %{name: "melancia_#{x}"} end)
    |> Stream.chunk_every(6553)
    |> Task.async_stream(fn chunk -> Repo.insert_all(Fruit, chunk) end, max_concurrency: 10)
    |> Stream.run()
  end
end

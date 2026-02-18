# defmodule ConcurrencyVsParallelism.Fruits.SteamVsEnum do
#   def call() do
#     steam_result = :timer.tc(fn -> do_call(:steam) end)
#     enum_result = :timer.tc(fn -> do_call(:enum) end)

#     IO.inspect(steam_result)
#     IO.inspect(enum_result)
#   end

#   defp convert_to_seconds(milliseconds) do
#     milliseconds / 1_000_000
#   end
# end

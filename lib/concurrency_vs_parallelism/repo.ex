defmodule ConcurrencyVsParallelism.Repo do
  use Ecto.Repo,
    otp_app: :concurrency_vs_parallelism,
    adapter: Ecto.Adapters.Postgres
end

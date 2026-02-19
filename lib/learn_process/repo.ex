defmodule LearnProcess.Repo do
  use Ecto.Repo,
    otp_app: :learn_process,
    adapter: Ecto.Adapters.Postgres
end

defmodule Process.Repo do
  use Ecto.Repo,
    otp_app: :process,
    adapter: Ecto.Adapters.Postgres
end

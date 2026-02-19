defmodule Process.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ProcessWeb.Telemetry,
      Process.Repo,
      {DNSCluster,
       query: Application.get_env(:process, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Process.PubSub},
      # Start a worker by calling: Process.Worker.start_link(arg)
      # {Process.Worker, arg},
      # Start to serve requests, typically the last entry
      ProcessWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Process.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ProcessWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end

defmodule CartaViva.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      CartaVivaWeb.Telemetry,
      CartaViva.Repo,
      {DNSCluster, query: Application.get_env(:carta_viva, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: CartaViva.PubSub},
      # Start a worker by calling: CartaViva.Worker.start_link(arg)
      # {CartaViva.Worker, arg},
      # Start to serve requests, typically the last entry
      CartaVivaWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: CartaViva.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    CartaVivaWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end

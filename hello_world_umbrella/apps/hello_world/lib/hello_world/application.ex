defmodule HelloWorld.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      HelloWorld.Repo,
      {Ecto.Migrator,
       repos: Application.fetch_env!(:hello_world, :ecto_repos), skip: skip_migrations?()},
      {DNSCluster, query: Application.get_env(:hello_world, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: HelloWorld.PubSub}
      # Start a worker by calling: HelloWorld.Worker.start_link(arg)
      # {HelloWorld.Worker, arg}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: HelloWorld.Supervisor)
  end

  defp skip_migrations?() do
    # By default, sqlite migrations are run when using a release
    System.get_env("RELEASE_NAME") == nil
  end
end

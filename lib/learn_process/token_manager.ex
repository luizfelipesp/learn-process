defmodule LearnProcess.TokenManager do
  require Logger
  use GenServer

  # Server

  def init(init_arg) do
    {:ok, init_arg}
  end

  def handle_call(:state, _from, state) do
    {:reply, state, state}
  end

  def handle_call(:get, _from, [value | state]) do
    {:reply, value, state}
  end

  def handle_call(:get, _from, []) do
    {:reply, nil, []}
  end

  def handle_cast(:default, _state) do
    default_value = [1, 2, 3]

    Logger.info("current state is [], default value defined")

    {:noreply, default_value}
  end

  def handle_cast({:push, element}, state) do
    {:noreply, [element | state]}
  end

  # Client

  def start_link(state \\ []) do
    GenServer.start_link(__MODULE__, state, name: __MODULE__)
  end

  def get, do: GenServer.call(__MODULE__, :get)

  def state, do: GenServer.call(__MODULE__, :state)
  def default, do: GenServer.cast(__MODULE__, :default)

  def push(element) do
    GenServer.cast(__MODULE__, {:push, element})
  end
end

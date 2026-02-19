defmodule LearnProcess.Scheduler do
  use GenServer

  require Logger
  # Server

  def init(init_arg) do
    {:ok, init_arg}
  end

  def handle_info(msg, state) do
    trim_msg = String.trim(msg)

    Logger.info("#{msg}")

    send_after(trim_msg, 2)

    {:noreply, state}
  end

  def send_after("Ping", seconds) do
    Process.send_after(__MODULE__, "         Pong", :timer.seconds(seconds))
  end

  def send_after("Pong", seconds) do
    Process.send_after(__MODULE__, "Ping    ", :timer.seconds(seconds))
  end

  # Client

  def start_link(state \\ []) do
    GenServer.start_link(__MODULE__, state, name: __MODULE__)
  end

  # def msg(msg), do:
end

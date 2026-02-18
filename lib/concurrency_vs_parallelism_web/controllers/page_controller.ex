defmodule ConcurrencyVsParallelismWeb.PageController do
  use ConcurrencyVsParallelismWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

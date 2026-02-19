defmodule LearnProcessWeb.PageController do
  use LearnProcessWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

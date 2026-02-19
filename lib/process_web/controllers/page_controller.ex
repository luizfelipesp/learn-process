defmodule ProcessWeb.PageController do
  use ProcessWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

defmodule CartaVivaWeb.PageController do
  use CartaVivaWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

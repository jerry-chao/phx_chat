defmodule PhxChatWeb.PageController do
  use PhxChatWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

defmodule PhxChatWeb.Router do
  use PhxChatWeb, :router

  pipeline :browser do
    plug :accepts, ["html"]
    plug :fetch_session
    plug :fetch_live_flash
    plug :put_root_layout, html: {PhxChatWeb.Layouts, :root}
    plug :protect_from_forgery
    plug :put_secure_browser_headers
  end

  pipeline :api do
    plug :accepts, ["json"]
  end

  scope "/", PhxChatWeb do
    pipe_through :browser

    get "/", PageController, :home
    live "/car", CarLive, :index
  end

  # Other scopes may use custom stacks.
  scope "/api", PhxChatWeb do
    pipe_through :api

    get "/car/state", CarApiController, :get_state
    post "/car/left_seat_position", CarApiController, :update_left_seat_position
    post "/car/left_seat_angle", CarApiController, :update_left_seat_angle
    post "/car/right_seat_position", CarApiController, :update_right_seat_position
    post "/car/right_seat_angle", CarApiController, :update_right_seat_angle
    post "/car/ac_temperature", CarApiController, :update_ac_temperature
    post "/car/light_brightness", CarApiController, :update_light_brightness
    post "/car/bulk_update", CarApiController, :bulk_update
  end

  # Enable LiveDashboard and Swoosh mailbox preview in development
  if Application.compile_env(:phx_chat, :dev_routes) do
    # If you want to use the LiveDashboard in production, you should put
    # it behind authentication and allow only admins to access it.
    # If your application does not have an admins-only section yet,
    # you can use Plug.BasicAuth to set up some basic authentication
    # as long as you are also using SSL (which you should anyway).
    import Phoenix.LiveDashboard.Router

    scope "/dev" do
      pipe_through :browser

      live_dashboard "/dashboard", metrics: PhxChatWeb.Telemetry
      forward "/mailbox", Plug.Swoosh.MailboxPreview
    end
  end
end

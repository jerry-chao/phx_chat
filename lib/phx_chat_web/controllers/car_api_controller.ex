defmodule PhxChatWeb.CarApiController do
  use PhxChatWeb, :controller

  require Logger

  alias PhxChat.Car.State

  def get_state(conn, _params) do
    state = State.get_state()
    Logger.info("Car state: #{inspect(state)}")
    json(conn, %{success: true, data: state})
  end

  def update_ac_temperature(conn, %{"value" => value}) when is_number(value) do
    case State.update_ac_temperature(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_ac_temperature(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 16 and 30"})
  end

  def update_light_brightness(conn, %{"value" => value}) when is_number(value) do
    case State.update_light_brightness(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_light_brightness(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 0 and 100"})
  end

  def update_left_seat_position(conn, %{"value" => value}) when is_number(value) do
    case State.update_left_seat_position(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_left_seat_position(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 0 and 100"})
  end

  def update_left_seat_angle(conn, %{"value" => value}) when is_number(value) do
    case State.update_left_seat_angle(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_left_seat_angle(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 0 and 45"})
  end

  def update_right_seat_position(conn, %{"value" => value}) when is_number(value) do
    case State.update_right_seat_position(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_right_seat_position(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 0 and 100"})
  end

  def update_right_seat_angle(conn, %{"value" => value}) when is_number(value) do
    case State.update_right_seat_angle(value) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end

  def update_right_seat_angle(conn, _params) do
    conn
    |> put_status(:bad_request)
    |> json(%{success: false, error: "Invalid value parameter. Must be a number between 0 and 45"})
  end

  def bulk_update(conn, params) do
    case State.update_multiple(params) do
      {:ok, new_state} ->
        json(conn, %{success: true, data: new_state})
      {:error, reason} ->
        conn
        |> put_status(:bad_request)
        |> json(%{success: false, error: reason})
    end
  end
end

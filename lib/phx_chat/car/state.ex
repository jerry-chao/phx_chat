defmodule PhxChat.Car.State do
  use GenServer
  require Logger

  @default_state %{
    left_seat_position: 50,    # 左座椅前后距离 (0-100)
    left_seat_angle: 15,       # 左座椅倾斜角度 (0-45度)
    right_seat_position: 50,   # 右座椅前后距离 (0-100)
    right_seat_angle: 15,      # 右座椅倾斜角度 (0-45度)
    ac_temperature: 22,   # 空调温度 (16-30°C)
    light_brightness: 80  # 灯光亮度 (0-100)
  }

  ## Client API

  def start_link(_opts \\ []) do
    GenServer.start_link(__MODULE__, @default_state, name: __MODULE__)
  end

  def get_state do
    GenServer.call(__MODULE__, :get_state)
  end



  def update_ac_temperature(temp) when temp >= 16 and temp <= 30 do
    GenServer.call(__MODULE__, {:update_ac_temperature, temp})
  end

  def update_light_brightness(brightness) when brightness >= 0 and brightness <= 100 do
    GenServer.call(__MODULE__, {:update_light_brightness, brightness})
  end

  def update_left_seat_position(position) when position >= 0 and position <= 100 do
    GenServer.call(__MODULE__, {:update_left_seat_position, position})
  end

  def update_left_seat_angle(angle) when angle >= 0 and angle <= 45 do
    GenServer.call(__MODULE__, {:update_left_seat_angle, angle})
  end

  def update_right_seat_position(position) when position >= 0 and position <= 100 do
    GenServer.call(__MODULE__, {:update_right_seat_position, position})
  end

  def update_right_seat_angle(angle) when angle >= 0 and angle <= 45 do
    GenServer.call(__MODULE__, {:update_right_seat_angle, angle})
  end

  def update_multiple(updates) do
    GenServer.call(__MODULE__, {:update_multiple, updates})
  end

  ## Server Callbacks

  @impl true
  def init(initial_state) do
    Logger.info("Car state server started with initial state: #{inspect(initial_state)}")
    {:ok, initial_state}
  end

  @impl true
  def handle_call(:get_state, _from, state) do
    {:reply, state, state}
  end



  @impl true
  def handle_call({:update_ac_temperature, temp}, _from, state) do
    new_state = %{state | ac_temperature: temp}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_light_brightness, brightness}, _from, state) do
    new_state = %{state | light_brightness: brightness}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_left_seat_position, position}, _from, state) do
    new_state = %{state | left_seat_position: position}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_left_seat_angle, angle}, _from, state) do
    new_state = %{state | left_seat_angle: angle}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_right_seat_position, position}, _from, state) do
    new_state = %{state | right_seat_position: position}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_right_seat_angle, angle}, _from, state) do
    new_state = %{state | right_seat_angle: angle}
    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  @impl true
  def handle_call({:update_multiple, updates}, _from, state) do
    new_state =
      Enum.reduce(updates, state, fn {key, value}, acc ->
        case key do
          "left_seat_position" when is_number(value) and value >= 0 and value <= 100 ->
            %{acc | left_seat_position: value}
          "left_seat_angle" when is_number(value) and value >= 0 and value <= 45 ->
            %{acc | left_seat_angle: value}
          "right_seat_position" when is_number(value) and value >= 0 and value <= 100 ->
            %{acc | right_seat_position: value}
          "right_seat_angle" when is_number(value) and value >= 0 and value <= 45 ->
            %{acc | right_seat_angle: value}
          "ac_temperature" when is_number(value) and value >= 16 and value <= 30 ->
            %{acc | ac_temperature: value}
          "light_brightness" when is_number(value) and value >= 0 and value <= 100 ->
            %{acc | light_brightness: value}
          _ ->
            acc
        end
      end)

    broadcast_state_change(new_state)
    {:reply, {:ok, new_state}, new_state}
  end

  ## Private Functions

  defp broadcast_state_change(state) do
    Phoenix.PubSub.broadcast(PhxChat.PubSub, "car_state", {:state_updated, state})
  end
end

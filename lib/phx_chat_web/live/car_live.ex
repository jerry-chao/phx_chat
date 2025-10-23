defmodule PhxChatWeb.CarLive do
  use PhxChatWeb, :live_view
  alias PhxChat.Car.State

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Phoenix.PubSub.subscribe(PhxChat.PubSub, "car_state")
    end

    initial_state = State.get_state()

    socket =
      socket
      |> assign(:car_state, initial_state)
      |> assign(:page_title, "汽车仪表盘")

    {:ok, socket}
  end

  @impl true
  def handle_info({:state_updated, new_state}, socket) do
    {:noreply, assign(socket, :car_state, new_state)}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <.header>
      汽车座椅与环境控制面板
      <:subtitle>实时监控车辆左右座椅位置、角度、空调温度和灯光亮度</:subtitle>
    </.header>

    <!-- 左右座椅控制区域 -->
    <div class="mt-8">
      <h3 class="text-lg font-medium text-gray-900 mb-4">左右座椅控制</h3>
      <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
        <!-- 左座椅区域 -->
        <div class="bg-blue-50 border border-blue-200 rounded-lg p-6">
          <h4 class="text-md font-medium text-blue-900 mb-4 flex items-center">
            <.icon name="hero-user" class="h-5 w-5 mr-2" />
            左座椅
          </h4>
          <div class="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <!-- 左座椅前后距离 -->
            <div class="bg-white overflow-hidden shadow rounded-lg">
              <div class="px-4 py-5 sm:p-6">
                <div class="flex items-center">
                  <div class="flex-shrink-0">
                    <.icon name="hero-arrows-right-left" class="h-6 w-6 text-blue-500" />
                  </div>
                  <div class="ml-3 w-0 flex-1">
                    <dl>
                      <dt class="text-sm font-medium text-gray-500 truncate">前后距离</dt>
                      <dd class="text-lg font-medium text-gray-900">
                        {@car_state.left_seat_position}
                        <span class="text-sm text-gray-500 ml-1">/ 100</span>
                      </dd>
                    </dl>
                  </div>
                </div>
              </div>
            </div>

            <!-- 左座椅倾斜角度 -->
            <div class="bg-white overflow-hidden shadow rounded-lg">
              <div class="px-4 py-5 sm:p-6">
                <div class="flex items-center">
                  <div class="flex-shrink-0">
                    <.icon name="hero-arrow-trending-up" class="h-6 w-6 text-blue-500" />
                  </div>
                  <div class="ml-3 w-0 flex-1">
                    <dl>
                      <dt class="text-sm font-medium text-gray-500 truncate">倾斜角度</dt>
                      <dd class="text-lg font-medium text-gray-900">
                        {@car_state.left_seat_angle}°
                        <span class="text-sm text-gray-500 ml-1">/ 45°</span>
                      </dd>
                    </dl>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 右座椅区域 -->
        <div class="bg-green-50 border border-green-200 rounded-lg p-6">
          <h4 class="text-md font-medium text-green-900 mb-4 flex items-center">
            <.icon name="hero-user" class="h-5 w-5 mr-2" />
            右座椅
          </h4>
          <div class="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <!-- 右座椅前后距离 -->
            <div class="bg-white overflow-hidden shadow rounded-lg">
              <div class="px-4 py-5 sm:p-6">
                <div class="flex items-center">
                  <div class="flex-shrink-0">
                    <.icon name="hero-arrows-right-left" class="h-6 w-6 text-green-500" />
                  </div>
                  <div class="ml-3 w-0 flex-1">
                    <dl>
                      <dt class="text-sm font-medium text-gray-500 truncate">前后距离</dt>
                      <dd class="text-lg font-medium text-gray-900">
                        {@car_state.right_seat_position}
                        <span class="text-sm text-gray-500 ml-1">/ 100</span>
                      </dd>
                    </dl>
                  </div>
                </div>
              </div>
            </div>

            <!-- 右座椅倾斜角度 -->
            <div class="bg-white overflow-hidden shadow rounded-lg">
              <div class="px-4 py-5 sm:p-6">
                <div class="flex items-center">
                  <div class="flex-shrink-0">
                    <.icon name="hero-arrow-trending-up" class="h-6 w-6 text-green-500" />
                  </div>
                  <div class="ml-3 w-0 flex-1">
                    <dl>
                      <dt class="text-sm font-medium text-gray-500 truncate">倾斜角度</dt>
                      <dd class="text-lg font-medium text-gray-900">
                        {@car_state.right_seat_angle}°
                        <span class="text-sm text-gray-500 ml-1">/ 45°</span>
                      </dd>
                    </dl>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 车辆环境控制区域 -->
    <div class="mt-8">
      <h3 class="text-lg font-medium text-gray-900 mb-4">车辆环境控制</h3>
      <div class="grid grid-cols-1 gap-6 sm:grid-cols-2">
        <!-- 空调温度 -->
        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="px-4 py-5 sm:p-6">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <.icon name="hero-fire" class={
                  "h-8 w-8 " <>
                  cond do
                    @car_state.ac_temperature > 25 -> "text-red-400"
                    @car_state.ac_temperature >= 20 -> "text-green-400"
                    true -> "text-blue-400"
                  end
                } />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">空调温度</dt>
                  <dd class="text-lg font-medium text-gray-900">
                    {@car_state.ac_temperature}°C
                    <span class="text-sm text-gray-500 ml-1">(16-30°C)</span>
                  </dd>
                </dl>
              </div>
            </div>
          </div>
        </div>

        <!-- 灯光亮度 -->
        <div class="bg-white overflow-hidden shadow rounded-lg">
          <div class="px-4 py-5 sm:p-6">
            <div class="flex items-center">
              <div class="flex-shrink-0">
                <.icon name="hero-light-bulb" class={
                  "h-8 w-8 " <>
                  cond do
                    @car_state.light_brightness > 70 -> "text-yellow-400"
                    @car_state.light_brightness > 30 -> "text-orange-400"
                    true -> "text-gray-400"
                  end
                } />
              </div>
              <div class="ml-5 w-0 flex-1">
                <dl>
                  <dt class="text-sm font-medium text-gray-500 truncate">灯光亮度</dt>
                  <dd class="text-lg font-medium text-gray-900">
                    {@car_state.light_brightness}%
                    <span class="text-sm text-gray-500 ml-1">/ 100%</span>
                  </dd>
                </dl>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end
end

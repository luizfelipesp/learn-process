defmodule ConcurrencyVsParallelism.LearnAboutTasks do
  def main do
    task = Task.async(&heavy_work/0)

    light_work()
    light_work()
    light_work()
    light_work()
    light_work()
    light_work()
    # Task await, waiting task done to stop process.
    Task.await(task)
  end

  defp heavy_work do
    :timer.sleep(5000)

    IO.inspect("Heavy Work")
  end

  defp light_work do
    :timer.sleep(500)
    IO.inspect("Light Work")
  end
end

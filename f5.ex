defmodule Greeter do
  @moduledoc """
  A simple module demonstrating basic Elixir syntax.
  """

  # Public function with pattern matching
  def greet(%{name: name, role: "admin"}) do
    "Welcome back, Admin #{name}!"
  end

  def greet(%{name: name}) do
    "Hello, #{name}!"
  end

  # Public function using the pipe operator (|>)
  def process_numbers(numbers) do
    numbers
    |> Enum.filter(fn n -> rem(n, 2) == 0 end)
    |> Enum.map(fn n -> n * 10 end)
  end
end

# Example execution
user1 = %{name: "Alex", role: "admin"}
user2 = %{name: "Sam", role: "user"}

IO.puts(Greeter.greet(user1))
IO.puts(Greeter.greet(user2))

result = Greeter.process_numbers([1, 2, 3, 4, 5])
IO.inspect(result, label: "Processed Even Numbers")

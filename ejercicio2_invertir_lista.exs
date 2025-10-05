defmodule Invertir_lista do
  # Caso base 1: lista vacía
  def invertir([]), do: []
  # Caso base 2: lista de un solo elemento
  def invertir([x]), do: [x]
  # Caso base 3: dos elementos
  def invertir([x, y]), do: [y, x]

  def invertir([x | xs]) do
    invertir(xs) ++ [x]
  end
end

IO.inspect(Ejercicio2.invertir([1, 2, 3, 4]))

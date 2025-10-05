defmodule Suma_matriz do
  # Caso base 1: matriz vacía
  def suma_matriz([]), do: 0
  # Caso base 2: una fila vacía
  def suma_matriz([[]]), do: 0
  # Caso base 3: una sola celda
  def suma_matriz([[x]]), do: x

  def suma_matriz([fila | resto]) do
    suma_fila(fila) + suma_matriz(resto)
  end

  def suma_fila([]), do: 0
  def suma_fila([x | xs]), do: x + suma_fila(xs)
end

IO.puts("Suma total: #{Ejercicio3.suma_matriz([[1, 2], [3, 4], [5, 6]])}")

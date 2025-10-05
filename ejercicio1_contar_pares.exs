defmodule Contar_Pares do
  # Caso base 1: lista vacía
  def contar_pares([]), do: 0
  # Caso base 2: un elemento par
  def contar_pares([x]) when rem(x, 2) == 0, do: 1
  # Caso base 3: un elemento impar
  def contar_pares([x]) when rem(x, 2) != 0, do: 0

  def contar_pares([x | xs]) do
    if rem(x, 2) == 0 do
      1 + contar_pares(xs)
    else
      contar_pares(xs)
    end
  end
end

IO.puts("Pares: #{Ejercicio1.contar_pares([3, 4, 6, 7, 8])}")

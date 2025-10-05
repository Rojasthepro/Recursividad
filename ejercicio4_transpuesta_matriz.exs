defmodule Transpuesta_matriz do
  # Caso base 1: matriz vacía
  def transpuesta([]), do: []
  # Caso base 2: filas vacías
  def transpuesta([[] | _]), do: []
  # Caso base 3: un solo elemento
  def transpuesta([[x]]), do: [[x]]

  def transpuesta(matriz) do
    [primera_columna(matriz) | transpuesta(resto_columnas(matriz))]
  end

  def primera_columna([]), do: []
  def primera_columna([[x | _] | xs]), do: [x | primera_columna(xs)]

  def resto_columnas([]), do: []
  def resto_columnas([[_ | xs] | filas]), do: [xs | resto_columnas(filas)]
end

IO.inspect(Ejercicio4.transpuesta([[1, 2, 3], [4, 5, 6], [7, 8, 9]]))

defmodule Suma_Objetivo do
  # Caso base 1: sin números
  def suma_objetivo([], _objetivo), do: false

  # Caso base 2: objetivo alcanzado
  def suma_objetivo(_, 0), do: true

  # Caso base 3: elemento igual al objetivo
  def suma_objetivo([x | _], objetivo) when x == objetivo, do: true

  def suma_objetivo([x | xs], objetivo) do
    suma_objetivo(xs, objetivo) || suma_objetivo(xs, objetivo - x)
  end
end

IO.puts("¿Existe suma 10? #{Ejercicio5.suma_objetivo([2, 4, 6, 8], 10)}")
IO.puts("¿Existe suma 7? #{Ejercicio5.suma_objetivo([1, 3, 5], 7)}")
IO.puts("¿Existe suma 11? #{Ejercicio5.suma_objetivo([1, 3, 5], 11)}")

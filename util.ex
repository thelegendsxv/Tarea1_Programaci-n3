defmodule Util do
  def mostrar_mensaje(mensaje) do
    System.cmd("java", ["Mensaje.java", mensaje])
  end

def ingresar(mensaje,:texto) do
# Llama al programa Java para ingresar texto y capturar la entrada
  case System.cmd("java", ["-cp", ".", "EjercicioJava.java","input", mensaje]) do
    {output, 0} ->
    IO.puts("Texto ingresado correctamente.")
    IO.puts("Entrada: #{output}")
    String.trim(output) # Retorna la entrada sin espacios extra
    {error, code} ->
    IO.puts("Error al ingresar el texto. Código: #{code}")
    IO.puts("Detalles: #{error}")
    nil
  end
end

def ingresar(mensaje, :numero) do
    case System.cmd("java", ["-cp", ".", "EjercicioJava", "input", mensaje]) do
      {output, 0} ->
        palabra = String.trim(output)
        cantidad = String.length(palabra) # Cuenta la cantidad de letras
        IO.puts("Texto ingresado: #{palabra}")
        IO.puts("Cantidad de letras: #{cantidad}")
        cantidad

      {error, code} ->
        IO.puts("Error al ingresar el número. Código: #{code}")
        IO.puts("Detalles: #{error}")
        nil
    end
  end
end

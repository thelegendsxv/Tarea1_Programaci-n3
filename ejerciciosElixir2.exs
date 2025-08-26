Code.require_file("util.ex")

# Pedir palabra desde Java
palabra = Util.ingresar("Digite una palabra:", :texto)

# Calcular longitud
longitud = String.length(palabra)

# Enviar a Java
Util.mostrar_mensaje("La palabra '#{palabra}' tiene #{longitud} letras.")

Code.require_file("util.ex")

# Pedir un mensaje desde Java
mensaje = Util.ingresar("Ingrese un mensaje:", :texto)

# Convertir a mayúsculas
respuesta = String.upcase(mensaje)

# Mandar a mostrar el resultado en Java
Util.mostrar_mensaje(respuesta)

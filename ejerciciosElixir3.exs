Code.require_file("util.ex")

# Capturar datos desde Java
nombre = Util.ingresar("Ingrese el nombre del empleado:", :texto)
horas_str = Util.ingresar("Ingrese las horas trabajadas:", :texto)
valor_str = Util.ingresar("Ingrese el valor por hora:", :texto)

# Convertir a números
{horas, _} = Integer.parse(horas_str)
{valor, _} = Integer.parse(valor_str)

# Calcular salario
if horas > 160 do
  extras = horas - 160
  salario_base = 160 * valor
  salario_extras = extras * valor * 1.25
  salario = salario_base + salario_extras
  mensaje = "El salario neto de #{nombre} es $#{salario}"
  Util.mostrar_mensaje(mensaje)
else
  salario = horas * valor
  mensaje = "El salario neto de #{nombre} es $#{salario}"
  Util.mostrar_mensaje(mensaje)
end

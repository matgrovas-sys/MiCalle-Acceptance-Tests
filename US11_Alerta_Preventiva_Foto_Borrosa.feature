Feature: Alerta preventiva IA ante foto borrosa o inválida
  Como ciudadano joven
  Quiero que la aplicación me avise al instante si mi fotografía está borrosa o no muestra un daño vial válido
  Para que pueda tomar otra foto clara antes de enviar el reporte

  Scenario Outline: La aplicación rechaza una fotografía que no corresponde a infraestructura pública
    Given que el ciudadano ha tomado una fotografía de <contenido> desde el módulo de reporte de MiCalle
    When el modelo de visión computacional detecta que la imagen no muestra ningún elemento de la vía pública
    Then la aplicación bloquea el avance hacia el envío del reporte
    And la aplicación muestra el mensaje "<mensaje>"

    Examples:
      | contenido             | mensaje                                                                |
      | Documento en una mesa | La imagen no muestra una avería urbana, por favor toma una foto válida |
      | Plato de comida       | La imagen no muestra una avería urbana, por favor toma una foto válida |

  Scenario Outline: La aplicación solicita repetir la captura cuando detecta una imagen desenfocada
    Given que el ciudadano captura una fotografía de <contenido> en movimiento con alto nivel de desenfoque
    When el verificador de calidad visual evalúa la nitidez de la imagen
    Then la aplicación muestra la alerta "<mensaje>"
    And la aplicación habilita el botón directo para <accion>

    Examples:
      | contenido   | mensaje                 | accion                             |
      | un bache    | Foto borrosa detectada  | capturar una nueva fotografía     |
      | una luminaria | Foto borrosa detectada | capturar una nueva fotografía    |

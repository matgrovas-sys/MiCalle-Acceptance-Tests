Feature: Consulta de nivel de reputación cívica vecinal
  Como ciudadano registrado con DNI
  Quiero visualizar en mi perfil mi puntaje de reputación cívica acumulado por emitir reportes verídicos
  Para que mis denuncias mantengan credibilidad en la plataforma

  Scenario Outline: El ciudadano consulta su puntaje tras un reporte válido
    Given que el ciudadano cuenta con un reporte verificado de <tipo_reporte> que ha pasado al estado "En Evaluación"
    When el ciudadano ingresa a la sección "Mi Perfil Cívico" de la aplicación
    Then el sistema muestra el puntaje actual de reputación cívica, que <resultado>
    And el sistema muestra la insignia de confiabilidad activa de su cuenta

    Examples:
      | tipo_reporte | resultado                                              |
      | bache        | incluye los puntos obtenidos por el reporte válido    |
      | luminaria    | incluye los puntos obtenidos por el reporte válido    |

  Scenario Outline: El sistema reduce la reputación ante rechazos reiterados
    Given que una cuenta ciudadana acumula <rechazos>
    When el sistema actualiza el cálculo de reputación cívica del usuario
    Then la plataforma <variacion>
    And la aplicación muestra <indicador>

    Examples:
      | rechazos                                         | variacion                                                        | indicador                                                       |
      | tres rechazos consecutivos por fotografías falsas | reduce el puntaje de reputación respecto al puntaje anterior | una advertencia de suspensión temporal en caso de reincidencia |
      | tres rechazos consecutivos por spam               | reduce el puntaje de reputación respecto al puntaje anterior | una advertencia de suspensión temporal en caso de reincidencia |

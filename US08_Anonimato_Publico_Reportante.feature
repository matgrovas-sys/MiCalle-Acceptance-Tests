Feature: Anonimato público del ciudadano reportante
  Como vecina de zona deteriorada
  Quiero que mi nombre se mantenga oculto frente a otros usuarios al emitir un reporte
  Para que mi privacidad quede protegida ante terceros

  Scenario: La ficha pública del reporte muestra la incidencia como vecino verificado anónimo
    Given que la vecina ha emitido un reporte de avería con su cuenta validada con DNI
    When otro ciudadano selecciona ese reporte dentro del mapa público del distrito
    Then la aplicación muestra la etiqueta "Reportado por: Vecino Verificado"
    And la aplicación oculta los nombres, apellidos y número de DNI de la vecina

  Scenario: La pantalla de registro presenta el aviso de anonimato antes de validar el DNI
    Given que la vecina ingresa por primera vez a la pantalla de registro con DNI
    When la aplicación carga el formulario de verificación de identidad
    Then el sistema despliega un recuadro informativo indicando que su nombre jamás será visible para otros vecinos

Ejemplos:
    | contexto                                           | accion                                 | contenido                                       | proteccion                       |
    | Reporte de bache emitido con cuenta verificada     | Otro vecino abre el reporte en el mapa | Reportado por: Vecino Verificado                | Ocultar nombres, apellidos y DNI |
    | Reporte de luminaria emitido con cuenta verificada | Otro vecino abre el reporte en el mapa | Reportado por: Vecino Verificado                | Ocultar nombres, apellidos y DNI |
    | Primer registro con DNI en San Martín de Porres    | Cargar formulario de verificación      | Tu nombre jamás será visible para otros vecinos | Aviso previo a validar el DNI    |
    | Primer registro con DNI en La Victoria             | Cargar formulario de verificación      | Tu nombre jamás será visible para otros vecinos | Aviso previo a validar el DNI    |

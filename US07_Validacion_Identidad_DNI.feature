Feature: Validación única de identidad con DNI/RENIEC
  Como comerciante local
  Quiero validar mi identidad por única vez ingresando mi número de DNI contra RENIEC
  Para que mis reclamos tengan validez formal sin acudir presencialmente al municipio

  Scenario: El comerciante valida su cuenta por única vez con un número de DNI válido
    Given que el comerciante abre por primera vez la pantalla de registro en MiCalle
    When el comerciante ingresa sus 8 dígitos de DNI junto con su dígito verificador
    And el comerciante presiona el botón "Validar con RENIEC"
    Then el sistema comprueba la existencia del documento en el padrón de RENIEC
    And el sistema activa de forma permanente la cuenta verificada del comerciante

  Scenario: El sistema rechaza un número de DNI inexistente durante el registro
    Given que el ciudadano se encuentra en la pantalla "Validación de Identidad"
    When el ciudadano introduce un número de 8 dígitos que no figura en RENIEC
    And el ciudadano presiona el botón "Validar con RENIEC"
    Then el sistema muestra el mensaje "El DNI ingresado no es válido"
    And el sistema mantiene deshabilitada la opción de emitir reportes

Ejemplos:
    | dni      | dv | padron      | resultado                                        | emision       |
    | 11111111 | 1  | Existente   | Activar de forma permanente la cuenta verificada | Habilitada    |
    | 22222222 | 2  | Existente   | Activar de forma permanente la cuenta verificada | Habilitada    |
    | 33333333 | 3  | Inexistente | Mostrar El DNI ingresado no es válido            | Deshabilitada |
    | 44444444 | 4  | Inexistente | Mostrar El DNI ingresado no es válido            | Deshabilitada |

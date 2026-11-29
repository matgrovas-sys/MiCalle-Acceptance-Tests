Feature: Cálculo automático de severidad con IA
  Como vecina de zona deteriorada
  Quiero que el motor de visión computacional asigne automáticamente el nivel de gravedad del daño en mi foto
  Para que se prioricen los huecos y buzones peligrosos de mi calle

  Scenario Outline: El sistema asigna la severidad correspondiente al daño
    Given que el ciudadano adjunta una fotografía de <desperfecto>
    When el motor de visión computacional analiza las dimensiones y el riesgo peatonal del daño
    Then el sistema asigna automáticamente el nivel "Severidad <nivel>" al ticket
    And el sistema <resultado> en la ficha del reporte

    Examples:
      | desperfecto                                         | nivel | resultado                                  |
      | un buzón sin tapa                                   | Alta  | muestra un distintivo de alerta roja       |
      | un bache profundo                                   | Alta  | muestra un distintivo de alerta roja       |
      | una grieta menor de vereda       | Media o Baja según corresponda | informa el nivel de urgencia asignado |
      | una grieta superficial de vereda | Media o Baja según corresponda | informa el nivel de urgencia asignado |

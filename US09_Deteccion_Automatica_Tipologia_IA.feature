Feature: Detección automática de tipología con IA
  Como ciudadano joven
  Quiero que el motor de Inteligencia Artificial reconozca automáticamente el tipo de avería en mi fotografía
  Para que el llenado del reporte sea más rápido y sencillo

  Scenario: El motor de inteligencia artificial identifica automáticamente el tipo de daño en la foto
    Given que el ciudadano ha capturado una fotografía nítida de una avería urbana desde la aplicación
    When el sistema procesa la imagen mediante el modelo de visión computacional
    Then la plataforma selecciona automáticamente la categoría detectada entre bache, luminaria, semáforo, fuga o buzón
    And la plataforma muestra en pantalla la etiqueta de la categoría reconocida

  Scenario: El sistema solicita confirmación cuando la imagen presenta baja confianza de clasificación
    Given que el ciudadano adjunta una fotografía tomada en condiciones de poca iluminación
    When el modelo de visión computacional obtiene un porcentaje de certeza inferior al 70%
    Then la aplicación muestra las dos categorías más probables en pantalla
    And la aplicación solicita al ciudadano tocar una opción para confirmar

Ejemplos:
    | foto                     | certeza | categorias             | respuesta                                                        |
    | Nítida de bache          | 94      | Bache                  | Seleccionar automáticamente Bache y mostrar su etiqueta          |
    | Nítida de luminaria      | 89      | Luminaria              | Seleccionar automáticamente Luminaria y mostrar su etiqueta      |
    | Nítida de semáforo       | 80      | Semáforo               | Seleccionar automáticamente Semáforo y mostrar su etiqueta       |
    | Nítida de fuga de agua   | 87      | Fuga de agua           | Seleccionar automáticamente Fuga de agua y mostrar su etiqueta   |
    | Nítida de buzón sin tapa | 92      | Buzón sin tapa         | Seleccionar automáticamente Buzón sin tapa y mostrar su etiqueta |
    | Bache con poca luz       | 69      | Bache / Buzón sin tapa | Mostrar ambas opciones y solicitar confirmación con un toque     |
    | Luminaria con poca luz   | 50      | Luminaria / Semáforo   | Mostrar ambas opciones y solicitar confirmación con un toque     |
    | Fuga con poca luz        | 20      | Fuga de agua / Bache   | Mostrar ambas opciones y solicitar confirmación con un toque     |


    

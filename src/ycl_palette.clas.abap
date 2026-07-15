CLASS ycl_palette DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    DATA palette_id TYPE string.
    DATA artikel TYPE string.
    DATA menge TYPE int4.
    DATA gewicht TYPE decfloat16.
    DATA zone TYPE string.

    METHODS set_data
      IMPORTING iv_id TYPE string
                iv_artikel TYPE string
                iv_menge TYPE int4
                iv_gewicht TYPE decfloat16
      RAISING   ycx_palette_error.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS ycl_palette IMPLEMENTATION.

  METHOD set_data.
    IF iv_id IS INITIAL.
      RAISE EXCEPTION TYPE ycx_palette_error
        EXPORTING
          iv_error_message = 'FEHLER: Palette ID darf nicht leer sein'.
    ENDIF.

    IF iv_gewicht <= 0.
      RAISE EXCEPTION TYPE ycx_palette_error
        EXPORTING
          iv_error_message = 'FEHLER: Gewicht muss groesser als 0 sein'.
    ENDIF.

    palette_id = iv_id.
    artikel = iv_artikel.
    menge = iv_menge.
    gewicht = iv_gewicht.
  ENDMETHOD.

ENDCLASS.

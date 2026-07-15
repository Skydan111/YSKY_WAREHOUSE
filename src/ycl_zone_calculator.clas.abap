CLASS ycl_zone_calculator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS-METHODS get_zone
      IMPORTING iv_gewicht TYPE decfloat16
      RETURNING VALUE(rv_zone) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.


CLASS ycl_zone_calculator IMPLEMENTATION.

  METHOD get_zone.
    IF iv_gewicht > 1000.
      rv_zone = 'Schwerlastzone'.
    ELSEIF iv_gewicht > 500.
      rv_zone = 'Normalzone'.
    ELSE.
      rv_zone = 'Leichtzone'.
    ENDIF.
  ENDMETHOD.
ENDCLASS.

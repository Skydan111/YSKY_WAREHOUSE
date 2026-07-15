CLASS ycl_warehouse_manager DEFINITION
  PUBLIC
  FINAL
  INHERITING FROM cl_xco_cp_adt_simple_classrun
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS main REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ycl_warehouse_manager IMPLEMENTATION.
    METHOD main.
        DATA lo_palette TYPE REF TO ycl_palette.
        DATA lv_zone TYPE string.
        DATA lt_paletten TYPE TABLE OF REF TO ycl_palette.

        CREATE OBJECT lo_palette.

        TRY.
            lo_palette->set_data(
                EXPORTING
                    iv_id = 'PAL-2024-001'
                    iv_artikel = 'Mineralwasser'
                    iv_menge = 48
                    iv_gewicht = '840.5' ).

            lv_zone = ycl_zone_calculator=>get_zone( lo_palette->gewicht ).
            lo_palette->zone = lv_zone.
            APPEND lo_palette TO lt_paletten.

        CATCH ycx_palette_error INTO DATA(lx_error1).
            out->write( lx_error1->error_message ).
        ENDTRY.

        CLEAR lo_palette.

        CREATE OBJECT lo_palette.

        TRY.
            lo_palette->set_data(
                EXPORTING
                    iv_id = 'PAL-2024-002'
                    iv_artikel = 'Coca-Cola'
                    iv_menge = 45
                    iv_gewicht = '378.3' ).

            lv_zone = ycl_zone_calculator=>get_zone( lo_palette->gewicht ).
            lo_palette->zone = lv_zone.
            APPEND lo_palette TO lt_paletten.

        CATCH ycx_palette_error INTO DATA(lx_error2).
            out->write( lx_error2->error_message ).
        ENDTRY.

        CLEAR lo_palette.

        CREATE OBJECT lo_palette.

        TRY.
            lo_palette->set_data(
                EXPORTING
                    iv_id = 'PAL-2024-003'
                    iv_artikel = 'Fanta'
                    iv_menge = 23
                    iv_gewicht = '-840.5' ).

            lv_zone = ycl_zone_calculator=>get_zone( lo_palette->gewicht ).
            lo_palette->zone = lv_zone.
            APPEND lo_palette TO lt_paletten.

        CATCH ycx_palette_error INTO DATA(lx_error3).
            out->write( lx_error3->error_message ).
        ENDTRY.

        CLEAR lo_palette.

        CREATE OBJECT lo_palette.

        TRY.
            lo_palette->set_data(
                EXPORTING
                    iv_id = ''
                    iv_artikel = 'Mineralwasser'
                    iv_menge = 48
                    iv_gewicht = '840.5' ).

            lv_zone = ycl_zone_calculator=>get_zone( lo_palette->gewicht ).
            lo_palette->zone = lv_zone.
            APPEND lo_palette TO lt_paletten.

        CATCH ycx_palette_error INTO DATA(lx_error4).
            out->write( lx_error4->error_message ).
        ENDTRY.

        CLEAR lo_palette.

        LOOP AT lt_paletten INTO lo_palette.
            out->write( lo_palette->palette_id ).
            out->write( lo_palette->artikel ).
            out->write( lo_palette->gewicht ).
            out->write( lo_palette->menge ).
            out->write( lo_palette->zone ).
        ENDLOOP.
    ENDMETHOD.
ENDCLASS.

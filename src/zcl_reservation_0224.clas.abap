CLASS zcl_reservation_0224 DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES : BEGIN OF str,

              product                        TYPE i_materialdocumentitem_2-material,
              matlcomprequirementdate        TYPE string,
              plant                          TYPE i_materialdocumentitem_2-plant,
              goodsmovementisallowed         TYPE string,
              storagelocation                TYPE i_materialdocumentitem_2-storagelocation,
              batch                          TYPE i_materialdocumentitem_2-batch,
              valuationtype                  TYPE string,
              debitcreditcode                TYPE i_materialdocumentitem_2-debitcreditcode,
              glaccount                      TYPE i_materialdocumentitem_2-glaccount,
              resvnaccountisenteredmanually  TYPE string,
              entryunit                      TYPE i_materialdocumentitem_2-entryunit,
              reservationitemisfinallyissued TYPE string,
              reservationitmismarkedfordeltn TYPE string,
              resvnitmrequiredqtyinentryunit TYPE i_materialdocumentitem_2-quantityinentryunit,
              goodsrecipientname             TYPE i_materialdocumentitem_2-goodsrecipientname,
              unloadingpointname             TYPE i_materialdocumentitem_2-unloadingpointname,
              remark                         TYPE string,


            END OF str.


    CLASS-DATA : tab1  TYPE TABLE OF str .

    TYPES : BEGIN OF ty,
              goodsmovementtype            TYPE i_materialdocumentitem_2-goodsmovementtype,
              issuingorreceivingplant      TYPE i_materialdocumentitem_2-issuingorreceivingplant,
              issuingorreceivingstorageloc TYPE i_materialdocumentitem_2-issuingorreceivingstorageloc,
              reservationdate              TYPE string,
              ischeckedagainstfactorycal   TYPE string,
              wbselement                   TYPE char25,
              orderid                      TYPE i_materialdocumentitem_2-orderid,
              model                        TYPE string,
              supplier                     TYPE string,
              toplant                      TYPE i_materialdocumentitem_2-plant,
              costcenter                   TYPE i_costcentertext-costcenter,
              _reservationdocumentitem     LIKE  tab1,
              assetnumber                  TYPE i_reservationdocumenttp-AssetNumber,
              HeaderWbsInput      TYPE char25,
            END OF ty.

    CLASS-DATA respo TYPE ty .

    INTERFACES  : if_http_service_extension .
  PROTECTED SECTION.

  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RESERVATION_0224 IMPLEMENTATION.


  METHOD if_http_service_extension~handle_request.

    DATA(req) = request->get_form_fields(  ).
    response->set_header_field( i_name = 'Access-Control-Allow-Origin' i_value = '*' ).
    response->set_header_field( i_name = 'Access-Control-Allow-Credentials' i_value = 'true' ).

    DATA(body) = request->get_text(  ) .

    DATA message11 TYPE string .

    xco_cp_json=>data->from_string( body )->write_to( REF #( respo ) ).

    respo-costcenter = |{ respo-costcenter ALPHA = IN }|.
    LOOP AT respo-_reservationdocumentitem ASSIGNING FIELD-SYMBOL(<fs12>).

*   zcl_mm_migo_http=>get_mat( mat = CONV #( <fs12>-product ) ) .
      IF respo-goodsmovementtype = '301' .
        SELECT SINGLE product,
               storagelocation
          FROM i_productstoragelocationbasic WITH PRIVILEGED ACCESS AS a
          WHERE storagelocation = @respo-issuingorreceivingstorageloc
            AND plant           = @respo-toplant
            AND product         = @( zres_material_stock_class=>get_mat( mat = CONV #( <fs12>-product ) ) )
          INTO  @DATA(data1).
        IF sy-subrc <> 0.
          message11 = |{ <fs12>-product } not extended at Location { respo-issuingorreceivingstorageloc } |  .
          EXIT .
        ENDIF .
      ELSEIF  respo-goodsmovementtype = '311'.
        SELECT SINGLE product,
               storagelocation
          FROM i_productstoragelocationbasic WITH PRIVILEGED ACCESS AS a
          WHERE storagelocation = @respo-issuingorreceivingstorageloc
            AND plant           = @<fs12>-plant
            AND product         = @( zres_material_stock_class=>get_mat( mat = CONV #( <fs12>-product ) ) )
          INTO  @data1.
        IF sy-subrc <> 0.
          message11 = |{ <fs12>-product } not extended at Location { respo-issuingorreceivingstorageloc } |  .
          EXIT .
        ENDIF .
      ENDIF.

      SELECT SINGLE product,
             storagelocation
        FROM i_productstoragelocationbasic WITH PRIVILEGED ACCESS AS a
        WHERE storagelocation = @<fs12>-storagelocation
          AND plant           = @<fs12>-plant
          AND product         = @( zres_material_stock_class=>get_mat( mat = CONV #( <fs12>-product ) ) )
        INTO    @DATA(data11).
      IF sy-subrc <> 0 .
        message11 = |{ <fs12>-product } not extended at Location { <fs12>-storagelocation } |  .
        EXIT .
      ENDIF .


      CASE <fs12>-entryunit.
        WHEN 'PC'.
          <fs12>-entryunit = 'ST'.
        WHEN 'NO'.
          <fs12>-entryunit =  'ZNO'.
        WHEN 'BOX'.
          <fs12>-entryunit =  'ZBX'.
        WHEN 'BAL'.
          <fs12>-entryunit =  'ZBL'.
        WHEN 'CND'.
          <fs12>-entryunit =  'ZCA'.
        WHEN 'CFT'.
          <fs12>-entryunit =  'ZCF'.
        WHEN 'KCN'.
          <fs12>-entryunit =  'ZCN'.
        WHEN 'CUF'.
          <fs12>-entryunit =  'ZCU'.
        WHEN 'FET'.
          <fs12>-entryunit =  'ZFT'.
        WHEN 'KBL'.
          <fs12>-entryunit =  'ZKB'.
        WHEN 'LTR'.
          <fs12>-entryunit =  'ZLT'.
        WHEN 'KMA'.
          <fs12>-entryunit =  'ZMA'.
        WHEN 'MTR'.
          <fs12>-entryunit =  'ZMR'.
        WHEN 'MTN'.
          <fs12>-entryunit =  'ZMT'.
        WHEN 'RFT'.
          <fs12>-entryunit =  'ZRF'.
        WHEN 'RUM'.
          <fs12>-entryunit =  'ZRU'.
        WHEN 'SFT'.
          <fs12>-entryunit =  'ZSF'.
        WHEN 'SM'.
          <fs12>-entryunit =  'ZSM'.
        WHEN 'SET'.
          <fs12>-entryunit =  'ZST'.
*          <fs12>-entryunit =  'SMT'.
        WHEN 'PAC'.
          <fs12>-entryunit = 'PAK'.
           WHEN 'SMT'.
          <fs12>-entryunit = 'ZSM'.
      ENDCASE.

    ENDLOOP.


    IF message11 IS INITIAL .
      IF respo-goodsmovementtype = '311'.

        MODIFY ENTITIES OF i_reservationdocumenttp
               ENTITY reservationdocument
               CREATE FROM VALUE #(
                   ( %cid                                  = 'CID_001'
                     goodsmovementtype                     = respo-goodsmovementtype
                     issuingorreceivingplant               = respo-issuingorreceivingplant
                     issuingorreceivingstorageloc          = respo-issuingorreceivingstorageloc
                     reservationdate                       = respo-reservationdate+0(4) && respo-reservationdate+5(2) && respo-reservationdate+8(2)
                     resvnverificationcompanycode          = '1000'
                     ischeckedagainstfactorycal            = abap_true
                     %control-goodsmovementtype            = cl_abap_behv=>flag_changed
                     %control-reservationdate              = cl_abap_behv=>flag_changed
                     %control-issuingorreceivingstorageloc = cl_abap_behv=>flag_changed
                     %control-issuingorreceivingplant      = cl_abap_behv=>flag_changed
                     %control-resvnverificationcompanycode = cl_abap_behv=>flag_changed
                     %control-ischeckedagainstfactorycal   = cl_abap_behv=>flag_changed ) )
               ENTITY reservationdocument
               CREATE BY \_reservationdocumentitemtp
               FROM VALUE #(
                   ( %cid_ref = 'CID_001'
                     %target  = VALUE #(
                         FOR any IN respo-_reservationdocumentitem INDEX INTO i
                         ( %cid                                    = |CID_ITM_00{ i }|
                           plant                                   = any-plant
                           product                                 = zres_material_stock_class=>get_mat(
                                                                         mat = CONV #( any-product ) )
                           storagelocation                         = any-storagelocation
                           resvnitmrequiredqtyinentryunit          = any-resvnitmrequiredqtyinentryunit
                           matlcomprequirementdate                 = any-matlcomprequirementdate+0(4) && any-matlcomprequirementdate+5(2) && any-matlcomprequirementdate+8(2)
                           goodsmovementisallowed                  = abap_true
                           batch                                   = any-batch
                           entryunit                               = any-entryunit
*                        GoodsRecipientName                      = respo-model
                           goodsrecipientname                      = SWITCH #( any-goodsrecipientname
                                                                               WHEN  ' '
                                                                               THEN respo-model
                                                                        ELSE   any-goodsrecipientname     )
                           unloadingpointname                      = respo-supplier


                           reservationitemtext                     =  any-remark
                           %control-plant                          = cl_abap_behv=>flag_changed
                           %control-product                        = cl_abap_behv=>flag_changed
                           %control-storagelocation                = cl_abap_behv=>flag_changed
                           %control-resvnitmrequiredqtyinentryunit = cl_abap_behv=>flag_changed
                           %control-entryunit                      = cl_abap_behv=>flag_changed
                           %control-goodsmovementisallowed         = cl_abap_behv=>flag_changed
                           %control-batch                          = cl_abap_behv=>flag_changed
                           %control-goodsrecipientname             = cl_abap_behv=>flag_changed
                           %control-reservationitemtext            = cl_abap_behv=>flag_changed
                           %control-unloadingpointname             = cl_abap_behv=>flag_changed
                           ) ) ) )
               MAPPED   DATA(ls_create_mapped)
               FAILED   DATA(ls_create_failed)
               REPORTED DATA(ls_create_reported).
        COMMIT ENTITIES BEGIN RESPONSE OF i_reservationdocumenttp
               FAILED DATA(commit_failed)
               REPORTED DATA(commit_reported).
        COMMIT ENTITIES END.
        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
          DATA:message1 TYPE string.
          LOOP AT commit_reported-reservationdocumentitem INTO DATA(w1).
            IF w1-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w1-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
        ENDIF .

        IF commit_reported-reservationdocument IS NOT INITIAL.
          LOOP AT commit_reported-reservationdocument INTO DATA(w2).
            IF w2-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w2-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
        ENDIF.

*        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
*        ENDIF .
*
*        IF commit_reported-reservationdocument IS NOT INITIAL.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
*        ENDIF.


      ELSEIF respo-goodsmovementtype = '301'.

        MODIFY ENTITIES OF i_reservationdocumenttp
         ENTITY reservationdocument
         CREATE FROM VALUE #(
             ( %cid                                  = 'CID_001'
               goodsmovementtype                     = respo-goodsmovementtype
               issuingorreceivingplant               = respo-toplant
               issuingorreceivingstorageloc          = respo-issuingorreceivingstorageloc
               reservationdate                       = respo-reservationdate+0(4) && respo-reservationdate+5(2) && respo-reservationdate+8(2)
               resvnverificationcompanycode          = '1000'
               ischeckedagainstfactorycal            = abap_true
               %control-goodsmovementtype            = cl_abap_behv=>flag_changed
               %control-reservationdate              = cl_abap_behv=>flag_changed
               %control-issuingorreceivingstorageloc = cl_abap_behv=>flag_changed
               %control-issuingorreceivingplant      = cl_abap_behv=>flag_changed
               %control-resvnverificationcompanycode = cl_abap_behv=>flag_changed
               %control-ischeckedagainstfactorycal   = cl_abap_behv=>flag_changed ) )
         ENTITY reservationdocument
         CREATE BY \_reservationdocumentitemtp
         FROM VALUE #(
             ( %cid_ref = 'CID_001'
               %target  = VALUE #(
                   FOR any IN respo-_reservationdocumentitem INDEX INTO i
                   ( %cid                                    = |CID_ITM_00{ i }|
                     plant                                   = any-plant
                     product                                 = zres_material_stock_class=>get_mat(
                                                                   mat = CONV #( any-product ) )
                     storagelocation                         = any-storagelocation
                     resvnitmrequiredqtyinentryunit          = any-resvnitmrequiredqtyinentryunit
                     matlcomprequirementdate                 = any-matlcomprequirementdate+0(4) && any-matlcomprequirementdate+5(2) && any-matlcomprequirementdate+8(2)
                     goodsmovementisallowed                  = abap_true
                     batch                                   = any-batch
                     entryunit                               = any-entryunit
                     goodsrecipientname                      = SWITCH #( any-goodsrecipientname
                                                                         WHEN  ' '
                                                                         THEN respo-model
                                                                  ELSE   any-goodsrecipientname     )
                     unloadingpointname                      = respo-supplier
                     reservationitemtext                     = any-remark
                     %control-plant                          = cl_abap_behv=>flag_changed
                     %control-product                        = cl_abap_behv=>flag_changed
                     %control-storagelocation                = cl_abap_behv=>flag_changed
                     %control-resvnitmrequiredqtyinentryunit = cl_abap_behv=>flag_changed
                     %control-entryunit                      = cl_abap_behv=>flag_changed
                     %control-goodsmovementisallowed         = cl_abap_behv=>flag_changed
                     %control-batch                          = cl_abap_behv=>flag_changed
                     %control-goodsrecipientname             = cl_abap_behv=>flag_changed
                     %control-reservationitemtext            = cl_abap_behv=>flag_changed
                     %control-unloadingpointname             = cl_abap_behv=>flag_changed
                     ) ) ) )
         MAPPED   ls_create_mapped
         FAILED   ls_create_failed
         REPORTED ls_create_reported.
        COMMIT ENTITIES BEGIN RESPONSE OF i_reservationdocumenttp
               FAILED commit_failed
               REPORTED commit_reported.
        COMMIT ENTITIES END.


        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
          LOOP AT commit_reported-reservationdocumentitem INTO w1.
            IF w1-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w1-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
        ENDIF .

        IF commit_reported-reservationdocument IS NOT INITIAL.
          LOOP AT commit_reported-reservationdocument INTO w2.
            IF w2-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w2-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
        ENDIF.

*        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
*        ENDIF .
*
*        IF commit_reported-reservationdocument IS NOT INITIAL.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
*        ENDIF.

      ELSEIF respo-goodsmovementtype = '221'.

SELECT SINGLE * FROM I_ActualPlanJournalEntryItem WITH PRIVILEGED ACCESS as a WHERE WBSElementExternalID = @respo-headerwbsinput
INTO @DATA(WBSEWEE) .

        MODIFY ENTITIES OF i_reservationdocumenttp
         ENTITY reservationdocument
         CREATE FROM VALUE #(
             ( %cid                                  = 'CID_001'
               goodsmovementtype                     = respo-goodsmovementtype
               reservationdate                       = respo-reservationdate+0(4) && respo-reservationdate+5(2) && respo-reservationdate+8(2)
               resvnverificationcompanycode          = '1000'
               WBSElementInternalID                  = WBSEWEE-WBSElementInternalID
               ischeckedagainstfactorycal            = abap_true
               %control-goodsmovementtype            = cl_abap_behv=>flag_changed
               %control-reservationdate              = cl_abap_behv=>flag_changed
               %control-resvnverificationcompanycode = cl_abap_behv=>flag_changed
               %control-WBSElementInternalID                   = cl_abap_behv=>flag_changed
               %control-ischeckedagainstfactorycal   = cl_abap_behv=>flag_changed
               )
              )
         ENTITY reservationdocument
         CREATE BY \_reservationdocumentitemtp
         FROM VALUE #(
             ( %cid_ref = 'CID_001'
               %target  = VALUE #(
                   FOR any IN respo-_reservationdocumentitem INDEX INTO i
                   ( %cid                                    = |CID_ITM_00{ i }|
                     plant                                   = any-plant
                     product                                 = zres_material_stock_class=>get_mat(
                                                                   mat = CONV #( any-product ) )
                     storagelocation                         = any-storagelocation
                     resvnitmrequiredqtyinentryunit          = any-resvnitmrequiredqtyinentryunit
                     matlcomprequirementdate                 = any-matlcomprequirementdate+0(4) && any-matlcomprequirementdate+5(2) && any-matlcomprequirementdate+8(2)
                     goodsmovementisallowed                  = abap_true
                     entryunit                               = any-entryunit
                     goodsrecipientname                      = SWITCH #( any-goodsrecipientname
                                                                         WHEN  ' '
                                                                         THEN respo-model
                                                                  ELSE   any-goodsrecipientname     )
                     unloadingpointname                      = respo-supplier
                     reservationitemtext                     = any-remark

                     %control-plant                          = cl_abap_behv=>flag_changed
                     %control-product                        = cl_abap_behv=>flag_changed
                     %control-storagelocation                = cl_abap_behv=>flag_changed
                     %control-resvnitmrequiredqtyinentryunit = cl_abap_behv=>flag_changed
                     %control-entryunit                      = cl_abap_behv=>flag_changed
                     %control-goodsmovementisallowed         = cl_abap_behv=>flag_changed
                     %control-goodsrecipientname             = cl_abap_behv=>flag_changed
                     %control-reservationitemtext            = cl_abap_behv=>flag_changed
                     %control-unloadingpointname             = cl_abap_behv=>flag_changed
                     ) ) ) )
         MAPPED   ls_create_mapped
         FAILED   ls_create_failed
         REPORTED ls_create_reported.
        COMMIT ENTITIES BEGIN RESPONSE OF i_reservationdocumenttp
               FAILED commit_failed
               REPORTED commit_reported.
        COMMIT ENTITIES END.



        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
          LOOP AT commit_reported-reservationdocumentitem INTO w1.
            IF w1-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w1-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
        ENDIF .

        IF commit_reported-reservationdocument IS NOT INITIAL.
          LOOP AT commit_reported-reservationdocument INTO w2.
            IF w2-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w2-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
        ENDIF.


 ELSEIF respo-goodsmovementtype = '201'.

        MODIFY ENTITIES OF i_reservationdocumenttp
         ENTITY reservationdocument
         CREATE FROM VALUE #(
             ( %cid                                  = 'CID_001'
               goodsmovementtype                     = respo-goodsmovementtype
               issuingorreceivingplant               = '' "respo-issuingorreceivingplant
               issuingorreceivingstorageloc          = '' " respo-issuingorreceivingstorageloc
               reservationdate                       = respo-reservationdate+0(4) && respo-reservationdate+5(2) && respo-reservationdate+8(2)
               resvnverificationcompanycode          = '1000'
               costcenter                            = respo-costcenter
               ischeckedagainstfactorycal            = abap_true
               %control-goodsmovementtype            = cl_abap_behv=>flag_changed
               %control-reservationdate              = cl_abap_behv=>flag_changed
*               %control-issuingorreceivingstorageloc = cl_abap_behv=>flag_changed
*               %control-issuingorreceivingplant      = cl_abap_behv=>flag_changed
               %control-resvnverificationcompanycode = cl_abap_behv=>flag_changed
               %control-costcenter                   = cl_abap_behv=>flag_changed
               %control-ischeckedagainstfactorycal   = cl_abap_behv=>flag_changed
               )
              )
         ENTITY reservationdocument
         CREATE BY \_reservationdocumentitemtp
         FROM VALUE #(
             ( %cid_ref = 'CID_001'
               %target  = VALUE #(
                   FOR any IN respo-_reservationdocumentitem INDEX INTO i
                   ( %cid                                    = |CID_ITM_00{ i }|
                     plant                                   = any-plant
                     product                                 = zres_material_stock_class=>get_mat(
                                                                   mat = CONV #( any-product ) )
                     storagelocation                         = any-storagelocation
                     resvnitmrequiredqtyinentryunit          = any-resvnitmrequiredqtyinentryunit
                     matlcomprequirementdate                 = any-matlcomprequirementdate+0(4) && any-matlcomprequirementdate+5(2) && any-matlcomprequirementdate+8(2)
                     goodsmovementisallowed                  = abap_true
                     entryunit                               = any-entryunit
                     goodsrecipientname                      = SWITCH #( any-goodsrecipientname
                                                                         WHEN  ' '
                                                                         THEN respo-model
                                                                  ELSE   any-goodsrecipientname     )
                     unloadingpointname                      = respo-supplier
                     reservationitemtext                     = any-remark

                     %control-plant                          = cl_abap_behv=>flag_changed
                     %control-product                        = cl_abap_behv=>flag_changed
                     %control-storagelocation                = cl_abap_behv=>flag_changed
                     %control-resvnitmrequiredqtyinentryunit = cl_abap_behv=>flag_changed
                     %control-entryunit                      = cl_abap_behv=>flag_changed
                     %control-goodsmovementisallowed         = cl_abap_behv=>flag_changed
                     %control-goodsrecipientname             = cl_abap_behv=>flag_changed
                     %control-reservationitemtext            = cl_abap_behv=>flag_changed
                     %control-unloadingpointname             = cl_abap_behv=>flag_changed
                     ) ) ) )
         MAPPED   ls_create_mapped
         FAILED   ls_create_failed
         REPORTED ls_create_reported.
        COMMIT ENTITIES BEGIN RESPONSE OF i_reservationdocumenttp
               FAILED commit_failed
               REPORTED commit_reported.
        COMMIT ENTITIES END.



        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
          LOOP AT commit_reported-reservationdocumentitem INTO w1.
            IF w1-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w1-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
        ENDIF .

        IF commit_reported-reservationdocument IS NOT INITIAL.
          LOOP AT commit_reported-reservationdocument INTO w2.
            IF w2-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w2-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
        ENDIF.

**************************prem singh**************

      ELSEIF respo-goodsmovementtype = '241'.

        respo-assetnumber = |{ respo-assetnumber ALPHA = in }|.
        MODIFY ENTITIES OF i_reservationdocumenttp
         ENTITY reservationdocument
         CREATE FROM VALUE #(
             ( %cid                                  = 'CID_001'
               goodsmovementtype                     = respo-goodsmovementtype
*               issuingorreceivingplant               = respo-issuingorreceivingplant
*               issuingorreceivingstorageloc          = '' " respo-issuingorreceivingstorageloc
               reservationdate                       = respo-reservationdate+0(4) && respo-reservationdate+5(2) && respo-reservationdate+8(2)
               resvnverificationcompanycode          = '1000'

               AssetNumber                           = respo-assetnumber

*               AssetSubNumber                        = respo-asset
*               costcenter                            = respo-costcenter
*               ControllingArea                       = 'A000'
               ischeckedagainstfactorycal            = abap_true
               %control-goodsmovementtype            = cl_abap_behv=>flag_changed
               %control-reservationdate              = cl_abap_behv=>flag_changed
*               %control-issuingorreceivingstorageloc = cl_abap_behv=>flag_changed
*               %control-issuingorreceivingplant      = cl_abap_behv=>flag_changed
               %control-resvnverificationcompanycode = cl_abap_behv=>flag_changed
               %control-AssetNumber                   = cl_abap_behv=>flag_changed
*               %control-ControllingArea                   = cl_abap_behv=>flag_changed
               %control-ischeckedagainstfactorycal   = cl_abap_behv=>flag_changed
               )
              )
         ENTITY reservationdocument
         CREATE BY \_reservationdocumentitemtp
         FROM VALUE #(
             ( %cid_ref = 'CID_001'
               %target  = VALUE #(
                   FOR any IN respo-_reservationdocumentitem INDEX INTO i
                   ( %cid                                    = |CID_ITM_00{ i }|
                     plant                                   = any-plant
                     product                                 = zres_material_stock_class=>get_mat(
                                                                   mat = CONV #( any-product ) )
                     storagelocation                         = any-storagelocation
                     resvnitmrequiredqtyinentryunit          = any-resvnitmrequiredqtyinentryunit
                     matlcomprequirementdate                 = any-matlcomprequirementdate+0(4) && any-matlcomprequirementdate+5(2) && any-matlcomprequirementdate+8(2)
                     goodsmovementisallowed                  = abap_true
                     entryunit                               = any-entryunit
                     goodsrecipientname                      = SWITCH #( any-goodsrecipientname
                                                                         WHEN  ' '
                                                                         THEN respo-model
                                                                  ELSE   any-goodsrecipientname     )
                     unloadingpointname                      = respo-supplier

                     reservationitemtext                     = any-remark
                     %control-plant                          = cl_abap_behv=>flag_changed
                     %control-product                        = cl_abap_behv=>flag_changed
                     %control-storagelocation                = cl_abap_behv=>flag_changed
                     %control-resvnitmrequiredqtyinentryunit = cl_abap_behv=>flag_changed
                     %control-entryunit                      = cl_abap_behv=>flag_changed
                     %control-goodsmovementisallowed         = cl_abap_behv=>flag_changed
                     %control-goodsrecipientname             = cl_abap_behv=>flag_changed
                     %control-reservationitemtext            = cl_abap_behv=>flag_changed
                     %control-unloadingpointname             = cl_abap_behv=>flag_changed
                     ) ) ) )
         MAPPED   ls_create_mapped
         FAILED   ls_create_failed
         REPORTED ls_create_reported.
        COMMIT ENTITIES BEGIN RESPONSE OF i_reservationdocumenttp
               FAILED commit_failed
               REPORTED commit_reported.
        COMMIT ENTITIES END.



        IF commit_reported-reservationdocumentitem IS  NOT INITIAL.
          LOOP AT commit_reported-reservationdocumentitem INTO w1.
            IF w1-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w1-%msg->if_message~get_text( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 = commit_reported-reservationdocumentitem[ 1 ]-%msg->if_message~get_text( ).
        ENDIF .

        IF commit_reported-reservationdocument IS NOT INITIAL.
          LOOP AT commit_reported-reservationdocument INTO w2.
            IF w2-%msg->if_t100_dyn_msg~msgty = 'E'.
              message1 = |{ message1 } { w2-%msg->if_message~get_text( ) }|.
              data(message2) = |{ message1 } { w2-%msg->if_message~get_longtext( ) }|.
            ENDIF.
          ENDLOOP.
*          message1 =  message1 &&  commit_reported-reservationdocument[ 1 ]-%msg->if_message~get_text( ).
        ENDIF.
        loop at ls_create_reported-reservationdocument INTO DATA(w).
         DATA(ww) = w-%msg->if_message~get_longtext(  ).
        ENDLOOP.

      ENDIF.

      IF commit_failed-reservationdocument IS NOT INITIAL .
        DATA(flag)  = 'X'  .
      ENDIF .
      IF commit_failed-reservationdocumentitem IS NOT INITIAL .
        flag  = 'X'  .
      ENDIF .

      IF flag <> 'X'  .
        response->set_text( CONV #( ls_create_mapped-reservationdocument[ 1 ]-reservation )  ).
      ELSE .
        response->set_text( |ERROR  { message1 }   | )  .
      ENDIF .

    ELSE .

      response->set_text( |ERROR  { message11 }   | )  .

    ENDIF .

  ENDMETHOD.
ENDCLASS.

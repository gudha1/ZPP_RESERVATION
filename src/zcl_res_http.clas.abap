
class ZCL_RES_HTTP definition
  public
  create public .

public section.



  interfaces  : IF_HTTP_SERVICE_EXTENSION .
protected section.
private section.
ENDCLASS.



CLASS ZCL_RES_HTTP IMPLEMENTATION.


 method IF_HTTP_SERVICE_EXTENSION~HANDLE_REQUEST.


  DATA(req) = request->get_form_fields(  ).
    response->set_header_field( i_name = 'Access-Control-Allow-Origin' i_value = '*' ).
    response->set_header_field( i_name = 'Access-Control-Allow-Credentials' i_value = 'true' ).



     MODIFY ENTITIES OF i_reservationdocumenttp
            ENTITY reservationdocument
                CREATE FROM VALUE #( ( %cid                          = 'CID_001'
                                       issuingorreceivingplant       = '1001'
                                       reservationdate               = '20231011'
                                       goodsmovementtype             = '311'
*                                    costcenter                    = ''
                                       resvnverificationcompanycode  = '1000'
                                       issuingorreceivingstorageloc = 'ST01'
                                       %control-goodsmovementtype                    = cl_abap_behv=>flag_changed
                                       %control-reservationdate                      = cl_abap_behv=>flag_changed
*                                     %control-costcenter                           = cl_abap_behv=>flag_changed
                                       %control-resvnverificationcompanycode         = cl_abap_behv=>flag_changed
                                   ) )
                ENTITY reservationdocument
                CREATE BY \_reservationdocumentitemtp
                FROM VALUE #( (
                                %cid_ref = 'CID_001'
                                %target = VALUE #( ( %cid                           = 'CID_ITM_001'
                                                     plant                          = '1001'
                                                     product                        = 'D1100000001'
                                                     storagelocation                = 'ST01'
                                                     resvnitmrequiredqtyinentryunit = '1'
                                                    entryunit                      = 'ST'
                                                      matlcomprequirementdate  = '20231011'
                                                      goodsmovementisallowed    = 'X'
                                                     %control-plant                             = cl_abap_behv=>flag_changed
                                                     %control-product                           = cl_abap_behv=>flag_changed
                                                     %control-storagelocation                   = cl_abap_behv=>flag_changed
                                                     %control-resvnitmrequiredqtyinentryunit    = cl_abap_behv=>flag_changed
                                                     %control-entryunit                         = cl_abap_behv=>flag_changed
                                                 ) )
                            ) )
                MAPPED   DATA(ls_create_mapped)
                FAILED   DATA(ls_create_failed)
                REPORTED DATA(ls_create_reported).

COMMIT ENTITIES BEGIN
 RESPONSE OF i_reservationdocumenttp
 FAILED DATA(COMMIT_FAILD)
 REPORTED DATA(COMMIT_REPORTED).
COMMIT ENTITIES END.



  ENDMETHOD.
ENDCLASS.

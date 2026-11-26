C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 equ 0x4c05a4
C3Method_C3GLContext_TGLSLHandle_DoDestroyHandle_9bf129a0 equ 0x4c0920
C3Method_C3GLContext_TGLShaderHandle_DoAllocateHandle_4da72bc0 equ 0x4c0998
; Delphi linker layout generated from accepted bounds and ordered import declarations.
%macro D7_linker_align 1
%if %1 == 1
 nop
%elif %1 == 2
 db 0x8b, 0xc0 ; mov eax, eax
%elif %1 == 3
 lea eax, [byte eax+0]
%else
 %error invalid Delphi alignment
%endif
%endmacro
; Delphi published properties and named type declarations.
D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_count_4bf89c equ 1
D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_4bf89c equ 14
D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_4bf89c equ 0
; Delphi class ABI and separately linked native/Pascal method addresses.
C3native__5f_Unit100_2e_TOSWFBOHandle_2e_Create equ 0x4c151c
C3v_TOSWFBOHandle_4bf80c_slot3 equ C3native__5f_Unit100_2e_TOSWFBOHandle_2e_Create
C3native__5f_Unit100_2e_TOSWRBOHandle_2e_Create equ 0x4c1184
C3v_TOSWRBOHandle_4bf7a0_slot3 equ C3native__5f_Unit100_2e_TOSWRBOHandle_2e_Create
C3native__5f_Unit100_2e_TOSWVirtualHandle_2e_Create equ 0x4c05a4
C3v_TOSWVirtualHandle_4bf318_slot3 equ C3native__5f_Unit100_2e_TOSWVirtualHandle_2e_Create
; Delphi class ABI and separately linked native/Pascal method addresses.
C3_native_system_2e_TObject_2e_AfterConstruction equ 0x4047dc
C3_class_TObject_4011a0_vmtAfterConstruction equ C3_native_system_2e_TObject_2e_AfterConstruction
C3_class_Exception_40af60_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_EOSWContext_4bf910_vmtAfterConstruction equ C3_class_Exception_40af60_vmtAfterConstruction
D7_no_table equ 0
C3_class_EOSWContext_4bf910_vmtAutoTable equ D7_no_table
C3_native_system_2e_TCustomVariantType_2e_BeforeDestruction equ 0x4047e0
C3_class_TObject_4011a0_vmtBeforeDestruction equ C3_native_system_2e_TCustomVariantType_2e_BeforeDestruction
C3_class_Exception_40af60_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_EOSWContext_4bf910_vmtBeforeDestruction equ C3_class_Exception_40af60_vmtBeforeDestruction
C3_class_EOSWContext_4bf910 equ 0x4bf910
D7_pointer_bytes equ 4
C3_class_EOSWContext_4bf910_vmtClassName equ C3_class_EOSWContext_4bf910 + 0 * D7_pointer_bytes
C3_native_system_2e_TObject_2e_DefaultHandler equ 0x4047d8
C3_class_TObject_4011a0_vmtDefaultHandler equ C3_native_system_2e_TObject_2e_DefaultHandler
C3_class_Exception_40af60_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_class_EOSWContext_4bf910_vmtDefaultHandler equ C3_class_Exception_40af60_vmtDefaultHandler
C3_native_system_2e_TObject_2e_Destroy equ 0x404564
C3_class_TObject_4011a0_vmtDestroy equ C3_native_system_2e_TObject_2e_Destroy
C3_class_Exception_40af60_vmtDestroy equ C3_class_TObject_4011a0_vmtDestroy
C3_class_EOSWContext_4bf910_vmtDestroy equ C3_class_Exception_40af60_vmtDestroy
C3_native_system_2e_TObject_2e_Dispatch equ 0x4047e4
C3_class_TObject_4011a0_vmtDispatch equ C3_native_system_2e_TObject_2e_Dispatch
C3_class_Exception_40af60_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_EOSWContext_4bf910_vmtDispatch equ C3_class_Exception_40af60_vmtDispatch
C3_class_EOSWContext_4bf910_vmtDynamicTable equ D7_no_table
C3_class_EOSWContext_4bf910_vmtFieldTable equ D7_no_table
C3_native_system_2e_TObject_2e_FreeInstance equ 0x404528
C3_class_TObject_4011a0_vmtFreeInstance equ C3_native_system_2e_TObject_2e_FreeInstance
C3_class_Exception_40af60_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_EOSWContext_4bf910_vmtFreeInstance equ C3_class_Exception_40af60_vmtFreeInstance
C3_class_EOSWContext_4bf910_vmtInitTable equ D7_no_table
C3_class_EOSWContext_4bf910_vmtIntfTable equ D7_no_table
C3_class_EOSWContext_4bf910_vmtMethodTable equ D7_no_table
C3_native_system_2e_TObject_2e_NewInstance equ 0x40450c
C3_class_TObject_4011a0_vmtNewInstance equ C3_native_system_2e_TObject_2e_NewInstance
C3_class_Exception_40af60_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_EOSWContext_4bf910_vmtNewInstance equ C3_class_Exception_40af60_vmtNewInstance
C3_class_Exception_40af60 equ 0x40af60
D7_vmtSelfPtr equ -76
C3_class_EOSWContext_4bf910_vmtParent equ C3_class_Exception_40af60 + D7_vmtSelfPtr
C3_native_system_2e_TObject_2e_SafeCallException equ 0x4047d0
C3_class_TObject_4011a0_vmtSafeCallException equ C3_native_system_2e_TObject_2e_SafeCallException
C3_class_Exception_40af60_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_EOSWContext_4bf910_vmtSafeCallException equ C3_class_Exception_40af60_vmtSafeCallException
C3_class_EOSWContext_4bf910_vmtSelfPtr equ C3_class_EOSWContext_4bf910
C3_class_EOSWContext_4bf910_vmtTypeInfo equ D7_no_table
C3_class_EOSWShader_4bf968_vmtAfterConstruction equ C3_class_EOSWContext_4bf910_vmtAfterConstruction
C3_class_EOSWShader_4bf968_vmtAutoTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtBeforeDestruction equ C3_class_EOSWContext_4bf910_vmtBeforeDestruction
C3_class_EOSWShader_4bf968 equ 0x4bf968
C3_class_EOSWShader_4bf968_vmtClassName equ C3_class_EOSWShader_4bf968 + 0 * D7_pointer_bytes
C3_class_EOSWShader_4bf968_vmtDefaultHandler equ C3_class_EOSWContext_4bf910_vmtDefaultHandler
C3_class_EOSWShader_4bf968_vmtDestroy equ C3_class_EOSWContext_4bf910_vmtDestroy
C3_class_EOSWShader_4bf968_vmtDispatch equ C3_class_EOSWContext_4bf910_vmtDispatch
C3_class_EOSWShader_4bf968_vmtDynamicTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtFieldTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtFreeInstance equ C3_class_EOSWContext_4bf910_vmtFreeInstance
C3_class_EOSWShader_4bf968_vmtInitTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtIntfTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtMethodTable equ D7_no_table
C3_class_EOSWShader_4bf968_vmtNewInstance equ C3_class_EOSWContext_4bf910_vmtNewInstance
C3_class_EOSWShader_4bf968_vmtParent equ C3_class_EOSWContext_4bf910 + D7_vmtSelfPtr
C3_class_EOSWShader_4bf968_vmtSafeCallException equ C3_class_EOSWContext_4bf910_vmtSafeCallException
C3_class_EOSWShader_4bf968_vmtSelfPtr equ C3_class_EOSWShader_4bf968
C3_class_EOSWShader_4bf968_vmtTypeInfo equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TOSWContextHandle_4bf278_vmtAutoTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_TOSWContextHandle_4bf278 equ 0x4bf278
C3_class_TOSWContextHandle_4bf278_vmtClassName equ C3_class_TOSWContextHandle_4bf278 + 4 * D7_pointer_bytes
C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_native__5f_Unit100_2e_TOSWContextHandle_2e_Destroy equ 0x4c0668
C3_class_TOSWContextHandle_4bf278_vmtDestroy equ C3_native__5f_Unit100_2e_TOSWContextHandle_2e_Destroy
C3_class_TOSWContextHandle_4bf278_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TOSWContextHandle_4bf278_vmtDynamicTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtFieldTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TOSWContextHandle_4bf278_vmtInitTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtIntfTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtMethodTable equ D7_no_table
C3_class_TOSWContextHandle_4bf278_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TObject_4011a0 equ 0x4011a0
C3_class_TOSWContextHandle_4bf278_vmtParent equ C3_class_TObject_4011a0 + D7_vmtSelfPtr
C3_class_TOSWContextHandle_4bf278_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_TOSWContextHandle_4bf278_vmtSelfPtr equ C3_class_TOSWContextHandle_4bf278
C3_class_TOSWContextHandle_4bf278_vmtTypeInfo equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TOSWContextManager_4bf89c_vmtAutoTable equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_TOSWContextManager_4bf89c equ 0x4bf89c
D7_init_header_bytes equ 10
D7_managed_field_bytes equ 8
C3_class_TOSWContextManager_4bf89c_vmtClassName equ C3_class_TOSWContextManager_4bf89c + 0 * D7_pointer_bytes + D7_init_header_bytes + 1 * D7_managed_field_bytes
C3_class_TOSWContextManager_4bf89c_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_class_TOSWContextManager_4bf89c_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TOSWContextManager_4bf89c_vmtDynamicTable equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtFieldTable equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TOSWContextManager_4bf89c_vmtInitTable equ C3_class_TOSWContextManager_4bf89c + 0 * D7_pointer_bytes
C3_class_TOSWContextManager_4bf89c_vmtIntfTable equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtMethodTable equ D7_no_table
C3_class_TOSWContextManager_4bf89c_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TOSWContextManager_4bf89c_vmtParent equ C3_class_TObject_4011a0 + D7_vmtSelfPtr
C3_class_TOSWContextManager_4bf89c_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_TOSWContextManager_4bf89c_vmtSelfPtr equ C3_class_TOSWContextManager_4bf89c
C3_class_TOSWContextManager_4bf89c_vmtTypeInfo equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TOSWContext_4bf1ec_vmtAutoTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_TOSWContext_4bf1ec equ 0x4bf1ec
C3_class_TOSWContext_4bf1ec_vmtClassName equ C3_class_TOSWContext_4bf1ec + 13 * D7_pointer_bytes
C3_class_TOSWContext_4bf1ec_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_native__5f_Unit100_2e_TOSWContext_2e_Destroy equ 0x4bfb00
C3_class_TOSWContext_4bf1ec_vmtDestroy equ C3_native__5f_Unit100_2e_TOSWContext_2e_Destroy
C3_class_TOSWContext_4bf1ec_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TOSWContext_4bf1ec_vmtDynamicTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtFieldTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TOSWContext_4bf1ec_vmtInitTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtIntfTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtMethodTable equ D7_no_table
C3_class_TOSWContext_4bf1ec_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TOSWContext_4bf1ec_vmtParent equ C3_class_TObject_4011a0 + D7_vmtSelfPtr
C3_class_TOSWContext_4bf1ec_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_TOSWContext_4bf1ec_vmtSelfPtr equ C3_class_TOSWContext_4bf1ec
C3_class_TOSWContext_4bf1ec_vmtTypeInfo equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWFBOHandle_4bf80c_vmtAutoTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWFBOHandle_4bf80c equ 0x4bf80c
C3_class_TOSWFBOHandle_4bf80c_vmtClassName equ C3_class_TOSWFBOHandle_4bf80c + 4 * D7_pointer_bytes
C3_class_TOSWFBOHandle_4bf80c_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWFBOHandle_4bf80c_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWFBOHandle_4bf80c_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWFBOHandle_4bf80c_vmtDynamicTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtFieldTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWFBOHandle_4bf80c_vmtInitTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtIntfTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtMethodTable equ D7_no_table
C3_class_TOSWFBOHandle_4bf80c_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWFBOHandle_4bf80c_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWFBOHandle_4bf80c_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWFBOHandle_4bf80c_vmtSelfPtr equ C3_class_TOSWFBOHandle_4bf80c
C3_class_TOSWFBOHandle_4bf80c_vmtTypeInfo equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWShaderHandle_4bf5a4_vmtAfterConstruction equ C3_class_TOSWGLSLHandle_4bf50c_vmtAfterConstruction
C3_class_TOSWFragmentShaderHandle_4bf688_vmtAfterConstruction equ C3_class_TOSWShaderHandle_4bf5a4_vmtAfterConstruction
C3_class_TOSWFragmentShaderHandle_4bf688_vmtAutoTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWShaderHandle_4bf5a4_vmtBeforeDestruction equ C3_class_TOSWGLSLHandle_4bf50c_vmtBeforeDestruction
C3_class_TOSWFragmentShaderHandle_4bf688_vmtBeforeDestruction equ C3_class_TOSWShaderHandle_4bf5a4_vmtBeforeDestruction
C3_class_TOSWFragmentShaderHandle_4bf688 equ 0x4bf688
C3_class_TOSWFragmentShaderHandle_4bf688_vmtClassName equ C3_class_TOSWFragmentShaderHandle_4bf688 + 4 * D7_pointer_bytes
C3_class_TOSWGLSLHandle_4bf50c_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWShaderHandle_4bf5a4_vmtDefaultHandler equ C3_class_TOSWGLSLHandle_4bf50c_vmtDefaultHandler
C3_class_TOSWFragmentShaderHandle_4bf688_vmtDefaultHandler equ C3_class_TOSWShaderHandle_4bf5a4_vmtDefaultHandler
C3_class_TOSWGLSLHandle_4bf50c_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWShaderHandle_4bf5a4_vmtDestroy equ C3_class_TOSWGLSLHandle_4bf50c_vmtDestroy
C3_class_TOSWFragmentShaderHandle_4bf688_vmtDestroy equ C3_class_TOSWShaderHandle_4bf5a4_vmtDestroy
C3_class_TOSWGLSLHandle_4bf50c_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWShaderHandle_4bf5a4_vmtDispatch equ C3_class_TOSWGLSLHandle_4bf50c_vmtDispatch
C3_class_TOSWFragmentShaderHandle_4bf688_vmtDispatch equ C3_class_TOSWShaderHandle_4bf5a4_vmtDispatch
C3_class_TOSWFragmentShaderHandle_4bf688_vmtDynamicTable equ D7_no_table
C3_class_TOSWFragmentShaderHandle_4bf688_vmtFieldTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWShaderHandle_4bf5a4_vmtFreeInstance equ C3_class_TOSWGLSLHandle_4bf50c_vmtFreeInstance
C3_class_TOSWFragmentShaderHandle_4bf688_vmtFreeInstance equ C3_class_TOSWShaderHandle_4bf5a4_vmtFreeInstance
C3_class_TOSWFragmentShaderHandle_4bf688_vmtInitTable equ D7_no_table
C3_class_TOSWFragmentShaderHandle_4bf688_vmtIntfTable equ D7_no_table
C3_class_TOSWFragmentShaderHandle_4bf688_vmtMethodTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWShaderHandle_4bf5a4_vmtNewInstance equ C3_class_TOSWGLSLHandle_4bf50c_vmtNewInstance
C3_class_TOSWFragmentShaderHandle_4bf688_vmtNewInstance equ C3_class_TOSWShaderHandle_4bf5a4_vmtNewInstance
C3_class_TOSWShaderHandle_4bf5a4 equ 0x4bf5a4
C3_class_TOSWFragmentShaderHandle_4bf688_vmtParent equ C3_class_TOSWShaderHandle_4bf5a4 + D7_vmtSelfPtr
C3_class_TOSWGLSLHandle_4bf50c_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWShaderHandle_4bf5a4_vmtSafeCallException equ C3_class_TOSWGLSLHandle_4bf50c_vmtSafeCallException
C3_class_TOSWFragmentShaderHandle_4bf688_vmtSafeCallException equ C3_class_TOSWShaderHandle_4bf5a4_vmtSafeCallException
C3_class_TOSWFragmentShaderHandle_4bf688_vmtSelfPtr equ C3_class_TOSWFragmentShaderHandle_4bf688
C3_class_TOSWFragmentShaderHandle_4bf688_vmtTypeInfo equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtAutoTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c equ 0x4bf50c
C3_class_TOSWGLSLHandle_4bf50c_vmtClassName equ C3_class_TOSWGLSLHandle_4bf50c + 4 * D7_pointer_bytes
C3_class_TOSWGLSLHandle_4bf50c_vmtDynamicTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtFieldTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtInitTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtIntfTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtMethodTable equ D7_no_table
C3_class_TOSWGLSLHandle_4bf50c_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWGLSLHandle_4bf50c_vmtSelfPtr equ C3_class_TOSWGLSLHandle_4bf50c
C3_class_TOSWGLSLHandle_4bf50c_vmtTypeInfo equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWListHandle_4bf388_vmtAutoTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWListHandle_4bf388 equ 0x4bf388
C3_class_TOSWListHandle_4bf388_vmtClassName equ C3_class_TOSWListHandle_4bf388 + 4 * D7_pointer_bytes
C3_class_TOSWListHandle_4bf388_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWListHandle_4bf388_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWListHandle_4bf388_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWListHandle_4bf388_vmtDynamicTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtFieldTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWListHandle_4bf388_vmtInitTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtIntfTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtMethodTable equ D7_no_table
C3_class_TOSWListHandle_4bf388_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWListHandle_4bf388_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWListHandle_4bf388_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWListHandle_4bf388_vmtSelfPtr equ C3_class_TOSWListHandle_4bf388
C3_class_TOSWListHandle_4bf388_vmtTypeInfo equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtAutoTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWOcclusionQueryHandle_4bf494 equ 0x4bf494
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtClassName equ C3_class_TOSWOcclusionQueryHandle_4bf494 + 4 * D7_pointer_bytes
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDynamicTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtFieldTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtInitTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtIntfTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtMethodTable equ D7_no_table
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtSelfPtr equ C3_class_TOSWOcclusionQueryHandle_4bf494
C3_class_TOSWOcclusionQueryHandle_4bf494_vmtTypeInfo equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtAfterConstruction equ C3_class_TOSWGLSLHandle_4bf50c_vmtAfterConstruction
C3_class_TOSWProgramHandle_4bf700_vmtAutoTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtBeforeDestruction equ C3_class_TOSWGLSLHandle_4bf50c_vmtBeforeDestruction
C3_class_TOSWProgramHandle_4bf700 equ 0x4bf700
C3_class_TOSWProgramHandle_4bf700_vmtClassName equ C3_class_TOSWProgramHandle_4bf700 + 4 * D7_pointer_bytes
C3_class_TOSWProgramHandle_4bf700_vmtDefaultHandler equ C3_class_TOSWGLSLHandle_4bf50c_vmtDefaultHandler
C3_class_TOSWProgramHandle_4bf700_vmtDestroy equ C3_class_TOSWGLSLHandle_4bf50c_vmtDestroy
C3_class_TOSWProgramHandle_4bf700_vmtDispatch equ C3_class_TOSWGLSLHandle_4bf50c_vmtDispatch
C3_class_TOSWProgramHandle_4bf700_vmtDynamicTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtFieldTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtFreeInstance equ C3_class_TOSWGLSLHandle_4bf50c_vmtFreeInstance
C3_class_TOSWProgramHandle_4bf700_vmtInitTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtIntfTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtMethodTable equ D7_no_table
C3_class_TOSWProgramHandle_4bf700_vmtNewInstance equ C3_class_TOSWGLSLHandle_4bf50c_vmtNewInstance
C3_class_TOSWProgramHandle_4bf700_vmtParent equ C3_class_TOSWGLSLHandle_4bf50c + D7_vmtSelfPtr
C3_class_TOSWProgramHandle_4bf700_vmtSafeCallException equ C3_class_TOSWGLSLHandle_4bf50c_vmtSafeCallException
C3_class_TOSWProgramHandle_4bf700_vmtSelfPtr equ C3_class_TOSWProgramHandle_4bf700
C3_class_TOSWProgramHandle_4bf700_vmtTypeInfo equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWRBOHandle_4bf7a0_vmtAutoTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWRBOHandle_4bf7a0 equ 0x4bf7a0
C3_class_TOSWRBOHandle_4bf7a0_vmtClassName equ C3_class_TOSWRBOHandle_4bf7a0 + 4 * D7_pointer_bytes
C3_class_TOSWRBOHandle_4bf7a0_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWRBOHandle_4bf7a0_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWRBOHandle_4bf7a0_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWRBOHandle_4bf7a0_vmtDynamicTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtFieldTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWRBOHandle_4bf7a0_vmtInitTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtIntfTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtMethodTable equ D7_no_table
C3_class_TOSWRBOHandle_4bf7a0_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWRBOHandle_4bf7a0_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWRBOHandle_4bf7a0_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWRBOHandle_4bf7a0_vmtSelfPtr equ C3_class_TOSWRBOHandle_4bf7a0
C3_class_TOSWRBOHandle_4bf7a0_vmtTypeInfo equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtAutoTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtClassName equ C3_class_TOSWShaderHandle_4bf5a4 + 4 * D7_pointer_bytes
C3_class_TOSWShaderHandle_4bf5a4_vmtDynamicTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtFieldTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtInitTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtIntfTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtMethodTable equ D7_no_table
C3_class_TOSWShaderHandle_4bf5a4_vmtParent equ C3_class_TOSWGLSLHandle_4bf50c + D7_vmtSelfPtr
C3_class_TOSWShaderHandle_4bf5a4_vmtSelfPtr equ C3_class_TOSWShaderHandle_4bf5a4
C3_class_TOSWShaderHandle_4bf5a4_vmtTypeInfo equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWTextureHandle_4bf3f4_vmtAutoTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWTextureHandle_4bf3f4 equ 0x4bf3f4
C3_class_TOSWTextureHandle_4bf3f4_vmtClassName equ C3_class_TOSWTextureHandle_4bf3f4 + 4 * D7_pointer_bytes
C3_class_TOSWTextureHandle_4bf3f4_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWTextureHandle_4bf3f4_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWTextureHandle_4bf3f4_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWTextureHandle_4bf3f4_vmtDynamicTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtFieldTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWTextureHandle_4bf3f4_vmtInitTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtIntfTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtMethodTable equ D7_no_table
C3_class_TOSWTextureHandle_4bf3f4_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWTextureHandle_4bf3f4_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWTextureHandle_4bf3f4_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWTextureHandle_4bf3f4_vmtSelfPtr equ C3_class_TOSWTextureHandle_4bf3f4
C3_class_TOSWTextureHandle_4bf3f4_vmtTypeInfo equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtAfterConstruction equ C3_class_TOSWShaderHandle_4bf5a4_vmtAfterConstruction
C3_class_TOSWVertexShaderHandle_4bf614_vmtAutoTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtBeforeDestruction equ C3_class_TOSWShaderHandle_4bf5a4_vmtBeforeDestruction
C3_class_TOSWVertexShaderHandle_4bf614 equ 0x4bf614
C3_class_TOSWVertexShaderHandle_4bf614_vmtClassName equ C3_class_TOSWVertexShaderHandle_4bf614 + 4 * D7_pointer_bytes
C3_class_TOSWVertexShaderHandle_4bf614_vmtDefaultHandler equ C3_class_TOSWShaderHandle_4bf5a4_vmtDefaultHandler
C3_class_TOSWVertexShaderHandle_4bf614_vmtDestroy equ C3_class_TOSWShaderHandle_4bf5a4_vmtDestroy
C3_class_TOSWVertexShaderHandle_4bf614_vmtDispatch equ C3_class_TOSWShaderHandle_4bf5a4_vmtDispatch
C3_class_TOSWVertexShaderHandle_4bf614_vmtDynamicTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtFieldTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtFreeInstance equ C3_class_TOSWShaderHandle_4bf5a4_vmtFreeInstance
C3_class_TOSWVertexShaderHandle_4bf614_vmtInitTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtIntfTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtMethodTable equ D7_no_table
C3_class_TOSWVertexShaderHandle_4bf614_vmtNewInstance equ C3_class_TOSWShaderHandle_4bf5a4_vmtNewInstance
C3_class_TOSWVertexShaderHandle_4bf614_vmtParent equ C3_class_TOSWShaderHandle_4bf5a4 + D7_vmtSelfPtr
C3_class_TOSWVertexShaderHandle_4bf614_vmtSafeCallException equ C3_class_TOSWShaderHandle_4bf5a4_vmtSafeCallException
C3_class_TOSWVertexShaderHandle_4bf614_vmtSelfPtr equ C3_class_TOSWVertexShaderHandle_4bf614
C3_class_TOSWVertexShaderHandle_4bf614_vmtTypeInfo equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtAfterConstruction equ C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
C3_class_TOSWVirtualHandle_4bf318_vmtAutoTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtBeforeDestruction equ C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
C3_class_TOSWVirtualHandle_4bf318 equ 0x4bf318
C3_class_TOSWVirtualHandle_4bf318_vmtClassName equ C3_class_TOSWVirtualHandle_4bf318 + 4 * D7_pointer_bytes
C3_class_TOSWVirtualHandle_4bf318_vmtDefaultHandler equ C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
C3_class_TOSWVirtualHandle_4bf318_vmtDestroy equ C3_class_TOSWContextHandle_4bf278_vmtDestroy
C3_class_TOSWVirtualHandle_4bf318_vmtDispatch equ C3_class_TOSWContextHandle_4bf278_vmtDispatch
C3_class_TOSWVirtualHandle_4bf318_vmtDynamicTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtFieldTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtFreeInstance equ C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
C3_class_TOSWVirtualHandle_4bf318_vmtInitTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtIntfTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtMethodTable equ D7_no_table
C3_class_TOSWVirtualHandle_4bf318_vmtNewInstance equ C3_class_TOSWContextHandle_4bf278_vmtNewInstance
C3_class_TOSWVirtualHandle_4bf318_vmtParent equ C3_class_TOSWContextHandle_4bf278 + D7_vmtSelfPtr
C3_class_TOSWVirtualHandle_4bf318_vmtSafeCallException equ C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
C3_class_TOSWVirtualHandle_4bf318_vmtSelfPtr equ C3_class_TOSWVirtualHandle_4bf318
C3_class_TOSWVirtualHandle_4bf318_vmtTypeInfo equ D7_no_table
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x004b1005
; Explicit ModRM direction: NASM otherwise chooses a different, equivalent
; register-register opcode. Operands, not original encoded bytes, define ModRM.
%define c3_eax 0
%define c3_ecx 1
%define c3_edx 2
%define c3_ebx 3
%define c3_esp 4
%define c3_ebp 5
%define c3_esi 6
%define c3_edi 7
%define c3_al 0
%define c3_cl 1
%define c3_dl 2
%define c3_bl 3
%define c3_ah 4
%define c3_ch 5
%define c3_dh 6
%define c3_bh 7
%macro c3rr 3
    db %1, 0xc0 + ((c3_ %+ %2) << 3) + (c3_ %+ %3)
%endmacro
%macro c3_at 3+
    times %1 - ($-$$) db 0
    %3
    times (%1 + %2) - ($-$$) db 0
%endmacro
%macro opaque 3
    incbin "../opaque.bin", %2, %3
%endmacro
c3_at 0x0, 5, call near 0x4b02fc ; VA=004B1005
c3_at 0x5, 5, mov dword [dword 0x901f40], eax ; VA=004B100A
c3_at 0xa, 5, mov eax, strict dword 0x4b551c ; VA=004B100F
c3_at 0xf, 5, call near 0x4b02fc ; VA=004B1014
c3_at 0x14, 5, mov dword [dword 0x901f44], eax ; VA=004B1019
c3_at 0x19, 5, mov eax, strict dword 0x4b5530 ; VA=004B101E
c3_at 0x1e, 5, call near 0x4b02fc ; VA=004B1023
c3_at 0x23, 5, mov dword [dword 0x901f48], eax ; VA=004B1028
c3_at 0x28, 5, mov eax, strict dword 0x4b5544 ; VA=004B102D
c3_at 0x2d, 5, call near 0x4b02fc ; VA=004B1032
c3_at 0x32, 5, mov dword [dword 0x901f4c], eax ; VA=004B1037
c3_at 0x37, 5, mov eax, strict dword 0x4b5558 ; VA=004B103C
c3_at 0x3c, 5, call near 0x4b02fc ; VA=004B1041
c3_at 0x41, 5, mov dword [dword 0x901f50], eax ; VA=004B1046
c3_at 0x46, 5, mov eax, strict dword 0x4b556c ; VA=004B104B
c3_at 0x4b, 5, call near 0x4b02fc ; VA=004B1050
c3_at 0x50, 5, mov dword [dword 0x901f54], eax ; VA=004B1055
c3_at 0x55, 5, mov eax, strict dword 0x4b5580 ; VA=004B105A
c3_at 0x5a, 5, call near 0x4b02fc ; VA=004B105F
c3_at 0x5f, 5, mov dword [dword 0x901f58], eax ; VA=004B1064
c3_at 0x64, 5, mov eax, strict dword 0x4b5594 ; VA=004B1069
c3_at 0x69, 5, call near 0x4b02fc ; VA=004B106E
c3_at 0x6e, 5, mov dword [dword 0x901f5c], eax ; VA=004B1073
c3_at 0x73, 5, mov eax, strict dword 0x4b55a8 ; VA=004B1078
c3_at 0x78, 5, call near 0x4b02fc ; VA=004B107D
c3_at 0x7d, 5, mov dword [dword 0x901f60], eax ; VA=004B1082
c3_at 0x82, 5, mov eax, strict dword 0x4b55bc ; VA=004B1087
c3_at 0x87, 5, call near 0x4b02fc ; VA=004B108C
c3_at 0x8c, 5, mov dword [dword 0x901f64], eax ; VA=004B1091
c3_at 0x91, 5, mov eax, strict dword 0x4b55d0 ; VA=004B1096
c3_at 0x96, 5, call near 0x4b02fc ; VA=004B109B
c3_at 0x9b, 5, mov dword [dword 0x901f68], eax ; VA=004B10A0
c3_at 0xa0, 5, mov eax, strict dword 0x4b55e4 ; VA=004B10A5
c3_at 0xa5, 5, call near 0x4b02fc ; VA=004B10AA
c3_at 0xaa, 5, mov dword [dword 0x901f6c], eax ; VA=004B10AF
c3_at 0xaf, 5, mov eax, strict dword 0x4b55f8 ; VA=004B10B4
c3_at 0xb4, 5, call near 0x4b02fc ; VA=004B10B9
c3_at 0xb9, 5, mov dword [dword 0x901f70], eax ; VA=004B10BE
c3_at 0xbe, 5, mov eax, strict dword 0x4b560c ; VA=004B10C3
c3_at 0xc3, 5, call near 0x4b02fc ; VA=004B10C8
c3_at 0xc8, 5, mov dword [dword 0x901f74], eax ; VA=004B10CD
c3_at 0xcd, 5, mov eax, strict dword 0x4b5620 ; VA=004B10D2
c3_at 0xd2, 5, call near 0x4b02fc ; VA=004B10D7
c3_at 0xd7, 5, mov dword [dword 0x901f78], eax ; VA=004B10DC
c3_at 0xdc, 5, mov eax, strict dword 0x4b5634 ; VA=004B10E1
c3_at 0xe1, 5, call near 0x4b02fc ; VA=004B10E6
c3_at 0xe6, 5, mov dword [dword 0x901f7c], eax ; VA=004B10EB
c3_at 0xeb, 5, mov eax, strict dword 0x4b5648 ; VA=004B10F0
c3_at 0xf0, 5, call near 0x4b02fc ; VA=004B10F5
c3_at 0xf5, 5, mov dword [dword 0x901f80], eax ; VA=004B10FA
c3_at 0xfa, 5, mov eax, strict dword 0x4b565c ; VA=004B10FF
c3_at 0xff, 5, call near 0x4b02fc ; VA=004B1104
c3_at 0x104, 5, mov dword [dword 0x901f84], eax ; VA=004B1109
c3_at 0x109, 5, mov eax, strict dword 0x4b5670 ; VA=004B110E
c3_at 0x10e, 5, call near 0x4b02fc ; VA=004B1113
c3_at 0x113, 5, mov dword [dword 0x901f88], eax ; VA=004B1118
c3_at 0x118, 5, mov eax, strict dword 0x4b5684 ; VA=004B111D
c3_at 0x11d, 5, call near 0x4b02fc ; VA=004B1122
c3_at 0x122, 5, mov dword [dword 0x901f8c], eax ; VA=004B1127
c3_at 0x127, 5, mov eax, strict dword 0x4b5698 ; VA=004B112C
c3_at 0x12c, 5, call near 0x4b02fc ; VA=004B1131
c3_at 0x131, 5, mov dword [dword 0x901f90], eax ; VA=004B1136
c3_at 0x136, 5, mov eax, strict dword 0x4b56ac ; VA=004B113B
c3_at 0x13b, 5, call near 0x4b02fc ; VA=004B1140
c3_at 0x140, 5, mov dword [dword 0x901f94], eax ; VA=004B1145
c3_at 0x145, 5, mov eax, strict dword 0x4b56c0 ; VA=004B114A
c3_at 0x14a, 5, call near 0x4b02fc ; VA=004B114F
c3_at 0x14f, 5, mov dword [dword 0x901f98], eax ; VA=004B1154
c3_at 0x154, 5, mov eax, strict dword 0x4b56d4 ; VA=004B1159
c3_at 0x159, 5, call near 0x4b02fc ; VA=004B115E
c3_at 0x15e, 5, mov dword [dword 0x901f9c], eax ; VA=004B1163
c3_at 0x163, 5, mov eax, strict dword 0x4b56e8 ; VA=004B1168
c3_at 0x168, 5, call near 0x4b02fc ; VA=004B116D
c3_at 0x16d, 5, mov dword [dword 0x901fa0], eax ; VA=004B1172
c3_at 0x172, 5, mov eax, strict dword 0x4b56fc ; VA=004B1177
c3_at 0x177, 5, call near 0x4b02fc ; VA=004B117C
c3_at 0x17c, 5, mov dword [dword 0x901fa4], eax ; VA=004B1181
c3_at 0x181, 5, mov eax, strict dword 0x4b5710 ; VA=004B1186
c3_at 0x186, 5, call near 0x4b02fc ; VA=004B118B
c3_at 0x18b, 5, mov dword [dword 0x901fa8], eax ; VA=004B1190
c3_at 0x190, 5, mov eax, strict dword 0x4b5724 ; VA=004B1195
c3_at 0x195, 5, call near 0x4b02fc ; VA=004B119A
c3_at 0x19a, 5, mov dword [dword 0x901fac], eax ; VA=004B119F
c3_at 0x19f, 5, mov eax, strict dword 0x4b5738 ; VA=004B11A4
c3_at 0x1a4, 5, call near 0x4b02fc ; VA=004B11A9
c3_at 0x1a9, 5, mov dword [dword 0x901fb0], eax ; VA=004B11AE
c3_at 0x1ae, 5, mov eax, strict dword 0x4b574c ; VA=004B11B3
c3_at 0x1b3, 5, call near 0x4b02fc ; VA=004B11B8
c3_at 0x1b8, 5, mov dword [dword 0x901fb4], eax ; VA=004B11BD
c3_at 0x1bd, 5, mov eax, strict dword 0x4b5760 ; VA=004B11C2
c3_at 0x1c2, 5, call near 0x4b02fc ; VA=004B11C7
c3_at 0x1c7, 5, mov dword [dword 0x901fb8], eax ; VA=004B11CC
c3_at 0x1cc, 5, mov eax, strict dword 0x4b5774 ; VA=004B11D1
c3_at 0x1d1, 5, call near 0x4b02fc ; VA=004B11D6
c3_at 0x1d6, 5, mov dword [dword 0x901fbc], eax ; VA=004B11DB
c3_at 0x1db, 5, mov eax, strict dword 0x4b5788 ; VA=004B11E0
c3_at 0x1e0, 5, call near 0x4b02fc ; VA=004B11E5
c3_at 0x1e5, 5, mov dword [dword 0x901fc0], eax ; VA=004B11EA
c3_at 0x1ea, 5, mov eax, strict dword 0x4b57a0 ; VA=004B11EF
c3_at 0x1ef, 5, call near 0x4b02fc ; VA=004B11F4
c3_at 0x1f4, 5, mov dword [dword 0x901fc4], eax ; VA=004B11F9
c3_at 0x1f9, 5, mov eax, strict dword 0x4b57b8 ; VA=004B11FE
c3_at 0x1fe, 5, call near 0x4b02fc ; VA=004B1203
c3_at 0x203, 5, mov dword [dword 0x901fc8], eax ; VA=004B1208
c3_at 0x208, 5, mov eax, strict dword 0x4b57d0 ; VA=004B120D
c3_at 0x20d, 5, call near 0x4b02fc ; VA=004B1212
c3_at 0x212, 5, mov dword [dword 0x901fcc], eax ; VA=004B1217
c3_at 0x217, 5, mov eax, strict dword 0x4b57e8 ; VA=004B121C
c3_at 0x21c, 5, call near 0x4b02fc ; VA=004B1221
c3_at 0x221, 5, mov dword [dword 0x901fd0], eax ; VA=004B1226
c3_at 0x226, 5, mov eax, strict dword 0x4b5800 ; VA=004B122B
c3_at 0x22b, 5, call near 0x4b02fc ; VA=004B1230
c3_at 0x230, 5, mov dword [dword 0x901fd4], eax ; VA=004B1235
c3_at 0x235, 5, mov eax, strict dword 0x4b5818 ; VA=004B123A
c3_at 0x23a, 5, call near 0x4b02fc ; VA=004B123F
c3_at 0x23f, 5, mov dword [dword 0x901fd8], eax ; VA=004B1244
c3_at 0x244, 5, mov eax, strict dword 0x4b5830 ; VA=004B1249
c3_at 0x249, 5, call near 0x4b02fc ; VA=004B124E
c3_at 0x24e, 5, mov dword [dword 0x901fdc], eax ; VA=004B1253
c3_at 0x253, 5, mov eax, strict dword 0x4b5844 ; VA=004B1258
c3_at 0x258, 5, call near 0x4b02fc ; VA=004B125D
c3_at 0x25d, 5, mov dword [dword 0x901fe0], eax ; VA=004B1262
c3_at 0x262, 5, mov eax, strict dword 0x4b5858 ; VA=004B1267
c3_at 0x267, 5, call near 0x4b02fc ; VA=004B126C
c3_at 0x26c, 5, mov dword [dword 0x901fe4], eax ; VA=004B1271
c3_at 0x271, 5, mov eax, strict dword 0x4b586c ; VA=004B1276
c3_at 0x276, 5, call near 0x4b02fc ; VA=004B127B
c3_at 0x27b, 5, mov dword [dword 0x901fe8], eax ; VA=004B1280
c3_at 0x280, 5, mov eax, strict dword 0x4b5880 ; VA=004B1285
c3_at 0x285, 5, call near 0x4b02fc ; VA=004B128A
c3_at 0x28a, 5, mov dword [dword 0x901fec], eax ; VA=004B128F
c3_at 0x28f, 5, mov eax, strict dword 0x4b5894 ; VA=004B1294
c3_at 0x294, 5, call near 0x4b02fc ; VA=004B1299
c3_at 0x299, 5, mov dword [dword 0x901ff0], eax ; VA=004B129E
c3_at 0x29e, 5, mov eax, strict dword 0x4b58a8 ; VA=004B12A3
c3_at 0x2a3, 5, call near 0x4b02fc ; VA=004B12A8
c3_at 0x2a8, 5, mov dword [dword 0x901ff4], eax ; VA=004B12AD
c3_at 0x2ad, 5, mov eax, strict dword 0x4b58bc ; VA=004B12B2
c3_at 0x2b2, 5, call near 0x4b02fc ; VA=004B12B7
c3_at 0x2b7, 5, mov dword [dword 0x901ff8], eax ; VA=004B12BC
c3_at 0x2bc, 5, mov eax, strict dword 0x4b58d0 ; VA=004B12C1
c3_at 0x2c1, 5, call near 0x4b02fc ; VA=004B12C6
c3_at 0x2c6, 5, mov dword [dword 0x901ffc], eax ; VA=004B12CB
c3_at 0x2cb, 5, mov eax, strict dword 0x4b58e4 ; VA=004B12D0
c3_at 0x2d0, 5, call near 0x4b02fc ; VA=004B12D5
c3_at 0x2d5, 5, mov dword [dword 0x902000], eax ; VA=004B12DA
c3_at 0x2da, 5, mov eax, strict dword 0x4b58f8 ; VA=004B12DF
c3_at 0x2df, 5, call near 0x4b02fc ; VA=004B12E4
c3_at 0x2e4, 5, mov dword [dword 0x902004], eax ; VA=004B12E9
c3_at 0x2e9, 5, mov eax, strict dword 0x4b590c ; VA=004B12EE
c3_at 0x2ee, 5, call near 0x4b02fc ; VA=004B12F3
c3_at 0x2f3, 5, mov dword [dword 0x902008], eax ; VA=004B12F8
c3_at 0x2f8, 5, mov eax, strict dword 0x4b5920 ; VA=004B12FD
c3_at 0x2fd, 5, call near 0x4b02fc ; VA=004B1302
c3_at 0x302, 5, mov dword [dword 0x90200c], eax ; VA=004B1307
c3_at 0x307, 5, mov eax, strict dword 0x4b5934 ; VA=004B130C
c3_at 0x30c, 5, call near 0x4b02fc ; VA=004B1311
c3_at 0x311, 5, mov dword [dword 0x902010], eax ; VA=004B1316
c3_at 0x316, 5, mov eax, strict dword 0x4b5948 ; VA=004B131B
c3_at 0x31b, 5, call near 0x4b02fc ; VA=004B1320
c3_at 0x320, 5, mov dword [dword 0x902014], eax ; VA=004B1325
c3_at 0x325, 5, mov eax, strict dword 0x4b595c ; VA=004B132A
c3_at 0x32a, 5, call near 0x4b02fc ; VA=004B132F
c3_at 0x32f, 5, mov dword [dword 0x902018], eax ; VA=004B1334
c3_at 0x334, 5, mov eax, strict dword 0x4b5970 ; VA=004B1339
c3_at 0x339, 5, call near 0x4b02fc ; VA=004B133E
c3_at 0x33e, 5, mov dword [dword 0x90201c], eax ; VA=004B1343
c3_at 0x343, 5, mov eax, strict dword 0x4b5984 ; VA=004B1348
c3_at 0x348, 5, call near 0x4b02fc ; VA=004B134D
c3_at 0x34d, 5, mov dword [dword 0x902020], eax ; VA=004B1352
c3_at 0x352, 5, mov eax, strict dword 0x4b5998 ; VA=004B1357
c3_at 0x357, 5, call near 0x4b02fc ; VA=004B135C
c3_at 0x35c, 5, mov dword [dword 0x902024], eax ; VA=004B1361
c3_at 0x361, 5, mov eax, strict dword 0x4b59ac ; VA=004B1366
c3_at 0x366, 5, call near 0x4b02fc ; VA=004B136B
c3_at 0x36b, 5, mov dword [dword 0x902028], eax ; VA=004B1370
c3_at 0x370, 5, mov eax, strict dword 0x4b59c0 ; VA=004B1375
c3_at 0x375, 5, call near 0x4b02fc ; VA=004B137A
c3_at 0x37a, 5, mov dword [dword 0x90202c], eax ; VA=004B137F
c3_at 0x37f, 5, mov eax, strict dword 0x4b59d8 ; VA=004B1384
c3_at 0x384, 5, call near 0x4b02fc ; VA=004B1389
c3_at 0x389, 5, mov dword [dword 0x902030], eax ; VA=004B138E
c3_at 0x38e, 5, mov eax, strict dword 0x4b59f0 ; VA=004B1393
c3_at 0x393, 5, call near 0x4b02fc ; VA=004B1398
c3_at 0x398, 5, mov dword [dword 0x902034], eax ; VA=004B139D
c3_at 0x39d, 5, mov eax, strict dword 0x4b5a08 ; VA=004B13A2
c3_at 0x3a2, 5, call near 0x4b02fc ; VA=004B13A7
c3_at 0x3a7, 5, mov dword [dword 0x902038], eax ; VA=004B13AC
c3_at 0x3ac, 5, mov eax, strict dword 0x4b5a18 ; VA=004B13B1
c3_at 0x3b1, 5, call near 0x4b02fc ; VA=004B13B6
c3_at 0x3b6, 5, mov dword [dword 0x90203c], eax ; VA=004B13BB
c3_at 0x3bb, 5, mov eax, strict dword 0x4b5a28 ; VA=004B13C0
c3_at 0x3c0, 5, call near 0x4b02fc ; VA=004B13C5
c3_at 0x3c5, 5, mov dword [dword 0x902040], eax ; VA=004B13CA
c3_at 0x3ca, 5, mov eax, strict dword 0x4b5a38 ; VA=004B13CF
c3_at 0x3cf, 5, call near 0x4b02fc ; VA=004B13D4
c3_at 0x3d4, 5, mov dword [dword 0x902044], eax ; VA=004B13D9
c3_at 0x3d9, 5, mov eax, strict dword 0x4b5a48 ; VA=004B13DE
c3_at 0x3de, 5, call near 0x4b02fc ; VA=004B13E3
c3_at 0x3e3, 5, mov dword [dword 0x902048], eax ; VA=004B13E8
c3_at 0x3e8, 5, mov eax, strict dword 0x4b5a58 ; VA=004B13ED
c3_at 0x3ed, 5, call near 0x4b02fc ; VA=004B13F2
c3_at 0x3f2, 5, mov dword [dword 0x90204c], eax ; VA=004B13F7
c3_at 0x3f7, 5, mov eax, strict dword 0x4b5a68 ; VA=004B13FC
c3_at 0x3fc, 5, call near 0x4b02fc ; VA=004B1401
c3_at 0x401, 5, mov dword [dword 0x902050], eax ; VA=004B1406
c3_at 0x406, 5, mov eax, strict dword 0x4b5a78 ; VA=004B140B
c3_at 0x40b, 5, call near 0x4b02fc ; VA=004B1410
c3_at 0x410, 5, mov dword [dword 0x902054], eax ; VA=004B1415
c3_at 0x415, 5, mov eax, strict dword 0x4b5a88 ; VA=004B141A
c3_at 0x41a, 5, call near 0x4b02fc ; VA=004B141F
c3_at 0x41f, 5, mov dword [dword 0x902058], eax ; VA=004B1424
c3_at 0x424, 5, mov eax, strict dword 0x4b5a98 ; VA=004B1429
c3_at 0x429, 5, call near 0x4b02fc ; VA=004B142E
c3_at 0x42e, 5, mov dword [dword 0x90205c], eax ; VA=004B1433
c3_at 0x433, 5, mov eax, strict dword 0x4b5ab0 ; VA=004B1438
c3_at 0x438, 5, call near 0x4b02fc ; VA=004B143D
c3_at 0x43d, 5, mov dword [dword 0x902060], eax ; VA=004B1442
c3_at 0x442, 5, mov eax, strict dword 0x4b5ac8 ; VA=004B1447
c3_at 0x447, 5, call near 0x4b02fc ; VA=004B144C
c3_at 0x44c, 5, mov dword [dword 0x902064], eax ; VA=004B1451
c3_at 0x451, 5, mov eax, strict dword 0x4b5ae4 ; VA=004B1456
c3_at 0x456, 5, call near 0x4b02fc ; VA=004B145B
c3_at 0x45b, 5, mov dword [dword 0x902068], eax ; VA=004B1460
c3_at 0x460, 5, mov eax, strict dword 0x4b5afc ; VA=004B1465
c3_at 0x465, 5, call near 0x4b02fc ; VA=004B146A
c3_at 0x46a, 5, mov dword [dword 0x90206c], eax ; VA=004B146F
c3_at 0x46f, 5, mov eax, strict dword 0x4b5b0c ; VA=004B1474
c3_at 0x474, 5, call near 0x4b02fc ; VA=004B1479
c3_at 0x479, 5, mov dword [dword 0x902070], eax ; VA=004B147E
c3_at 0x47e, 5, mov eax, strict dword 0x4b5b20 ; VA=004B1483
c3_at 0x483, 5, call near 0x4b02fc ; VA=004B1488
c3_at 0x488, 5, mov dword [dword 0x902074], eax ; VA=004B148D
c3_at 0x48d, 5, mov eax, strict dword 0x4b5b34 ; VA=004B1492
c3_at 0x492, 5, call near 0x4b02fc ; VA=004B1497
c3_at 0x497, 5, mov dword [dword 0x902078], eax ; VA=004B149C
c3_at 0x49c, 5, mov eax, strict dword 0x4b5b4c ; VA=004B14A1
c3_at 0x4a1, 5, call near 0x4b02fc ; VA=004B14A6
c3_at 0x4a6, 5, mov dword [dword 0x90207c], eax ; VA=004B14AB
c3_at 0x4ab, 5, mov eax, strict dword 0x4b5b64 ; VA=004B14B0
c3_at 0x4b0, 5, call near 0x4b02fc ; VA=004B14B5
c3_at 0x4b5, 5, mov dword [dword 0x902080], eax ; VA=004B14BA
c3_at 0x4ba, 5, mov eax, strict dword 0x4b5b74 ; VA=004B14BF
c3_at 0x4bf, 5, call near 0x4b02fc ; VA=004B14C4
c3_at 0x4c4, 5, mov dword [dword 0x902084], eax ; VA=004B14C9
c3_at 0x4c9, 5, mov eax, strict dword 0x4b5b84 ; VA=004B14CE
c3_at 0x4ce, 5, call near 0x4b02fc ; VA=004B14D3
c3_at 0x4d3, 5, mov dword [dword 0x902088], eax ; VA=004B14D8
c3_at 0x4d8, 5, mov eax, strict dword 0x4b5b94 ; VA=004B14DD
c3_at 0x4dd, 5, call near 0x4b02fc ; VA=004B14E2
c3_at 0x4e2, 5, mov dword [dword 0x90208c], eax ; VA=004B14E7
c3_at 0x4e7, 5, mov eax, strict dword 0x4b5ba0 ; VA=004B14EC
c3_at 0x4ec, 5, call near 0x4b02fc ; VA=004B14F1
c3_at 0x4f1, 5, mov dword [dword 0x902090], eax ; VA=004B14F6
c3_at 0x4f6, 5, mov eax, strict dword 0x4b5bac ; VA=004B14FB
c3_at 0x4fb, 5, call near 0x4b02fc ; VA=004B1500
c3_at 0x500, 5, mov dword [dword 0x902094], eax ; VA=004B1505
c3_at 0x505, 5, mov eax, strict dword 0x4b5bbc ; VA=004B150A
c3_at 0x50a, 5, call near 0x4b02fc ; VA=004B150F
c3_at 0x50f, 5, mov dword [dword 0x902098], eax ; VA=004B1514
c3_at 0x514, 5, mov eax, strict dword 0x4b5bd0 ; VA=004B1519
c3_at 0x519, 5, call near 0x4b02fc ; VA=004B151E
c3_at 0x51e, 5, mov dword [dword 0x90209c], eax ; VA=004B1523
c3_at 0x523, 5, mov eax, strict dword 0x4b5be4 ; VA=004B1528
c3_at 0x528, 5, call near 0x4b02fc ; VA=004B152D
c3_at 0x52d, 5, mov dword [dword 0x9020a0], eax ; VA=004B1532
c3_at 0x532, 5, mov eax, strict dword 0x4b5c00 ; VA=004B1537
c3_at 0x537, 5, call near 0x4b02fc ; VA=004B153C
c3_at 0x53c, 5, mov dword [dword 0x9020a4], eax ; VA=004B1541
c3_at 0x541, 5, mov eax, strict dword 0x4b5c18 ; VA=004B1546
c3_at 0x546, 5, call near 0x4b02fc ; VA=004B154B
c3_at 0x54b, 5, mov dword [dword 0x9020a8], eax ; VA=004B1550
c3_at 0x550, 5, mov eax, strict dword 0x4b5c34 ; VA=004B1555
c3_at 0x555, 5, call near 0x4b02fc ; VA=004B155A
c3_at 0x55a, 5, mov dword [dword 0x9020ac], eax ; VA=004B155F
c3_at 0x55f, 5, mov eax, strict dword 0x4b5c54 ; VA=004B1564
c3_at 0x564, 5, call near 0x4b02fc ; VA=004B1569
c3_at 0x569, 5, mov dword [dword 0x9020b0], eax ; VA=004B156E
c3_at 0x56e, 5, mov eax, strict dword 0x4b5c64 ; VA=004B1573
c3_at 0x573, 5, call near 0x4b02fc ; VA=004B1578
c3_at 0x578, 5, mov dword [dword 0x9020b4], eax ; VA=004B157D
c3_at 0x57d, 5, mov eax, strict dword 0x4b5c78 ; VA=004B1582
c3_at 0x582, 5, call near 0x4b02fc ; VA=004B1587
c3_at 0x587, 5, mov dword [dword 0x9020b8], eax ; VA=004B158C
c3_at 0x58c, 5, mov eax, strict dword 0x4b5c88 ; VA=004B1591
c3_at 0x591, 5, call near 0x4b02fc ; VA=004B1596
c3_at 0x596, 5, mov dword [dword 0x9020bc], eax ; VA=004B159B
c3_at 0x59b, 5, mov eax, strict dword 0x4b5c98 ; VA=004B15A0
c3_at 0x5a0, 5, call near 0x4b02fc ; VA=004B15A5
c3_at 0x5a5, 5, mov dword [dword 0x9020c0], eax ; VA=004B15AA
c3_at 0x5aa, 5, mov eax, strict dword 0x4b5ca8 ; VA=004B15AF
c3_at 0x5af, 5, call near 0x4b02fc ; VA=004B15B4
c3_at 0x5b4, 5, mov dword [dword 0x9020c4], eax ; VA=004B15B9
c3_at 0x5b9, 5, mov eax, strict dword 0x4b5cc0 ; VA=004B15BE
c3_at 0x5be, 5, call near 0x4b02fc ; VA=004B15C3
c3_at 0x5c3, 5, mov dword [dword 0x9020c8], eax ; VA=004B15C8
c3_at 0x5c8, 5, mov eax, strict dword 0x4b5cd8 ; VA=004B15CD
c3_at 0x5cd, 5, call near 0x4b02fc ; VA=004B15D2
c3_at 0x5d2, 5, mov dword [dword 0x9020cc], eax ; VA=004B15D7
c3_at 0x5d7, 5, mov eax, strict dword 0x4b5ce4 ; VA=004B15DC
c3_at 0x5dc, 5, call near 0x4b02fc ; VA=004B15E1
c3_at 0x5e1, 5, mov dword [dword 0x9020d0], eax ; VA=004B15E6
c3_at 0x5e6, 5, mov eax, strict dword 0x4b5cfc ; VA=004B15EB
c3_at 0x5eb, 5, call near 0x4b02fc ; VA=004B15F0
c3_at 0x5f0, 5, mov dword [dword 0x9020d4], eax ; VA=004B15F5
c3_at 0x5f5, 5, mov eax, strict dword 0x4b5d10 ; VA=004B15FA
c3_at 0x5fa, 5, call near 0x4b02fc ; VA=004B15FF
c3_at 0x5ff, 5, mov dword [dword 0x9020d8], eax ; VA=004B1604
c3_at 0x604, 5, mov eax, strict dword 0x4b5d2c ; VA=004B1609
c3_at 0x609, 5, call near 0x4b02fc ; VA=004B160E
c3_at 0x60e, 5, mov dword [dword 0x902784], eax ; VA=004B1613
c3_at 0x613, 5, mov eax, strict dword 0x4b5d40 ; VA=004B1618
c3_at 0x618, 5, call near 0x4b02fc ; VA=004B161D
c3_at 0x61d, 5, mov dword [dword 0x9020dc], eax ; VA=004B1622
c3_at 0x622, 5, mov eax, strict dword 0x4b5d58 ; VA=004B1627
c3_at 0x627, 5, call near 0x4b02fc ; VA=004B162C
c3_at 0x62c, 5, mov dword [dword 0x9020e0], eax ; VA=004B1631
c3_at 0x631, 5, mov eax, strict dword 0x4b5d70 ; VA=004B1636
c3_at 0x636, 5, call near 0x4b02fc ; VA=004B163B
c3_at 0x63b, 5, mov dword [dword 0x9020e8], eax ; VA=004B1640
c3_at 0x640, 5, mov eax, strict dword 0x4b5d84 ; VA=004B1645
c3_at 0x645, 5, call near 0x4b02fc ; VA=004B164A
c3_at 0x64a, 5, mov dword [dword 0x9020ec], eax ; VA=004B164F
c3_at 0x64f, 5, mov eax, strict dword 0x4b5da0 ; VA=004B1654
c3_at 0x654, 5, call near 0x4b02fc ; VA=004B1659
c3_at 0x659, 5, mov dword [dword 0x9020f0], eax ; VA=004B165E
c3_at 0x65e, 5, mov eax, strict dword 0x4b5db0 ; VA=004B1663
c3_at 0x663, 5, call near 0x4b02fc ; VA=004B1668
c3_at 0x668, 5, mov dword [dword 0x9020f4], eax ; VA=004B166D
c3_at 0x66d, 5, mov eax, strict dword 0x4b5dc8 ; VA=004B1672
c3_at 0x672, 5, call near 0x4b02fc ; VA=004B1677
c3_at 0x677, 5, mov dword [dword 0x9020e4], eax ; VA=004B167C
c3_at 0x67c, 5, mov eax, strict dword 0x4b5ddc ; VA=004B1681
c3_at 0x681, 5, call near 0x4b02fc ; VA=004B1686
c3_at 0x686, 5, mov dword [dword 0x9020f8], eax ; VA=004B168B
c3_at 0x68b, 5, mov eax, strict dword 0x4b5df4 ; VA=004B1690
c3_at 0x690, 5, call near 0x4b02fc ; VA=004B1695
c3_at 0x695, 5, mov dword [dword 0x9020fc], eax ; VA=004B169A
c3_at 0x69a, 5, mov eax, strict dword 0x4b5e10 ; VA=004B169F
c3_at 0x69f, 5, call near 0x4b02fc ; VA=004B16A4
c3_at 0x6a4, 5, mov dword [dword 0x902100], eax ; VA=004B16A9
c3_at 0x6a9, 5, mov eax, strict dword 0x4b5e30 ; VA=004B16AE
c3_at 0x6ae, 5, call near 0x4b02fc ; VA=004B16B3
c3_at 0x6b3, 5, mov dword [dword 0x902170], eax ; VA=004B16B8
c3_at 0x6b8, 5, mov eax, strict dword 0x4b5e44 ; VA=004B16BD
c3_at 0x6bd, 5, call near 0x4b02fc ; VA=004B16C2
c3_at 0x6c2, 5, mov dword [dword 0x902174], eax ; VA=004B16C7
c3_at 0x6c7, 5, mov eax, strict dword 0x4b5e60 ; VA=004B16CC
c3_at 0x6cc, 5, call near 0x4b02fc ; VA=004B16D1
c3_at 0x6d1, 5, mov dword [dword 0x902178], eax ; VA=004B16D6
c3_at 0x6d6, 5, mov eax, strict dword 0x4b5e78 ; VA=004B16DB
c3_at 0x6db, 5, call near 0x4b02fc ; VA=004B16E0
c3_at 0x6e0, 5, mov dword [dword 0x90217c], eax ; VA=004B16E5
c3_at 0x6e5, 5, mov eax, strict dword 0x4b5e90 ; VA=004B16EA
c3_at 0x6ea, 5, call near 0x4b02fc ; VA=004B16EF
c3_at 0x6ef, 5, mov dword [dword 0x902180], eax ; VA=004B16F4
c3_at 0x6f4, 5, mov eax, strict dword 0x4b5ea8 ; VA=004B16F9
c3_at 0x6f9, 5, call near 0x4b02fc ; VA=004B16FE
c3_at 0x6fe, 5, mov dword [dword 0x902184], eax ; VA=004B1703
c3_at 0x703, 5, mov eax, strict dword 0x4b5ec0 ; VA=004B1708
c3_at 0x708, 5, call near 0x4b02fc ; VA=004B170D
c3_at 0x70d, 5, mov dword [dword 0x902188], eax ; VA=004B1712
c3_at 0x712, 5, mov eax, strict dword 0x4b5ed8 ; VA=004B1717
c3_at 0x717, 5, call near 0x4b02fc ; VA=004B171C
c3_at 0x71c, 5, mov dword [dword 0x90218c], eax ; VA=004B1721
c3_at 0x721, 5, mov eax, strict dword 0x4b5ef0 ; VA=004B1726
c3_at 0x726, 5, call near 0x4b02fc ; VA=004B172B
c3_at 0x72b, 5, mov dword [dword 0x902190], eax ; VA=004B1730
c3_at 0x730, 5, mov eax, strict dword 0x4b5f08 ; VA=004B1735
c3_at 0x735, 5, call near 0x4b02fc ; VA=004B173A
c3_at 0x73a, 5, mov dword [dword 0x902194], eax ; VA=004B173F
c3_at 0x73f, 5, mov eax, strict dword 0x4b5f20 ; VA=004B1744
c3_at 0x744, 5, call near 0x4b02fc ; VA=004B1749
c3_at 0x749, 5, mov dword [dword 0x902198], eax ; VA=004B174E
c3_at 0x74e, 5, mov eax, strict dword 0x4b5f38 ; VA=004B1753
c3_at 0x753, 5, call near 0x4b02fc ; VA=004B1758
c3_at 0x758, 5, mov dword [dword 0x90219c], eax ; VA=004B175D
c3_at 0x75d, 5, mov eax, strict dword 0x4b5f50 ; VA=004B1762
c3_at 0x762, 5, call near 0x4b02fc ; VA=004B1767
c3_at 0x767, 5, mov dword [dword 0x9021a0], eax ; VA=004B176C
c3_at 0x76c, 5, mov eax, strict dword 0x4b5f68 ; VA=004B1771
c3_at 0x771, 5, call near 0x4b02fc ; VA=004B1776
c3_at 0x776, 5, mov dword [dword 0x9021a4], eax ; VA=004B177B
c3_at 0x77b, 5, mov eax, strict dword 0x4b5f80 ; VA=004B1780
c3_at 0x780, 5, call near 0x4b02fc ; VA=004B1785
c3_at 0x785, 5, mov dword [dword 0x9021a8], eax ; VA=004B178A
c3_at 0x78a, 5, mov eax, strict dword 0x4b5f98 ; VA=004B178F
c3_at 0x78f, 5, call near 0x4b02fc ; VA=004B1794
c3_at 0x794, 5, mov dword [dword 0x9021ac], eax ; VA=004B1799
c3_at 0x799, 5, mov eax, strict dword 0x4b5fb0 ; VA=004B179E
c3_at 0x79e, 5, call near 0x4b02fc ; VA=004B17A3
c3_at 0x7a3, 5, mov dword [dword 0x9021b0], eax ; VA=004B17A8
c3_at 0x7a8, 5, mov eax, strict dword 0x4b5fc8 ; VA=004B17AD
c3_at 0x7ad, 5, call near 0x4b02fc ; VA=004B17B2
c3_at 0x7b2, 5, mov dword [dword 0x9021b4], eax ; VA=004B17B7
c3_at 0x7b7, 5, mov eax, strict dword 0x4b5fe0 ; VA=004B17BC
c3_at 0x7bc, 5, call near 0x4b02fc ; VA=004B17C1
c3_at 0x7c1, 5, mov dword [dword 0x9021b8], eax ; VA=004B17C6
c3_at 0x7c6, 5, mov eax, strict dword 0x4b5ff8 ; VA=004B17CB
c3_at 0x7cb, 5, call near 0x4b02fc ; VA=004B17D0
c3_at 0x7d0, 5, mov dword [dword 0x9021bc], eax ; VA=004B17D5
c3_at 0x7d5, 5, mov eax, strict dword 0x4b6010 ; VA=004B17DA
c3_at 0x7da, 5, call near 0x4b02fc ; VA=004B17DF
c3_at 0x7df, 5, mov dword [dword 0x9021c0], eax ; VA=004B17E4
c3_at 0x7e4, 5, mov eax, strict dword 0x4b6028 ; VA=004B17E9
c3_at 0x7e9, 5, call near 0x4b02fc ; VA=004B17EE
c3_at 0x7ee, 5, mov dword [dword 0x9021c4], eax ; VA=004B17F3
c3_at 0x7f3, 5, mov eax, strict dword 0x4b6040 ; VA=004B17F8
c3_at 0x7f8, 5, call near 0x4b02fc ; VA=004B17FD
c3_at 0x7fd, 5, mov dword [dword 0x9021c8], eax ; VA=004B1802
c3_at 0x802, 5, mov eax, strict dword 0x4b6058 ; VA=004B1807
c3_at 0x807, 5, call near 0x4b02fc ; VA=004B180C
c3_at 0x80c, 5, mov dword [dword 0x9021cc], eax ; VA=004B1811
c3_at 0x811, 5, mov eax, strict dword 0x4b6070 ; VA=004B1816
c3_at 0x816, 5, call near 0x4b02fc ; VA=004B181B
c3_at 0x81b, 5, mov dword [dword 0x9021d0], eax ; VA=004B1820
c3_at 0x820, 5, mov eax, strict dword 0x4b6088 ; VA=004B1825
c3_at 0x825, 5, call near 0x4b02fc ; VA=004B182A
c3_at 0x82a, 5, mov dword [dword 0x9021d4], eax ; VA=004B182F
c3_at 0x82f, 5, mov eax, strict dword 0x4b60a0 ; VA=004B1834
c3_at 0x834, 5, call near 0x4b02fc ; VA=004B1839
c3_at 0x839, 5, mov dword [dword 0x9021d8], eax ; VA=004B183E
c3_at 0x83e, 5, mov eax, strict dword 0x4b60b8 ; VA=004B1843
c3_at 0x843, 5, call near 0x4b02fc ; VA=004B1848
c3_at 0x848, 5, mov dword [dword 0x9021dc], eax ; VA=004B184D
c3_at 0x84d, 5, mov eax, strict dword 0x4b60d0 ; VA=004B1852
c3_at 0x852, 5, call near 0x4b02fc ; VA=004B1857
c3_at 0x857, 5, mov dword [dword 0x9021e0], eax ; VA=004B185C
c3_at 0x85c, 5, mov eax, strict dword 0x4b60e8 ; VA=004B1861
c3_at 0x861, 5, call near 0x4b02fc ; VA=004B1866
c3_at 0x866, 5, mov dword [dword 0x9021e4], eax ; VA=004B186B
c3_at 0x86b, 5, mov eax, strict dword 0x4b6100 ; VA=004B1870
c3_at 0x870, 5, call near 0x4b02fc ; VA=004B1875
c3_at 0x875, 5, mov dword [dword 0x9021e8], eax ; VA=004B187A
c3_at 0x87a, 5, mov eax, strict dword 0x4b6118 ; VA=004B187F
c3_at 0x87f, 5, call near 0x4b02fc ; VA=004B1884
c3_at 0x884, 5, mov dword [dword 0x9021ec], eax ; VA=004B1889
c3_at 0x889, 5, mov eax, strict dword 0x4b6130 ; VA=004B188E
c3_at 0x88e, 5, call near 0x4b02fc ; VA=004B1893
c3_at 0x893, 5, mov dword [dword 0x9021f0], eax ; VA=004B1898
c3_at 0x898, 5, mov eax, strict dword 0x4b6148 ; VA=004B189D
c3_at 0x89d, 5, call near 0x4b02fc ; VA=004B18A2
c3_at 0x8a2, 5, mov dword [dword 0x9021f4], eax ; VA=004B18A7
c3_at 0x8a7, 5, mov eax, strict dword 0x4b6160 ; VA=004B18AC
c3_at 0x8ac, 5, call near 0x4b02fc ; VA=004B18B1
c3_at 0x8b1, 5, mov dword [dword 0x9021f8], eax ; VA=004B18B6
c3_at 0x8b6, 5, mov eax, strict dword 0x4b617c ; VA=004B18BB
c3_at 0x8bb, 5, call near 0x4b02fc ; VA=004B18C0
c3_at 0x8c0, 5, mov dword [dword 0x9021fc], eax ; VA=004B18C5
c3_at 0x8c5, 5, mov eax, strict dword 0x4b6198 ; VA=004B18CA
c3_at 0x8ca, 5, call near 0x4b02fc ; VA=004B18CF
c3_at 0x8cf, 5, mov dword [dword 0x902200], eax ; VA=004B18D4
c3_at 0x8d4, 5, mov eax, strict dword 0x4b61b4 ; VA=004B18D9
c3_at 0x8d9, 5, call near 0x4b02fc ; VA=004B18DE
c3_at 0x8de, 5, mov dword [dword 0x902204], eax ; VA=004B18E3
c3_at 0x8e3, 5, mov eax, strict dword 0x4b61d0 ; VA=004B18E8
c3_at 0x8e8, 5, call near 0x4b02fc ; VA=004B18ED
c3_at 0x8ed, 5, mov dword [dword 0x902208], eax ; VA=004B18F2
c3_at 0x8f2, 5, mov eax, strict dword 0x4b61e4 ; VA=004B18F7
c3_at 0x8f7, 5, call near 0x4b02fc ; VA=004B18FC
c3_at 0x8fc, 5, mov dword [dword 0x90220c], eax ; VA=004B1901
c3_at 0x901, 5, mov eax, strict dword 0x4b6200 ; VA=004B1906
c3_at 0x906, 5, call near 0x4b02fc ; VA=004B190B
c3_at 0x90b, 5, mov dword [dword 0x902210], eax ; VA=004B1910
c3_at 0x910, 5, mov eax, strict dword 0x4b621c ; VA=004B1915
c3_at 0x915, 5, call near 0x4b02fc ; VA=004B191A
c3_at 0x91a, 5, mov dword [dword 0x902214], eax ; VA=004B191F
c3_at 0x91f, 5, mov eax, strict dword 0x4b6238 ; VA=004B1924
c3_at 0x924, 5, call near 0x4b02fc ; VA=004B1929
c3_at 0x929, 5, mov dword [dword 0x902218], eax ; VA=004B192E
c3_at 0x92e, 5, mov eax, strict dword 0x4b6258 ; VA=004B1933
c3_at 0x933, 5, call near 0x4b02fc ; VA=004B1938
c3_at 0x938, 5, mov dword [dword 0x90221c], eax ; VA=004B193D
c3_at 0x93d, 5, mov eax, strict dword 0x4b6278 ; VA=004B1942
c3_at 0x942, 5, call near 0x4b02fc ; VA=004B1947
c3_at 0x947, 5, mov dword [dword 0x902220], eax ; VA=004B194C
c3_at 0x94c, 5, mov eax, strict dword 0x4b6298 ; VA=004B1951
c3_at 0x951, 5, call near 0x4b02fc ; VA=004B1956
c3_at 0x956, 5, mov dword [dword 0x902224], eax ; VA=004B195B
c3_at 0x95b, 5, mov eax, strict dword 0x4b62b4 ; VA=004B1960
c3_at 0x960, 5, call near 0x4b02fc ; VA=004B1965
c3_at 0x965, 5, mov dword [dword 0x902228], eax ; VA=004B196A
c3_at 0x96a, 5, mov eax, strict dword 0x4b62cc ; VA=004B196F
c3_at 0x96f, 5, call near 0x4b02fc ; VA=004B1974
c3_at 0x974, 5, mov dword [dword 0x90222c], eax ; VA=004B1979
c3_at 0x979, 5, mov eax, strict dword 0x4b62e4 ; VA=004B197E
c3_at 0x97e, 5, call near 0x4b02fc ; VA=004B1983
c3_at 0x983, 5, mov dword [dword 0x902230], eax ; VA=004B1988
c3_at 0x988, 5, mov eax, strict dword 0x4b62f4 ; VA=004B198D
c3_at 0x98d, 5, call near 0x4b02fc ; VA=004B1992
c3_at 0x992, 5, mov dword [dword 0x902234], eax ; VA=004B1997
c3_at 0x997, 5, mov eax, strict dword 0x4b6304 ; VA=004B199C
c3_at 0x99c, 5, call near 0x4b02fc ; VA=004B19A1
c3_at 0x9a1, 5, mov dword [dword 0x902238], eax ; VA=004B19A6
c3_at 0x9a6, 5, mov eax, strict dword 0x4b6314 ; VA=004B19AB
c3_at 0x9ab, 5, call near 0x4b02fc ; VA=004B19B0
c3_at 0x9b0, 5, mov dword [dword 0x90223c], eax ; VA=004B19B5
c3_at 0x9b5, 5, mov eax, strict dword 0x4b6324 ; VA=004B19BA
c3_at 0x9ba, 5, call near 0x4b02fc ; VA=004B19BF
c3_at 0x9bf, 5, mov dword [dword 0x902240], eax ; VA=004B19C4
c3_at 0x9c4, 5, mov eax, strict dword 0x4b6334 ; VA=004B19C9
c3_at 0x9c9, 5, call near 0x4b02fc ; VA=004B19CE
c3_at 0x9ce, 5, mov dword [dword 0x902244], eax ; VA=004B19D3
c3_at 0x9d3, 5, mov eax, strict dword 0x4b6344 ; VA=004B19D8
c3_at 0x9d8, 5, call near 0x4b02fc ; VA=004B19DD
c3_at 0x9dd, 5, mov dword [dword 0x902248], eax ; VA=004B19E2
c3_at 0x9e2, 5, mov eax, strict dword 0x4b6354 ; VA=004B19E7
c3_at 0x9e7, 5, call near 0x4b02fc ; VA=004B19EC
c3_at 0x9ec, 5, mov dword [dword 0x90224c], eax ; VA=004B19F1
c3_at 0x9f1, 5, mov eax, strict dword 0x4b6364 ; VA=004B19F6
c3_at 0x9f6, 5, call near 0x4b02fc ; VA=004B19FB
c3_at 0x9fb, 5, mov dword [dword 0x902250], eax ; VA=004B1A00
c3_at 0xa00, 5, mov eax, strict dword 0x4b6378 ; VA=004B1A05
c3_at 0xa05, 5, call near 0x4b02fc ; VA=004B1A0A
c3_at 0xa0a, 5, mov dword [dword 0x902254], eax ; VA=004B1A0F
c3_at 0xa0f, 5, mov eax, strict dword 0x4b638c ; VA=004B1A14
c3_at 0xa14, 5, call near 0x4b02fc ; VA=004B1A19
c3_at 0xa19, 5, mov dword [dword 0x902258], eax ; VA=004B1A1E
c3_at 0xa1e, 5, mov eax, strict dword 0x4b63a8 ; VA=004B1A23
c3_at 0xa23, 5, call near 0x4b02fc ; VA=004B1A28
c3_at 0xa28, 5, mov dword [dword 0x90225c], eax ; VA=004B1A2D
c3_at 0xa2d, 5, mov eax, strict dword 0x4b63bc ; VA=004B1A32
c3_at 0xa32, 5, call near 0x4b02fc ; VA=004B1A37
c3_at 0xa37, 5, mov dword [dword 0x902260], eax ; VA=004B1A3C
c3_at 0xa3c, 5, mov eax, strict dword 0x4b63d0 ; VA=004B1A41
c3_at 0xa41, 5, call near 0x4b02fc ; VA=004B1A46
c3_at 0xa46, 5, mov dword [dword 0x902264], eax ; VA=004B1A4B
c3_at 0xa4b, 5, mov eax, strict dword 0x4b63e4 ; VA=004B1A50
c3_at 0xa50, 5, call near 0x4b02fc ; VA=004B1A55
c3_at 0xa55, 5, mov dword [dword 0x902268], eax ; VA=004B1A5A
c3_at 0xa5a, 5, mov eax, strict dword 0x4b63fc ; VA=004B1A5F
c3_at 0xa5f, 5, call near 0x4b02fc ; VA=004B1A64
c3_at 0xa64, 5, mov dword [dword 0x90226c], eax ; VA=004B1A69
c3_at 0xa69, 5, mov eax, strict dword 0x4b6410 ; VA=004B1A6E
c3_at 0xa6e, 5, call near 0x4b02fc ; VA=004B1A73
c3_at 0xa73, 5, mov dword [dword 0x902270], eax ; VA=004B1A78
c3_at 0xa78, 5, mov eax, strict dword 0x4b6424 ; VA=004B1A7D
c3_at 0xa7d, 5, call near 0x4b02fc ; VA=004B1A82
c3_at 0xa82, 5, mov dword [dword 0x902274], eax ; VA=004B1A87
c3_at 0xa87, 5, mov eax, strict dword 0x4b6438 ; VA=004B1A8C
c3_at 0xa8c, 5, call near 0x4b02fc ; VA=004B1A91
c3_at 0xa91, 5, mov dword [dword 0x902278], eax ; VA=004B1A96
c3_at 0xa96, 5, mov eax, strict dword 0x4b644c ; VA=004B1A9B
c3_at 0xa9b, 5, call near 0x4b02fc ; VA=004B1AA0
c3_at 0xaa0, 5, mov dword [dword 0x90227c], eax ; VA=004B1AA5
c3_at 0xaa5, 5, mov eax, strict dword 0x4b6460 ; VA=004B1AAA
c3_at 0xaaa, 5, call near 0x4b02fc ; VA=004B1AAF
c3_at 0xaaf, 5, mov dword [dword 0x902280], eax ; VA=004B1AB4
c3_at 0xab4, 5, mov eax, strict dword 0x4b6474 ; VA=004B1AB9
c3_at 0xab9, 5, call near 0x4b02fc ; VA=004B1ABE
c3_at 0xabe, 5, mov dword [dword 0x902284], eax ; VA=004B1AC3
c3_at 0xac3, 5, mov eax, strict dword 0x4b6488 ; VA=004B1AC8
c3_at 0xac8, 5, call near 0x4b02fc ; VA=004B1ACD
c3_at 0xacd, 5, mov dword [dword 0x902288], eax ; VA=004B1AD2
c3_at 0xad2, 5, mov eax, strict dword 0x4b649c ; VA=004B1AD7
c3_at 0xad7, 5, call near 0x4b02fc ; VA=004B1ADC
c3_at 0xadc, 5, mov dword [dword 0x90228c], eax ; VA=004B1AE1
c3_at 0xae1, 5, mov eax, strict dword 0x4b64b0 ; VA=004B1AE6
c3_at 0xae6, 5, call near 0x4b02fc ; VA=004B1AEB
c3_at 0xaeb, 5, mov dword [dword 0x902290], eax ; VA=004B1AF0
c3_at 0xaf0, 5, mov eax, strict dword 0x4b64c4 ; VA=004B1AF5
c3_at 0xaf5, 5, call near 0x4b02fc ; VA=004B1AFA
c3_at 0xafa, 5, mov dword [dword 0x902294], eax ; VA=004B1AFF
c3_at 0xaff, 5, mov eax, strict dword 0x4b64d8 ; VA=004B1B04
c3_at 0xb04, 5, call near 0x4b02fc ; VA=004B1B09
c3_at 0xb09, 5, mov dword [dword 0x902298], eax ; VA=004B1B0E
c3_at 0xb0e, 5, mov eax, strict dword 0x4b64ec ; VA=004B1B13
c3_at 0xb13, 5, call near 0x4b02fc ; VA=004B1B18
c3_at 0xb18, 5, mov dword [dword 0x90229c], eax ; VA=004B1B1D
c3_at 0xb1d, 5, mov eax, strict dword 0x4b6500 ; VA=004B1B22
c3_at 0xb22, 5, call near 0x4b02fc ; VA=004B1B27
c3_at 0xb27, 5, mov dword [dword 0x9022a0], eax ; VA=004B1B2C
c3_at 0xb2c, 5, mov eax, strict dword 0x4b6514 ; VA=004B1B31
c3_at 0xb31, 5, call near 0x4b02fc ; VA=004B1B36
c3_at 0xb36, 5, mov dword [dword 0x9022a4], eax ; VA=004B1B3B
c3_at 0xb3b, 5, mov eax, strict dword 0x4b6528 ; VA=004B1B40
c3_at 0xb40, 5, call near 0x4b02fc ; VA=004B1B45
c3_at 0xb45, 5, mov dword [dword 0x9022a8], eax ; VA=004B1B4A
c3_at 0xb4a, 5, mov eax, strict dword 0x4b653c ; VA=004B1B4F
c3_at 0xb4f, 5, call near 0x4b02fc ; VA=004B1B54
c3_at 0xb54, 5, mov dword [dword 0x9022ac], eax ; VA=004B1B59
c3_at 0xb59, 5, mov eax, strict dword 0x4b6550 ; VA=004B1B5E
c3_at 0xb5e, 5, call near 0x4b02fc ; VA=004B1B63
c3_at 0xb63, 5, mov dword [dword 0x9022b0], eax ; VA=004B1B68
c3_at 0xb68, 5, mov eax, strict dword 0x4b6568 ; VA=004B1B6D
c3_at 0xb6d, 5, call near 0x4b02fc ; VA=004B1B72
c3_at 0xb72, 5, mov dword [dword 0x9022b4], eax ; VA=004B1B77
c3_at 0xb77, 5, mov eax, strict dword 0x4b657c ; VA=004B1B7C
c3_at 0xb7c, 5, call near 0x4b02fc ; VA=004B1B81
c3_at 0xb81, 5, mov dword [dword 0x9022b8], eax ; VA=004B1B86
c3_at 0xb86, 5, mov eax, strict dword 0x4b6594 ; VA=004B1B8B
c3_at 0xb8b, 5, call near 0x4b02fc ; VA=004B1B90
c3_at 0xb90, 5, mov dword [dword 0x9022bc], eax ; VA=004B1B95
c3_at 0xb95, 5, mov eax, strict dword 0x4b65a8 ; VA=004B1B9A
c3_at 0xb9a, 5, call near 0x4b02fc ; VA=004B1B9F
c3_at 0xb9f, 5, mov dword [dword 0x9022c0], eax ; VA=004B1BA4
c3_at 0xba4, 5, mov eax, strict dword 0x4b65c0 ; VA=004B1BA9
c3_at 0xba9, 5, call near 0x4b02fc ; VA=004B1BAE
c3_at 0xbae, 5, mov dword [dword 0x9022c4], eax ; VA=004B1BB3
c3_at 0xbb3, 5, mov eax, strict dword 0x4b65d4 ; VA=004B1BB8
c3_at 0xbb8, 5, call near 0x4b02fc ; VA=004B1BBD
c3_at 0xbbd, 5, mov dword [dword 0x9022c8], eax ; VA=004B1BC2
c3_at 0xbc2, 5, mov eax, strict dword 0x4b65ec ; VA=004B1BC7
c3_at 0xbc7, 5, call near 0x4b02fc ; VA=004B1BCC
c3_at 0xbcc, 5, mov dword [dword 0x9022cc], eax ; VA=004B1BD1
c3_at 0xbd1, 5, mov eax, strict dword 0x4b6600 ; VA=004B1BD6
c3_at 0xbd6, 5, call near 0x4b02fc ; VA=004B1BDB
c3_at 0xbdb, 5, mov dword [dword 0x9022d0], eax ; VA=004B1BE0
c3_at 0xbe0, 5, mov eax, strict dword 0x4b6618 ; VA=004B1BE5
c3_at 0xbe5, 5, call near 0x4b02fc ; VA=004B1BEA
c3_at 0xbea, 5, mov dword [dword 0x9022d4], eax ; VA=004B1BEF
c3_at 0xbef, 5, mov eax, strict dword 0x4b662c ; VA=004B1BF4
c3_at 0xbf4, 5, call near 0x4b02fc ; VA=004B1BF9
c3_at 0xbf9, 5, mov dword [dword 0x9022d8], eax ; VA=004B1BFE
c3_at 0xbfe, 5, mov eax, strict dword 0x4b6644 ; VA=004B1C03
c3_at 0xc03, 5, call near 0x4b02fc ; VA=004B1C08
c3_at 0xc08, 5, mov dword [dword 0x9022dc], eax ; VA=004B1C0D
c3_at 0xc0d, 5, mov eax, strict dword 0x4b6658 ; VA=004B1C12
c3_at 0xc12, 5, call near 0x4b02fc ; VA=004B1C17
c3_at 0xc17, 5, mov dword [dword 0x9022e0], eax ; VA=004B1C1C
c3_at 0xc1c, 5, mov eax, strict dword 0x4b6670 ; VA=004B1C21
c3_at 0xc21, 5, call near 0x4b02fc ; VA=004B1C26
c3_at 0xc26, 5, mov dword [dword 0x9022e4], eax ; VA=004B1C2B
c3_at 0xc2b, 5, mov eax, strict dword 0x4b6684 ; VA=004B1C30
c3_at 0xc30, 5, call near 0x4b02fc ; VA=004B1C35
c3_at 0xc35, 5, mov dword [dword 0x9022e8], eax ; VA=004B1C3A
c3_at 0xc3a, 5, mov eax, strict dword 0x4b669c ; VA=004B1C3F
c3_at 0xc3f, 5, call near 0x4b02fc ; VA=004B1C44
c3_at 0xc44, 5, mov dword [dword 0x9022ec], eax ; VA=004B1C49
c3_at 0xc49, 5, mov eax, strict dword 0x4b66b0 ; VA=004B1C4E
c3_at 0xc4e, 5, call near 0x4b02fc ; VA=004B1C53
c3_at 0xc53, 5, mov dword [dword 0x9022f0], eax ; VA=004B1C58
c3_at 0xc58, 5, mov eax, strict dword 0x4b66c8 ; VA=004B1C5D
c3_at 0xc5d, 5, call near 0x4b02fc ; VA=004B1C62
c3_at 0xc62, 5, mov dword [dword 0x9022f4], eax ; VA=004B1C67
c3_at 0xc67, 5, mov eax, strict dword 0x4b66e0 ; VA=004B1C6C
c3_at 0xc6c, 5, call near 0x4b02fc ; VA=004B1C71
c3_at 0xc71, 5, mov dword [dword 0x9022f8], eax ; VA=004B1C76
c3_at 0xc76, 5, mov eax, strict dword 0x4b66f8 ; VA=004B1C7B
c3_at 0xc7b, 5, call near 0x4b02fc ; VA=004B1C80
c3_at 0xc80, 5, mov dword [dword 0x9022fc], eax ; VA=004B1C85
c3_at 0xc85, 5, mov eax, strict dword 0x4b6710 ; VA=004B1C8A
c3_at 0xc8a, 5, call near 0x4b02fc ; VA=004B1C8F
c3_at 0xc8f, 5, mov dword [dword 0x902300], eax ; VA=004B1C94
c3_at 0xc94, 5, mov eax, strict dword 0x4b6728 ; VA=004B1C99
c3_at 0xc99, 5, call near 0x4b02fc ; VA=004B1C9E
c3_at 0xc9e, 5, mov dword [dword 0x902304], eax ; VA=004B1CA3
c3_at 0xca3, 5, mov eax, strict dword 0x4b6740 ; VA=004B1CA8
c3_at 0xca8, 5, call near 0x4b02fc ; VA=004B1CAD
c3_at 0xcad, 5, mov dword [dword 0x902308], eax ; VA=004B1CB2
c3_at 0xcb2, 5, mov eax, strict dword 0x4b6758 ; VA=004B1CB7
c3_at 0xcb7, 5, call near 0x4b02fc ; VA=004B1CBC
c3_at 0xcbc, 5, mov dword [dword 0x90230c], eax ; VA=004B1CC1
c3_at 0xcc1, 5, mov eax, strict dword 0x4b6770 ; VA=004B1CC6
c3_at 0xcc6, 5, call near 0x4b02fc ; VA=004B1CCB
c3_at 0xccb, 5, mov dword [dword 0x902310], eax ; VA=004B1CD0
c3_at 0xcd0, 5, mov eax, strict dword 0x4b6788 ; VA=004B1CD5
c3_at 0xcd5, 5, call near 0x4b02fc ; VA=004B1CDA
c3_at 0xcda, 5, mov dword [dword 0x902314], eax ; VA=004B1CDF
c3_at 0xcdf, 5, mov eax, strict dword 0x4b679c ; VA=004B1CE4
c3_at 0xce4, 5, call near 0x4b02fc ; VA=004B1CE9
c3_at 0xce9, 5, mov dword [dword 0x902318], eax ; VA=004B1CEE
c3_at 0xcee, 5, mov eax, strict dword 0x4b67b4 ; VA=004B1CF3
c3_at 0xcf3, 5, call near 0x4b02fc ; VA=004B1CF8
c3_at 0xcf8, 5, mov dword [dword 0x90231c], eax ; VA=004B1CFD
c3_at 0xcfd, 5, mov eax, strict dword 0x4b67c8 ; VA=004B1D02
c3_at 0xd02, 5, call near 0x4b02fc ; VA=004B1D07
c3_at 0xd07, 5, mov dword [dword 0x902320], eax ; VA=004B1D0C
c3_at 0xd0c, 5, mov eax, strict dword 0x4b67e0 ; VA=004B1D11
c3_at 0xd11, 5, call near 0x4b02fc ; VA=004B1D16
c3_at 0xd16, 5, mov dword [dword 0x902324], eax ; VA=004B1D1B
c3_at 0xd1b, 5, mov eax, strict dword 0x4b67f8 ; VA=004B1D20
c3_at 0xd20, 5, call near 0x4b02fc ; VA=004B1D25
c3_at 0xd25, 5, mov dword [dword 0x902328], eax ; VA=004B1D2A
c3_at 0xd2a, 5, mov eax, strict dword 0x4b680c ; VA=004B1D2F
c3_at 0xd2f, 5, call near 0x4b02fc ; VA=004B1D34
c3_at 0xd34, 5, mov dword [dword 0x90232c], eax ; VA=004B1D39
c3_at 0xd39, 5, mov eax, strict dword 0x4b6824 ; VA=004B1D3E
c3_at 0xd3e, 5, call near 0x4b02fc ; VA=004B1D43
c3_at 0xd43, 5, mov dword [dword 0x902330], eax ; VA=004B1D48
c3_at 0xd48, 5, mov eax, strict dword 0x4b683c ; VA=004B1D4D
c3_at 0xd4d, 5, call near 0x4b02fc ; VA=004B1D52
c3_at 0xd52, 5, mov dword [dword 0x902334], eax ; VA=004B1D57
c3_at 0xd57, 5, mov eax, strict dword 0x4b6854 ; VA=004B1D5C
c3_at 0xd5c, 5, call near 0x4b02fc ; VA=004B1D61
c3_at 0xd61, 5, mov dword [dword 0x902338], eax ; VA=004B1D66
c3_at 0xd66, 5, mov eax, strict dword 0x4b686c ; VA=004B1D6B
c3_at 0xd6b, 5, call near 0x4b02fc ; VA=004B1D70
c3_at 0xd70, 5, mov dword [dword 0x90233c], eax ; VA=004B1D75
c3_at 0xd75, 5, mov eax, strict dword 0x4b6888 ; VA=004B1D7A
c3_at 0xd7a, 5, call near 0x4b02fc ; VA=004B1D7F
c3_at 0xd7f, 5, mov dword [dword 0x902340], eax ; VA=004B1D84
c3_at 0xd84, 5, mov eax, strict dword 0x4b68a8 ; VA=004B1D89
c3_at 0xd89, 5, call near 0x4b02fc ; VA=004B1D8E
c3_at 0xd8e, 5, mov dword [dword 0x902344], eax ; VA=004B1D93
c3_at 0xd93, 5, mov eax, strict dword 0x4b68c8 ; VA=004B1D98
c3_at 0xd98, 5, call near 0x4b02fc ; VA=004B1D9D
c3_at 0xd9d, 5, mov dword [dword 0x902348], eax ; VA=004B1DA2
c3_at 0xda2, 5, mov eax, strict dword 0x4b68dc ; VA=004B1DA7
c3_at 0xda7, 5, call near 0x4b02fc ; VA=004B1DAC
c3_at 0xdac, 5, mov dword [dword 0x90234c], eax ; VA=004B1DB1
c3_at 0xdb1, 5, mov eax, strict dword 0x4b68f0 ; VA=004B1DB6
c3_at 0xdb6, 5, call near 0x4b02fc ; VA=004B1DBB
c3_at 0xdbb, 5, mov dword [dword 0x902350], eax ; VA=004B1DC0
c3_at 0xdc0, 5, mov eax, strict dword 0x4b6904 ; VA=004B1DC5
c3_at 0xdc5, 5, call near 0x4b02fc ; VA=004B1DCA
c3_at 0xdca, 5, mov dword [dword 0x902354], eax ; VA=004B1DCF
c3_at 0xdcf, 5, mov eax, strict dword 0x4b6918 ; VA=004B1DD4
c3_at 0xdd4, 5, call near 0x4b02fc ; VA=004B1DD9
c3_at 0xdd9, 5, mov dword [dword 0x902358], eax ; VA=004B1DDE
c3_at 0xdde, 5, mov eax, strict dword 0x4b6934 ; VA=004B1DE3
c3_at 0xde3, 5, call near 0x4b02fc ; VA=004B1DE8
c3_at 0xde8, 5, mov dword [dword 0x90235c], eax ; VA=004B1DED
c3_at 0xded, 5, mov eax, strict dword 0x4b6950 ; VA=004B1DF2
c3_at 0xdf2, 5, call near 0x4b02fc ; VA=004B1DF7
c3_at 0xdf7, 5, mov dword [dword 0x902360], eax ; VA=004B1DFC
c3_at 0xdfc, 5, mov eax, strict dword 0x4b696c ; VA=004B1E01
c3_at 0xe01, 5, call near 0x4b02fc ; VA=004B1E06
c3_at 0xe06, 5, mov dword [dword 0x902364], eax ; VA=004B1E0B
c3_at 0xe0b, 5, mov eax, strict dword 0x4b6988 ; VA=004B1E10
c3_at 0xe10, 5, call near 0x4b02fc ; VA=004B1E15
c3_at 0xe15, 5, mov dword [dword 0x902368], eax ; VA=004B1E1A
c3_at 0xe1a, 5, mov eax, strict dword 0x4b69a8 ; VA=004B1E1F
c3_at 0xe1f, 5, call near 0x4b02fc ; VA=004B1E24
c3_at 0xe24, 5, mov dword [dword 0x90236c], eax ; VA=004B1E29
c3_at 0xe29, 5, mov eax, strict dword 0x4b69c8 ; VA=004B1E2E
c3_at 0xe2e, 5, call near 0x4b02fc ; VA=004B1E33
c3_at 0xe33, 5, mov dword [dword 0x902370], eax ; VA=004B1E38
c3_at 0xe38, 5, mov eax, strict dword 0x4b69e8 ; VA=004B1E3D
c3_at 0xe3d, 5, call near 0x4b02fc ; VA=004B1E42
c3_at 0xe42, 5, mov dword [dword 0x902374], eax ; VA=004B1E47
c3_at 0xe47, 5, mov eax, strict dword 0x4b6a08 ; VA=004B1E4C
c3_at 0xe4c, 5, call near 0x4b02fc ; VA=004B1E51
c3_at 0xe51, 5, mov dword [dword 0x902378], eax ; VA=004B1E56
c3_at 0xe56, 5, mov eax, strict dword 0x4b6a28 ; VA=004B1E5B
c3_at 0xe5b, 5, call near 0x4b02fc ; VA=004B1E60
c3_at 0xe60, 5, mov dword [dword 0x90237c], eax ; VA=004B1E65
c3_at 0xe65, 5, mov eax, strict dword 0x4b6a48 ; VA=004B1E6A
c3_at 0xe6a, 5, call near 0x4b02fc ; VA=004B1E6F
c3_at 0xe6f, 5, mov dword [dword 0x902380], eax ; VA=004B1E74
c3_at 0xe74, 5, mov eax, strict dword 0x4b6a68 ; VA=004B1E79
c3_at 0xe79, 5, call near 0x4b02fc ; VA=004B1E7E
c3_at 0xe7e, 5, mov dword [dword 0x902384], eax ; VA=004B1E83
c3_at 0xe83, 5, mov eax, strict dword 0x4b6a88 ; VA=004B1E88
c3_at 0xe88, 5, call near 0x4b02fc ; VA=004B1E8D
c3_at 0xe8d, 5, mov dword [dword 0x902388], eax ; VA=004B1E92
c3_at 0xe92, 5, mov eax, strict dword 0x4b6a9c ; VA=004B1E97
c3_at 0xe97, 5, call near 0x4b02fc ; VA=004B1E9C
c3_at 0xe9c, 5, mov dword [dword 0x90238c], eax ; VA=004B1EA1
c3_at 0xea1, 5, mov eax, strict dword 0x4b6ab4 ; VA=004B1EA6
c3_at 0xea6, 5, call near 0x4b02fc ; VA=004B1EAB
c3_at 0xeab, 5, mov dword [dword 0x902390], eax ; VA=004B1EB0
c3_at 0xeb0, 5, mov eax, strict dword 0x4b6acc ; VA=004B1EB5
c3_at 0xeb5, 5, call near 0x4b02fc ; VA=004B1EBA
c3_at 0xeba, 5, mov dword [dword 0x902394], eax ; VA=004B1EBF
c3_at 0xebf, 5, mov eax, strict dword 0x4b6ae4 ; VA=004B1EC4
c3_at 0xec4, 5, call near 0x4b02fc ; VA=004B1EC9
c3_at 0xec9, 5, mov dword [dword 0x902398], eax ; VA=004B1ECE
c3_at 0xece, 5, mov eax, strict dword 0x4b6afc ; VA=004B1ED3
c3_at 0xed3, 5, call near 0x4b02fc ; VA=004B1ED8
c3_at 0xed8, 5, mov dword [dword 0x90239c], eax ; VA=004B1EDD
c3_at 0xedd, 5, mov eax, strict dword 0x4b6b1c ; VA=004B1EE2
c3_at 0xee2, 5, call near 0x4b02fc ; VA=004B1EE7
c3_at 0xee7, 5, mov dword [dword 0x9023a0], eax ; VA=004B1EEC
c3_at 0xeec, 5, mov eax, strict dword 0x4b6b2c ; VA=004B1EF1
c3_at 0xef1, 5, call near 0x4b02fc ; VA=004B1EF6
c3_at 0xef6, 5, mov dword [dword 0x9023a4], eax ; VA=004B1EFB
c3_at 0xefb, 5, mov eax, strict dword 0x4b6b3c ; VA=004B1F00
c3_at 0xf00, 5, call near 0x4b02fc ; VA=004B1F05
c3_at 0xf05, 5, mov dword [dword 0x9023a8], eax ; VA=004B1F0A
c3_at 0xf0a, 5, mov eax, strict dword 0x4b6b50 ; VA=004B1F0F
c3_at 0xf0f, 5, call near 0x4b02fc ; VA=004B1F14
c3_at 0xf14, 5, mov dword [dword 0x9023ac], eax ; VA=004B1F19
c3_at 0xf19, 5, mov eax, strict dword 0x4b6b60 ; VA=004B1F1E
c3_at 0xf1e, 5, call near 0x4b02fc ; VA=004B1F23
c3_at 0xf23, 5, mov dword [dword 0x9023b0], eax ; VA=004B1F28
c3_at 0xf28, 5, mov eax, strict dword 0x4b6b70 ; VA=004B1F2D
c3_at 0xf2d, 5, call near 0x4b02fc ; VA=004B1F32
c3_at 0xf32, 5, mov dword [dword 0x9023b4], eax ; VA=004B1F37
c3_at 0xf37, 5, mov eax, strict dword 0x4b6b80 ; VA=004B1F3C
c3_at 0xf3c, 5, call near 0x4b02fc ; VA=004B1F41
c3_at 0xf41, 5, mov dword [dword 0x9023b8], eax ; VA=004B1F46
c3_at 0xf46, 5, mov eax, strict dword 0x4b6b94 ; VA=004B1F4B
c3_at 0xf4b, 5, call near 0x4b02fc ; VA=004B1F50
c3_at 0xf50, 5, mov dword [dword 0x9023bc], eax ; VA=004B1F55
c3_at 0xf55, 5, mov eax, strict dword 0x4b6bac ; VA=004B1F5A
c3_at 0xf5a, 5, call near 0x4b02fc ; VA=004B1F5F
c3_at 0xf5f, 5, mov dword [dword 0x9023c0], eax ; VA=004B1F64
c3_at 0xf64, 5, mov eax, strict dword 0x4b6bbc ; VA=004B1F69
c3_at 0xf69, 5, call near 0x4b02fc ; VA=004B1F6E
c3_at 0xf6e, 5, mov dword [dword 0x9023c4], eax ; VA=004B1F73
c3_at 0xf73, 5, mov eax, strict dword 0x4b6bd0 ; VA=004B1F78
c3_at 0xf78, 5, call near 0x4b02fc ; VA=004B1F7D
c3_at 0xf7d, 5, mov dword [dword 0x9023c8], eax ; VA=004B1F82
c3_at 0xf82, 5, mov eax, strict dword 0x4b6bec ; VA=004B1F87
c3_at 0xf87, 5, call near 0x4b02fc ; VA=004B1F8C
c3_at 0xf8c, 5, mov dword [dword 0x9023cc], eax ; VA=004B1F91
c3_at 0xf91, 5, mov eax, strict dword 0x4b6c04 ; VA=004B1F96
c3_at 0xf96, 5, call near 0x4b02fc ; VA=004B1F9B
c3_at 0xf9b, 5, mov dword [dword 0x9023d0], eax ; VA=004B1FA0
c3_at 0xfa0, 5, mov eax, strict dword 0x4b6c14 ; VA=004B1FA5
c3_at 0xfa5, 5, call near 0x4b02fc ; VA=004B1FAA
c3_at 0xfaa, 5, mov dword [dword 0x9023d4], eax ; VA=004B1FAF
c3_at 0xfaf, 5, mov eax, strict dword 0x4b6c28 ; VA=004B1FB4
c3_at 0xfb4, 5, call near 0x4b02fc ; VA=004B1FB9
c3_at 0xfb9, 5, mov dword [dword 0x9023d8], eax ; VA=004B1FBE
c3_at 0xfbe, 5, mov eax, strict dword 0x4b6c38 ; VA=004B1FC3
c3_at 0xfc3, 5, call near 0x4b02fc ; VA=004B1FC8
c3_at 0xfc8, 5, mov dword [dword 0x9023dc], eax ; VA=004B1FCD
c3_at 0xfcd, 5, mov eax, strict dword 0x4b6c48 ; VA=004B1FD2
c3_at 0xfd2, 5, call near 0x4b02fc ; VA=004B1FD7
c3_at 0xfd7, 5, mov dword [dword 0x9023e0], eax ; VA=004B1FDC
c3_at 0xfdc, 5, mov eax, strict dword 0x4b6c58 ; VA=004B1FE1
c3_at 0xfe1, 5, call near 0x4b02fc ; VA=004B1FE6
c3_at 0xfe6, 5, mov dword [dword 0x9023e4], eax ; VA=004B1FEB
c3_at 0xfeb, 5, mov eax, strict dword 0x4b6c68 ; VA=004B1FF0
c3_at 0xff0, 5, call near 0x4b02fc ; VA=004B1FF5
c3_at 0xff5, 5, mov dword [dword 0x9023e8], eax ; VA=004B1FFA
c3_at 0xffa, 5, mov eax, strict dword 0x4b6c80 ; VA=004B1FFF
c3_at 0xfff, 5, call near 0x4b02fc ; VA=004B2004
c3_at 0x1004, 5, mov dword [dword 0x9023ec], eax ; VA=004B2009
c3_at 0x1009, 5, mov eax, strict dword 0x4b6c98 ; VA=004B200E
c3_at 0x100e, 5, call near 0x4b02fc ; VA=004B2013
c3_at 0x1013, 5, mov dword [dword 0x9023f0], eax ; VA=004B2018
c3_at 0x1018, 5, mov eax, strict dword 0x4b6cac ; VA=004B201D
c3_at 0x101d, 5, call near 0x4b02fc ; VA=004B2022
c3_at 0x1022, 5, mov dword [dword 0x9023f4], eax ; VA=004B2027
c3_at 0x1027, 5, mov eax, strict dword 0x4b6cbc ; VA=004B202C
c3_at 0x102c, 5, call near 0x4b02fc ; VA=004B2031
c3_at 0x1031, 5, mov dword [dword 0x9023f8], eax ; VA=004B2036
c3_at 0x1036, 5, mov eax, strict dword 0x4b6cd0 ; VA=004B203B
c3_at 0x103b, 5, call near 0x4b02fc ; VA=004B2040
c3_at 0x1040, 5, mov dword [dword 0x9023fc], eax ; VA=004B2045
c3_at 0x1045, 5, mov eax, strict dword 0x4b6ce8 ; VA=004B204A
c3_at 0x104a, 5, call near 0x4b02fc ; VA=004B204F
c3_at 0x104f, 5, mov dword [dword 0x902400], eax ; VA=004B2054
c3_at 0x1054, 5, mov eax, strict dword 0x4b6cfc ; VA=004B2059
c3_at 0x1059, 5, call near 0x4b02fc ; VA=004B205E
c3_at 0x105e, 5, mov dword [dword 0x902404], eax ; VA=004B2063
c3_at 0x1063, 5, mov eax, strict dword 0x4b6d10 ; VA=004B2068
c3_at 0x1068, 5, call near 0x4b02fc ; VA=004B206D
c3_at 0x106d, 5, mov dword [dword 0x902408], eax ; VA=004B2072
c3_at 0x1072, 5, mov eax, strict dword 0x4b6d2c ; VA=004B2077
c3_at 0x1077, 5, call near 0x4b02fc ; VA=004B207C
c3_at 0x107c, 5, mov dword [dword 0x90240c], eax ; VA=004B2081
c3_at 0x1081, 5, mov eax, strict dword 0x4b6d40 ; VA=004B2086
c3_at 0x1086, 5, call near 0x4b02fc ; VA=004B208B
c3_at 0x108b, 5, mov dword [dword 0x902410], eax ; VA=004B2090
c3_at 0x1090, 5, mov eax, strict dword 0x4b6d54 ; VA=004B2095
c3_at 0x1095, 5, call near 0x4b02fc ; VA=004B209A
c3_at 0x109a, 5, mov dword [dword 0x902414], eax ; VA=004B209F
c3_at 0x109f, 5, mov eax, strict dword 0x4b6d6c ; VA=004B20A4
c3_at 0x10a4, 5, call near 0x4b02fc ; VA=004B20A9
c3_at 0x10a9, 5, mov dword [dword 0x902418], eax ; VA=004B20AE
c3_at 0x10ae, 5, mov eax, strict dword 0x4b6d84 ; VA=004B20B3
c3_at 0x10b3, 5, call near 0x4b02fc ; VA=004B20B8
c3_at 0x10b8, 5, mov dword [dword 0x90241c], eax ; VA=004B20BD
c3_at 0x10bd, 5, mov eax, strict dword 0x4b6d94 ; VA=004B20C2
c3_at 0x10c2, 5, call near 0x4b02fc ; VA=004B20C7
c3_at 0x10c7, 5, mov dword [dword 0x902420], eax ; VA=004B20CC
c3_at 0x10cc, 5, mov eax, strict dword 0x4b6da4 ; VA=004B20D1
c3_at 0x10d1, 5, call near 0x4b02fc ; VA=004B20D6
c3_at 0x10d6, 5, mov dword [dword 0x902424], eax ; VA=004B20DB
c3_at 0x10db, 5, mov eax, strict dword 0x4b6db4 ; VA=004B20E0
c3_at 0x10e0, 5, call near 0x4b02fc ; VA=004B20E5
c3_at 0x10e5, 5, mov dword [dword 0x902428], eax ; VA=004B20EA
c3_at 0x10ea, 5, mov eax, strict dword 0x4b6dc4 ; VA=004B20EF
c3_at 0x10ef, 5, call near 0x4b02fc ; VA=004B20F4
c3_at 0x10f4, 5, mov dword [dword 0x90242c], eax ; VA=004B20F9
c3_at 0x10f9, 5, mov eax, strict dword 0x4b6dd4 ; VA=004B20FE
c3_at 0x10fe, 5, call near 0x4b02fc ; VA=004B2103
c3_at 0x1103, 5, mov dword [dword 0x902430], eax ; VA=004B2108
c3_at 0x1108, 5, mov eax, strict dword 0x4b6de4 ; VA=004B210D
c3_at 0x110d, 5, call near 0x4b02fc ; VA=004B2112
c3_at 0x1112, 5, mov dword [dword 0x902434], eax ; VA=004B2117
c3_at 0x1117, 5, mov eax, strict dword 0x4b6df4 ; VA=004B211C
c3_at 0x111c, 5, call near 0x4b02fc ; VA=004B2121
c3_at 0x1121, 5, mov dword [dword 0x902438], eax ; VA=004B2126
c3_at 0x1126, 5, mov eax, strict dword 0x4b6e04 ; VA=004B212B
c3_at 0x112b, 5, call near 0x4b02fc ; VA=004B2130
c3_at 0x1130, 5, mov dword [dword 0x90243c], eax ; VA=004B2135
c3_at 0x1135, 5, mov eax, strict dword 0x4b6e14 ; VA=004B213A
c3_at 0x113a, 5, call near 0x4b02fc ; VA=004B213F
c3_at 0x113f, 5, mov dword [dword 0x902440], eax ; VA=004B2144
c3_at 0x1144, 5, mov eax, strict dword 0x4b6e24 ; VA=004B2149
c3_at 0x1149, 5, call near 0x4b02fc ; VA=004B214E
c3_at 0x114e, 5, mov dword [dword 0x902444], eax ; VA=004B2153
c3_at 0x1153, 5, mov eax, strict dword 0x4b6e34 ; VA=004B2158
c3_at 0x1158, 5, call near 0x4b02fc ; VA=004B215D
c3_at 0x115d, 5, mov dword [dword 0x902448], eax ; VA=004B2162
c3_at 0x1162, 5, mov eax, strict dword 0x4b6e44 ; VA=004B2167
c3_at 0x1167, 5, call near 0x4b02fc ; VA=004B216C
c3_at 0x116c, 5, mov dword [dword 0x90244c], eax ; VA=004B2171
c3_at 0x1171, 5, mov eax, strict dword 0x4b6e54 ; VA=004B2176
c3_at 0x1176, 5, call near 0x4b02fc ; VA=004B217B
c3_at 0x117b, 5, mov dword [dword 0x902450], eax ; VA=004B2180
c3_at 0x1180, 5, mov eax, strict dword 0x4b6e64 ; VA=004B2185
c3_at 0x1185, 5, call near 0x4b02fc ; VA=004B218A
c3_at 0x118a, 5, mov dword [dword 0x902454], eax ; VA=004B218F
c3_at 0x118f, 5, mov eax, strict dword 0x4b6e74 ; VA=004B2194
c3_at 0x1194, 5, call near 0x4b02fc ; VA=004B2199
c3_at 0x1199, 5, mov dword [dword 0x902458], eax ; VA=004B219E
c3_at 0x119e, 5, mov eax, strict dword 0x4b6e84 ; VA=004B21A3
c3_at 0x11a3, 5, call near 0x4b02fc ; VA=004B21A8
c3_at 0x11a8, 5, mov dword [dword 0x90245c], eax ; VA=004B21AD
c3_at 0x11ad, 5, mov eax, strict dword 0x4b6e9c ; VA=004B21B2
c3_at 0x11b2, 5, call near 0x4b02fc ; VA=004B21B7
c3_at 0x11b7, 5, mov dword [dword 0x902460], eax ; VA=004B21BC
c3_at 0x11bc, 5, mov eax, strict dword 0x4b6eb4 ; VA=004B21C1
c3_at 0x11c1, 5, call near 0x4b02fc ; VA=004B21C6
c3_at 0x11c6, 5, mov dword [dword 0x902464], eax ; VA=004B21CB
c3_at 0x11cb, 5, mov eax, strict dword 0x4b6ecc ; VA=004B21D0
c3_at 0x11d0, 5, call near 0x4b02fc ; VA=004B21D5
c3_at 0x11d5, 5, mov dword [dword 0x902468], eax ; VA=004B21DA
c3_at 0x11da, 5, mov eax, strict dword 0x4b6ee8 ; VA=004B21DF
c3_at 0x11df, 5, call near 0x4b02fc ; VA=004B21E4
c3_at 0x11e4, 5, mov dword [dword 0x90246c], eax ; VA=004B21E9
c3_at 0x11e9, 5, mov eax, strict dword 0x4b6f04 ; VA=004B21EE
c3_at 0x11ee, 5, call near 0x4b02fc ; VA=004B21F3
c3_at 0x11f3, 5, mov dword [dword 0x902470], eax ; VA=004B21F8
c3_at 0x11f8, 5, mov eax, strict dword 0x4b6f14 ; VA=004B21FD
c3_at 0x11fd, 5, call near 0x4b02fc ; VA=004B2202
c3_at 0x1202, 5, mov dword [dword 0x902474], eax ; VA=004B2207
c3_at 0x1207, 5, mov eax, strict dword 0x4b6f2c ; VA=004B220C
c3_at 0x120c, 5, call near 0x4b02fc ; VA=004B2211
c3_at 0x1211, 5, mov dword [dword 0x902478], eax ; VA=004B2216
c3_at 0x1216, 5, mov eax, strict dword 0x4b6f44 ; VA=004B221B
c3_at 0x121b, 5, call near 0x4b02fc ; VA=004B2220
c3_at 0x1220, 5, mov dword [dword 0x90247c], eax ; VA=004B2225
c3_at 0x1225, 5, mov eax, strict dword 0x4b6f5c ; VA=004B222A
c3_at 0x122a, 5, call near 0x4b02fc ; VA=004B222F
c3_at 0x122f, 5, mov dword [dword 0x902480], eax ; VA=004B2234
c3_at 0x1234, 5, mov eax, strict dword 0x4b6f70 ; VA=004B2239
c3_at 0x1239, 5, call near 0x4b02fc ; VA=004B223E
c3_at 0x123e, 5, mov dword [dword 0x902484], eax ; VA=004B2243
c3_at 0x1243, 5, mov eax, strict dword 0x4b6f84 ; VA=004B2248
c3_at 0x1248, 5, call near 0x4b02fc ; VA=004B224D
c3_at 0x124d, 5, mov dword [dword 0x902488], eax ; VA=004B2252
c3_at 0x1252, 5, mov eax, strict dword 0x4b6f9c ; VA=004B2257
c3_at 0x1257, 5, call near 0x4b02fc ; VA=004B225C
c3_at 0x125c, 5, mov dword [dword 0x90248c], eax ; VA=004B2261
c3_at 0x1261, 5, mov eax, strict dword 0x4b6fb4 ; VA=004B2266
c3_at 0x1266, 5, call near 0x4b02fc ; VA=004B226B
c3_at 0x126b, 5, mov dword [dword 0x902490], eax ; VA=004B2270
c3_at 0x1270, 5, mov eax, strict dword 0x4b6fcc ; VA=004B2275
c3_at 0x1275, 5, call near 0x4b02fc ; VA=004B227A
c3_at 0x127a, 5, mov dword [dword 0x902494], eax ; VA=004B227F
c3_at 0x127f, 5, mov eax, strict dword 0x4b6fe4 ; VA=004B2284
c3_at 0x1284, 5, call near 0x4b02fc ; VA=004B2289
c3_at 0x1289, 5, mov dword [dword 0x902498], eax ; VA=004B228E
c3_at 0x128e, 5, mov eax, strict dword 0x4b6ff8 ; VA=004B2293
c3_at 0x1293, 5, call near 0x4b02fc ; VA=004B2298
c3_at 0x1298, 5, mov dword [dword 0x90249c], eax ; VA=004B229D
c3_at 0x129d, 5, mov eax, strict dword 0x4b7008 ; VA=004B22A2
c3_at 0x12a2, 5, call near 0x4b02fc ; VA=004B22A7
c3_at 0x12a7, 5, mov dword [dword 0x9024a0], eax ; VA=004B22AC
c3_at 0x12ac, 5, mov eax, strict dword 0x4b7024 ; VA=004B22B1
c3_at 0x12b1, 5, call near 0x4b02fc ; VA=004B22B6
c3_at 0x12b6, 5, mov dword [dword 0x9024a4], eax ; VA=004B22BB
c3_at 0x12bb, 5, mov eax, strict dword 0x4b7040 ; VA=004B22C0
c3_at 0x12c0, 5, call near 0x4b02fc ; VA=004B22C5
c3_at 0x12c5, 5, mov dword [dword 0x9024a8], eax ; VA=004B22CA
c3_at 0x12ca, 5, mov eax, strict dword 0x4b7054 ; VA=004B22CF
c3_at 0x12cf, 5, call near 0x4b02fc ; VA=004B22D4
c3_at 0x12d4, 5, mov dword [dword 0x9024ac], eax ; VA=004B22D9
c3_at 0x12d9, 5, mov eax, strict dword 0x4b7068 ; VA=004B22DE
c3_at 0x12de, 5, call near 0x4b02fc ; VA=004B22E3
c3_at 0x12e3, 5, mov dword [dword 0x9024b0], eax ; VA=004B22E8
c3_at 0x12e8, 5, mov eax, strict dword 0x4b7080 ; VA=004B22ED
c3_at 0x12ed, 5, call near 0x4b02fc ; VA=004B22F2
c3_at 0x12f2, 5, mov dword [dword 0x9024b4], eax ; VA=004B22F7
c3_at 0x12f7, 5, mov eax, strict dword 0x4b7094 ; VA=004B22FC
c3_at 0x12fc, 5, call near 0x4b02fc ; VA=004B2301
c3_at 0x1301, 5, mov dword [dword 0x9024b8], eax ; VA=004B2306
c3_at 0x1306, 5, mov eax, strict dword 0x4b70ac ; VA=004B230B
c3_at 0x130b, 5, call near 0x4b02fc ; VA=004B2310
c3_at 0x1310, 5, mov dword [dword 0x9024bc], eax ; VA=004B2315
c3_at 0x1315, 5, mov eax, strict dword 0x4b70d0 ; VA=004B231A
c3_at 0x131a, 5, call near 0x4b02fc ; VA=004B231F
c3_at 0x131f, 5, mov dword [dword 0x9024c0], eax ; VA=004B2324
c3_at 0x1324, 5, mov eax, strict dword 0x4b70f0 ; VA=004B2329
c3_at 0x1329, 5, call near 0x4b02fc ; VA=004B232E
c3_at 0x132e, 5, mov dword [dword 0x9024c4], eax ; VA=004B2333
c3_at 0x1333, 5, mov eax, strict dword 0x4b7100 ; VA=004B2338
c3_at 0x1338, 5, call near 0x4b02fc ; VA=004B233D
c3_at 0x133d, 5, mov dword [dword 0x9024c8], eax ; VA=004B2342
c3_at 0x1342, 5, mov eax, strict dword 0x4b7114 ; VA=004B2347
c3_at 0x1347, 5, call near 0x4b02fc ; VA=004B234C
c3_at 0x134c, 5, mov dword [dword 0x9024cc], eax ; VA=004B2351
c3_at 0x1351, 5, mov eax, strict dword 0x4b712c ; VA=004B2356
c3_at 0x1356, 5, call near 0x4b02fc ; VA=004B235B
c3_at 0x135b, 5, mov dword [dword 0x9024d0], eax ; VA=004B2360
c3_at 0x1360, 5, mov eax, strict dword 0x4b7140 ; VA=004B2365
c3_at 0x1365, 5, call near 0x4b02fc ; VA=004B236A
c3_at 0x136a, 5, mov dword [dword 0x9024d4], eax ; VA=004B236F
c3_at 0x136f, 5, mov eax, strict dword 0x4b715c ; VA=004B2374
c3_at 0x1374, 5, call near 0x4b02fc ; VA=004B2379
c3_at 0x1379, 5, mov dword [dword 0x9024d8], eax ; VA=004B237E
c3_at 0x137e, 5, mov eax, strict dword 0x4b7174 ; VA=004B2383
c3_at 0x1383, 5, call near 0x4b02fc ; VA=004B2388
c3_at 0x1388, 5, mov dword [dword 0x9024dc], eax ; VA=004B238D
c3_at 0x138d, 5, mov eax, strict dword 0x4b718c ; VA=004B2392
c3_at 0x1392, 5, call near 0x4b02fc ; VA=004B2397
c3_at 0x1397, 5, mov dword [dword 0x9024e0], eax ; VA=004B239C
c3_at 0x139c, 5, mov eax, strict dword 0x4b71a4 ; VA=004B23A1
c3_at 0x13a1, 5, call near 0x4b02fc ; VA=004B23A6
c3_at 0x13a6, 5, mov dword [dword 0x9024e4], eax ; VA=004B23AB
c3_at 0x13ab, 5, mov eax, strict dword 0x4b71c0 ; VA=004B23B0
c3_at 0x13b0, 5, call near 0x4b02fc ; VA=004B23B5
c3_at 0x13b5, 5, mov dword [dword 0x9024e8], eax ; VA=004B23BA
c3_at 0x13ba, 5, mov eax, strict dword 0x4b71dc ; VA=004B23BF
c3_at 0x13bf, 5, call near 0x4b02fc ; VA=004B23C4
c3_at 0x13c4, 5, mov dword [dword 0x9024ec], eax ; VA=004B23C9
c3_at 0x13c9, 5, mov eax, strict dword 0x4b7204 ; VA=004B23CE
c3_at 0x13ce, 5, call near 0x4b02fc ; VA=004B23D3
c3_at 0x13d3, 5, mov dword [dword 0x9024f0], eax ; VA=004B23D8
c3_at 0x13d8, 5, mov eax, strict dword 0x4b7218 ; VA=004B23DD
c3_at 0x13dd, 5, call near 0x4b02fc ; VA=004B23E2
c3_at 0x13e2, 5, mov dword [dword 0x9024f4], eax ; VA=004B23E7
c3_at 0x13e7, 5, mov eax, strict dword 0x4b722c ; VA=004B23EC
c3_at 0x13ec, 5, call near 0x4b02fc ; VA=004B23F1
c3_at 0x13f1, 5, mov dword [dword 0x9024f8], eax ; VA=004B23F6
c3_at 0x13f6, 5, mov eax, strict dword 0x4b7244 ; VA=004B23FB
c3_at 0x13fb, 5, call near 0x4b02fc ; VA=004B2400
c3_at 0x1400, 5, mov dword [dword 0x9024fc], eax ; VA=004B2405
c3_at 0x1405, 5, mov eax, strict dword 0x4b725c ; VA=004B240A
c3_at 0x140a, 5, call near 0x4b02fc ; VA=004B240F
c3_at 0x140f, 5, mov dword [dword 0x902500], eax ; VA=004B2414
c3_at 0x1414, 5, mov eax, strict dword 0x4b727c ; VA=004B2419
c3_at 0x1419, 5, call near 0x4b02fc ; VA=004B241E
c3_at 0x141e, 5, mov dword [dword 0x902504], eax ; VA=004B2423
c3_at 0x1423, 5, mov eax, strict dword 0x4b7298 ; VA=004B2428
c3_at 0x1428, 5, call near 0x4b02fc ; VA=004B242D
c3_at 0x142d, 5, mov dword [dword 0x902508], eax ; VA=004B2432
c3_at 0x1432, 5, mov eax, strict dword 0x4b72b4 ; VA=004B2437
c3_at 0x1437, 5, call near 0x4b02fc ; VA=004B243C
c3_at 0x143c, 5, mov dword [dword 0x90250c], eax ; VA=004B2441
c3_at 0x1441, 5, mov eax, strict dword 0x4b72c8 ; VA=004B2446
c3_at 0x1446, 5, call near 0x4b02fc ; VA=004B244B
c3_at 0x144b, 5, mov dword [dword 0x902510], eax ; VA=004B2450
c3_at 0x1450, 5, mov eax, strict dword 0x4b72e4 ; VA=004B2455
c3_at 0x1455, 5, call near 0x4b02fc ; VA=004B245A
c3_at 0x145a, 5, mov dword [dword 0x902514], eax ; VA=004B245F
c3_at 0x145f, 5, mov eax, strict dword 0x4b72f4 ; VA=004B2464
c3_at 0x1464, 5, call near 0x4b02fc ; VA=004B2469
c3_at 0x1469, 5, mov dword [dword 0x902518], eax ; VA=004B246E
c3_at 0x146e, 5, mov eax, strict dword 0x4b7308 ; VA=004B2473
c3_at 0x1473, 5, call near 0x4b02fc ; VA=004B2478
c3_at 0x1478, 5, mov dword [dword 0x90251c], eax ; VA=004B247D
c3_at 0x147d, 5, mov eax, strict dword 0x4b7320 ; VA=004B2482
c3_at 0x1482, 5, call near 0x4b02fc ; VA=004B2487
c3_at 0x1487, 5, mov dword [dword 0x902520], eax ; VA=004B248C
c3_at 0x148c, 5, mov eax, strict dword 0x4b7334 ; VA=004B2491
c3_at 0x1491, 5, call near 0x4b02fc ; VA=004B2496
c3_at 0x1496, 5, mov dword [dword 0x902524], eax ; VA=004B249B
c3_at 0x149b, 5, mov eax, strict dword 0x4b7344 ; VA=004B24A0
c3_at 0x14a0, 5, call near 0x4b02fc ; VA=004B24A5
c3_at 0x14a5, 5, mov dword [dword 0x902528], eax ; VA=004B24AA
c3_at 0x14aa, 5, mov eax, strict dword 0x4b7358 ; VA=004B24AF
c3_at 0x14af, 5, call near 0x4b02fc ; VA=004B24B4
c3_at 0x14b4, 5, mov dword [dword 0x90252c], eax ; VA=004B24B9
c3_at 0x14b9, 5, mov eax, strict dword 0x4b7370 ; VA=004B24BE
c3_at 0x14be, 5, call near 0x4b02fc ; VA=004B24C3
c3_at 0x14c3, 5, mov dword [dword 0x902530], eax ; VA=004B24C8
c3_at 0x14c8, 5, mov eax, strict dword 0x4b7388 ; VA=004B24CD
c3_at 0x14cd, 5, call near 0x4b02fc ; VA=004B24D2
c3_at 0x14d2, 5, mov dword [dword 0x902534], eax ; VA=004B24D7
c3_at 0x14d7, 5, mov eax, strict dword 0x4b73a0 ; VA=004B24DC
c3_at 0x14dc, 5, call near 0x4b02fc ; VA=004B24E1
c3_at 0x14e1, 5, mov dword [dword 0x902538], eax ; VA=004B24E6
c3_at 0x14e6, 5, mov eax, strict dword 0x4b73bc ; VA=004B24EB
c3_at 0x14eb, 5, call near 0x4b02fc ; VA=004B24F0
c3_at 0x14f0, 5, mov dword [dword 0x90253c], eax ; VA=004B24F5
c3_at 0x14f5, 5, mov eax, strict dword 0x4b73d8 ; VA=004B24FA
c3_at 0x14fa, 5, call near 0x4b02fc ; VA=004B24FF
c3_at 0x14ff, 5, mov dword [dword 0x902540], eax ; VA=004B2504
c3_at 0x1504, 5, mov eax, strict dword 0x4b73f0 ; VA=004B2509
c3_at 0x1509, 5, call near 0x4b02fc ; VA=004B250E
c3_at 0x150e, 5, mov dword [dword 0x902544], eax ; VA=004B2513
c3_at 0x1513, 5, mov eax, strict dword 0x4b7404 ; VA=004B2518
c3_at 0x1518, 5, call near 0x4b02fc ; VA=004B251D
c3_at 0x151d, 5, mov dword [dword 0x902548], eax ; VA=004B2522
c3_at 0x1522, 5, mov eax, strict dword 0x4b7420 ; VA=004B2527
c3_at 0x1527, 5, call near 0x4b02fc ; VA=004B252C
c3_at 0x152c, 5, mov dword [dword 0x90254c], eax ; VA=004B2531
c3_at 0x1531, 5, mov eax, strict dword 0x4b7440 ; VA=004B2536
c3_at 0x1536, 5, call near 0x4b02fc ; VA=004B253B
c3_at 0x153b, 5, mov dword [dword 0x902550], eax ; VA=004B2540
c3_at 0x1540, 5, mov eax, strict dword 0x4b7464 ; VA=004B2545
c3_at 0x1545, 5, call near 0x4b02fc ; VA=004B254A
c3_at 0x154a, 5, mov dword [dword 0x902554], eax ; VA=004B254F
c3_at 0x154f, 5, mov eax, strict dword 0x4b7484 ; VA=004B2554
c3_at 0x1554, 5, call near 0x4b02fc ; VA=004B2559
c3_at 0x1559, 5, mov dword [dword 0x902558], eax ; VA=004B255E
c3_at 0x155e, 5, mov eax, strict dword 0x4b7498 ; VA=004B2563
c3_at 0x1563, 5, call near 0x4b02fc ; VA=004B2568
c3_at 0x1568, 5, mov dword [dword 0x90255c], eax ; VA=004B256D
c3_at 0x156d, 5, mov eax, strict dword 0x4b74a4 ; VA=004B2572
c3_at 0x1572, 5, call near 0x4b02fc ; VA=004B2577
c3_at 0x1577, 5, mov dword [dword 0x902560], eax ; VA=004B257C
c3_at 0x157c, 5, mov eax, strict dword 0x4b74b0 ; VA=004B2581
c3_at 0x1581, 5, call near 0x4b02fc ; VA=004B2586
c3_at 0x1586, 5, mov dword [dword 0x902564], eax ; VA=004B258B
c3_at 0x158b, 5, mov eax, strict dword 0x4b74c0 ; VA=004B2590
c3_at 0x1590, 5, call near 0x4b02fc ; VA=004B2595
c3_at 0x1595, 5, mov dword [dword 0x902568], eax ; VA=004B259A
c3_at 0x159a, 5, mov eax, strict dword 0x4b74d4 ; VA=004B259F
c3_at 0x159f, 5, call near 0x4b02fc ; VA=004B25A4
c3_at 0x15a4, 5, mov dword [dword 0x90256c], eax ; VA=004B25A9
c3_at 0x15a9, 5, mov eax, strict dword 0x4b74e0 ; VA=004B25AE
c3_at 0x15ae, 5, call near 0x4b02fc ; VA=004B25B3
c3_at 0x15b3, 5, mov dword [dword 0x902570], eax ; VA=004B25B8
c3_at 0x15b8, 5, mov eax, strict dword 0x4b74f0 ; VA=004B25BD
c3_at 0x15bd, 5, call near 0x4b02fc ; VA=004B25C2
c3_at 0x15c2, 5, mov dword [dword 0x902574], eax ; VA=004B25C7
c3_at 0x15c7, 5, mov eax, strict dword 0x4b74fc ; VA=004B25CC
c3_at 0x15cc, 5, call near 0x4b02fc ; VA=004B25D1
c3_at 0x15d1, 5, mov dword [dword 0x902578], eax ; VA=004B25D6
c3_at 0x15d6, 5, mov eax, strict dword 0x4b7514 ; VA=004B25DB
c3_at 0x15db, 5, call near 0x4b02fc ; VA=004B25E0
c3_at 0x15e0, 5, mov dword [dword 0x90257c], eax ; VA=004B25E5
c3_at 0x15e5, 5, mov eax, strict dword 0x4b752c ; VA=004B25EA
c3_at 0x15ea, 5, call near 0x4b02fc ; VA=004B25EF
c3_at 0x15ef, 5, mov dword [dword 0x902580], eax ; VA=004B25F4
c3_at 0x15f4, 5, mov eax, strict dword 0x4b7540 ; VA=004B25F9
c3_at 0x15f9, 5, call near 0x4b02fc ; VA=004B25FE
c3_at 0x15fe, 5, mov dword [dword 0x902584], eax ; VA=004B2603
c3_at 0x1603, 5, mov eax, strict dword 0x4b7550 ; VA=004B2608
c3_at 0x1608, 5, call near 0x4b02fc ; VA=004B260D
c3_at 0x160d, 5, mov dword [dword 0x902588], eax ; VA=004B2612
c3_at 0x1612, 5, mov eax, strict dword 0x4b7564 ; VA=004B2617
c3_at 0x1617, 5, call near 0x4b02fc ; VA=004B261C
c3_at 0x161c, 5, mov dword [dword 0x90258c], eax ; VA=004B2621
c3_at 0x1621, 5, mov eax, strict dword 0x4b7580 ; VA=004B2626
c3_at 0x1626, 5, call near 0x4b02fc ; VA=004B262B
c3_at 0x162b, 5, mov dword [dword 0x902590], eax ; VA=004B2630
c3_at 0x1630, 5, mov eax, strict dword 0x4b7590 ; VA=004B2635
c3_at 0x1635, 5, call near 0x4b02fc ; VA=004B263A
c3_at 0x163a, 5, mov dword [dword 0x902594], eax ; VA=004B263F
c3_at 0x163f, 5, mov eax, strict dword 0x4b75a8 ; VA=004B2644
c3_at 0x1644, 5, call near 0x4b02fc ; VA=004B2649
c3_at 0x1649, 5, mov dword [dword 0x902598], eax ; VA=004B264E
c3_at 0x164e, 5, mov eax, strict dword 0x4b75c0 ; VA=004B2653
c3_at 0x1653, 5, call near 0x4b02fc ; VA=004B2658
c3_at 0x1658, 5, mov dword [dword 0x90259c], eax ; VA=004B265D
c3_at 0x165d, 5, mov eax, strict dword 0x4b75e0 ; VA=004B2662
c3_at 0x1662, 5, call near 0x4b02fc ; VA=004B2667
c3_at 0x1667, 5, mov dword [dword 0x9025a0], eax ; VA=004B266C
c3_at 0x166c, 5, mov eax, strict dword 0x4b75f4 ; VA=004B2671
c3_at 0x1671, 5, call near 0x4b02fc ; VA=004B2676
c3_at 0x1676, 5, mov dword [dword 0x9025a4], eax ; VA=004B267B
c3_at 0x167b, 5, mov eax, strict dword 0x4b7604 ; VA=004B2680
c3_at 0x1680, 5, call near 0x4b02fc ; VA=004B2685
c3_at 0x1685, 5, mov dword [dword 0x9025a8], eax ; VA=004B268A
c3_at 0x168a, 5, mov eax, strict dword 0x4b7618 ; VA=004B268F
c3_at 0x168f, 5, call near 0x4b02fc ; VA=004B2694
c3_at 0x1694, 5, mov dword [dword 0x9025ac], eax ; VA=004B2699
c3_at 0x1699, 5, mov eax, strict dword 0x4b7624 ; VA=004B269E
c3_at 0x169e, 5, call near 0x4b02fc ; VA=004B26A3
c3_at 0x16a3, 5, mov dword [dword 0x9025b0], eax ; VA=004B26A8
c3_at 0x16a8, 5, mov eax, strict dword 0x4b7634 ; VA=004B26AD
c3_at 0x16ad, 5, call near 0x4b02fc ; VA=004B26B2
c3_at 0x16b2, 5, mov dword [dword 0x9025b4], eax ; VA=004B26B7
c3_at 0x16b7, 5, mov eax, strict dword 0x4b7648 ; VA=004B26BC
c3_at 0x16bc, 5, call near 0x4b02fc ; VA=004B26C1
c3_at 0x16c1, 5, mov dword [dword 0x9025b8], eax ; VA=004B26C6
c3_at 0x16c6, 5, mov eax, strict dword 0x4b7660 ; VA=004B26CB
c3_at 0x16cb, 5, call near 0x4b02fc ; VA=004B26D0
c3_at 0x16d0, 5, mov dword [dword 0x9025bc], eax ; VA=004B26D5
c3_at 0x16d5, 5, mov eax, strict dword 0x4b7674 ; VA=004B26DA
c3_at 0x16da, 5, call near 0x4b02fc ; VA=004B26DF
c3_at 0x16df, 5, mov dword [dword 0x9025c0], eax ; VA=004B26E4
c3_at 0x16e4, 5, mov eax, strict dword 0x4b768c ; VA=004B26E9
c3_at 0x16e9, 5, call near 0x4b02fc ; VA=004B26EE
c3_at 0x16ee, 5, mov dword [dword 0x9025c4], eax ; VA=004B26F3
c3_at 0x16f3, 5, mov eax, strict dword 0x4b76a4 ; VA=004B26F8
c3_at 0x16f8, 5, call near 0x4b02fc ; VA=004B26FD
c3_at 0x16fd, 5, mov dword [dword 0x9025c8], eax ; VA=004B2702
c3_at 0x1702, 5, mov eax, strict dword 0x4b76bc ; VA=004B2707
c3_at 0x1707, 5, call near 0x4b02fc ; VA=004B270C
c3_at 0x170c, 5, mov dword [dword 0x9025cc], eax ; VA=004B2711
c3_at 0x1711, 5, mov eax, strict dword 0x4b76d4 ; VA=004B2716
c3_at 0x1716, 5, call near 0x4b02fc ; VA=004B271B
c3_at 0x171b, 5, mov dword [dword 0x9025d0], eax ; VA=004B2720
c3_at 0x1720, 5, mov eax, strict dword 0x4b76f0 ; VA=004B2725
c3_at 0x1725, 5, call near 0x4b02fc ; VA=004B272A
c3_at 0x172a, 5, mov dword [dword 0x9025d4], eax ; VA=004B272F
c3_at 0x172f, 5, mov eax, strict dword 0x4b7708 ; VA=004B2734
c3_at 0x1734, 5, call near 0x4b02fc ; VA=004B2739
c3_at 0x1739, 5, mov dword [dword 0x9025d8], eax ; VA=004B273E
c3_at 0x173e, 5, mov eax, strict dword 0x4b7724 ; VA=004B2743
c3_at 0x1743, 5, call near 0x4b02fc ; VA=004B2748
c3_at 0x1748, 5, mov dword [dword 0x9025dc], eax ; VA=004B274D
c3_at 0x174d, 5, mov eax, strict dword 0x4b7734 ; VA=004B2752
c3_at 0x1752, 5, call near 0x4b02fc ; VA=004B2757
c3_at 0x1757, 5, mov dword [dword 0x9025e0], eax ; VA=004B275C
c3_at 0x175c, 5, mov eax, strict dword 0x4b774c ; VA=004B2761
c3_at 0x1761, 5, call near 0x4b02fc ; VA=004B2766
c3_at 0x1766, 5, mov dword [dword 0x9025e4], eax ; VA=004B276B
c3_at 0x176b, 5, mov eax, strict dword 0x4b7764 ; VA=004B2770
c3_at 0x1770, 5, call near 0x4b02fc ; VA=004B2775
c3_at 0x1775, 5, mov dword [dword 0x9025e8], eax ; VA=004B277A
c3_at 0x177a, 5, mov eax, strict dword 0x4b7774 ; VA=004B277F
c3_at 0x177f, 5, call near 0x4b02fc ; VA=004B2784
c3_at 0x1784, 5, mov dword [dword 0x9025ec], eax ; VA=004B2789
c3_at 0x1789, 5, mov eax, strict dword 0x4b7784 ; VA=004B278E
c3_at 0x178e, 5, call near 0x4b02fc ; VA=004B2793
c3_at 0x1793, 5, mov dword [dword 0x9025f0], eax ; VA=004B2798
c3_at 0x1798, 5, mov eax, strict dword 0x4b7794 ; VA=004B279D
c3_at 0x179d, 5, call near 0x4b02fc ; VA=004B27A2
c3_at 0x17a2, 5, mov dword [dword 0x9025f4], eax ; VA=004B27A7
c3_at 0x17a7, 5, mov eax, strict dword 0x4b77a4 ; VA=004B27AC
c3_at 0x17ac, 5, call near 0x4b02fc ; VA=004B27B1
c3_at 0x17b1, 5, mov dword [dword 0x9025f8], eax ; VA=004B27B6
c3_at 0x17b6, 5, mov eax, strict dword 0x4b77b4 ; VA=004B27BB
c3_at 0x17bb, 5, call near 0x4b02fc ; VA=004B27C0
c3_at 0x17c0, 5, mov dword [dword 0x9025fc], eax ; VA=004B27C5
c3_at 0x17c5, 5, mov eax, strict dword 0x4b77c4 ; VA=004B27CA
c3_at 0x17ca, 5, call near 0x4b02fc ; VA=004B27CF
c3_at 0x17cf, 5, mov dword [dword 0x902600], eax ; VA=004B27D4
c3_at 0x17d4, 5, mov eax, strict dword 0x4b77d4 ; VA=004B27D9
c3_at 0x17d9, 5, call near 0x4b02fc ; VA=004B27DE
c3_at 0x17de, 5, mov dword [dword 0x902604], eax ; VA=004B27E3
c3_at 0x17e3, 5, mov eax, strict dword 0x4b77e4 ; VA=004B27E8
c3_at 0x17e8, 5, call near 0x4b02fc ; VA=004B27ED
c3_at 0x17ed, 5, mov dword [dword 0x902608], eax ; VA=004B27F2
c3_at 0x17f2, 5, mov eax, strict dword 0x4b77f4 ; VA=004B27F7
c3_at 0x17f7, 5, call near 0x4b02fc ; VA=004B27FC
c3_at 0x17fc, 5, mov dword [dword 0x90260c], eax ; VA=004B2801
c3_at 0x1801, 5, mov eax, strict dword 0x4b7804 ; VA=004B2806
c3_at 0x1806, 5, call near 0x4b02fc ; VA=004B280B
c3_at 0x180b, 5, mov dword [dword 0x902610], eax ; VA=004B2810
c3_at 0x1810, 5, mov eax, strict dword 0x4b7814 ; VA=004B2815
c3_at 0x1815, 5, call near 0x4b02fc ; VA=004B281A
c3_at 0x181a, 5, mov dword [dword 0x902614], eax ; VA=004B281F
c3_at 0x181f, 5, mov eax, strict dword 0x4b7824 ; VA=004B2824
c3_at 0x1824, 5, call near 0x4b02fc ; VA=004B2829
c3_at 0x1829, 5, mov dword [dword 0x902618], eax ; VA=004B282E
c3_at 0x182e, 5, mov eax, strict dword 0x4b7834 ; VA=004B2833
c3_at 0x1833, 5, call near 0x4b02fc ; VA=004B2838
c3_at 0x1838, 5, mov dword [dword 0x90261c], eax ; VA=004B283D
c3_at 0x183d, 5, mov eax, strict dword 0x4b7844 ; VA=004B2842
c3_at 0x1842, 5, call near 0x4b02fc ; VA=004B2847
c3_at 0x1847, 5, mov dword [dword 0x902620], eax ; VA=004B284C
c3_at 0x184c, 5, mov eax, strict dword 0x4b7858 ; VA=004B2851
c3_at 0x1851, 5, call near 0x4b02fc ; VA=004B2856
c3_at 0x1856, 5, mov dword [dword 0x902624], eax ; VA=004B285B
c3_at 0x185b, 5, mov eax, strict dword 0x4b7870 ; VA=004B2860
c3_at 0x1860, 5, call near 0x4b02fc ; VA=004B2865
c3_at 0x1865, 5, mov dword [dword 0x902628], eax ; VA=004B286A
c3_at 0x186a, 5, mov eax, strict dword 0x4b7884 ; VA=004B286F
c3_at 0x186f, 5, call near 0x4b02fc ; VA=004B2874
c3_at 0x1874, 5, mov dword [dword 0x90262c], eax ; VA=004B2879
c3_at 0x1879, 5, mov eax, strict dword 0x4b789c ; VA=004B287E
c3_at 0x187e, 5, call near 0x4b02fc ; VA=004B2883
c3_at 0x1883, 5, mov dword [dword 0x902630], eax ; VA=004B2888
c3_at 0x1888, 5, mov eax, strict dword 0x4b78b0 ; VA=004B288D
c3_at 0x188d, 5, call near 0x4b02fc ; VA=004B2892
c3_at 0x1892, 5, mov dword [dword 0x902634], eax ; VA=004B2897
c3_at 0x1897, 5, mov eax, strict dword 0x4b78c8 ; VA=004B289C
c3_at 0x189c, 5, call near 0x4b02fc ; VA=004B28A1
c3_at 0x18a1, 5, mov dword [dword 0x902638], eax ; VA=004B28A6
c3_at 0x18a6, 5, mov eax, strict dword 0x4b78dc ; VA=004B28AB
c3_at 0x18ab, 5, call near 0x4b02fc ; VA=004B28B0
c3_at 0x18b0, 5, mov dword [dword 0x90263c], eax ; VA=004B28B5
c3_at 0x18b5, 5, mov eax, strict dword 0x4b78f4 ; VA=004B28BA
c3_at 0x18ba, 5, call near 0x4b02fc ; VA=004B28BF
c3_at 0x18bf, 5, mov dword [dword 0x902640], eax ; VA=004B28C4
c3_at 0x18c4, 5, mov eax, strict dword 0x4b7904 ; VA=004B28C9
c3_at 0x18c9, 5, call near 0x4b02fc ; VA=004B28CE
c3_at 0x18ce, 5, mov dword [dword 0x902644], eax ; VA=004B28D3
c3_at 0x18d3, 5, mov eax, strict dword 0x4b7914 ; VA=004B28D8
c3_at 0x18d8, 5, call near 0x4b02fc ; VA=004B28DD
c3_at 0x18dd, 5, mov dword [dword 0x902648], eax ; VA=004B28E2
c3_at 0x18e2, 5, mov eax, strict dword 0x4b7920 ; VA=004B28E7
c3_at 0x18e7, 5, call near 0x4b02fc ; VA=004B28EC
c3_at 0x18ec, 5, mov dword [dword 0x90264c], eax ; VA=004B28F1
c3_at 0x18f1, 5, mov eax, strict dword 0x4b7930 ; VA=004B28F6
c3_at 0x18f6, 5, call near 0x4b02fc ; VA=004B28FB
c3_at 0x18fb, 5, mov dword [dword 0x902650], eax ; VA=004B2900
c3_at 0x1900, 5, mov eax, strict dword 0x4b793c ; VA=004B2905
c3_at 0x1905, 5, call near 0x4b02fc ; VA=004B290A
c3_at 0x190a, 5, mov dword [dword 0x902654], eax ; VA=004B290F
c3_at 0x190f, 5, mov eax, strict dword 0x4b794c ; VA=004B2914
c3_at 0x1914, 5, call near 0x4b02fc ; VA=004B2919
c3_at 0x1919, 5, mov dword [dword 0x902658], eax ; VA=004B291E
c3_at 0x191e, 5, mov eax, strict dword 0x4b7964 ; VA=004B2923
c3_at 0x1923, 5, call near 0x4b02fc ; VA=004B2928
c3_at 0x1928, 5, mov dword [dword 0x90265c], eax ; VA=004B292D
c3_at 0x192d, 5, mov eax, strict dword 0x4b797c ; VA=004B2932
c3_at 0x1932, 5, call near 0x4b02fc ; VA=004B2937
c3_at 0x1937, 5, mov dword [dword 0x902660], eax ; VA=004B293C
c3_at 0x193c, 5, mov eax, strict dword 0x4b7990 ; VA=004B2941
c3_at 0x1941, 5, call near 0x4b02fc ; VA=004B2946
c3_at 0x1946, 5, mov dword [dword 0x902664], eax ; VA=004B294B
c3_at 0x194b, 5, mov eax, strict dword 0x4b79a4 ; VA=004B2950
c3_at 0x1950, 5, call near 0x4b02fc ; VA=004B2955
c3_at 0x1955, 5, mov dword [dword 0x902668], eax ; VA=004B295A
c3_at 0x195a, 5, mov eax, strict dword 0x4b79b8 ; VA=004B295F
c3_at 0x195f, 5, call near 0x4b02fc ; VA=004B2964
c3_at 0x1964, 5, mov dword [dword 0x90266c], eax ; VA=004B2969
c3_at 0x1969, 5, mov eax, strict dword 0x4b79cc ; VA=004B296E
c3_at 0x196e, 5, call near 0x4b02fc ; VA=004B2973
c3_at 0x1973, 5, mov dword [dword 0x902670], eax ; VA=004B2978
c3_at 0x1978, 5, mov eax, strict dword 0x4b79e0 ; VA=004B297D
c3_at 0x197d, 5, call near 0x4b02fc ; VA=004B2982
c3_at 0x1982, 5, mov dword [dword 0x902674], eax ; VA=004B2987
c3_at 0x1987, 5, mov eax, strict dword 0x4b79f4 ; VA=004B298C
c3_at 0x198c, 5, call near 0x4b02fc ; VA=004B2991
c3_at 0x1991, 5, mov dword [dword 0x902678], eax ; VA=004B2996
c3_at 0x1996, 5, mov eax, strict dword 0x4b7a08 ; VA=004B299B
c3_at 0x199b, 5, call near 0x4b02fc ; VA=004B29A0
c3_at 0x19a0, 5, mov dword [dword 0x90267c], eax ; VA=004B29A5
c3_at 0x19a5, 5, mov eax, strict dword 0x4b7a1c ; VA=004B29AA
c3_at 0x19aa, 5, call near 0x4b02fc ; VA=004B29AF
c3_at 0x19af, 5, mov dword [dword 0x902680], eax ; VA=004B29B4
c3_at 0x19b4, 5, mov eax, strict dword 0x4b7a34 ; VA=004B29B9
c3_at 0x19b9, 5, call near 0x4b02fc ; VA=004B29BE
c3_at 0x19be, 5, mov dword [dword 0x902684], eax ; VA=004B29C3
c3_at 0x19c3, 5, mov eax, strict dword 0x4b7a4c ; VA=004B29C8
c3_at 0x19c8, 5, call near 0x4b02fc ; VA=004B29CD
c3_at 0x19cd, 5, mov dword [dword 0x902688], eax ; VA=004B29D2
c3_at 0x19d2, 5, mov eax, strict dword 0x4b7a58 ; VA=004B29D7
c3_at 0x19d7, 5, call near 0x4b02fc ; VA=004B29DC
c3_at 0x19dc, 5, mov dword [dword 0x90268c], eax ; VA=004B29E1
c3_at 0x19e1, 5, mov eax, strict dword 0x4b7a64 ; VA=004B29E6
c3_at 0x19e6, 5, call near 0x4b02fc ; VA=004B29EB
c3_at 0x19eb, 5, mov dword [dword 0x902690], eax ; VA=004B29F0
c3_at 0x19f0, 5, mov eax, strict dword 0x4b7a70 ; VA=004B29F5
c3_at 0x19f5, 5, call near 0x4b02fc ; VA=004B29FA
c3_at 0x19fa, 5, mov dword [dword 0x902694], eax ; VA=004B29FF
c3_at 0x19ff, 5, mov eax, strict dword 0x4b7a7c ; VA=004B2A04
c3_at 0x1a04, 5, call near 0x4b02fc ; VA=004B2A09
c3_at 0x1a09, 5, mov dword [dword 0x902698], eax ; VA=004B2A0E
c3_at 0x1a0e, 5, mov eax, strict dword 0x4b7a8c ; VA=004B2A13
c3_at 0x1a13, 5, call near 0x4b02fc ; VA=004B2A18
c3_at 0x1a18, 5, mov dword [dword 0x90269c], eax ; VA=004B2A1D
c3_at 0x1a1d, 5, mov eax, strict dword 0x4b7a9c ; VA=004B2A22
c3_at 0x1a22, 5, call near 0x4b02fc ; VA=004B2A27
c3_at 0x1a27, 5, mov dword [dword 0x9026a0], eax ; VA=004B2A2C
c3_at 0x1a2c, 5, mov eax, strict dword 0x4b7aac ; VA=004B2A31
c3_at 0x1a31, 5, call near 0x4b02fc ; VA=004B2A36
c3_at 0x1a36, 5, mov dword [dword 0x9026a4], eax ; VA=004B2A3B
c3_at 0x1a3b, 5, mov eax, strict dword 0x4b7abc ; VA=004B2A40
c3_at 0x1a40, 5, call near 0x4b02fc ; VA=004B2A45
c3_at 0x1a45, 5, mov dword [dword 0x9026a8], eax ; VA=004B2A4A
c3_at 0x1a4a, 5, mov eax, strict dword 0x4b7ad0 ; VA=004B2A4F
c3_at 0x1a4f, 5, call near 0x4b02fc ; VA=004B2A54
c3_at 0x1a54, 5, mov dword [dword 0x9026ac], eax ; VA=004B2A59
c3_at 0x1a59, 5, mov eax, strict dword 0x4b7ae4 ; VA=004B2A5E
c3_at 0x1a5e, 5, call near 0x4b02fc ; VA=004B2A63
c3_at 0x1a63, 5, mov dword [dword 0x9026b0], eax ; VA=004B2A68
c3_at 0x1a68, 5, mov eax, strict dword 0x4b7af8 ; VA=004B2A6D
c3_at 0x1a6d, 5, call near 0x4b02fc ; VA=004B2A72
c3_at 0x1a72, 5, mov dword [dword 0x9026b4], eax ; VA=004B2A77
c3_at 0x1a77, 5, mov eax, strict dword 0x4b7b10 ; VA=004B2A7C
c3_at 0x1a7c, 5, call near 0x4b02fc ; VA=004B2A81
c3_at 0x1a81, 5, mov dword [dword 0x9026b8], eax ; VA=004B2A86
c3_at 0x1a86, 5, mov eax, strict dword 0x4b7b28 ; VA=004B2A8B
c3_at 0x1a8b, 5, call near 0x4b02fc ; VA=004B2A90
c3_at 0x1a90, 5, mov dword [dword 0x9026bc], eax ; VA=004B2A95
c3_at 0x1a95, 5, mov eax, strict dword 0x4b7b40 ; VA=004B2A9A
c3_at 0x1a9a, 5, call near 0x4b02fc ; VA=004B2A9F
c3_at 0x1a9f, 5, mov dword [dword 0x9026c0], eax ; VA=004B2AA4
c3_at 0x1aa4, 5, mov eax, strict dword 0x4b7b58 ; VA=004B2AA9
c3_at 0x1aa9, 5, call near 0x4b02fc ; VA=004B2AAE
c3_at 0x1aae, 5, mov dword [dword 0x9026c4], eax ; VA=004B2AB3
c3_at 0x1ab3, 5, mov eax, strict dword 0x4b7b70 ; VA=004B2AB8
c3_at 0x1ab8, 5, call near 0x4b02fc ; VA=004B2ABD
c3_at 0x1abd, 5, mov dword [dword 0x9026c8], eax ; VA=004B2AC2
c3_at 0x1ac2, 5, mov eax, strict dword 0x4b7b88 ; VA=004B2AC7
c3_at 0x1ac7, 5, call near 0x4b02fc ; VA=004B2ACC
c3_at 0x1acc, 5, mov dword [dword 0x9026cc], eax ; VA=004B2AD1
c3_at 0x1ad1, 5, mov eax, strict dword 0x4b7b98 ; VA=004B2AD6
c3_at 0x1ad6, 5, call near 0x4b02fc ; VA=004B2ADB
c3_at 0x1adb, 5, mov dword [dword 0x9026d0], eax ; VA=004B2AE0
c3_at 0x1ae0, 5, mov eax, strict dword 0x4b7bb0 ; VA=004B2AE5
c3_at 0x1ae5, 5, call near 0x4b02fc ; VA=004B2AEA
c3_at 0x1aea, 5, mov dword [dword 0x9026d4], eax ; VA=004B2AEF
c3_at 0x1aef, 5, mov eax, strict dword 0x4b7bc8 ; VA=004B2AF4
c3_at 0x1af4, 5, call near 0x4b02fc ; VA=004B2AF9
c3_at 0x1af9, 5, mov dword [dword 0x9026d8], eax ; VA=004B2AFE
c3_at 0x1afe, 5, mov eax, strict dword 0x4b7be0 ; VA=004B2B03
c3_at 0x1b03, 5, call near 0x4b02fc ; VA=004B2B08
c3_at 0x1b08, 5, mov dword [dword 0x9026dc], eax ; VA=004B2B0D
c3_at 0x1b0d, 5, mov eax, strict dword 0x4b7bf8 ; VA=004B2B12
c3_at 0x1b12, 5, call near 0x4b02fc ; VA=004B2B17
c3_at 0x1b17, 5, mov dword [dword 0x9026e0], eax ; VA=004B2B1C
c3_at 0x1b1c, 5, mov eax, strict dword 0x4b7c10 ; VA=004B2B21
c3_at 0x1b21, 5, call near 0x4b02fc ; VA=004B2B26
c3_at 0x1b26, 5, mov dword [dword 0x9026e4], eax ; VA=004B2B2B
c3_at 0x1b2b, 5, mov eax, strict dword 0x4b7c28 ; VA=004B2B30
c3_at 0x1b30, 5, call near 0x4b02fc ; VA=004B2B35
c3_at 0x1b35, 5, mov dword [dword 0x9026e8], eax ; VA=004B2B3A
c3_at 0x1b3a, 5, mov eax, strict dword 0x4b7c40 ; VA=004B2B3F
c3_at 0x1b3f, 5, call near 0x4b02fc ; VA=004B2B44
c3_at 0x1b44, 5, mov dword [dword 0x9026ec], eax ; VA=004B2B49
c3_at 0x1b49, 5, mov eax, strict dword 0x4b7c58 ; VA=004B2B4E
c3_at 0x1b4e, 5, call near 0x4b02fc ; VA=004B2B53
c3_at 0x1b53, 5, mov dword [dword 0x9026f0], eax ; VA=004B2B58
c3_at 0x1b58, 5, mov eax, strict dword 0x4b7c78 ; VA=004B2B5D
c3_at 0x1b5d, 5, call near 0x4b02fc ; VA=004B2B62
c3_at 0x1b62, 5, mov dword [dword 0x9026f4], eax ; VA=004B2B67
c3_at 0x1b67, 5, mov eax, strict dword 0x4b7c98 ; VA=004B2B6C
c3_at 0x1b6c, 5, call near 0x4b02fc ; VA=004B2B71
c3_at 0x1b71, 5, mov dword [dword 0x9026f8], eax ; VA=004B2B76
c3_at 0x1b76, 5, mov eax, strict dword 0x4b7cb8 ; VA=004B2B7B
c3_at 0x1b7b, 5, call near 0x4b02fc ; VA=004B2B80
c3_at 0x1b80, 5, mov dword [dword 0x9026fc], eax ; VA=004B2B85
c3_at 0x1b85, 5, mov eax, strict dword 0x4b7cd8 ; VA=004B2B8A
c3_at 0x1b8a, 5, call near 0x4b02fc ; VA=004B2B8F
c3_at 0x1b8f, 5, mov dword [dword 0x902700], eax ; VA=004B2B94
c3_at 0x1b94, 5, mov eax, strict dword 0x4b7cf8 ; VA=004B2B99
c3_at 0x1b99, 5, call near 0x4b02fc ; VA=004B2B9E
c3_at 0x1b9e, 5, mov dword [dword 0x902704], eax ; VA=004B2BA3
c3_at 0x1ba3, 5, mov eax, strict dword 0x4b7d18 ; VA=004B2BA8
c3_at 0x1ba8, 5, call near 0x4b02fc ; VA=004B2BAD
c3_at 0x1bad, 5, mov dword [dword 0x902708], eax ; VA=004B2BB2
c3_at 0x1bb2, 5, mov eax, strict dword 0x4b7d38 ; VA=004B2BB7
c3_at 0x1bb7, 5, call near 0x4b02fc ; VA=004B2BBC
c3_at 0x1bbc, 5, mov dword [dword 0x90270c], eax ; VA=004B2BC1
c3_at 0x1bc1, 5, mov eax, strict dword 0x4b7d58 ; VA=004B2BC6
c3_at 0x1bc6, 5, call near 0x4b02fc ; VA=004B2BCB
c3_at 0x1bcb, 5, mov dword [dword 0x902710], eax ; VA=004B2BD0
c3_at 0x1bd0, 5, mov eax, strict dword 0x4b7d78 ; VA=004B2BD5
c3_at 0x1bd5, 5, call near 0x4b02fc ; VA=004B2BDA
c3_at 0x1bda, 5, mov dword [dword 0x902714], eax ; VA=004B2BDF
c3_at 0x1bdf, 5, mov eax, strict dword 0x4b7d98 ; VA=004B2BE4
c3_at 0x1be4, 5, call near 0x4b02fc ; VA=004B2BE9
c3_at 0x1be9, 5, mov dword [dword 0x902718], eax ; VA=004B2BEE
c3_at 0x1bee, 5, mov eax, strict dword 0x4b7db0 ; VA=004B2BF3
c3_at 0x1bf3, 5, call near 0x4b02fc ; VA=004B2BF8
c3_at 0x1bf8, 5, mov dword [dword 0x90271c], eax ; VA=004B2BFD
c3_at 0x1bfd, 5, mov eax, strict dword 0x4b7dd0 ; VA=004B2C02
c3_at 0x1c02, 5, call near 0x4b02fc ; VA=004B2C07
c3_at 0x1c07, 5, mov dword [dword 0x902720], eax ; VA=004B2C0C
c3_at 0x1c0c, 5, mov eax, strict dword 0x4b7df4 ; VA=004B2C11
c3_at 0x1c11, 5, call near 0x4b02fc ; VA=004B2C16
c3_at 0x1c16, 5, mov dword [dword 0x902724], eax ; VA=004B2C1B
c3_at 0x1c1b, 5, mov eax, strict dword 0x4b7e10 ; VA=004B2C20
c3_at 0x1c20, 5, call near 0x4b02fc ; VA=004B2C25
c3_at 0x1c25, 5, mov dword [dword 0x902728], eax ; VA=004B2C2A
c3_at 0x1c2a, 5, mov eax, strict dword 0x4b7e28 ; VA=004B2C2F
c3_at 0x1c2f, 5, call near 0x4b02fc ; VA=004B2C34
c3_at 0x1c34, 5, mov dword [dword 0x90272c], eax ; VA=004B2C39
c3_at 0x1c39, 5, mov eax, strict dword 0x4b7e44 ; VA=004B2C3E
c3_at 0x1c3e, 5, call near 0x4b02fc ; VA=004B2C43
c3_at 0x1c43, 5, mov dword [dword 0x902730], eax ; VA=004B2C48
c3_at 0x1c48, 5, mov eax, strict dword 0x4b7e58 ; VA=004B2C4D
c3_at 0x1c4d, 5, call near 0x4b02fc ; VA=004B2C52
c3_at 0x1c52, 5, mov dword [dword 0x902734], eax ; VA=004B2C57
c3_at 0x1c57, 5, mov eax, strict dword 0x4b7e6c ; VA=004B2C5C
c3_at 0x1c5c, 5, call near 0x4b02fc ; VA=004B2C61
c3_at 0x1c61, 5, mov dword [dword 0x902738], eax ; VA=004B2C66
c3_at 0x1c66, 5, mov eax, strict dword 0x4b7e80 ; VA=004B2C6B
c3_at 0x1c6b, 5, call near 0x4b02fc ; VA=004B2C70
c3_at 0x1c70, 5, mov dword [dword 0x90273c], eax ; VA=004B2C75
c3_at 0x1c75, 5, mov eax, strict dword 0x4b7e98 ; VA=004B2C7A
c3_at 0x1c7a, 5, call near 0x4b02fc ; VA=004B2C7F
c3_at 0x1c7f, 5, mov dword [dword 0x902740], eax ; VA=004B2C84
c3_at 0x1c84, 5, mov eax, strict dword 0x4b7eb4 ; VA=004B2C89
c3_at 0x1c89, 5, call near 0x4b02fc ; VA=004B2C8E
c3_at 0x1c8e, 5, mov dword [dword 0x902744], eax ; VA=004B2C93
c3_at 0x1c93, 5, mov eax, strict dword 0x4b7ecc ; VA=004B2C98
c3_at 0x1c98, 5, call near 0x4b02fc ; VA=004B2C9D
c3_at 0x1c9d, 5, mov dword [dword 0x902748], eax ; VA=004B2CA2
c3_at 0x1ca2, 5, mov eax, strict dword 0x4b7ee4 ; VA=004B2CA7
c3_at 0x1ca7, 5, call near 0x4b02fc ; VA=004B2CAC
c3_at 0x1cac, 5, mov dword [dword 0x90274c], eax ; VA=004B2CB1
c3_at 0x1cb1, 5, mov eax, strict dword 0x4b7f00 ; VA=004B2CB6
c3_at 0x1cb6, 5, call near 0x4b02fc ; VA=004B2CBB
c3_at 0x1cbb, 5, mov dword [dword 0x902750], eax ; VA=004B2CC0
c3_at 0x1cc0, 5, mov eax, strict dword 0x4b7f1c ; VA=004B2CC5
c3_at 0x1cc5, 5, call near 0x4b02fc ; VA=004B2CCA
c3_at 0x1cca, 5, mov dword [dword 0x902754], eax ; VA=004B2CCF
c3_at 0x1ccf, 5, mov eax, strict dword 0x4b7f34 ; VA=004B2CD4
c3_at 0x1cd4, 5, call near 0x4b02fc ; VA=004B2CD9
c3_at 0x1cd9, 5, mov dword [dword 0x902758], eax ; VA=004B2CDE
c3_at 0x1cde, 5, mov eax, strict dword 0x4b7f54 ; VA=004B2CE3
c3_at 0x1ce3, 5, call near 0x4b02fc ; VA=004B2CE8
c3_at 0x1ce8, 5, mov dword [dword 0x90275c], eax ; VA=004B2CED
c3_at 0x1ced, 5, mov eax, strict dword 0x4b7f68 ; VA=004B2CF2
c3_at 0x1cf2, 5, call near 0x4b02fc ; VA=004B2CF7
c3_at 0x1cf7, 5, mov dword [dword 0x902760], eax ; VA=004B2CFC
c3_at 0x1cfc, 5, mov eax, strict dword 0x4b7f7c ; VA=004B2D01
c3_at 0x1d01, 5, call near 0x4b02fc ; VA=004B2D06
c3_at 0x1d06, 5, mov dword [dword 0x902764], eax ; VA=004B2D0B
c3_at 0x1d0b, 5, mov eax, strict dword 0x4b7f90 ; VA=004B2D10
c3_at 0x1d10, 5, call near 0x4b02fc ; VA=004B2D15
c3_at 0x1d15, 5, mov dword [dword 0x902768], eax ; VA=004B2D1A
c3_at 0x1d1a, 5, mov eax, strict dword 0x4b7fa8 ; VA=004B2D1F
c3_at 0x1d1f, 5, call near 0x4b02fc ; VA=004B2D24
c3_at 0x1d24, 5, mov dword [dword 0x90276c], eax ; VA=004B2D29
c3_at 0x1d29, 5, mov eax, strict dword 0x4b7fb8 ; VA=004B2D2E
c3_at 0x1d2e, 5, call near 0x4b02fc ; VA=004B2D33
c3_at 0x1d33, 5, mov dword [dword 0x902770], eax ; VA=004B2D38
c3_at 0x1d38, 5, mov eax, strict dword 0x4b7fd4 ; VA=004B2D3D
c3_at 0x1d3d, 5, call near 0x4b02fc ; VA=004B2D42
c3_at 0x1d42, 5, mov dword [dword 0x902774], eax ; VA=004B2D47
c3_at 0x1d47, 5, mov eax, strict dword 0x4b7fe4 ; VA=004B2D4C
c3_at 0x1d4c, 5, call near 0x4b02fc ; VA=004B2D51
c3_at 0x1d51, 5, mov dword [dword 0x902778], eax ; VA=004B2D56
c3_at 0x1d56, 5, mov eax, strict dword 0x4b7ff4 ; VA=004B2D5B
c3_at 0x1d5b, 5, call near 0x4b02fc ; VA=004B2D60
c3_at 0x1d60, 5, mov dword [dword 0x90277c], eax ; VA=004B2D65
c3_at 0x1d65, 5, mov eax, strict dword 0x4b8008 ; VA=004B2D6A
c3_at 0x1d6a, 5, call near 0x4b02fc ; VA=004B2D6F
c3_at 0x1d6f, 5, mov dword [dword 0x902780], eax ; VA=004B2D74
c3_at 0x1d74, 5, mov eax, strict dword 0x4b5d2c ; VA=004B2D79
c3_at 0x1d79, 5, call near 0x4b02fc ; VA=004B2D7E
c3_at 0x1d7e, 5, mov dword [dword 0x902784], eax ; VA=004B2D83
c3_at 0x1d83, 5, mov eax, strict dword 0x4b8018 ; VA=004B2D88
c3_at 0x1d88, 5, call near 0x4b02fc ; VA=004B2D8D
c3_at 0x1d8d, 5, mov dword [dword 0x902788], eax ; VA=004B2D92
c3_at 0x1d92, 5, mov eax, strict dword 0x4b802c ; VA=004B2D97
c3_at 0x1d97, 5, call near 0x4b02fc ; VA=004B2D9C
c3_at 0x1d9c, 5, mov dword [dword 0x90278c], eax ; VA=004B2DA1
c3_at 0x1da1, 5, mov eax, strict dword 0x4b8044 ; VA=004B2DA6
c3_at 0x1da6, 5, call near 0x4b02fc ; VA=004B2DAB
c3_at 0x1dab, 5, mov dword [dword 0x902790], eax ; VA=004B2DB0
c3_at 0x1db0, 5, mov eax, strict dword 0x4b805c ; VA=004B2DB5
c3_at 0x1db5, 5, call near 0x4b02fc ; VA=004B2DBA
c3_at 0x1dba, 5, mov dword [dword 0x902794], eax ; VA=004B2DBF
c3_at 0x1dbf, 5, mov eax, strict dword 0x4b8074 ; VA=004B2DC4
c3_at 0x1dc4, 5, call near 0x4b02fc ; VA=004B2DC9
c3_at 0x1dc9, 5, mov dword [dword 0x902798], eax ; VA=004B2DCE
c3_at 0x1dce, 5, mov eax, strict dword 0x4b8090 ; VA=004B2DD3
c3_at 0x1dd3, 5, call near 0x4b02fc ; VA=004B2DD8
c3_at 0x1dd8, 5, mov dword [dword 0x90279c], eax ; VA=004B2DDD
c3_at 0x1ddd, 5, mov eax, strict dword 0x4b80a8 ; VA=004B2DE2
c3_at 0x1de2, 5, call near 0x4b02fc ; VA=004B2DE7
c3_at 0x1de7, 5, mov dword [dword 0x9027a0], eax ; VA=004B2DEC
c3_at 0x1dec, 5, mov eax, strict dword 0x4b80bc ; VA=004B2DF1
c3_at 0x1df1, 5, call near 0x4b02fc ; VA=004B2DF6
c3_at 0x1df6, 5, mov dword [dword 0x9027a4], eax ; VA=004B2DFB
c3_at 0x1dfb, 5, mov eax, strict dword 0x4b80d4 ; VA=004B2E00
c3_at 0x1e00, 5, call near 0x4b02fc ; VA=004B2E05
c3_at 0x1e05, 5, mov dword [dword 0x9027a8], eax ; VA=004B2E0A
c3_at 0x1e0a, 5, mov eax, strict dword 0x4b80e8 ; VA=004B2E0F
c3_at 0x1e0f, 5, call near 0x4b02fc ; VA=004B2E14
c3_at 0x1e14, 5, mov dword [dword 0x9027ac], eax ; VA=004B2E19
c3_at 0x1e19, 5, mov eax, strict dword 0x4b80fc ; VA=004B2E1E
c3_at 0x1e1e, 5, call near 0x4b02fc ; VA=004B2E23
c3_at 0x1e23, 5, mov dword [dword 0x9027b0], eax ; VA=004B2E28
c3_at 0x1e28, 5, mov eax, strict dword 0x4b8110 ; VA=004B2E2D
c3_at 0x1e2d, 5, call near 0x4b02fc ; VA=004B2E32
c3_at 0x1e32, 5, mov dword [dword 0x9027b4], eax ; VA=004B2E37
c3_at 0x1e37, 5, mov eax, strict dword 0x4b8124 ; VA=004B2E3C
c3_at 0x1e3c, 5, call near 0x4b02fc ; VA=004B2E41
c3_at 0x1e41, 5, mov dword [dword 0x9027b8], eax ; VA=004B2E46
c3_at 0x1e46, 5, mov eax, strict dword 0x4b8138 ; VA=004B2E4B
c3_at 0x1e4b, 5, call near 0x4b02fc ; VA=004B2E50
c3_at 0x1e50, 5, mov dword [dword 0x9027bc], eax ; VA=004B2E55
c3_at 0x1e55, 5, mov eax, strict dword 0x4b814c ; VA=004B2E5A
c3_at 0x1e5a, 5, call near 0x4b02fc ; VA=004B2E5F
c3_at 0x1e5f, 5, mov dword [dword 0x9027c0], eax ; VA=004B2E64
c3_at 0x1e64, 5, mov eax, strict dword 0x4b8160 ; VA=004B2E69
c3_at 0x1e69, 5, call near 0x4b02fc ; VA=004B2E6E
c3_at 0x1e6e, 5, mov dword [dword 0x9027c4], eax ; VA=004B2E73
c3_at 0x1e73, 5, mov eax, strict dword 0x4b8178 ; VA=004B2E78
c3_at 0x1e78, 5, call near 0x4b02fc ; VA=004B2E7D
c3_at 0x1e7d, 5, mov dword [dword 0x9027c8], eax ; VA=004B2E82
c3_at 0x1e82, 5, mov eax, strict dword 0x4b818c ; VA=004B2E87
c3_at 0x1e87, 5, call near 0x4b02fc ; VA=004B2E8C
c3_at 0x1e8c, 5, mov dword [dword 0x9027cc], eax ; VA=004B2E91
c3_at 0x1e91, 5, mov eax, strict dword 0x4b81a0 ; VA=004B2E96
c3_at 0x1e96, 5, call near 0x4b02fc ; VA=004B2E9B
c3_at 0x1e9b, 5, mov dword [dword 0x9027d0], eax ; VA=004B2EA0
c3_at 0x1ea0, 5, mov eax, strict dword 0x4b81b4 ; VA=004B2EA5
c3_at 0x1ea5, 5, call near 0x4b02fc ; VA=004B2EAA
c3_at 0x1eaa, 5, mov dword [dword 0x9027d4], eax ; VA=004B2EAF
c3_at 0x1eaf, 5, mov eax, strict dword 0x4b81c8 ; VA=004B2EB4
c3_at 0x1eb4, 5, call near 0x4b02fc ; VA=004B2EB9
c3_at 0x1eb9, 5, mov dword [dword 0x9027d8], eax ; VA=004B2EBE
c3_at 0x1ebe, 5, mov eax, strict dword 0x4b81dc ; VA=004B2EC3
c3_at 0x1ec3, 5, call near 0x4b02fc ; VA=004B2EC8
c3_at 0x1ec8, 5, mov dword [dword 0x9027dc], eax ; VA=004B2ECD
c3_at 0x1ecd, 5, mov eax, strict dword 0x4b81f0 ; VA=004B2ED2
c3_at 0x1ed2, 5, call near 0x4b02fc ; VA=004B2ED7
c3_at 0x1ed7, 5, mov dword [dword 0x9027e0], eax ; VA=004B2EDC
c3_at 0x1edc, 5, mov eax, strict dword 0x4b8204 ; VA=004B2EE1
c3_at 0x1ee1, 5, call near 0x4b02fc ; VA=004B2EE6
c3_at 0x1ee6, 5, mov dword [dword 0x9027e4], eax ; VA=004B2EEB
c3_at 0x1eeb, 5, mov eax, strict dword 0x4b821c ; VA=004B2EF0
c3_at 0x1ef0, 5, call near 0x4b02fc ; VA=004B2EF5
c3_at 0x1ef5, 5, mov dword [dword 0x9027e8], eax ; VA=004B2EFA
c3_at 0x1efa, 5, mov eax, strict dword 0x4b8230 ; VA=004B2EFF
c3_at 0x1eff, 5, call near 0x4b02fc ; VA=004B2F04
c3_at 0x1f04, 5, mov dword [dword 0x9027ec], eax ; VA=004B2F09
c3_at 0x1f09, 5, mov eax, strict dword 0x4b8244 ; VA=004B2F0E
c3_at 0x1f0e, 5, call near 0x4b02fc ; VA=004B2F13
c3_at 0x1f13, 5, mov dword [dword 0x9027f0], eax ; VA=004B2F18
c3_at 0x1f18, 5, mov eax, strict dword 0x4b8258 ; VA=004B2F1D
c3_at 0x1f1d, 5, call near 0x4b02fc ; VA=004B2F22
c3_at 0x1f22, 5, mov dword [dword 0x9027f4], eax ; VA=004B2F27
c3_at 0x1f27, 5, mov eax, strict dword 0x4b826c ; VA=004B2F2C
c3_at 0x1f2c, 5, call near 0x4b02fc ; VA=004B2F31
c3_at 0x1f31, 5, mov dword [dword 0x9027f8], eax ; VA=004B2F36
c3_at 0x1f36, 5, mov eax, strict dword 0x4b8280 ; VA=004B2F3B
c3_at 0x1f3b, 5, call near 0x4b02fc ; VA=004B2F40
c3_at 0x1f40, 5, mov dword [dword 0x9027fc], eax ; VA=004B2F45
c3_at 0x1f45, 5, mov eax, strict dword 0x4b8294 ; VA=004B2F4A
c3_at 0x1f4a, 5, call near 0x4b02fc ; VA=004B2F4F
c3_at 0x1f4f, 5, mov dword [dword 0x902800], eax ; VA=004B2F54
c3_at 0x1f54, 5, mov eax, strict dword 0x4b82a8 ; VA=004B2F59
c3_at 0x1f59, 5, call near 0x4b02fc ; VA=004B2F5E
c3_at 0x1f5e, 5, mov dword [dword 0x902804], eax ; VA=004B2F63
c3_at 0x1f63, 5, mov eax, strict dword 0x4b82c0 ; VA=004B2F68
c3_at 0x1f68, 5, call near 0x4b02fc ; VA=004B2F6D
c3_at 0x1f6d, 5, mov dword [dword 0x902808], eax ; VA=004B2F72
c3_at 0x1f72, 5, mov eax, strict dword 0x4b82d4 ; VA=004B2F77
c3_at 0x1f77, 5, call near 0x4b02fc ; VA=004B2F7C
c3_at 0x1f7c, 5, mov dword [dword 0x90280c], eax ; VA=004B2F81
c3_at 0x1f81, 5, mov eax, strict dword 0x4b82e8 ; VA=004B2F86
c3_at 0x1f86, 5, call near 0x4b02fc ; VA=004B2F8B
c3_at 0x1f8b, 5, mov dword [dword 0x902810], eax ; VA=004B2F90
c3_at 0x1f90, 5, mov eax, strict dword 0x4b82fc ; VA=004B2F95
c3_at 0x1f95, 5, call near 0x4b02fc ; VA=004B2F9A
c3_at 0x1f9a, 5, mov dword [dword 0x902814], eax ; VA=004B2F9F
c3_at 0x1f9f, 5, mov eax, strict dword 0x4b8310 ; VA=004B2FA4
c3_at 0x1fa4, 5, call near 0x4b02fc ; VA=004B2FA9
c3_at 0x1fa9, 5, mov dword [dword 0x902818], eax ; VA=004B2FAE
c3_at 0x1fae, 5, mov eax, strict dword 0x4b8324 ; VA=004B2FB3
c3_at 0x1fb3, 5, call near 0x4b02fc ; VA=004B2FB8
c3_at 0x1fb8, 5, mov dword [dword 0x90281c], eax ; VA=004B2FBD
c3_at 0x1fbd, 5, mov eax, strict dword 0x4b8338 ; VA=004B2FC2
c3_at 0x1fc2, 5, call near 0x4b02fc ; VA=004B2FC7
c3_at 0x1fc7, 5, mov dword [dword 0x902820], eax ; VA=004B2FCC
c3_at 0x1fcc, 5, mov eax, strict dword 0x4b834c ; VA=004B2FD1
c3_at 0x1fd1, 5, call near 0x4b02fc ; VA=004B2FD6
c3_at 0x1fd6, 5, mov dword [dword 0x902824], eax ; VA=004B2FDB
c3_at 0x1fdb, 5, mov eax, strict dword 0x4b8364 ; VA=004B2FE0
c3_at 0x1fe0, 5, call near 0x4b02fc ; VA=004B2FE5
c3_at 0x1fe5, 5, mov dword [dword 0x902828], eax ; VA=004B2FEA
c3_at 0x1fea, 5, mov eax, strict dword 0x4b8380 ; VA=004B2FEF
c3_at 0x1fef, 5, call near 0x4b02fc ; VA=004B2FF4
c3_at 0x1ff4, 5, mov dword [dword 0x90282c], eax ; VA=004B2FF9
c3_at 0x1ff9, 5, mov eax, strict dword 0x4b839c ; VA=004B2FFE
c3_at 0x1ffe, 5, call near 0x4b02fc ; VA=004B3003
c3_at 0x2003, 5, mov dword [dword 0x902830], eax ; VA=004B3008
c3_at 0x2008, 5, mov eax, strict dword 0x4b83b8 ; VA=004B300D
c3_at 0x200d, 5, call near 0x4b02fc ; VA=004B3012
c3_at 0x2012, 5, mov dword [dword 0x902834], eax ; VA=004B3017
c3_at 0x2017, 5, mov eax, strict dword 0x4b83d4 ; VA=004B301C
c3_at 0x201c, 5, call near 0x4b02fc ; VA=004B3021
c3_at 0x2021, 5, mov dword [dword 0x902838], eax ; VA=004B3026
c3_at 0x2026, 5, mov eax, strict dword 0x4b83f0 ; VA=004B302B
c3_at 0x202b, 5, call near 0x4b02fc ; VA=004B3030
c3_at 0x2030, 5, mov dword [dword 0x90283c], eax ; VA=004B3035
c3_at 0x2035, 5, mov eax, strict dword 0x4b840c ; VA=004B303A
c3_at 0x203a, 5, call near 0x4b02fc ; VA=004B303F
c3_at 0x203f, 5, mov dword [dword 0x902840], eax ; VA=004B3044
c3_at 0x2044, 5, mov eax, strict dword 0x4b8428 ; VA=004B3049
c3_at 0x2049, 5, call near 0x4b02fc ; VA=004B304E
c3_at 0x204e, 5, mov dword [dword 0x902844], eax ; VA=004B3053
c3_at 0x2053, 5, mov eax, strict dword 0x4b8444 ; VA=004B3058
c3_at 0x2058, 5, call near 0x4b02fc ; VA=004B305D
c3_at 0x205d, 5, mov dword [dword 0x902848], eax ; VA=004B3062
c3_at 0x2062, 5, mov eax, strict dword 0x4b8460 ; VA=004B3067
c3_at 0x2067, 5, call near 0x4b02fc ; VA=004B306C
c3_at 0x206c, 5, mov dword [dword 0x90284c], eax ; VA=004B3071
c3_at 0x2071, 5, mov eax, strict dword 0x4b847c ; VA=004B3076
c3_at 0x2076, 5, call near 0x4b02fc ; VA=004B307B
c3_at 0x207b, 5, mov dword [dword 0x902850], eax ; VA=004B3080
c3_at 0x2080, 5, mov eax, strict dword 0x4b8498 ; VA=004B3085
c3_at 0x2085, 5, call near 0x4b02fc ; VA=004B308A
c3_at 0x208a, 5, mov dword [dword 0x902854], eax ; VA=004B308F
c3_at 0x208f, 5, mov eax, strict dword 0x4b84b4 ; VA=004B3094
c3_at 0x2094, 5, call near 0x4b02fc ; VA=004B3099
c3_at 0x2099, 5, mov dword [dword 0x902858], eax ; VA=004B309E
c3_at 0x209e, 5, mov eax, strict dword 0x4b84d0 ; VA=004B30A3
c3_at 0x20a3, 5, call near 0x4b02fc ; VA=004B30A8
c3_at 0x20a8, 5, mov dword [dword 0x90285c], eax ; VA=004B30AD
c3_at 0x20ad, 5, mov eax, strict dword 0x4b84ec ; VA=004B30B2
c3_at 0x20b2, 5, call near 0x4b02fc ; VA=004B30B7
c3_at 0x20b7, 5, mov dword [dword 0x902860], eax ; VA=004B30BC
c3_at 0x20bc, 5, mov eax, strict dword 0x4b8508 ; VA=004B30C1
c3_at 0x20c1, 5, call near 0x4b02fc ; VA=004B30C6
c3_at 0x20c6, 5, mov dword [dword 0x902864], eax ; VA=004B30CB
c3_at 0x20cb, 5, mov eax, strict dword 0x4b8524 ; VA=004B30D0
c3_at 0x20d0, 5, call near 0x4b02fc ; VA=004B30D5
c3_at 0x20d5, 5, mov dword [dword 0x902868], eax ; VA=004B30DA
c3_at 0x20da, 5, mov eax, strict dword 0x4b8540 ; VA=004B30DF
c3_at 0x20df, 5, call near 0x4b02fc ; VA=004B30E4
c3_at 0x20e4, 5, mov dword [dword 0x90286c], eax ; VA=004B30E9
c3_at 0x20e9, 5, mov eax, strict dword 0x4b855c ; VA=004B30EE
c3_at 0x20ee, 5, call near 0x4b02fc ; VA=004B30F3
c3_at 0x20f3, 5, mov dword [dword 0x902870], eax ; VA=004B30F8
c3_at 0x20f8, 5, mov eax, strict dword 0x4b8578 ; VA=004B30FD
c3_at 0x20fd, 5, call near 0x4b02fc ; VA=004B3102
c3_at 0x2102, 5, mov dword [dword 0x902874], eax ; VA=004B3107
c3_at 0x2107, 5, mov eax, strict dword 0x4b8594 ; VA=004B310C
c3_at 0x210c, 5, call near 0x4b02fc ; VA=004B3111
c3_at 0x2111, 5, mov dword [dword 0x902878], eax ; VA=004B3116
c3_at 0x2116, 5, mov eax, strict dword 0x4b85a8 ; VA=004B311B
c3_at 0x211b, 5, call near 0x4b02fc ; VA=004B3120
c3_at 0x2120, 5, mov dword [dword 0x90287c], eax ; VA=004B3125
c3_at 0x2125, 5, mov eax, strict dword 0x4b85bc ; VA=004B312A
c3_at 0x212a, 5, call near 0x4b02fc ; VA=004B312F
c3_at 0x212f, 5, mov dword [dword 0x902880], eax ; VA=004B3134
c3_at 0x2134, 5, mov eax, strict dword 0x4b85d0 ; VA=004B3139
c3_at 0x2139, 5, call near 0x4b02fc ; VA=004B313E
c3_at 0x213e, 5, mov dword [dword 0x902884], eax ; VA=004B3143
c3_at 0x2143, 5, mov eax, strict dword 0x4b85e4 ; VA=004B3148
c3_at 0x2148, 5, call near 0x4b02fc ; VA=004B314D
c3_at 0x214d, 5, mov dword [dword 0x902888], eax ; VA=004B3152
c3_at 0x2152, 5, mov eax, strict dword 0x4b85f8 ; VA=004B3157
c3_at 0x2157, 5, call near 0x4b02fc ; VA=004B315C
c3_at 0x215c, 5, mov dword [dword 0x90288c], eax ; VA=004B3161
c3_at 0x2161, 5, mov eax, strict dword 0x4b860c ; VA=004B3166
c3_at 0x2166, 5, call near 0x4b02fc ; VA=004B316B
c3_at 0x216b, 5, mov dword [dword 0x902890], eax ; VA=004B3170
c3_at 0x2170, 5, mov eax, strict dword 0x4b8620 ; VA=004B3175
c3_at 0x2175, 5, call near 0x4b02fc ; VA=004B317A
c3_at 0x217a, 5, mov dword [dword 0x902894], eax ; VA=004B317F
c3_at 0x217f, 5, mov eax, strict dword 0x4b8634 ; VA=004B3184
c3_at 0x2184, 5, call near 0x4b02fc ; VA=004B3189
c3_at 0x2189, 5, mov dword [dword 0x902898], eax ; VA=004B318E
c3_at 0x218e, 5, mov eax, strict dword 0x4b864c ; VA=004B3193
c3_at 0x2193, 5, call near 0x4b02fc ; VA=004B3198
c3_at 0x2198, 5, mov dword [dword 0x90289c], eax ; VA=004B319D
c3_at 0x219d, 5, mov eax, strict dword 0x4b8664 ; VA=004B31A2
c3_at 0x21a2, 5, call near 0x4b02fc ; VA=004B31A7
c3_at 0x21a7, 5, mov dword [dword 0x9028a0], eax ; VA=004B31AC
c3_at 0x21ac, 5, mov eax, strict dword 0x4b8688 ; VA=004B31B1
c3_at 0x21b1, 5, call near 0x4b02fc ; VA=004B31B6
c3_at 0x21b6, 5, mov dword [dword 0x9028a4], eax ; VA=004B31BB
c3_at 0x21bb, 5, mov eax, strict dword 0x4b869c ; VA=004B31C0
c3_at 0x21c0, 5, call near 0x4b02fc ; VA=004B31C5
c3_at 0x21c5, 5, mov dword [dword 0x9028a8], eax ; VA=004B31CA
c3_at 0x21ca, 5, mov eax, strict dword 0x4b86b0 ; VA=004B31CF
c3_at 0x21cf, 5, call near 0x4b02fc ; VA=004B31D4
c3_at 0x21d4, 5, mov dword [dword 0x9028ac], eax ; VA=004B31D9
c3_at 0x21d9, 5, mov eax, strict dword 0x4b86c4 ; VA=004B31DE
c3_at 0x21de, 5, call near 0x4b02fc ; VA=004B31E3
c3_at 0x21e3, 5, mov dword [dword 0x9028b0], eax ; VA=004B31E8
c3_at 0x21e8, 5, mov eax, strict dword 0x4b86d4 ; VA=004B31ED
c3_at 0x21ed, 5, call near 0x4b02fc ; VA=004B31F2
c3_at 0x21f2, 5, mov dword [dword 0x9028b4], eax ; VA=004B31F7
c3_at 0x21f7, 5, mov eax, strict dword 0x4b86e8 ; VA=004B31FC
c3_at 0x21fc, 5, call near 0x4b02fc ; VA=004B3201
c3_at 0x2201, 5, mov dword [dword 0x9028b8], eax ; VA=004B3206
c3_at 0x2206, 5, mov eax, strict dword 0x4b86fc ; VA=004B320B
c3_at 0x220b, 5, call near 0x4b02fc ; VA=004B3210
c3_at 0x2210, 5, mov dword [dword 0x9028bc], eax ; VA=004B3215
c3_at 0x2215, 5, mov eax, strict dword 0x4b8710 ; VA=004B321A
c3_at 0x221a, 5, call near 0x4b02fc ; VA=004B321F
c3_at 0x221f, 5, mov dword [dword 0x9028c0], eax ; VA=004B3224
c3_at 0x2224, 5, mov eax, strict dword 0x4b8724 ; VA=004B3229
c3_at 0x2229, 5, call near 0x4b02fc ; VA=004B322E
c3_at 0x222e, 5, mov dword [dword 0x9028c4], eax ; VA=004B3233
c3_at 0x2233, 5, mov eax, strict dword 0x4b8734 ; VA=004B3238
c3_at 0x2238, 5, call near 0x4b02fc ; VA=004B323D
c3_at 0x223d, 5, mov dword [dword 0x9028c8], eax ; VA=004B3242
c3_at 0x2242, 5, mov eax, strict dword 0x4b8744 ; VA=004B3247
c3_at 0x2247, 5, call near 0x4b02fc ; VA=004B324C
c3_at 0x224c, 5, mov dword [dword 0x9028cc], eax ; VA=004B3251
c3_at 0x2251, 5, mov eax, strict dword 0x4b8760 ; VA=004B3256
c3_at 0x2256, 5, call near 0x4b02fc ; VA=004B325B
c3_at 0x225b, 5, mov dword [dword 0x9028d0], eax ; VA=004B3260
c3_at 0x2260, 5, mov eax, strict dword 0x4b8778 ; VA=004B3265
c3_at 0x2265, 5, call near 0x4b02fc ; VA=004B326A
c3_at 0x226a, 5, mov dword [dword 0x9028d4], eax ; VA=004B326F
c3_at 0x226f, 5, mov eax, strict dword 0x4b8794 ; VA=004B3274
c3_at 0x2274, 5, call near 0x4b02fc ; VA=004B3279
c3_at 0x2279, 5, mov dword [dword 0x9028d8], eax ; VA=004B327E
c3_at 0x227e, 5, mov eax, strict dword 0x4b87ac ; VA=004B3283
c3_at 0x2283, 5, call near 0x4b02fc ; VA=004B3288
c3_at 0x2288, 5, mov dword [dword 0x9028dc], eax ; VA=004B328D
c3_at 0x228d, 5, mov eax, strict dword 0x4b87c8 ; VA=004B3292
c3_at 0x2292, 5, call near 0x4b02fc ; VA=004B3297
c3_at 0x2297, 5, mov dword [dword 0x9028e0], eax ; VA=004B329C
c3_at 0x229c, 5, mov eax, strict dword 0x4b87d8 ; VA=004B32A1
c3_at 0x22a1, 5, call near 0x4b02fc ; VA=004B32A6
c3_at 0x22a6, 5, mov dword [dword 0x9028e4], eax ; VA=004B32AB
c3_at 0x22ab, 5, mov eax, strict dword 0x4b87e8 ; VA=004B32B0
c3_at 0x22b0, 5, call near 0x4b02fc ; VA=004B32B5
c3_at 0x22b5, 5, mov dword [dword 0x9028e8], eax ; VA=004B32BA
c3_at 0x22ba, 5, mov eax, strict dword 0x4b87f8 ; VA=004B32BF
c3_at 0x22bf, 5, call near 0x4b02fc ; VA=004B32C4
c3_at 0x22c4, 5, mov dword [dword 0x9028ec], eax ; VA=004B32C9
c3_at 0x22c9, 5, mov eax, strict dword 0x4b880c ; VA=004B32CE
c3_at 0x22ce, 5, call near 0x4b02fc ; VA=004B32D3
c3_at 0x22d3, 5, mov dword [dword 0x9028f0], eax ; VA=004B32D8
c3_at 0x22d8, 5, mov eax, strict dword 0x4b8824 ; VA=004B32DD
c3_at 0x22dd, 5, call near 0x4b02fc ; VA=004B32E2
c3_at 0x22e2, 5, mov dword [dword 0x9028f4], eax ; VA=004B32E7
c3_at 0x22e7, 5, mov eax, strict dword 0x4b883c ; VA=004B32EC
c3_at 0x22ec, 5, call near 0x4b02fc ; VA=004B32F1
c3_at 0x22f1, 5, mov dword [dword 0x9028f8], eax ; VA=004B32F6
c3_at 0x22f6, 5, mov eax, strict dword 0x4b8854 ; VA=004B32FB
c3_at 0x22fb, 5, call near 0x4b02fc ; VA=004B3300
c3_at 0x2300, 5, mov dword [dword 0x9028fc], eax ; VA=004B3305
c3_at 0x2305, 5, mov eax, strict dword 0x4b8868 ; VA=004B330A
c3_at 0x230a, 5, call near 0x4b02fc ; VA=004B330F
c3_at 0x230f, 5, mov dword [dword 0x902900], eax ; VA=004B3314
c3_at 0x2314, 5, mov eax, strict dword 0x4b8884 ; VA=004B3319
c3_at 0x2319, 5, call near 0x4b02fc ; VA=004B331E
c3_at 0x231e, 5, mov dword [dword 0x902904], eax ; VA=004B3323
c3_at 0x2323, 5, mov eax, strict dword 0x4b88a0 ; VA=004B3328
c3_at 0x2328, 5, call near 0x4b02fc ; VA=004B332D
c3_at 0x232d, 5, mov dword [dword 0x902908], eax ; VA=004B3332
c3_at 0x2332, 5, mov eax, strict dword 0x4b88b4 ; VA=004B3337
c3_at 0x2337, 5, call near 0x4b02fc ; VA=004B333C
c3_at 0x233c, 5, mov dword [dword 0x90290c], eax ; VA=004B3341
c3_at 0x2341, 5, mov eax, strict dword 0x4b88c4 ; VA=004B3346
c3_at 0x2346, 5, call near 0x4b02fc ; VA=004B334B
c3_at 0x234b, 5, mov dword [dword 0x902910], eax ; VA=004B3350
c3_at 0x2350, 5, mov eax, strict dword 0x4b88d8 ; VA=004B3355
c3_at 0x2355, 5, call near 0x4b02fc ; VA=004B335A
c3_at 0x235a, 5, mov dword [dword 0x902914], eax ; VA=004B335F
c3_at 0x235f, 5, mov eax, strict dword 0x4b88ec ; VA=004B3364
c3_at 0x2364, 5, call near 0x4b02fc ; VA=004B3369
c3_at 0x2369, 5, mov dword [dword 0x902918], eax ; VA=004B336E
c3_at 0x236e, 5, mov eax, strict dword 0x4b8908 ; VA=004B3373
c3_at 0x2373, 5, call near 0x4b02fc ; VA=004B3378
c3_at 0x2378, 5, mov dword [dword 0x90291c], eax ; VA=004B337D
c3_at 0x237d, 5, mov eax, strict dword 0x4b891c ; VA=004B3382
c3_at 0x2382, 5, call near 0x4b02fc ; VA=004B3387
c3_at 0x2387, 5, mov dword [dword 0x902920], eax ; VA=004B338C
c3_at 0x238c, 5, mov eax, strict dword 0x4b8930 ; VA=004B3391
c3_at 0x2391, 5, call near 0x4b02fc ; VA=004B3396
c3_at 0x2396, 5, mov dword [dword 0x902924], eax ; VA=004B339B
c3_at 0x239b, 5, mov eax, strict dword 0x4b8944 ; VA=004B33A0
c3_at 0x23a0, 5, call near 0x4b02fc ; VA=004B33A5
c3_at 0x23a5, 5, mov dword [dword 0x902928], eax ; VA=004B33AA
c3_at 0x23aa, 5, mov eax, strict dword 0x4b8958 ; VA=004B33AF
c3_at 0x23af, 5, call near 0x4b02fc ; VA=004B33B4
c3_at 0x23b4, 5, mov dword [dword 0x90216c], eax ; VA=004B33B9
c3_at 0x23b9, 5, mov eax, strict dword 0x4b8968 ; VA=004B33BE
c3_at 0x23be, 5, call near 0x4b02fc ; VA=004B33C3
c3_at 0x23c3, 5, mov dword [dword 0x90292c], eax ; VA=004B33C8
c3_at 0x23c8, 5, mov eax, strict dword 0x4b8980 ; VA=004B33CD
c3_at 0x23cd, 5, call near 0x4b02fc ; VA=004B33D2
c3_at 0x23d2, 5, mov dword [dword 0x902930], eax ; VA=004B33D7
c3_at 0x23d7, 5, mov eax, strict dword 0x4b8998 ; VA=004B33DC
c3_at 0x23dc, 5, call near 0x4b02fc ; VA=004B33E1
c3_at 0x23e1, 5, mov dword [dword 0x902934], eax ; VA=004B33E6
c3_at 0x23e6, 5, mov eax, strict dword 0x4b89a8 ; VA=004B33EB
c3_at 0x23eb, 5, call near 0x4b02fc ; VA=004B33F0
c3_at 0x23f0, 5, mov dword [dword 0x902938], eax ; VA=004B33F5
c3_at 0x23f5, 5, mov eax, strict dword 0x4b89bc ; VA=004B33FA
c3_at 0x23fa, 5, call near 0x4b02fc ; VA=004B33FF
c3_at 0x23ff, 5, mov dword [dword 0x90293c], eax ; VA=004B3404
c3_at 0x2404, 5, mov eax, strict dword 0x4b89cc ; VA=004B3409
c3_at 0x2409, 5, call near 0x4b02fc ; VA=004B340E
c3_at 0x240e, 5, mov dword [dword 0x902940], eax ; VA=004B3413
c3_at 0x2413, 5, mov eax, strict dword 0x4b89e0 ; VA=004B3418
c3_at 0x2418, 5, call near 0x4b02fc ; VA=004B341D
c3_at 0x241d, 5, mov dword [dword 0x902944], eax ; VA=004B3422
c3_at 0x2422, 5, mov eax, strict dword 0x4b89f4 ; VA=004B3427
c3_at 0x2427, 5, call near 0x4b02fc ; VA=004B342C
c3_at 0x242c, 5, mov dword [dword 0x902948], eax ; VA=004B3431
c3_at 0x2431, 5, mov eax, strict dword 0x4b8a08 ; VA=004B3436
c3_at 0x2436, 5, call near 0x4b02fc ; VA=004B343B
c3_at 0x243b, 5, mov dword [dword 0x90294c], eax ; VA=004B3440
c3_at 0x2440, 5, mov eax, strict dword 0x4b8a1c ; VA=004B3445
c3_at 0x2445, 5, call near 0x4b02fc ; VA=004B344A
c3_at 0x244a, 5, mov dword [dword 0x902950], eax ; VA=004B344F
c3_at 0x244f, 5, mov eax, strict dword 0x4b8a30 ; VA=004B3454
c3_at 0x2454, 5, call near 0x4b02fc ; VA=004B3459
c3_at 0x2459, 5, mov dword [dword 0x902954], eax ; VA=004B345E
c3_at 0x245e, 5, mov eax, strict dword 0x4b8a48 ; VA=004B3463
c3_at 0x2463, 5, call near 0x4b02fc ; VA=004B3468
c3_at 0x2468, 5, mov dword [dword 0x902958], eax ; VA=004B346D
c3_at 0x246d, 5, mov eax, strict dword 0x4b8a60 ; VA=004B3472
c3_at 0x2472, 5, call near 0x4b02fc ; VA=004B3477
c3_at 0x2477, 5, mov dword [dword 0x90295c], eax ; VA=004B347C
c3_at 0x247c, 5, mov eax, strict dword 0x4b8a78 ; VA=004B3481
c3_at 0x2481, 5, call near 0x4b02fc ; VA=004B3486
c3_at 0x2486, 5, mov dword [dword 0x902960], eax ; VA=004B348B
c3_at 0x248b, 5, mov eax, strict dword 0x4b8a8c ; VA=004B3490
c3_at 0x2490, 5, call near 0x4b02fc ; VA=004B3495
c3_at 0x2495, 5, mov dword [dword 0x902964], eax ; VA=004B349A
c3_at 0x249a, 5, mov eax, strict dword 0x4b8aa0 ; VA=004B349F
c3_at 0x249f, 5, call near 0x4b02fc ; VA=004B34A4
c3_at 0x24a4, 5, mov dword [dword 0x902968], eax ; VA=004B34A9
c3_at 0x24a9, 5, mov eax, strict dword 0x4b8ab4 ; VA=004B34AE
c3_at 0x24ae, 5, call near 0x4b02fc ; VA=004B34B3
c3_at 0x24b3, 5, mov dword [dword 0x90296c], eax ; VA=004B34B8
c3_at 0x24b8, 5, mov eax, strict dword 0x4b8acc ; VA=004B34BD
c3_at 0x24bd, 5, call near 0x4b02fc ; VA=004B34C2
c3_at 0x24c2, 5, mov dword [dword 0x902970], eax ; VA=004B34C7
c3_at 0x24c7, 5, mov eax, strict dword 0x4b8ae8 ; VA=004B34CC
c3_at 0x24cc, 5, call near 0x4b02fc ; VA=004B34D1
c3_at 0x24d1, 5, mov dword [dword 0x902974], eax ; VA=004B34D6
c3_at 0x24d6, 5, mov eax, strict dword 0x4b8af8 ; VA=004B34DB
c3_at 0x24db, 5, call near 0x4b02fc ; VA=004B34E0
c3_at 0x24e0, 5, mov dword [dword 0x902978], eax ; VA=004B34E5
c3_at 0x24e5, 5, mov eax, strict dword 0x4b8b0c ; VA=004B34EA
c3_at 0x24ea, 5, call near 0x4b02fc ; VA=004B34EF
c3_at 0x24ef, 5, mov dword [dword 0x90297c], eax ; VA=004B34F4
c3_at 0x24f4, 5, mov eax, strict dword 0x4b8b20 ; VA=004B34F9
c3_at 0x24f9, 5, call near 0x4b02fc ; VA=004B34FE
c3_at 0x24fe, 5, mov dword [dword 0x902980], eax ; VA=004B3503
c3_at 0x2503, 5, mov eax, strict dword 0x4b8b34 ; VA=004B3508
c3_at 0x2508, 5, call near 0x4b02fc ; VA=004B350D
c3_at 0x250d, 5, mov dword [dword 0x902984], eax ; VA=004B3512
c3_at 0x2512, 5, mov eax, strict dword 0x4b8b44 ; VA=004B3517
c3_at 0x2517, 5, call near 0x4b02fc ; VA=004B351C
c3_at 0x251c, 5, mov dword [dword 0x902988], eax ; VA=004B3521
c3_at 0x2521, 5, mov eax, strict dword 0x4b8b58 ; VA=004B3526
c3_at 0x2526, 5, call near 0x4b02fc ; VA=004B352B
c3_at 0x252b, 5, mov dword [dword 0x90298c], eax ; VA=004B3530
c3_at 0x2530, 5, mov eax, strict dword 0x4b8b6c ; VA=004B3535
c3_at 0x2535, 5, call near 0x4b02fc ; VA=004B353A
c3_at 0x253a, 5, mov dword [dword 0x902994], eax ; VA=004B353F
c3_at 0x253f, 5, mov eax, strict dword 0x4b8b8c ; VA=004B3544
c3_at 0x2544, 5, call near 0x4b02fc ; VA=004B3549
c3_at 0x2549, 5, mov dword [dword 0x902990], eax ; VA=004B354E
c3_at 0x254e, 5, mov eax, strict dword 0x4b8bac ; VA=004B3553
c3_at 0x2553, 5, call near 0x4b02fc ; VA=004B3558
c3_at 0x2558, 5, mov dword [dword 0x902998], eax ; VA=004B355D
c3_at 0x255d, 5, mov eax, strict dword 0x4b8bc0 ; VA=004B3562
c3_at 0x2562, 5, call near 0x4b02fc ; VA=004B3567
c3_at 0x2567, 5, mov dword [dword 0x90299c], eax ; VA=004B356C
c3_at 0x256c, 5, mov eax, strict dword 0x4b8bd0 ; VA=004B3571
c3_at 0x2571, 5, call near 0x4b02fc ; VA=004B3576
c3_at 0x2576, 5, mov dword [dword 0x9029a0], eax ; VA=004B357B
c3_at 0x257b, 5, mov eax, strict dword 0x4b8be0 ; VA=004B3580
c3_at 0x2580, 5, call near 0x4b02fc ; VA=004B3585
c3_at 0x2585, 5, mov dword [dword 0x9029a4], eax ; VA=004B358A
c3_at 0x258a, 5, mov eax, strict dword 0x4b8bf4 ; VA=004B358F
c3_at 0x258f, 5, call near 0x4b02fc ; VA=004B3594
c3_at 0x2594, 5, mov dword [dword 0x9029a8], eax ; VA=004B3599
c3_at 0x2599, 5, mov eax, strict dword 0x4b8c0c ; VA=004B359E
c3_at 0x259e, 5, call near 0x4b02fc ; VA=004B35A3
c3_at 0x25a3, 5, mov dword [dword 0x9029ac], eax ; VA=004B35A8
c3_at 0x25a8, 5, mov eax, strict dword 0x4b8c24 ; VA=004B35AD
c3_at 0x25ad, 5, call near 0x4b02fc ; VA=004B35B2
c3_at 0x25b2, 5, mov dword [dword 0x9029b0], eax ; VA=004B35B7
c3_at 0x25b7, 5, mov eax, strict dword 0x4b8c3c ; VA=004B35BC
c3_at 0x25bc, 5, call near 0x4b02fc ; VA=004B35C1
c3_at 0x25c1, 5, mov dword [dword 0x9029b4], eax ; VA=004B35C6
c3_at 0x25c6, 5, mov eax, strict dword 0x4b8c54 ; VA=004B35CB
c3_at 0x25cb, 5, call near 0x4b02fc ; VA=004B35D0
c3_at 0x25d0, 5, mov dword [dword 0x9029b8], eax ; VA=004B35D5
c3_at 0x25d5, 5, mov eax, strict dword 0x4b8c6c ; VA=004B35DA
c3_at 0x25da, 5, call near 0x4b02fc ; VA=004B35DF
c3_at 0x25df, 5, mov dword [dword 0x9029bc], eax ; VA=004B35E4
c3_at 0x25e4, 5, mov eax, strict dword 0x4b8c84 ; VA=004B35E9
c3_at 0x25e9, 5, call near 0x4b02fc ; VA=004B35EE
c3_at 0x25ee, 5, mov dword [dword 0x9029c0], eax ; VA=004B35F3
c3_at 0x25f3, 5, mov eax, strict dword 0x4b8c9c ; VA=004B35F8
c3_at 0x25f8, 5, call near 0x4b02fc ; VA=004B35FD
c3_at 0x25fd, 5, mov dword [dword 0x9029c4], eax ; VA=004B3602
c3_at 0x2602, 5, mov eax, strict dword 0x4b8cb4 ; VA=004B3607
c3_at 0x2607, 5, call near 0x4b02fc ; VA=004B360C
c3_at 0x260c, 5, mov dword [dword 0x9029c8], eax ; VA=004B3611
c3_at 0x2611, 5, mov eax, strict dword 0x4b8ccc ; VA=004B3616
c3_at 0x2616, 5, call near 0x4b02fc ; VA=004B361B
c3_at 0x261b, 5, mov dword [dword 0x9029cc], eax ; VA=004B3620
c3_at 0x2620, 5, mov eax, strict dword 0x4b8ce4 ; VA=004B3625
c3_at 0x2625, 5, call near 0x4b02fc ; VA=004B362A
c3_at 0x262a, 5, mov dword [dword 0x9029d0], eax ; VA=004B362F
c3_at 0x262f, 5, mov eax, strict dword 0x4b8cfc ; VA=004B3634
c3_at 0x2634, 5, call near 0x4b02fc ; VA=004B3639
c3_at 0x2639, 5, mov dword [dword 0x9029d4], eax ; VA=004B363E
c3_at 0x263e, 5, mov eax, strict dword 0x4b8d14 ; VA=004B3643
c3_at 0x2643, 5, call near 0x4b02fc ; VA=004B3648
c3_at 0x2648, 5, mov dword [dword 0x9029d8], eax ; VA=004B364D
c3_at 0x264d, 5, mov eax, strict dword 0x4b8d2c ; VA=004B3652
c3_at 0x2652, 5, call near 0x4b02fc ; VA=004B3657
c3_at 0x2657, 5, mov dword [dword 0x9029dc], eax ; VA=004B365C
c3_at 0x265c, 5, mov eax, strict dword 0x4b8d44 ; VA=004B3661
c3_at 0x2661, 5, call near 0x4b02fc ; VA=004B3666
c3_at 0x2666, 5, mov dword [dword 0x9029e0], eax ; VA=004B366B
c3_at 0x266b, 5, mov eax, strict dword 0x4b8d5c ; VA=004B3670
c3_at 0x2670, 5, call near 0x4b02fc ; VA=004B3675
c3_at 0x2675, 5, mov dword [dword 0x9029e4], eax ; VA=004B367A
c3_at 0x267a, 5, mov eax, strict dword 0x4b8d74 ; VA=004B367F
c3_at 0x267f, 5, call near 0x4b02fc ; VA=004B3684
c3_at 0x2684, 5, mov dword [dword 0x9029e8], eax ; VA=004B3689
c3_at 0x2689, 5, mov eax, strict dword 0x4b8d8c ; VA=004B368E
c3_at 0x268e, 5, call near 0x4b02fc ; VA=004B3693
c3_at 0x2693, 5, mov dword [dword 0x9029ec], eax ; VA=004B3698
c3_at 0x2698, 5, mov eax, strict dword 0x4b8da8 ; VA=004B369D
c3_at 0x269d, 5, call near 0x4b02fc ; VA=004B36A2
c3_at 0x26a2, 5, mov dword [dword 0x9029f0], eax ; VA=004B36A7
c3_at 0x26a7, 5, mov eax, strict dword 0x4b8dc0 ; VA=004B36AC
c3_at 0x26ac, 5, call near 0x4b02fc ; VA=004B36B1
c3_at 0x26b1, 5, mov dword [dword 0x9029f4], eax ; VA=004B36B6
c3_at 0x26b6, 5, mov eax, strict dword 0x4b8dd8 ; VA=004B36BB
c3_at 0x26bb, 5, call near 0x4b02fc ; VA=004B36C0
c3_at 0x26c0, 5, mov dword [dword 0x9029f8], eax ; VA=004B36C5
c3_at 0x26c5, 5, mov eax, strict dword 0x4b8de8 ; VA=004B36CA
c3_at 0x26ca, 5, call near 0x4b02fc ; VA=004B36CF
c3_at 0x26cf, 5, mov dword [dword 0x9029fc], eax ; VA=004B36D4
c3_at 0x26d4, 5, mov eax, strict dword 0x4b8df8 ; VA=004B36D9
c3_at 0x26d9, 5, call near 0x4b02fc ; VA=004B36DE
c3_at 0x26de, 5, mov dword [dword 0x902a00], eax ; VA=004B36E3
c3_at 0x26e3, 5, mov eax, strict dword 0x4b8e08 ; VA=004B36E8
c3_at 0x26e8, 5, call near 0x4b02fc ; VA=004B36ED
c3_at 0x26ed, 5, mov dword [dword 0x902a04], eax ; VA=004B36F2
c3_at 0x26f2, 5, mov eax, strict dword 0x4b8e18 ; VA=004B36F7
c3_at 0x26f7, 5, call near 0x4b02fc ; VA=004B36FC
c3_at 0x26fc, 5, mov dword [dword 0x902a08], eax ; VA=004B3701
c3_at 0x2701, 5, mov eax, strict dword 0x4b8e30 ; VA=004B3706
c3_at 0x2706, 5, call near 0x4b02fc ; VA=004B370B
c3_at 0x270b, 5, mov dword [dword 0x902a0c], eax ; VA=004B3710
c3_at 0x2710, 5, mov eax, strict dword 0x4b8e48 ; VA=004B3715
c3_at 0x2715, 5, call near 0x4b02fc ; VA=004B371A
c3_at 0x271a, 5, mov dword [dword 0x902a10], eax ; VA=004B371F
c3_at 0x271f, 5, mov eax, strict dword 0x4b8e64 ; VA=004B3724
c3_at 0x2724, 5, call near 0x4b02fc ; VA=004B3729
c3_at 0x2729, 5, mov dword [dword 0x902a14], eax ; VA=004B372E
c3_at 0x272e, 5, mov eax, strict dword 0x4b8e7c ; VA=004B3733
c3_at 0x2733, 5, call near 0x4b02fc ; VA=004B3738
c3_at 0x2738, 5, mov dword [dword 0x902a18], eax ; VA=004B373D
c3_at 0x273d, 5, mov eax, strict dword 0x4b8e90 ; VA=004B3742
c3_at 0x2742, 5, call near 0x4b02fc ; VA=004B3747
c3_at 0x2747, 5, mov dword [dword 0x902a1c], eax ; VA=004B374C
c3_at 0x274c, 5, mov eax, strict dword 0x4b8ea0 ; VA=004B3751
c3_at 0x2751, 5, call near 0x4b02fc ; VA=004B3756
c3_at 0x2756, 5, mov dword [dword 0x902a20], eax ; VA=004B375B
c3_at 0x275b, 5, mov eax, strict dword 0x4b8eb8 ; VA=004B3760
c3_at 0x2760, 5, call near 0x4b02fc ; VA=004B3765
c3_at 0x2765, 5, mov dword [dword 0x902a24], eax ; VA=004B376A
c3_at 0x276a, 5, mov eax, strict dword 0x4b8ed0 ; VA=004B376F
c3_at 0x276f, 5, call near 0x4b02fc ; VA=004B3774
c3_at 0x2774, 5, mov dword [dword 0x902a28], eax ; VA=004B3779
c3_at 0x2779, 5, mov eax, strict dword 0x4b8ee8 ; VA=004B377E
c3_at 0x277e, 5, call near 0x4b02fc ; VA=004B3783
c3_at 0x2783, 5, mov dword [dword 0x902a2c], eax ; VA=004B3788
c3_at 0x2788, 5, mov eax, strict dword 0x4b8f00 ; VA=004B378D
c3_at 0x278d, 5, call near 0x4b02fc ; VA=004B3792
c3_at 0x2792, 5, mov dword [dword 0x902a30], eax ; VA=004B3797
c3_at 0x2797, 5, mov eax, strict dword 0x4b8f14 ; VA=004B379C
c3_at 0x279c, 5, call near 0x4b02fc ; VA=004B37A1
c3_at 0x27a1, 5, mov dword [dword 0x902a34], eax ; VA=004B37A6
c3_at 0x27a6, 5, mov eax, strict dword 0x4b8f28 ; VA=004B37AB
c3_at 0x27ab, 5, call near 0x4b02fc ; VA=004B37B0
c3_at 0x27b0, 5, mov dword [dword 0x902a38], eax ; VA=004B37B5
c3_at 0x27b5, 5, mov eax, strict dword 0x4b8f40 ; VA=004B37BA
c3_at 0x27ba, 5, call near 0x4b02fc ; VA=004B37BF
c3_at 0x27bf, 5, mov dword [dword 0x902a3c], eax ; VA=004B37C4
c3_at 0x27c4, 5, mov eax, strict dword 0x4b8f60 ; VA=004B37C9
c3_at 0x27c9, 5, call near 0x4b02fc ; VA=004B37CE
c3_at 0x27ce, 5, mov dword [dword 0x902a40], eax ; VA=004B37D3
c3_at 0x27d3, 5, mov eax, strict dword 0x4b8f80 ; VA=004B37D8
c3_at 0x27d8, 5, call near 0x4b02fc ; VA=004B37DD
c3_at 0x27dd, 5, mov dword [dword 0x902a44], eax ; VA=004B37E2
c3_at 0x27e2, 5, mov eax, strict dword 0x4b8fa4 ; VA=004B37E7
c3_at 0x27e7, 5, call near 0x4b02fc ; VA=004B37EC
c3_at 0x27ec, 5, mov dword [dword 0x902a48], eax ; VA=004B37F1
c3_at 0x27f1, 5, mov eax, strict dword 0x4b8fc8 ; VA=004B37F6
c3_at 0x27f6, 5, call near 0x4b02fc ; VA=004B37FB
c3_at 0x27fb, 5, mov dword [dword 0x902a4c], eax ; VA=004B3800
c3_at 0x2800, 5, mov eax, strict dword 0x4b8ff0 ; VA=004B3805
c3_at 0x2805, 5, call near 0x4b02fc ; VA=004B380A
c3_at 0x280a, 5, mov dword [dword 0x902a50], eax ; VA=004B380F
c3_at 0x280f, 5, mov eax, strict dword 0x4b9018 ; VA=004B3814
c3_at 0x2814, 5, call near 0x4b02fc ; VA=004B3819
c3_at 0x2819, 5, mov dword [dword 0x902a54], eax ; VA=004B381E
c3_at 0x281e, 5, mov eax, strict dword 0x4b902c ; VA=004B3823
c3_at 0x2823, 5, call near 0x4b02fc ; VA=004B3828
c3_at 0x2828, 5, mov dword [dword 0x902a58], eax ; VA=004B382D
c3_at 0x282d, 5, mov eax, strict dword 0x4b9040 ; VA=004B3832
c3_at 0x2832, 5, call near 0x4b02fc ; VA=004B3837
c3_at 0x2837, 5, mov dword [dword 0x902a5c], eax ; VA=004B383C
c3_at 0x283c, 5, mov eax, strict dword 0x4b9050 ; VA=004B3841
c3_at 0x2841, 5, call near 0x4b02fc ; VA=004B3846
c3_at 0x2846, 5, mov dword [dword 0x902a60], eax ; VA=004B384B
c3_at 0x284b, 5, mov eax, strict dword 0x4b9064 ; VA=004B3850
c3_at 0x2850, 5, call near 0x4b02fc ; VA=004B3855
c3_at 0x2855, 5, mov dword [dword 0x902a64], eax ; VA=004B385A
c3_at 0x285a, 5, mov eax, strict dword 0x4b907c ; VA=004B385F
c3_at 0x285f, 5, call near 0x4b02fc ; VA=004B3864
c3_at 0x2864, 5, mov dword [dword 0x902a68], eax ; VA=004B3869
c3_at 0x2869, 5, mov eax, strict dword 0x4b908c ; VA=004B386E
c3_at 0x286e, 5, call near 0x4b02fc ; VA=004B3873
c3_at 0x2873, 5, mov dword [dword 0x902a6c], eax ; VA=004B3878
c3_at 0x2878, 5, mov eax, strict dword 0x4b90a0 ; VA=004B387D
c3_at 0x287d, 5, call near 0x4b02fc ; VA=004B3882
c3_at 0x2882, 5, mov dword [dword 0x902a70], eax ; VA=004B3887
c3_at 0x2887, 5, mov eax, strict dword 0x4b90b0 ; VA=004B388C
c3_at 0x288c, 5, call near 0x4b02fc ; VA=004B3891
c3_at 0x2891, 5, mov dword [dword 0x902a74], eax ; VA=004B3896
c3_at 0x2896, 5, mov eax, strict dword 0x4b90c0 ; VA=004B389B
c3_at 0x289b, 5, call near 0x4b02fc ; VA=004B38A0
c3_at 0x28a0, 5, mov dword [dword 0x902a78], eax ; VA=004B38A5
c3_at 0x28a5, 5, mov eax, strict dword 0x4b90d0 ; VA=004B38AA
c3_at 0x28aa, 5, call near 0x4b02fc ; VA=004B38AF
c3_at 0x28af, 5, mov dword [dword 0x902a7c], eax ; VA=004B38B4
c3_at 0x28b4, 5, mov eax, strict dword 0x4b90dc ; VA=004B38B9
c3_at 0x28b9, 5, call near 0x4b02fc ; VA=004B38BE
c3_at 0x28be, 5, mov dword [dword 0x902a80], eax ; VA=004B38C3
c3_at 0x28c3, 5, mov eax, strict dword 0x4b90ec ; VA=004B38C8
c3_at 0x28c8, 5, call near 0x4b02fc ; VA=004B38CD
c3_at 0x28cd, 5, mov dword [dword 0x902a84], eax ; VA=004B38D2
c3_at 0x28d2, 5, mov eax, strict dword 0x4b9118 ; VA=004B38D7
c3_at 0x28d7, 5, call near 0x4b02fc ; VA=004B38DC
c3_at 0x28dc, 5, mov dword [dword 0x902a88], eax ; VA=004B38E1
c3_at 0x28e1, 5, mov eax, strict dword 0x4b9130 ; VA=004B38E6
c3_at 0x28e6, 5, call near 0x4b02fc ; VA=004B38EB
c3_at 0x28eb, 5, mov dword [dword 0x902a8c], eax ; VA=004B38F0
c3_at 0x28f0, 5, mov eax, strict dword 0x4b9140 ; VA=004B38F5
c3_at 0x28f5, 5, call near 0x4b02fc ; VA=004B38FA
c3_at 0x28fa, 5, mov dword [dword 0x902a90], eax ; VA=004B38FF
c3_at 0x28ff, 5, mov eax, strict dword 0x4b9154 ; VA=004B3904
c3_at 0x2904, 5, call near 0x4b02fc ; VA=004B3909
c3_at 0x2909, 5, mov dword [dword 0x902a94], eax ; VA=004B390E
c3_at 0x290e, 5, mov eax, strict dword 0x4b9168 ; VA=004B3913
c3_at 0x2913, 5, call near 0x4b02fc ; VA=004B3918
c3_at 0x2918, 5, mov dword [dword 0x902a98], eax ; VA=004B391D
c3_at 0x291d, 5, mov eax, strict dword 0x4b9178 ; VA=004B3922
c3_at 0x2922, 5, call near 0x4b02fc ; VA=004B3927
c3_at 0x2927, 5, mov dword [dword 0x902a9c], eax ; VA=004B392C
c3_at 0x292c, 5, mov eax, strict dword 0x4b9194 ; VA=004B3931
c3_at 0x2931, 5, call near 0x4b02fc ; VA=004B3936
c3_at 0x2936, 5, mov dword [dword 0x902aa0], eax ; VA=004B393B
c3_at 0x293b, 5, mov eax, strict dword 0x4b91b0 ; VA=004B3940
c3_at 0x2940, 5, call near 0x4b02fc ; VA=004B3945
c3_at 0x2945, 5, mov dword [dword 0x902aa4], eax ; VA=004B394A
c3_at 0x294a, 5, mov eax, strict dword 0x4b91c4 ; VA=004B394F
c3_at 0x294f, 5, call near 0x4b02fc ; VA=004B3954
c3_at 0x2954, 5, mov dword [dword 0x902aa8], eax ; VA=004B3959
c3_at 0x2959, 5, mov eax, strict dword 0x4b91dc ; VA=004B395E
c3_at 0x295e, 5, call near 0x4b02fc ; VA=004B3963
c3_at 0x2963, 5, mov dword [dword 0x902aac], eax ; VA=004B3968
c3_at 0x2968, 5, mov eax, strict dword 0x4b91f4 ; VA=004B396D
c3_at 0x296d, 5, call near 0x4b02fc ; VA=004B3972
c3_at 0x2972, 5, mov dword [dword 0x902ab0], eax ; VA=004B3977
c3_at 0x2977, 5, mov eax, strict dword 0x4b920c ; VA=004B397C
c3_at 0x297c, 5, call near 0x4b02fc ; VA=004B3981
c3_at 0x2981, 5, mov dword [dword 0x902ab4], eax ; VA=004B3986
c3_at 0x2986, 5, mov eax, strict dword 0x4b9224 ; VA=004B398B
c3_at 0x298b, 5, call near 0x4b02fc ; VA=004B3990
c3_at 0x2990, 5, mov dword [dword 0x902ab8], eax ; VA=004B3995
c3_at 0x2995, 5, mov eax, strict dword 0x4b923c ; VA=004B399A
c3_at 0x299a, 5, call near 0x4b02fc ; VA=004B399F
c3_at 0x299f, 5, mov dword [dword 0x902abc], eax ; VA=004B39A4
c3_at 0x29a4, 5, mov eax, strict dword 0x4b9258 ; VA=004B39A9
c3_at 0x29a9, 5, call near 0x4b02fc ; VA=004B39AE
c3_at 0x29ae, 5, mov dword [dword 0x902ac0], eax ; VA=004B39B3
c3_at 0x29b3, 5, mov eax, strict dword 0x4b9268 ; VA=004B39B8
c3_at 0x29b8, 5, call near 0x4b02fc ; VA=004B39BD
c3_at 0x29bd, 5, mov dword [dword 0x902ac4], eax ; VA=004B39C2
c3_at 0x29c2, 5, mov eax, strict dword 0x4b9278 ; VA=004B39C7
c3_at 0x29c7, 5, call near 0x4b02fc ; VA=004B39CC
c3_at 0x29cc, 5, mov dword [dword 0x902ac8], eax ; VA=004B39D1
c3_at 0x29d1, 5, mov eax, strict dword 0x4b9290 ; VA=004B39D6
c3_at 0x29d6, 5, call near 0x4b02fc ; VA=004B39DB
c3_at 0x29db, 5, mov dword [dword 0x902acc], eax ; VA=004B39E0
c3_at 0x29e0, 5, mov eax, strict dword 0x4b92a8 ; VA=004B39E5
c3_at 0x29e5, 5, call near 0x4b02fc ; VA=004B39EA
c3_at 0x29ea, 5, mov dword [dword 0x902ad0], eax ; VA=004B39EF
c3_at 0x29ef, 5, mov eax, strict dword 0x4b92c0 ; VA=004B39F4
c3_at 0x29f4, 5, call near 0x4b02fc ; VA=004B39F9
c3_at 0x29f9, 5, mov dword [dword 0x902ad4], eax ; VA=004B39FE
c3_at 0x29fe, 5, mov eax, strict dword 0x4b92d8 ; VA=004B3A03
c3_at 0x2a03, 5, call near 0x4b02fc ; VA=004B3A08
c3_at 0x2a08, 5, mov dword [dword 0x902ad8], eax ; VA=004B3A0D
c3_at 0x2a0d, 5, mov eax, strict dword 0x4b92f4 ; VA=004B3A12
c3_at 0x2a12, 5, call near 0x4b02fc ; VA=004B3A17
c3_at 0x2a17, 5, mov dword [dword 0x902adc], eax ; VA=004B3A1C
c3_at 0x2a1c, 5, mov eax, strict dword 0x4b9310 ; VA=004B3A21
c3_at 0x2a21, 5, call near 0x4b02fc ; VA=004B3A26
c3_at 0x2a26, 5, mov dword [dword 0x902ae0], eax ; VA=004B3A2B
c3_at 0x2a2b, 5, mov eax, strict dword 0x4b932c ; VA=004B3A30
c3_at 0x2a30, 5, call near 0x4b02fc ; VA=004B3A35
c3_at 0x2a35, 5, mov dword [dword 0x902ae4], eax ; VA=004B3A3A
c3_at 0x2a3a, 5, mov eax, strict dword 0x4b933c ; VA=004B3A3F
c3_at 0x2a3f, 5, call near 0x4b02fc ; VA=004B3A44
c3_at 0x2a44, 5, mov dword [dword 0x902ae8], eax ; VA=004B3A49
c3_at 0x2a49, 5, mov eax, strict dword 0x4b9354 ; VA=004B3A4E
c3_at 0x2a4e, 5, call near 0x4b02fc ; VA=004B3A53
c3_at 0x2a53, 5, mov dword [dword 0x902aec], eax ; VA=004B3A58
c3_at 0x2a58, 5, mov eax, strict dword 0x4b9368 ; VA=004B3A5D
c3_at 0x2a5d, 5, call near 0x4b02fc ; VA=004B3A62
c3_at 0x2a62, 5, mov dword [dword 0x902af0], eax ; VA=004B3A67
c3_at 0x2a67, 5, mov eax, strict dword 0x4b937c ; VA=004B3A6C
c3_at 0x2a6c, 5, call near 0x4b02fc ; VA=004B3A71
c3_at 0x2a71, 5, mov dword [dword 0x902af4], eax ; VA=004B3A76
c3_at 0x2a76, 5, mov eax, strict dword 0x4b9390 ; VA=004B3A7B
c3_at 0x2a7b, 5, call near 0x4b02fc ; VA=004B3A80
c3_at 0x2a80, 5, mov dword [dword 0x902af8], eax ; VA=004B3A85
c3_at 0x2a85, 5, mov eax, strict dword 0x4b93a4 ; VA=004B3A8A
c3_at 0x2a8a, 5, call near 0x4b02fc ; VA=004B3A8F
c3_at 0x2a8f, 5, mov dword [dword 0x902afc], eax ; VA=004B3A94
c3_at 0x2a94, 5, mov eax, strict dword 0x4b93b8 ; VA=004B3A99
c3_at 0x2a99, 5, call near 0x4b02fc ; VA=004B3A9E
c3_at 0x2a9e, 5, mov dword [dword 0x902b00], eax ; VA=004B3AA3
c3_at 0x2aa3, 5, mov eax, strict dword 0x4b93cc ; VA=004B3AA8
c3_at 0x2aa8, 5, call near 0x4b02fc ; VA=004B3AAD
c3_at 0x2aad, 5, mov dword [dword 0x902b04], eax ; VA=004B3AB2
c3_at 0x2ab2, 5, mov eax, strict dword 0x4b93e0 ; VA=004B3AB7
c3_at 0x2ab7, 5, call near 0x4b02fc ; VA=004B3ABC
c3_at 0x2abc, 5, mov dword [dword 0x902b08], eax ; VA=004B3AC1
c3_at 0x2ac1, 5, mov eax, strict dword 0x4b93f4 ; VA=004B3AC6
c3_at 0x2ac6, 5, call near 0x4b02fc ; VA=004B3ACB
c3_at 0x2acb, 5, mov dword [dword 0x902b0c], eax ; VA=004B3AD0
c3_at 0x2ad0, 5, mov eax, strict dword 0x4b9408 ; VA=004B3AD5
c3_at 0x2ad5, 5, call near 0x4b02fc ; VA=004B3ADA
c3_at 0x2ada, 5, mov dword [dword 0x902b10], eax ; VA=004B3ADF
c3_at 0x2adf, 5, mov eax, strict dword 0x4b941c ; VA=004B3AE4
c3_at 0x2ae4, 5, call near 0x4b02fc ; VA=004B3AE9
c3_at 0x2ae9, 5, mov dword [dword 0x902b14], eax ; VA=004B3AEE
c3_at 0x2aee, 5, mov eax, strict dword 0x4b9430 ; VA=004B3AF3
c3_at 0x2af3, 5, call near 0x4b02fc ; VA=004B3AF8
c3_at 0x2af8, 5, mov dword [dword 0x902b18], eax ; VA=004B3AFD
c3_at 0x2afd, 5, mov eax, strict dword 0x4b9444 ; VA=004B3B02
c3_at 0x2b02, 5, call near 0x4b02fc ; VA=004B3B07
c3_at 0x2b07, 5, mov dword [dword 0x902b1c], eax ; VA=004B3B0C
c3_at 0x2b0c, 5, mov eax, strict dword 0x4b9458 ; VA=004B3B11
c3_at 0x2b11, 5, call near 0x4b02fc ; VA=004B3B16
c3_at 0x2b16, 5, mov dword [dword 0x902b20], eax ; VA=004B3B1B
c3_at 0x2b1b, 5, mov eax, strict dword 0x4b946c ; VA=004B3B20
c3_at 0x2b20, 5, call near 0x4b02fc ; VA=004B3B25
c3_at 0x2b25, 5, mov dword [dword 0x902b24], eax ; VA=004B3B2A
c3_at 0x2b2a, 5, mov eax, strict dword 0x4b9480 ; VA=004B3B2F
c3_at 0x2b2f, 5, call near 0x4b02fc ; VA=004B3B34
c3_at 0x2b34, 5, mov dword [dword 0x902b28], eax ; VA=004B3B39
c3_at 0x2b39, 5, mov eax, strict dword 0x4b9494 ; VA=004B3B3E
c3_at 0x2b3e, 5, call near 0x4b02fc ; VA=004B3B43
c3_at 0x2b43, 5, mov dword [dword 0x902b2c], eax ; VA=004B3B48
c3_at 0x2b48, 5, mov eax, strict dword 0x4b94a8 ; VA=004B3B4D
c3_at 0x2b4d, 5, call near 0x4b02fc ; VA=004B3B52
c3_at 0x2b52, 5, mov dword [dword 0x902b30], eax ; VA=004B3B57
c3_at 0x2b57, 5, mov eax, strict dword 0x4b94bc ; VA=004B3B5C
c3_at 0x2b5c, 5, call near 0x4b02fc ; VA=004B3B61
c3_at 0x2b61, 5, mov dword [dword 0x902b34], eax ; VA=004B3B66
c3_at 0x2b66, 5, mov eax, strict dword 0x4b94d0 ; VA=004B3B6B
c3_at 0x2b6b, 5, call near 0x4b02fc ; VA=004B3B70
c3_at 0x2b70, 5, mov dword [dword 0x902b38], eax ; VA=004B3B75
c3_at 0x2b75, 5, mov eax, strict dword 0x4b94e4 ; VA=004B3B7A
c3_at 0x2b7a, 5, call near 0x4b02fc ; VA=004B3B7F
c3_at 0x2b7f, 5, mov dword [dword 0x902b3c], eax ; VA=004B3B84
c3_at 0x2b84, 5, mov eax, strict dword 0x4b94f8 ; VA=004B3B89
c3_at 0x2b89, 5, call near 0x4b02fc ; VA=004B3B8E
c3_at 0x2b8e, 5, mov dword [dword 0x902b40], eax ; VA=004B3B93
c3_at 0x2b93, 5, mov eax, strict dword 0x4b950c ; VA=004B3B98
c3_at 0x2b98, 5, call near 0x4b02fc ; VA=004B3B9D
c3_at 0x2b9d, 5, mov dword [dword 0x902b44], eax ; VA=004B3BA2
c3_at 0x2ba2, 5, mov eax, strict dword 0x4b9520 ; VA=004B3BA7
c3_at 0x2ba7, 5, call near 0x4b02fc ; VA=004B3BAC
c3_at 0x2bac, 5, mov dword [dword 0x902b48], eax ; VA=004B3BB1
c3_at 0x2bb1, 5, mov eax, strict dword 0x4b9534 ; VA=004B3BB6
c3_at 0x2bb6, 5, call near 0x4b02fc ; VA=004B3BBB
c3_at 0x2bbb, 5, mov dword [dword 0x902b4c], eax ; VA=004B3BC0
c3_at 0x2bc0, 5, mov eax, strict dword 0x4b954c ; VA=004B3BC5
c3_at 0x2bc5, 5, call near 0x4b02fc ; VA=004B3BCA
c3_at 0x2bca, 5, mov dword [dword 0x902b50], eax ; VA=004B3BCF
c3_at 0x2bcf, 5, mov eax, strict dword 0x4b9564 ; VA=004B3BD4
c3_at 0x2bd4, 5, call near 0x4b02fc ; VA=004B3BD9
c3_at 0x2bd9, 5, mov dword [dword 0x902b54], eax ; VA=004B3BDE
c3_at 0x2bde, 5, mov eax, strict dword 0x4b957c ; VA=004B3BE3
c3_at 0x2be3, 5, call near 0x4b02fc ; VA=004B3BE8
c3_at 0x2be8, 5, mov dword [dword 0x902b58], eax ; VA=004B3BED
c3_at 0x2bed, 5, mov eax, strict dword 0x4b9594 ; VA=004B3BF2
c3_at 0x2bf2, 5, call near 0x4b02fc ; VA=004B3BF7
c3_at 0x2bf7, 5, mov dword [dword 0x902b5c], eax ; VA=004B3BFC
c3_at 0x2bfc, 5, mov eax, strict dword 0x4b95ac ; VA=004B3C01
c3_at 0x2c01, 5, call near 0x4b02fc ; VA=004B3C06
c3_at 0x2c06, 5, mov dword [dword 0x902b60], eax ; VA=004B3C0B
c3_at 0x2c0b, 5, mov eax, strict dword 0x4b95c4 ; VA=004B3C10
c3_at 0x2c10, 5, call near 0x4b02fc ; VA=004B3C15
c3_at 0x2c15, 5, mov dword [dword 0x902b64], eax ; VA=004B3C1A
c3_at 0x2c1a, 5, mov eax, strict dword 0x4b95dc ; VA=004B3C1F
c3_at 0x2c1f, 5, call near 0x4b02fc ; VA=004B3C24
c3_at 0x2c24, 5, mov dword [dword 0x902b68], eax ; VA=004B3C29
c3_at 0x2c29, 5, mov eax, strict dword 0x4b95f4 ; VA=004B3C2E
c3_at 0x2c2e, 5, call near 0x4b02fc ; VA=004B3C33
c3_at 0x2c33, 5, mov dword [dword 0x902b6c], eax ; VA=004B3C38
c3_at 0x2c38, 5, mov eax, strict dword 0x4b960c ; VA=004B3C3D
c3_at 0x2c3d, 5, call near 0x4b02fc ; VA=004B3C42
c3_at 0x2c42, 5, mov dword [dword 0x902b70], eax ; VA=004B3C47
c3_at 0x2c47, 5, mov eax, strict dword 0x4b9624 ; VA=004B3C4C
c3_at 0x2c4c, 5, call near 0x4b02fc ; VA=004B3C51
c3_at 0x2c51, 5, mov dword [dword 0x902b74], eax ; VA=004B3C56
c3_at 0x2c56, 5, mov eax, strict dword 0x4b963c ; VA=004B3C5B
c3_at 0x2c5b, 5, call near 0x4b02fc ; VA=004B3C60
c3_at 0x2c60, 5, mov dword [dword 0x902b78], eax ; VA=004B3C65
c3_at 0x2c65, 5, mov eax, strict dword 0x4b9654 ; VA=004B3C6A
c3_at 0x2c6a, 5, call near 0x4b02fc ; VA=004B3C6F
c3_at 0x2c6f, 5, mov dword [dword 0x902b7c], eax ; VA=004B3C74
c3_at 0x2c74, 5, mov eax, strict dword 0x4b966c ; VA=004B3C79
c3_at 0x2c79, 5, call near 0x4b02fc ; VA=004B3C7E
c3_at 0x2c7e, 5, mov dword [dword 0x902b80], eax ; VA=004B3C83
c3_at 0x2c83, 5, mov eax, strict dword 0x4b9684 ; VA=004B3C88
c3_at 0x2c88, 5, call near 0x4b02fc ; VA=004B3C8D
c3_at 0x2c8d, 5, mov dword [dword 0x902b84], eax ; VA=004B3C92
c3_at 0x2c92, 5, mov eax, strict dword 0x4b969c ; VA=004B3C97
c3_at 0x2c97, 5, call near 0x4b02fc ; VA=004B3C9C
c3_at 0x2c9c, 5, mov dword [dword 0x902b88], eax ; VA=004B3CA1
c3_at 0x2ca1, 5, mov eax, strict dword 0x4b96b8 ; VA=004B3CA6
c3_at 0x2ca6, 5, call near 0x4b02fc ; VA=004B3CAB
c3_at 0x2cab, 5, mov dword [dword 0x902b8c], eax ; VA=004B3CB0
c3_at 0x2cb0, 5, mov eax, strict dword 0x4b96d0 ; VA=004B3CB5
c3_at 0x2cb5, 5, call near 0x4b02fc ; VA=004B3CBA
c3_at 0x2cba, 5, mov dword [dword 0x902b90], eax ; VA=004B3CBF
c3_at 0x2cbf, 5, mov eax, strict dword 0x4b96e8 ; VA=004B3CC4
c3_at 0x2cc4, 5, call near 0x4b02fc ; VA=004B3CC9
c3_at 0x2cc9, 5, mov dword [dword 0x902b94], eax ; VA=004B3CCE
c3_at 0x2cce, 5, mov eax, strict dword 0x4b9700 ; VA=004B3CD3
c3_at 0x2cd3, 5, call near 0x4b02fc ; VA=004B3CD8
c3_at 0x2cd8, 5, mov dword [dword 0x902b98], eax ; VA=004B3CDD
c3_at 0x2cdd, 5, mov eax, strict dword 0x4b9718 ; VA=004B3CE2
c3_at 0x2ce2, 5, call near 0x4b02fc ; VA=004B3CE7
c3_at 0x2ce7, 5, mov dword [dword 0x902b9c], eax ; VA=004B3CEC
c3_at 0x2cec, 5, mov eax, strict dword 0x4b9734 ; VA=004B3CF1
c3_at 0x2cf1, 5, call near 0x4b02fc ; VA=004B3CF6
c3_at 0x2cf6, 5, mov dword [dword 0x902ba0], eax ; VA=004B3CFB
c3_at 0x2cfb, 5, mov eax, strict dword 0x4b9748 ; VA=004B3D00
c3_at 0x2d00, 5, call near 0x4b02fc ; VA=004B3D05
c3_at 0x2d05, 5, mov dword [dword 0x902ba4], eax ; VA=004B3D0A
c3_at 0x2d0a, 5, mov eax, strict dword 0x4b9760 ; VA=004B3D0F
c3_at 0x2d0f, 5, call near 0x4b02fc ; VA=004B3D14
c3_at 0x2d14, 5, mov dword [dword 0x902ba8], eax ; VA=004B3D19
c3_at 0x2d19, 5, mov eax, strict dword 0x4b9778 ; VA=004B3D1E
c3_at 0x2d1e, 5, call near 0x4b02fc ; VA=004B3D23
c3_at 0x2d23, 5, mov dword [dword 0x902bac], eax ; VA=004B3D28
c3_at 0x2d28, 5, mov eax, strict dword 0x4b978c ; VA=004B3D2D
c3_at 0x2d2d, 5, call near 0x4b02fc ; VA=004B3D32
c3_at 0x2d32, 5, mov dword [dword 0x902bb0], eax ; VA=004B3D37
c3_at 0x2d37, 5, mov eax, strict dword 0x4b97a4 ; VA=004B3D3C
c3_at 0x2d3c, 5, call near 0x4b02fc ; VA=004B3D41
c3_at 0x2d41, 5, mov dword [dword 0x902bb4], eax ; VA=004B3D46
c3_at 0x2d46, 5, mov eax, strict dword 0x4b5ce4 ; VA=004B3D4B
c3_at 0x2d4b, 5, call near 0x4b02fc ; VA=004B3D50
c3_at 0x2d50, 5, mov dword [dword 0x9020d0], eax ; VA=004B3D55
c3_at 0x2d55, 7, cmp dword [dword 0x9020d0], strict byte 0 ; VA=004B3D5A
c3_at 0x2d5c, 2, jne short 0x4b3d6d ; VA=004B3D61
c3_at 0x2d5e, 5, mov eax, dword [dword 0x902bb4] ; VA=004B3D63
c3_at 0x2d63, 5, mov dword [dword 0x9020d0], eax ; VA=004B3D68
c3_at 0x2d68, 5, mov eax, strict dword 0x4b97c0 ; VA=004B3D6D
c3_at 0x2d6d, 5, call near 0x4b02fc ; VA=004B3D72
c3_at 0x2d72, 5, mov dword [dword 0x902bb8], eax ; VA=004B3D77
c3_at 0x2d77, 5, mov eax, strict dword 0x4b97d4 ; VA=004B3D7C
c3_at 0x2d7c, 5, call near 0x4b02fc ; VA=004B3D81
c3_at 0x2d81, 5, mov dword [dword 0x902bbc], eax ; VA=004B3D86
c3_at 0x2d86, 5, mov eax, strict dword 0x4b97f0 ; VA=004B3D8B
c3_at 0x2d8b, 5, call near 0x4b02fc ; VA=004B3D90
c3_at 0x2d90, 5, mov dword [dword 0x902bc0], eax ; VA=004B3D95
c3_at 0x2d95, 5, mov eax, strict dword 0x4b9804 ; VA=004B3D9A
c3_at 0x2d9a, 5, call near 0x4b02fc ; VA=004B3D9F
c3_at 0x2d9f, 5, mov dword [dword 0x902bc4], eax ; VA=004B3DA4
c3_at 0x2da4, 5, mov eax, strict dword 0x4b981c ; VA=004B3DA9
c3_at 0x2da9, 5, call near 0x4b02fc ; VA=004B3DAE
c3_at 0x2dae, 5, mov dword [dword 0x902bc8], eax ; VA=004B3DB3
c3_at 0x2db3, 5, mov eax, strict dword 0x4b9838 ; VA=004B3DB8
c3_at 0x2db8, 5, call near 0x4b02fc ; VA=004B3DBD
c3_at 0x2dbd, 5, mov dword [dword 0x902bcc], eax ; VA=004B3DC2
c3_at 0x2dc2, 5, mov eax, strict dword 0x4b9850 ; VA=004B3DC7
c3_at 0x2dc7, 5, call near 0x4b02fc ; VA=004B3DCC
c3_at 0x2dcc, 5, mov dword [dword 0x902bd0], eax ; VA=004B3DD1
c3_at 0x2dd1, 5, mov eax, strict dword 0x4b986c ; VA=004B3DD6
c3_at 0x2dd6, 5, call near 0x4b02fc ; VA=004B3DDB
c3_at 0x2ddb, 5, mov dword [dword 0x902bd4], eax ; VA=004B3DE0
c3_at 0x2de0, 5, mov eax, strict dword 0x4b988c ; VA=004B3DE5
c3_at 0x2de5, 5, call near 0x4b02fc ; VA=004B3DEA
c3_at 0x2dea, 5, mov dword [dword 0x902bd8], eax ; VA=004B3DEF
c3_at 0x2def, 5, mov eax, strict dword 0x4b98a0 ; VA=004B3DF4
c3_at 0x2df4, 5, call near 0x4b02fc ; VA=004B3DF9
c3_at 0x2df9, 5, mov dword [dword 0x902bdc], eax ; VA=004B3DFE
c3_at 0x2dfe, 5, mov eax, strict dword 0x4b98b8 ; VA=004B3E03
c3_at 0x2e03, 5, call near 0x4b02fc ; VA=004B3E08
c3_at 0x2e08, 5, mov dword [dword 0x902be0], eax ; VA=004B3E0D
c3_at 0x2e0d, 5, mov eax, strict dword 0x4b98d0 ; VA=004B3E12
c3_at 0x2e12, 5, call near 0x4b02fc ; VA=004B3E17
c3_at 0x2e17, 5, mov dword [dword 0x902be4], eax ; VA=004B3E1C
c3_at 0x2e1c, 5, mov eax, strict dword 0x4b98e8 ; VA=004B3E21
c3_at 0x2e21, 5, call near 0x4b02fc ; VA=004B3E26
c3_at 0x2e26, 5, mov dword [dword 0x902be8], eax ; VA=004B3E2B
c3_at 0x2e2b, 5, mov eax, strict dword 0x4b9904 ; VA=004B3E30
c3_at 0x2e30, 5, call near 0x4b02fc ; VA=004B3E35
c3_at 0x2e35, 5, mov dword [dword 0x902bec], eax ; VA=004B3E3A
c3_at 0x2e3a, 5, mov eax, strict dword 0x4b9920 ; VA=004B3E3F
c3_at 0x2e3f, 5, call near 0x4b02fc ; VA=004B3E44
c3_at 0x2e44, 5, mov dword [dword 0x902bf0], eax ; VA=004B3E49
c3_at 0x2e49, 5, mov eax, strict dword 0x4b993c ; VA=004B3E4E
c3_at 0x2e4e, 5, call near 0x4b02fc ; VA=004B3E53
c3_at 0x2e53, 5, mov dword [dword 0x902bf4], eax ; VA=004B3E58
c3_at 0x2e58, 5, mov eax, strict dword 0x4b9958 ; VA=004B3E5D
c3_at 0x2e5d, 5, call near 0x4b02fc ; VA=004B3E62
c3_at 0x2e62, 5, mov dword [dword 0x902bf8], eax ; VA=004B3E67
c3_at 0x2e67, 5, mov eax, strict dword 0x4b9978 ; VA=004B3E6C
c3_at 0x2e6c, 5, call near 0x4b02fc ; VA=004B3E71
c3_at 0x2e71, 5, mov dword [dword 0x902bfc], eax ; VA=004B3E76
c3_at 0x2e76, 5, mov eax, strict dword 0x4b99a4 ; VA=004B3E7B
c3_at 0x2e7b, 5, call near 0x4b02fc ; VA=004B3E80
c3_at 0x2e80, 5, mov dword [dword 0x902c00], eax ; VA=004B3E85
c3_at 0x2e85, 5, mov eax, strict dword 0x4b99b8 ; VA=004B3E8A
c3_at 0x2e8a, 5, call near 0x4b02fc ; VA=004B3E8F
c3_at 0x2e8f, 5, mov dword [dword 0x902c04], eax ; VA=004B3E94
c3_at 0x2e94, 5, mov eax, strict dword 0x4b99d0 ; VA=004B3E99
c3_at 0x2e99, 5, call near 0x4b02fc ; VA=004B3E9E
c3_at 0x2e9e, 5, mov dword [dword 0x902c08], eax ; VA=004B3EA3
c3_at 0x2ea3, 5, mov eax, strict dword 0x4b99e8 ; VA=004B3EA8
c3_at 0x2ea8, 5, call near 0x4b02fc ; VA=004B3EAD
c3_at 0x2ead, 5, mov dword [dword 0x902c0c], eax ; VA=004B3EB2
c3_at 0x2eb2, 5, mov eax, strict dword 0x4b9a00 ; VA=004B3EB7
c3_at 0x2eb7, 5, call near 0x4b02fc ; VA=004B3EBC
c3_at 0x2ebc, 5, mov dword [dword 0x902c10], eax ; VA=004B3EC1
c3_at 0x2ec1, 5, mov eax, strict dword 0x4b9a24 ; VA=004B3EC6
c3_at 0x2ec6, 5, call near 0x4b02fc ; VA=004B3ECB
c3_at 0x2ecb, 5, mov dword [dword 0x902c14], eax ; VA=004B3ED0
c3_at 0x2ed0, 5, mov eax, strict dword 0x4b9a3c ; VA=004B3ED5
c3_at 0x2ed5, 5, call near 0x4b02fc ; VA=004B3EDA
c3_at 0x2eda, 5, mov dword [dword 0x902c18], eax ; VA=004B3EDF
c3_at 0x2edf, 5, mov eax, strict dword 0x4b9a58 ; VA=004B3EE4
c3_at 0x2ee4, 5, call near 0x4b02fc ; VA=004B3EE9
c3_at 0x2ee9, 5, mov dword [dword 0x902c1c], eax ; VA=004B3EEE
c3_at 0x2eee, 5, mov eax, strict dword 0x4b9a78 ; VA=004B3EF3
c3_at 0x2ef3, 5, call near 0x4b02fc ; VA=004B3EF8
c3_at 0x2ef8, 5, mov dword [dword 0x902c20], eax ; VA=004B3EFD
c3_at 0x2efd, 5, mov eax, strict dword 0x4b9a98 ; VA=004B3F02
c3_at 0x2f02, 5, call near 0x4b02fc ; VA=004B3F07
c3_at 0x2f07, 5, mov dword [dword 0x902c24], eax ; VA=004B3F0C
c3_at 0x2f0c, 5, mov eax, strict dword 0x4b9ab0 ; VA=004B3F11
c3_at 0x2f11, 5, call near 0x4b02fc ; VA=004B3F16
c3_at 0x2f16, 5, mov dword [dword 0x902c28], eax ; VA=004B3F1B
c3_at 0x2f1b, 5, mov eax, strict dword 0x4b9ac8 ; VA=004B3F20
c3_at 0x2f20, 5, call near 0x4b02fc ; VA=004B3F25
c3_at 0x2f25, 5, mov dword [dword 0x902c2c], eax ; VA=004B3F2A
c3_at 0x2f2a, 5, mov eax, strict dword 0x4b9ae0 ; VA=004B3F2F
c3_at 0x2f2f, 5, call near 0x4b02fc ; VA=004B3F34
c3_at 0x2f34, 5, mov dword [dword 0x902c30], eax ; VA=004B3F39
c3_at 0x2f39, 5, mov eax, strict dword 0x4b9b00 ; VA=004B3F3E
c3_at 0x2f3e, 5, call near 0x4b02fc ; VA=004B3F43
c3_at 0x2f43, 5, mov dword [dword 0x902c34], eax ; VA=004B3F48
c3_at 0x2f48, 5, mov eax, strict dword 0x4b9b1c ; VA=004B3F4D
c3_at 0x2f4d, 5, call near 0x4b02fc ; VA=004B3F52
c3_at 0x2f52, 5, mov dword [dword 0x902c38], eax ; VA=004B3F57
c3_at 0x2f57, 5, mov eax, strict dword 0x4b9b34 ; VA=004B3F5C
c3_at 0x2f5c, 5, call near 0x4b02fc ; VA=004B3F61
c3_at 0x2f61, 5, mov dword [dword 0x902c3c], eax ; VA=004B3F66
c3_at 0x2f66, 5, mov eax, strict dword 0x4b9b4c ; VA=004B3F6B
c3_at 0x2f6b, 5, call near 0x4b02fc ; VA=004B3F70
c3_at 0x2f70, 5, mov dword [dword 0x902c40], eax ; VA=004B3F75
c3_at 0x2f75, 5, mov eax, strict dword 0x4b9b64 ; VA=004B3F7A
c3_at 0x2f7a, 5, call near 0x4b02fc ; VA=004B3F7F
c3_at 0x2f7f, 5, mov dword [dword 0x902c44], eax ; VA=004B3F84
c3_at 0x2f84, 5, mov eax, strict dword 0x4b9b7c ; VA=004B3F89
c3_at 0x2f89, 5, call near 0x4b02fc ; VA=004B3F8E
c3_at 0x2f8e, 5, mov dword [dword 0x902c48], eax ; VA=004B3F93
c3_at 0x2f93, 5, mov eax, strict dword 0x4b9b94 ; VA=004B3F98
c3_at 0x2f98, 5, call near 0x4b02fc ; VA=004B3F9D
c3_at 0x2f9d, 5, mov dword [dword 0x902c4c], eax ; VA=004B3FA2
c3_at 0x2fa2, 5, mov eax, strict dword 0x4b9bac ; VA=004B3FA7
c3_at 0x2fa7, 5, call near 0x4b02fc ; VA=004B3FAC
c3_at 0x2fac, 5, mov dword [dword 0x902c50], eax ; VA=004B3FB1
c3_at 0x2fb1, 5, mov eax, strict dword 0x4b9bc4 ; VA=004B3FB6
c3_at 0x2fb6, 5, call near 0x4b02fc ; VA=004B3FBB
c3_at 0x2fbb, 5, mov dword [dword 0x902c54], eax ; VA=004B3FC0
c3_at 0x2fc0, 5, mov eax, strict dword 0x4b9bdc ; VA=004B3FC5
c3_at 0x2fc5, 5, call near 0x4b02fc ; VA=004B3FCA
c3_at 0x2fca, 5, mov dword [dword 0x902c58], eax ; VA=004B3FCF
c3_at 0x2fcf, 5, mov eax, strict dword 0x4b9bf4 ; VA=004B3FD4
c3_at 0x2fd4, 5, call near 0x4b02fc ; VA=004B3FD9
c3_at 0x2fd9, 5, mov dword [dword 0x902c5c], eax ; VA=004B3FDE
c3_at 0x2fde, 5, mov eax, strict dword 0x4b9c0c ; VA=004B3FE3
c3_at 0x2fe3, 5, call near 0x4b02fc ; VA=004B3FE8
c3_at 0x2fe8, 5, mov dword [dword 0x902c60], eax ; VA=004B3FED
c3_at 0x2fed, 5, mov eax, strict dword 0x4b9c24 ; VA=004B3FF2
c3_at 0x2ff2, 5, call near 0x4b02fc ; VA=004B3FF7
c3_at 0x2ff7, 5, mov dword [dword 0x902c64], eax ; VA=004B3FFC
c3_at 0x2ffc, 5, mov eax, strict dword 0x4b9c3c ; VA=004B4001
c3_at 0x3001, 5, call near 0x4b02fc ; VA=004B4006
c3_at 0x3006, 5, mov dword [dword 0x902c68], eax ; VA=004B400B
c3_at 0x300b, 5, mov eax, strict dword 0x4b9c54 ; VA=004B4010
c3_at 0x3010, 5, call near 0x4b02fc ; VA=004B4015
c3_at 0x3015, 5, mov dword [dword 0x902c6c], eax ; VA=004B401A
c3_at 0x301a, 5, mov eax, strict dword 0x4b9c6c ; VA=004B401F
c3_at 0x301f, 5, call near 0x4b02fc ; VA=004B4024
c3_at 0x3024, 5, mov dword [dword 0x902c70], eax ; VA=004B4029
c3_at 0x3029, 5, mov eax, strict dword 0x4b9c84 ; VA=004B402E
c3_at 0x302e, 5, call near 0x4b02fc ; VA=004B4033
c3_at 0x3033, 5, mov dword [dword 0x902c74], eax ; VA=004B4038
c3_at 0x3038, 5, mov eax, strict dword 0x4b9c9c ; VA=004B403D
c3_at 0x303d, 5, call near 0x4b02fc ; VA=004B4042
c3_at 0x3042, 5, mov dword [dword 0x902c78], eax ; VA=004B4047
c3_at 0x3047, 5, mov eax, strict dword 0x4b9cb4 ; VA=004B404C
c3_at 0x304c, 5, call near 0x4b02fc ; VA=004B4051
c3_at 0x3051, 5, mov dword [dword 0x902c7c], eax ; VA=004B4056
c3_at 0x3056, 5, mov eax, strict dword 0x4b9ccc ; VA=004B405B
c3_at 0x305b, 5, call near 0x4b02fc ; VA=004B4060
c3_at 0x3060, 5, mov dword [dword 0x902c80], eax ; VA=004B4065
c3_at 0x3065, 5, mov eax, strict dword 0x4b9ce4 ; VA=004B406A
c3_at 0x306a, 5, call near 0x4b02fc ; VA=004B406F
c3_at 0x306f, 5, mov dword [dword 0x902c84], eax ; VA=004B4074
c3_at 0x3074, 5, mov eax, strict dword 0x4b9cfc ; VA=004B4079
c3_at 0x3079, 5, call near 0x4b02fc ; VA=004B407E
c3_at 0x307e, 5, mov dword [dword 0x902c88], eax ; VA=004B4083
c3_at 0x3083, 5, mov eax, strict dword 0x4b9d18 ; VA=004B4088
c3_at 0x3088, 5, call near 0x4b02fc ; VA=004B408D
c3_at 0x308d, 5, mov dword [dword 0x902c8c], eax ; VA=004B4092
c3_at 0x3092, 5, mov eax, strict dword 0x4b9d30 ; VA=004B4097
c3_at 0x3097, 5, call near 0x4b02fc ; VA=004B409C
c3_at 0x309c, 5, mov dword [dword 0x902c90], eax ; VA=004B40A1
c3_at 0x30a1, 5, mov eax, strict dword 0x4b9d4c ; VA=004B40A6
c3_at 0x30a6, 5, call near 0x4b02fc ; VA=004B40AB
c3_at 0x30ab, 5, mov dword [dword 0x902c94], eax ; VA=004B40B0
c3_at 0x30b0, 5, mov eax, strict dword 0x4b9d5c ; VA=004B40B5
c3_at 0x30b5, 5, call near 0x4b02fc ; VA=004B40BA
c3_at 0x30ba, 5, mov dword [dword 0x902c98], eax ; VA=004B40BF
c3_at 0x30bf, 5, mov eax, strict dword 0x4b9d6c ; VA=004B40C4
c3_at 0x30c4, 5, call near 0x4b02fc ; VA=004B40C9
c3_at 0x30c9, 5, mov dword [dword 0x902c9c], eax ; VA=004B40CE
c3_at 0x30ce, 5, mov eax, strict dword 0x4b9d7c ; VA=004B40D3
c3_at 0x30d3, 5, call near 0x4b02fc ; VA=004B40D8
c3_at 0x30d8, 5, mov dword [dword 0x902ca0], eax ; VA=004B40DD
c3_at 0x30dd, 5, mov eax, strict dword 0x4b9d8c ; VA=004B40E2
c3_at 0x30e2, 5, call near 0x4b02fc ; VA=004B40E7
c3_at 0x30e7, 5, mov dword [dword 0x902ca4], eax ; VA=004B40EC
c3_at 0x30ec, 5, mov eax, strict dword 0x4b9da0 ; VA=004B40F1
c3_at 0x30f1, 5, call near 0x4b02fc ; VA=004B40F6
c3_at 0x30f6, 5, mov dword [dword 0x902ca8], eax ; VA=004B40FB
c3_at 0x30fb, 5, mov eax, strict dword 0x4b9db4 ; VA=004B4100
c3_at 0x3100, 5, call near 0x4b02fc ; VA=004B4105
c3_at 0x3105, 5, mov dword [dword 0x902cac], eax ; VA=004B410A
c3_at 0x310a, 5, mov eax, strict dword 0x4b9dc8 ; VA=004B410F
c3_at 0x310f, 5, call near 0x4b02fc ; VA=004B4114
c3_at 0x3114, 5, mov dword [dword 0x902cb0], eax ; VA=004B4119
c3_at 0x3119, 5, mov eax, strict dword 0x4b9ddc ; VA=004B411E
c3_at 0x311e, 5, call near 0x4b02fc ; VA=004B4123
c3_at 0x3123, 5, mov dword [dword 0x902cb4], eax ; VA=004B4128
c3_at 0x3128, 5, mov eax, strict dword 0x4b9df0 ; VA=004B412D
c3_at 0x312d, 5, call near 0x4b02fc ; VA=004B4132
c3_at 0x3132, 5, mov dword [dword 0x902cb8], eax ; VA=004B4137
c3_at 0x3137, 5, mov eax, strict dword 0x4b9e0c ; VA=004B413C
c3_at 0x313c, 5, call near 0x4b02fc ; VA=004B4141
c3_at 0x3141, 5, mov dword [dword 0x902cbc], eax ; VA=004B4146
c3_at 0x3146, 5, mov eax, strict dword 0x4b9e28 ; VA=004B414B
c3_at 0x314b, 5, call near 0x4b02fc ; VA=004B4150
c3_at 0x3150, 5, mov dword [dword 0x902cc0], eax ; VA=004B4155
c3_at 0x3155, 5, mov eax, strict dword 0x4b9e44 ; VA=004B415A
c3_at 0x315a, 5, call near 0x4b02fc ; VA=004B415F
c3_at 0x315f, 5, mov dword [dword 0x902cc4], eax ; VA=004B4164
c3_at 0x3164, 5, mov eax, strict dword 0x4b9e60 ; VA=004B4169
c3_at 0x3169, 5, call near 0x4b02fc ; VA=004B416E
c3_at 0x316e, 5, mov dword [dword 0x902cc8], eax ; VA=004B4173
c3_at 0x3173, 5, mov eax, strict dword 0x4b9e70 ; VA=004B4178
c3_at 0x3178, 5, call near 0x4b02fc ; VA=004B417D
c3_at 0x317d, 5, mov dword [dword 0x902ccc], eax ; VA=004B4182
c3_at 0x3182, 5, mov eax, strict dword 0x4b9e88 ; VA=004B4187
c3_at 0x3187, 5, call near 0x4b02fc ; VA=004B418C
c3_at 0x318c, 5, mov dword [dword 0x902cd0], eax ; VA=004B4191
c3_at 0x3191, 5, mov eax, strict dword 0x4b9ea0 ; VA=004B4196
c3_at 0x3196, 5, call near 0x4b02fc ; VA=004B419B
c3_at 0x319b, 5, mov dword [dword 0x902cd4], eax ; VA=004B41A0
c3_at 0x31a0, 5, mov eax, strict dword 0x4b9eb8 ; VA=004B41A5
c3_at 0x31a5, 5, call near 0x4b02fc ; VA=004B41AA
c3_at 0x31aa, 5, mov dword [dword 0x902cd8], eax ; VA=004B41AF
c3_at 0x31af, 5, mov eax, strict dword 0x4b9ecc ; VA=004B41B4
c3_at 0x31b4, 5, call near 0x4b02fc ; VA=004B41B9
c3_at 0x31b9, 5, mov dword [dword 0x902cdc], eax ; VA=004B41BE
c3_at 0x31be, 5, mov eax, strict dword 0x4b9ee0 ; VA=004B41C3
c3_at 0x31c3, 5, call near 0x4b02fc ; VA=004B41C8
c3_at 0x31c8, 5, mov dword [dword 0x902ce0], eax ; VA=004B41CD
c3_at 0x31cd, 5, mov eax, strict dword 0x4b9ef8 ; VA=004B41D2
c3_at 0x31d2, 5, call near 0x4b02fc ; VA=004B41D7
c3_at 0x31d7, 5, mov dword [dword 0x902ce4], eax ; VA=004B41DC
c3_at 0x31dc, 5, mov eax, strict dword 0x4b9f0c ; VA=004B41E1
c3_at 0x31e1, 5, call near 0x4b02fc ; VA=004B41E6
c3_at 0x31e6, 5, mov dword [dword 0x902ce8], eax ; VA=004B41EB
c3_at 0x31eb, 5, mov eax, strict dword 0x4b9f24 ; VA=004B41F0
c3_at 0x31f0, 5, call near 0x4b02fc ; VA=004B41F5
c3_at 0x31f5, 5, mov dword [dword 0x902cec], eax ; VA=004B41FA
c3_at 0x31fa, 5, mov eax, strict dword 0x4b9f38 ; VA=004B41FF
c3_at 0x31ff, 5, call near 0x4b02fc ; VA=004B4204
c3_at 0x3204, 5, mov dword [dword 0x902cf0], eax ; VA=004B4209
c3_at 0x3209, 5, mov eax, strict dword 0x4b9f58 ; VA=004B420E
c3_at 0x320e, 5, call near 0x4b02fc ; VA=004B4213
c3_at 0x3213, 5, mov dword [dword 0x902cf4], eax ; VA=004B4218
c3_at 0x3218, 5, mov eax, strict dword 0x4b9f78 ; VA=004B421D
c3_at 0x321d, 5, call near 0x4b02fc ; VA=004B4222
c3_at 0x3222, 5, mov dword [dword 0x902cf8], eax ; VA=004B4227
c3_at 0x3227, 5, mov eax, strict dword 0x4b9f94 ; VA=004B422C
c3_at 0x322c, 5, call near 0x4b02fc ; VA=004B4231
c3_at 0x3231, 5, mov dword [dword 0x902cfc], eax ; VA=004B4236
c3_at 0x3236, 5, mov eax, strict dword 0x4b9fb0 ; VA=004B423B
c3_at 0x323b, 5, call near 0x4b02fc ; VA=004B4240
c3_at 0x3240, 5, mov dword [dword 0x902d00], eax ; VA=004B4245
c3_at 0x3245, 5, mov eax, strict dword 0x4b9fc8 ; VA=004B424A
c3_at 0x324a, 5, call near 0x4b02fc ; VA=004B424F
c3_at 0x324f, 5, mov dword [dword 0x902d04], eax ; VA=004B4254
c3_at 0x3254, 5, mov eax, strict dword 0x4b9fe0 ; VA=004B4259
c3_at 0x3259, 5, call near 0x4b02fc ; VA=004B425E
c3_at 0x325e, 5, mov dword [dword 0x902d08], eax ; VA=004B4263
c3_at 0x3263, 5, mov eax, strict dword 0x4b9ff4 ; VA=004B4268
c3_at 0x3268, 5, call near 0x4b02fc ; VA=004B426D
c3_at 0x326d, 5, mov dword [dword 0x902d0c], eax ; VA=004B4272
c3_at 0x3272, 5, mov eax, strict dword 0x4ba014 ; VA=004B4277
c3_at 0x3277, 5, call near 0x4b02fc ; VA=004B427C
c3_at 0x327c, 5, mov dword [dword 0x902d10], eax ; VA=004B4281
c3_at 0x3281, 5, mov eax, strict dword 0x4ba028 ; VA=004B4286
c3_at 0x3286, 5, call near 0x4b02fc ; VA=004B428B
c3_at 0x328b, 5, mov dword [dword 0x902d14], eax ; VA=004B4290
c3_at 0x3290, 5, mov eax, strict dword 0x4ba044 ; VA=004B4295
c3_at 0x3295, 5, call near 0x4b02fc ; VA=004B429A
c3_at 0x329a, 5, mov dword [dword 0x902d18], eax ; VA=004B429F
c3_at 0x329f, 5, mov eax, strict dword 0x4ba05c ; VA=004B42A4
c3_at 0x32a4, 5, call near 0x4b02fc ; VA=004B42A9
c3_at 0x32a9, 5, mov dword [dword 0x902d1c], eax ; VA=004B42AE
c3_at 0x32ae, 5, mov eax, strict dword 0x4ba070 ; VA=004B42B3
c3_at 0x32b3, 5, call near 0x4b02fc ; VA=004B42B8
c3_at 0x32b8, 5, mov dword [dword 0x902d20], eax ; VA=004B42BD
c3_at 0x32bd, 5, mov eax, strict dword 0x4ba084 ; VA=004B42C2
c3_at 0x32c2, 5, call near 0x4b02fc ; VA=004B42C7
c3_at 0x32c7, 5, mov dword [dword 0x902d24], eax ; VA=004B42CC
c3_at 0x32cc, 5, mov eax, strict dword 0x4ba09c ; VA=004B42D1
c3_at 0x32d1, 5, call near 0x4b02fc ; VA=004B42D6
c3_at 0x32d6, 5, mov dword [dword 0x902d28], eax ; VA=004B42DB
c3_at 0x32db, 5, mov eax, strict dword 0x4ba0b4 ; VA=004B42E0
c3_at 0x32e0, 5, call near 0x4b02fc ; VA=004B42E5
c3_at 0x32e5, 5, mov dword [dword 0x902d2c], eax ; VA=004B42EA
c3_at 0x32ea, 5, mov eax, strict dword 0x4ba0cc ; VA=004B42EF
c3_at 0x32ef, 5, call near 0x4b02fc ; VA=004B42F4
c3_at 0x32f4, 5, mov dword [dword 0x902d30], eax ; VA=004B42F9
c3_at 0x32f9, 5, mov eax, strict dword 0x4ba0e8 ; VA=004B42FE
c3_at 0x32fe, 5, call near 0x4b02fc ; VA=004B4303
c3_at 0x3303, 5, mov dword [dword 0x902d34], eax ; VA=004B4308
c3_at 0x3308, 5, mov eax, strict dword 0x4ba104 ; VA=004B430D
c3_at 0x330d, 5, call near 0x4b02fc ; VA=004B4312
c3_at 0x3312, 5, mov dword [dword 0x902d38], eax ; VA=004B4317
c3_at 0x3317, 5, mov eax, strict dword 0x4ba120 ; VA=004B431C
c3_at 0x331c, 5, call near 0x4b02fc ; VA=004B4321
c3_at 0x3321, 5, mov dword [dword 0x902d3c], eax ; VA=004B4326
c3_at 0x3326, 5, mov eax, strict dword 0x4ba13c ; VA=004B432B
c3_at 0x332b, 5, call near 0x4b02fc ; VA=004B4330
c3_at 0x3330, 5, mov dword [dword 0x902d40], eax ; VA=004B4335
c3_at 0x3335, 5, mov eax, strict dword 0x4ba154 ; VA=004B433A
c3_at 0x333a, 5, call near 0x4b02fc ; VA=004B433F
c3_at 0x333f, 5, mov dword [dword 0x902d44], eax ; VA=004B4344
c3_at 0x3344, 5, mov eax, strict dword 0x4ba16c ; VA=004B4349
c3_at 0x3349, 5, call near 0x4b02fc ; VA=004B434E
c3_at 0x334e, 5, mov dword [dword 0x902d48], eax ; VA=004B4353
c3_at 0x3353, 5, mov eax, strict dword 0x4ba180 ; VA=004B4358
c3_at 0x3358, 5, call near 0x4b02fc ; VA=004B435D
c3_at 0x335d, 5, mov dword [dword 0x902d4c], eax ; VA=004B4362
c3_at 0x3362, 5, mov eax, strict dword 0x4ba19c ; VA=004B4367
c3_at 0x3367, 5, call near 0x4b02fc ; VA=004B436C
c3_at 0x336c, 5, mov dword [dword 0x902d50], eax ; VA=004B4371
c3_at 0x3371, 5, mov eax, strict dword 0x4ba1b8 ; VA=004B4376
c3_at 0x3376, 5, call near 0x4b02fc ; VA=004B437B
c3_at 0x337b, 5, mov dword [dword 0x902d54], eax ; VA=004B4380
c3_at 0x3380, 5, mov eax, strict dword 0x4ba1d8 ; VA=004B4385
c3_at 0x3385, 5, call near 0x4b02fc ; VA=004B438A
c3_at 0x338a, 5, mov dword [dword 0x902d58], eax ; VA=004B438F
c3_at 0x338f, 5, mov eax, strict dword 0x4ba1fc ; VA=004B4394
c3_at 0x3394, 5, call near 0x4b02fc ; VA=004B4399
c3_at 0x3399, 5, mov dword [dword 0x902d5c], eax ; VA=004B439E
c3_at 0x339e, 5, mov eax, strict dword 0x4ba214 ; VA=004B43A3
c3_at 0x33a3, 5, call near 0x4b02fc ; VA=004B43A8
c3_at 0x33a8, 5, mov dword [dword 0x902d60], eax ; VA=004B43AD
c3_at 0x33ad, 5, mov eax, strict dword 0x4ba22c ; VA=004B43B2
c3_at 0x33b2, 5, call near 0x4b02fc ; VA=004B43B7
c3_at 0x33b7, 5, mov dword [dword 0x902d64], eax ; VA=004B43BC
c3_at 0x33bc, 5, mov eax, strict dword 0x4ba244 ; VA=004B43C1
c3_at 0x33c1, 5, call near 0x4b02fc ; VA=004B43C6
c3_at 0x33c6, 5, mov dword [dword 0x902d68], eax ; VA=004B43CB
c3_at 0x33cb, 5, mov eax, strict dword 0x4ba25c ; VA=004B43D0
c3_at 0x33d0, 5, call near 0x4b02fc ; VA=004B43D5
c3_at 0x33d5, 5, mov dword [dword 0x902d6c], eax ; VA=004B43DA
c3_at 0x33da, 5, mov eax, strict dword 0x4ba278 ; VA=004B43DF
c3_at 0x33df, 5, call near 0x4b02fc ; VA=004B43E4
c3_at 0x33e4, 5, mov dword [dword 0x902d70], eax ; VA=004B43E9
c3_at 0x33e9, 5, mov eax, strict dword 0x4ba290 ; VA=004B43EE
c3_at 0x33ee, 5, call near 0x4b02fc ; VA=004B43F3
c3_at 0x33f3, 5, mov dword [dword 0x902d74], eax ; VA=004B43F8
c3_at 0x33f8, 5, mov eax, strict dword 0x4ba2ac ; VA=004B43FD
c3_at 0x33fd, 5, call near 0x4b02fc ; VA=004B4402
c3_at 0x3402, 5, mov dword [dword 0x902d78], eax ; VA=004B4407
c3_at 0x3407, 5, mov eax, strict dword 0x4ba2cc ; VA=004B440C
c3_at 0x340c, 5, call near 0x4b02fc ; VA=004B4411
c3_at 0x3411, 5, mov dword [dword 0x902d7c], eax ; VA=004B4416
c3_at 0x3416, 5, mov eax, strict dword 0x4ba2e8 ; VA=004B441B
c3_at 0x341b, 5, call near 0x4b02fc ; VA=004B4420
c3_at 0x3420, 5, mov dword [dword 0x902d80], eax ; VA=004B4425
c3_at 0x3425, 5, mov eax, strict dword 0x4ba304 ; VA=004B442A
c3_at 0x342a, 5, call near 0x4b02fc ; VA=004B442F
c3_at 0x342f, 5, mov dword [dword 0x902d84], eax ; VA=004B4434
c3_at 0x3434, 5, mov eax, strict dword 0x4ba328 ; VA=004B4439
c3_at 0x3439, 5, call near 0x4b02fc ; VA=004B443E
c3_at 0x343e, 5, mov dword [dword 0x902d88], eax ; VA=004B4443
c3_at 0x3443, 5, mov eax, strict dword 0x4ba33c ; VA=004B4448
c3_at 0x3448, 5, call near 0x4b02fc ; VA=004B444D
c3_at 0x344d, 5, mov dword [dword 0x902d8c], eax ; VA=004B4452
c3_at 0x3452, 5, mov eax, strict dword 0x4ba34c ; VA=004B4457
c3_at 0x3457, 5, call near 0x4b02fc ; VA=004B445C
c3_at 0x345c, 5, mov dword [dword 0x902d90], eax ; VA=004B4461
c3_at 0x3461, 5, mov eax, strict dword 0x4ba360 ; VA=004B4466
c3_at 0x3466, 5, call near 0x4b02fc ; VA=004B446B
c3_at 0x346b, 5, mov dword [dword 0x902d94], eax ; VA=004B4470
c3_at 0x3470, 5, mov eax, strict dword 0x4ba374 ; VA=004B4475
c3_at 0x3475, 5, call near 0x4b02fc ; VA=004B447A
c3_at 0x347a, 5, mov dword [dword 0x902d98], eax ; VA=004B447F
c3_at 0x347f, 5, mov eax, strict dword 0x4ba38c ; VA=004B4484
c3_at 0x3484, 5, call near 0x4b02fc ; VA=004B4489
c3_at 0x3489, 5, mov dword [dword 0x902d9c], eax ; VA=004B448E
c3_at 0x348e, 5, mov eax, strict dword 0x4ba3a4 ; VA=004B4493
c3_at 0x3493, 5, call near 0x4b02fc ; VA=004B4498
c3_at 0x3498, 5, mov dword [dword 0x902da0], eax ; VA=004B449D
c3_at 0x349d, 5, mov eax, strict dword 0x4ba3bc ; VA=004B44A2
c3_at 0x34a2, 5, call near 0x4b02fc ; VA=004B44A7
c3_at 0x34a7, 5, mov dword [dword 0x902da4], eax ; VA=004B44AC
c3_at 0x34ac, 5, mov eax, strict dword 0x4ba3d0 ; VA=004B44B1
c3_at 0x34b1, 5, call near 0x4b02fc ; VA=004B44B6
c3_at 0x34b6, 5, mov dword [dword 0x902da8], eax ; VA=004B44BB
c3_at 0x34bb, 5, mov eax, strict dword 0x4ba3e4 ; VA=004B44C0
c3_at 0x34c0, 5, call near 0x4b02fc ; VA=004B44C5
c3_at 0x34c5, 5, mov dword [dword 0x902dac], eax ; VA=004B44CA
c3_at 0x34ca, 5, mov eax, strict dword 0x4ba3f4 ; VA=004B44CF
c3_at 0x34cf, 5, call near 0x4b02fc ; VA=004B44D4
c3_at 0x34d4, 5, mov dword [dword 0x902db0], eax ; VA=004B44D9
c3_at 0x34d9, 5, mov eax, strict dword 0x4ba404 ; VA=004B44DE
c3_at 0x34de, 5, call near 0x4b02fc ; VA=004B44E3
c3_at 0x34e3, 5, mov dword [dword 0x902db4], eax ; VA=004B44E8
c3_at 0x34e8, 5, mov eax, strict dword 0x4ba418 ; VA=004B44ED
c3_at 0x34ed, 5, call near 0x4b02fc ; VA=004B44F2
c3_at 0x34f2, 5, mov dword [dword 0x902db8], eax ; VA=004B44F7
c3_at 0x34f7, 5, mov eax, strict dword 0x4ba42c ; VA=004B44FC
c3_at 0x34fc, 5, call near 0x4b02fc ; VA=004B4501
c3_at 0x3501, 5, mov dword [dword 0x902dbc], eax ; VA=004B4506
c3_at 0x3506, 5, mov eax, strict dword 0x4ba448 ; VA=004B450B
c3_at 0x350b, 5, call near 0x4b02fc ; VA=004B4510
c3_at 0x3510, 5, mov dword [dword 0x902dc0], eax ; VA=004B4515
c3_at 0x3515, 5, mov eax, strict dword 0x4ba45c ; VA=004B451A
c3_at 0x351a, 5, call near 0x4b02fc ; VA=004B451F
c3_at 0x351f, 5, mov dword [dword 0x902dc4], eax ; VA=004B4524
c3_at 0x3524, 5, mov eax, strict dword 0x4ba474 ; VA=004B4529
c3_at 0x3529, 5, call near 0x4b02fc ; VA=004B452E
c3_at 0x352e, 5, mov dword [dword 0x902dc8], eax ; VA=004B4533
c3_at 0x3533, 5, mov eax, strict dword 0x4ba48c ; VA=004B4538
c3_at 0x3538, 5, call near 0x4b02fc ; VA=004B453D
c3_at 0x353d, 5, mov dword [dword 0x902dcc], eax ; VA=004B4542
c3_at 0x3542, 5, call near 0x4ba4a4 ; VA=004B4547
c3_at 0x3547, 5, call near 0x4b004c ; VA=004B454C
c3_at 0x354c, 5, call near 0x4b016c ; VA=004B4551
c3_at 0x3551, 5, call near 0x4b0234 ; VA=004B4556
c3_at 0x3556, 1, ret ; VA=004B455B
    db 'glBlendColor', 0
opaque 0x3564, 0xb3969, 0x3
    db 'glBlendEquation', 0
    db 'glDrawRangeElements', 0
    db 'glColorTable', 0
opaque 0x3598, 0xb399d, 0x3
    db 'glColorTableParameterfv', 0
    db 'glColorTableParameteriv', 0
    db 'glCopyColorTable', 0
opaque 0x35dc, 0xb39e1, 0x3
    db 'glGetColorTable', 0
    db 'glGetColorTableParameterfv', 0
opaque 0x360a, 0xb3a0f, 0x1
    db 'glGetColorTableParameteriv', 0
opaque 0x3626, 0xb3a2b, 0x1
    db 'glColorSubTable', 0
    db 'glCopyColorSubTable', 0
    db 'glConvolutionFilter1D', 0
opaque 0x3661, 0xb3a66, 0x2
    db 'glConvolutionFilter2D', 0
opaque 0x3679, 0xb3a7e, 0x2
    db 'glConvolutionParameterf', 0
    db 'glConvolutionParameterfv', 0
opaque 0x36ac, 0xb3ab1, 0x3
    db 'glConvolutionParameteri', 0
    db 'glConvolutionParameteriv', 0
opaque 0x36e0, 0xb3ae5, 0x3
    db 'glCopyConvolutionFilter1D', 0
opaque 0x36fd, 0xb3b02, 0x2
    db 'glCopyConvolutionFilter2D', 0
opaque 0x3719, 0xb3b1e, 0x2
    db 'glGetConvolutionFilter', 0
opaque 0x3732, 0xb3b37, 0x1
    db 'glGetConvolutionParameterfv', 0
    db 'glGetConvolutionParameteriv', 0
    db 'glGetSeparableFilter', 0
opaque 0x3780, 0xb3b85, 0x3
    db 'glSeparableFilter2D', 0
    db 'glGetHistogram', 0
opaque 0x37a6, 0xb3bab, 0x1
    db 'glGetHistogramParameterfv', 0
opaque 0x37c1, 0xb3bc6, 0x2
    db 'glGetHistogramParameteriv', 0
opaque 0x37dd, 0xb3be2, 0x2
    db 'glGetMinmax', 0
    db 'glGetMinmaxParameterfv', 0
opaque 0x3802, 0xb3c07, 0x1
    db 'glGetMinmaxParameteriv', 0
opaque 0x381a, 0xb3c1f, 0x1
    db 'glHistogram', 0
    db 'glMinmax', 0
opaque 0x3830, 0xb3c35, 0x3
    db 'glResetHistogram', 0
opaque 0x3844, 0xb3c49, 0x3
    db 'glResetMinmax', 0
opaque 0x3855, 0xb3c5a, 0x2
    db 'glTexImage3D', 0
opaque 0x3864, 0xb3c69, 0x3
    db 'glTexSubImage3D', 0
    db 'glCopyTexSubImage3D', 0
    db 'glActiveTexture', 0
    db 'glClientActiveTexture', 0
opaque 0x38b1, 0xb3cb6, 0x2
    db 'glMultiTexCoord1d', 0
opaque 0x38c5, 0xb3cca, 0x2
    db 'glMultiTexCoord1dV', 0
opaque 0x38da, 0xb3cdf, 0x1
    db 'glMultiTexCoord1f', 0
opaque 0x38ed, 0xb3cf2, 0x2
    db 'glMultiTexCoord1fV', 0
opaque 0x3902, 0xb3d07, 0x1
    db 'glMultiTexCoord1i', 0
opaque 0x3915, 0xb3d1a, 0x2
    db 'glMultiTexCoord1iV', 0
opaque 0x392a, 0xb3d2f, 0x1
    db 'glMultiTexCoord1s', 0
opaque 0x393d, 0xb3d42, 0x2
    db 'glMultiTexCoord1sV', 0
opaque 0x3952, 0xb3d57, 0x1
    db 'glMultiTexCoord2d', 0
opaque 0x3965, 0xb3d6a, 0x2
    db 'glMultiTexCoord2dv', 0
opaque 0x397a, 0xb3d7f, 0x1
    db 'glMultiTexCoord2f', 0
opaque 0x398d, 0xb3d92, 0x2
    db 'glMultiTexCoord2fv', 0
opaque 0x39a2, 0xb3da7, 0x1
    db 'glMultiTexCoord2i', 0
opaque 0x39b5, 0xb3dba, 0x2
    db 'glMultiTexCoord2iv', 0
opaque 0x39ca, 0xb3dcf, 0x1
    db 'glMultiTexCoord2s', 0
opaque 0x39dd, 0xb3de2, 0x2
    db 'glMultiTexCoord2sv', 0
opaque 0x39f2, 0xb3df7, 0x1
    db 'glMultiTexCoord3d', 0
opaque 0x3a05, 0xb3e0a, 0x2
    db 'glMultiTexCoord3dv', 0
opaque 0x3a1a, 0xb3e1f, 0x1
    db 'glMultiTexCoord3f', 0
opaque 0x3a2d, 0xb3e32, 0x2
    db 'glMultiTexCoord3fv', 0
opaque 0x3a42, 0xb3e47, 0x1
    db 'glMultiTexCoord3i', 0
opaque 0x3a55, 0xb3e5a, 0x2
    db 'glMultiTexCoord3iv', 0
opaque 0x3a6a, 0xb3e6f, 0x1
    db 'glMultiTexCoord3s', 0
opaque 0x3a7d, 0xb3e82, 0x2
    db 'glMultiTexCoord3sv', 0
opaque 0x3a92, 0xb3e97, 0x1
    db 'glMultiTexCoord4d', 0
opaque 0x3aa5, 0xb3eaa, 0x2
    db 'glMultiTexCoord4dv', 0
opaque 0x3aba, 0xb3ebf, 0x1
    db 'glMultiTexCoord4f', 0
opaque 0x3acd, 0xb3ed2, 0x2
    db 'glMultiTexCoord4fv', 0
opaque 0x3ae2, 0xb3ee7, 0x1
    db 'glMultiTexCoord4i', 0
opaque 0x3af5, 0xb3efa, 0x2
    db 'glMultiTexCoord4iv', 0
opaque 0x3b0a, 0xb3f0f, 0x1
    db 'glMultiTexCoord4s', 0
opaque 0x3b1d, 0xb3f22, 0x2
    db 'glMultiTexCoord4sv', 0
opaque 0x3b32, 0xb3f37, 0x1
    db 'glLoadTransposeMatrixf', 0
opaque 0x3b4a, 0xb3f4f, 0x1
    db 'glLoadTransposeMatrixd', 0
opaque 0x3b62, 0xb3f67, 0x1
    db 'glMultTransposeMatrixf', 0
opaque 0x3b7a, 0xb3f7f, 0x1
    db 'glMultTransposeMatrixd', 0
opaque 0x3b92, 0xb3f97, 0x1
    db 'glSampleCoverage', 0
opaque 0x3ba4, 0xb3fa9, 0x3
    db 'glCompressedTexImage3D', 0
opaque 0x3bbe, 0xb3fc3, 0x1
    db 'glCompressedTexImage2D', 0
opaque 0x3bd6, 0xb3fdb, 0x1
    db 'glCompressedTexImage1D', 0
opaque 0x3bee, 0xb3ff3, 0x1
    db 'glCompressedTexSubImage3D', 0
opaque 0x3c09, 0xb400e, 0x2
    db 'glCompressedTexSubImage2D', 0
opaque 0x3c25, 0xb402a, 0x2
    db 'glCompressedTexSubImage1D', 0
opaque 0x3c41, 0xb4046, 0x2
    db 'glGetCompressedTexImage', 0
    db 'glBlendFuncSeparate', 0
    db 'glFogCoordf', 0
    db 'glFogCoordfv', 0
opaque 0x3c88, 0xb408d, 0x3
    db 'glFogCoordd', 0
    db 'glFogCoorddv', 0
opaque 0x3ca4, 0xb40a9, 0x3
    db 'glFogCoordPointer', 0
opaque 0x3cb9, 0xb40be, 0x2
    db 'glMultiDrawArrays', 0
opaque 0x3ccd, 0xb40d2, 0x2
    db 'glMultiDrawElements', 0
    db 'glPointParameterf', 0
opaque 0x3cf5, 0xb40fa, 0x2
    db 'glPointParameterfv', 0
opaque 0x3d0a, 0xb410f, 0x1
    db 'glPointParameteri', 0
opaque 0x3d1d, 0xb4122, 0x2
    db 'glPointParameteriv', 0
opaque 0x3d32, 0xb4137, 0x1
    db 'glSecondaryColor3b', 0
opaque 0x3d46, 0xb414b, 0x1
    db 'glSecondaryColor3bv', 0
    db 'glSecondaryColor3d', 0
opaque 0x3d6e, 0xb4173, 0x1
    db 'glSecondaryColor3dv', 0
    db 'glSecondaryColor3f', 0
opaque 0x3d96, 0xb419b, 0x1
    db 'glSecondaryColor3fv', 0
    db 'glSecondaryColor3i', 0
opaque 0x3dbe, 0xb41c3, 0x1
    db 'glSecondaryColor3iv', 0
    db 'glSecondaryColor3s', 0
opaque 0x3de6, 0xb41eb, 0x1
    db 'glSecondaryColor3sv', 0
    db 'glSecondaryColor3ub', 0
    db 'glSecondaryColor3ubv', 0
opaque 0x3e24, 0xb4229, 0x3
    db 'glSecondaryColor3ui', 0
    db 'glSecondaryColor3uiv', 0
opaque 0x3e50, 0xb4255, 0x3
    db 'glSecondaryColor3us', 0
    db 'glSecondaryColor3usv', 0
opaque 0x3e7c, 0xb4281, 0x3
    db 'glSecondaryColorPointer', 0
    db 'glWindowPos2d', 0
opaque 0x3ea5, 0xb42aa, 0x2
    db 'glWindowPos2dv', 0
opaque 0x3eb6, 0xb42bb, 0x1
    db 'glWindowPos2f', 0
opaque 0x3ec5, 0xb42ca, 0x2
    db 'glWindowPos2fv', 0
opaque 0x3ed6, 0xb42db, 0x1
    db 'glWindowPos2i', 0
opaque 0x3ee5, 0xb42ea, 0x2
    db 'glWindowPos2iv', 0
opaque 0x3ef6, 0xb42fb, 0x1
    db 'glWindowPos2s', 0
opaque 0x3f05, 0xb430a, 0x2
    db 'glWindowPos2sv', 0
opaque 0x3f16, 0xb431b, 0x1
    db 'glWindowPos3d', 0
opaque 0x3f25, 0xb432a, 0x2
    db 'glWindowPos3dv', 0
opaque 0x3f36, 0xb433b, 0x1
    db 'glWindowPos3f', 0
opaque 0x3f45, 0xb434a, 0x2
    db 'glWindowPos3fv', 0
opaque 0x3f56, 0xb435b, 0x1
    db 'glWindowPos3i', 0
opaque 0x3f65, 0xb436a, 0x2
    db 'glWindowPos3iv', 0
opaque 0x3f76, 0xb437b, 0x1
    db 'glWindowPos3s', 0
opaque 0x3f85, 0xb438a, 0x2
    db 'glWindowPos3sv', 0
opaque 0x3f96, 0xb439b, 0x1
    db 'glGenQueries', 0
opaque 0x3fa4, 0xb43a9, 0x3
    db 'glDeleteQueries', 0
    db 'glIsQuery', 0
opaque 0x3fc1, 0xb43c6, 0x2
    db 'glBeginQuery', 0
opaque 0x3fd0, 0xb43d5, 0x3
    db 'glEndQuery', 0
opaque 0x3fde, 0xb43e3, 0x1
    db 'glGetQueryiv', 0
opaque 0x3fec, 0xb43f1, 0x3
    db 'glGetQueryObjectiv', 0
opaque 0x4002, 0xb4407, 0x1
    db 'glGetQueryObjectuiv', 0
    db 'glBindBuffer', 0
opaque 0x4024, 0xb4429, 0x3
    db 'glDeleteBuffers', 0
    db 'glGenBuffers', 0
opaque 0x4044, 0xb4449, 0x3
    db 'glIsBuffer', 0
opaque 0x4052, 0xb4457, 0x1
    db 'glBufferData', 0
opaque 0x4060, 0xb4465, 0x3
    db 'glBufferSubData', 0
    db 'glGetBufferSubData', 0
opaque 0x4086, 0xb448b, 0x1
    db 'glMapBuffer', 0
    db 'glUnmapBuffer', 0
opaque 0x40a1, 0xb44a6, 0x2
    db 'glGetBufferParameteriv', 0
opaque 0x40ba, 0xb44bf, 0x1
    db 'glGetBufferPointerv', 0
    db 'glBlendEquationSeparate', 0
    db 'glDrawBuffers', 0
opaque 0x40f5, 0xb44fa, 0x2
    db 'glStencilOpSeparate', 0
    db 'glStencilFuncSeparate', 0
opaque 0x4121, 0xb4526, 0x2
    db 'glStencilMaskSeparate', 0
opaque 0x4139, 0xb453e, 0x2
    db 'glAttachShader', 0
opaque 0x414a, 0xb454f, 0x1
    db 'glBindAttribLocation', 0
opaque 0x4160, 0xb4565, 0x3
    db 'glCompileShader', 0
    db 'glCreateProgram', 0
    db 'glCreateShader', 0
opaque 0x4192, 0xb4597, 0x1
    db 'glDeleteProgram', 0
    db 'glDeleteShader', 0
opaque 0x41b2, 0xb45b7, 0x1
    db 'glDetachShader', 0
opaque 0x41c2, 0xb45c7, 0x1
    db 'glDisableVertexAttribArray', 0
opaque 0x41de, 0xb45e3, 0x1
    db 'glEnableVertexAttribArray', 0
opaque 0x41f9, 0xb45fe, 0x2
    db 'glGetActiveAttrib', 0
opaque 0x420d, 0xb4612, 0x2
    db 'glGetActiveUniform', 0
opaque 0x4222, 0xb4627, 0x1
    db 'glGetAttachedShaders', 0
opaque 0x4238, 0xb463d, 0x3
    db 'glGetAttribLocation', 0
    db 'glGetProgramiv', 0
opaque 0x425e, 0xb4663, 0x1
    db 'glGetProgramInfoLog', 0
    db 'glGetShaderiv', 0
opaque 0x4281, 0xb4686, 0x2
    db 'glGetShaderInfoLog', 0
opaque 0x4296, 0xb469b, 0x1
    db 'glGetShaderSource', 0
opaque 0x42a9, 0xb46ae, 0x2
    db 'glGetUniformLocation', 0
opaque 0x42c0, 0xb46c5, 0x3
    db 'glGetUniformfv', 0
opaque 0x42d2, 0xb46d7, 0x1
    db 'glGetUniformiv', 0
opaque 0x42e2, 0xb46e7, 0x1
    db 'glGetVertexAttribdv', 0
    db 'glGetVertexAttribfv', 0
    db 'glGetVertexAttribiv', 0
    db 'glGetVertexAttribPointerv', 0
opaque 0x4339, 0xb473e, 0x2
    db 'glIsProgram', 0
    db 'glIsShader', 0
opaque 0x4352, 0xb4757, 0x1
    db 'glLinkProgram', 0
opaque 0x4361, 0xb4766, 0x2
    db 'glShaderSource', 0
opaque 0x4372, 0xb4777, 0x1
    db 'glUseProgram', 0
opaque 0x4380, 0xb4785, 0x3
    db 'glUniform1f', 0
    db 'glUniform2f', 0
    db 'glUniform3f', 0
    db 'glUniform4f', 0
    db 'glUniform1i', 0
    db 'glUniform2i', 0
    db 'glUniform3i', 0
    db 'glUniform4i', 0
    db 'glUniform1fv', 0
opaque 0x43f0, 0xb47f5, 0x3
    db 'glUniform2fv', 0
opaque 0x4400, 0xb4805, 0x3
    db 'glUniform3fv', 0
opaque 0x4410, 0xb4815, 0x3
    db 'glUniform4fv', 0
opaque 0x4420, 0xb4825, 0x3
    db 'glUniform1iv', 0
opaque 0x4430, 0xb4835, 0x3
    db 'glUniform2iv', 0
opaque 0x4440, 0xb4845, 0x3
    db 'glUniform3iv', 0
opaque 0x4450, 0xb4855, 0x3
    db 'glUniform4iv', 0
opaque 0x4460, 0xb4865, 0x3
    db 'glUniformMatrix2fv', 0
opaque 0x4476, 0xb487b, 0x1
    db 'glUniformMatrix3fv', 0
opaque 0x448a, 0xb488f, 0x1
    db 'glUniformMatrix4fv', 0
opaque 0x449e, 0xb48a3, 0x1
    db 'glValidateProgram', 0
opaque 0x44b1, 0xb48b6, 0x2
    db 'glVertexAttrib1d', 0
opaque 0x44c4, 0xb48c9, 0x3
    db 'glVertexAttrib1dv', 0
opaque 0x44d9, 0xb48de, 0x2
    db 'glVertexAttrib1f', 0
opaque 0x44ec, 0xb48f1, 0x3
    db 'glVertexAttrib1fv', 0
opaque 0x4501, 0xb4906, 0x2
    db 'glVertexAttrib1s', 0
opaque 0x4514, 0xb4919, 0x3
    db 'glVertexAttrib1sv', 0
opaque 0x4529, 0xb492e, 0x2
    db 'glVertexAttrib2d', 0
opaque 0x453c, 0xb4941, 0x3
    db 'glVertexAttrib2dv', 0
opaque 0x4551, 0xb4956, 0x2
    db 'glVertexAttrib2f', 0
opaque 0x4564, 0xb4969, 0x3
    db 'glVertexAttrib2fv', 0
opaque 0x4579, 0xb497e, 0x2
    db 'glVertexAttrib2s', 0
opaque 0x458c, 0xb4991, 0x3
    db 'glVertexAttrib2sv', 0
opaque 0x45a1, 0xb49a6, 0x2
    db 'glVertexAttrib3d', 0
opaque 0x45b4, 0xb49b9, 0x3
    db 'glVertexAttrib3dv', 0
opaque 0x45c9, 0xb49ce, 0x2
    db 'glVertexAttrib3f', 0
opaque 0x45dc, 0xb49e1, 0x3
    db 'glVertexAttrib3fv', 0
opaque 0x45f1, 0xb49f6, 0x2
    db 'glVertexAttrib3s', 0
opaque 0x4604, 0xb4a09, 0x3
    db 'glVertexAttrib3sv', 0
opaque 0x4619, 0xb4a1e, 0x2
    db 'glVertexAttrib4Nbv', 0
opaque 0x462e, 0xb4a33, 0x1
    db 'glVertexAttrib4Niv', 0
opaque 0x4642, 0xb4a47, 0x1
    db 'glVertexAttrib4Nsv', 0
opaque 0x4656, 0xb4a5b, 0x1
    db 'glVertexAttrib4Nub', 0
opaque 0x466a, 0xb4a6f, 0x1
    db 'glVertexAttrib4Nubv', 0
    db 'glVertexAttrib4Nuiv', 0
    db 'glVertexAttrib4Nusv', 0
    db 'glVertexAttrib4bv', 0
opaque 0x46b9, 0xb4abe, 0x2
    db 'glVertexAttrib4d', 0
opaque 0x46cc, 0xb4ad1, 0x3
    db 'glVertexAttrib4dv', 0
opaque 0x46e1, 0xb4ae6, 0x2
    db 'glVertexAttrib4f', 0
opaque 0x46f4, 0xb4af9, 0x3
    db 'glVertexAttrib4fv', 0
opaque 0x4709, 0xb4b0e, 0x2
    db 'glVertexAttrib4iv', 0
opaque 0x471d, 0xb4b22, 0x2
    db 'glVertexAttrib4s', 0
opaque 0x4730, 0xb4b35, 0x3
    db 'glVertexAttrib4sv', 0
opaque 0x4745, 0xb4b4a, 0x2
    db 'glVertexAttrib4ubv', 0
opaque 0x475a, 0xb4b5f, 0x1
    db 'glVertexAttrib4uiv', 0
opaque 0x476e, 0xb4b73, 0x1
    db 'glVertexAttrib4usv', 0
opaque 0x4782, 0xb4b87, 0x1
    db 'glVertexAttribPointer', 0
opaque 0x4799, 0xb4b9e, 0x2
    db 'glUniformMatrix2x3fv', 0
opaque 0x47b0, 0xb4bb5, 0x3
    db 'glUniformMatrix3x2fv', 0
opaque 0x47c8, 0xb4bcd, 0x3
    db 'glUniformMatrix2x4fv', 0
opaque 0x47e0, 0xb4be5, 0x3
    db 'glUniformMatrix4x2fv', 0
opaque 0x47f8, 0xb4bfd, 0x3
    db 'glUniformMatrix3x4fv', 0
opaque 0x4810, 0xb4c15, 0x3
    db 'glUniformMatrix4x3fv', 0
opaque 0x4828, 0xb4c2d, 0x3
    db 'glVertexAttribI1i', 0
opaque 0x483d, 0xb4c42, 0x2
    db 'glVertexAttribI2i', 0
opaque 0x4851, 0xb4c56, 0x2
    db 'glVertexAttribI3i', 0
opaque 0x4865, 0xb4c6a, 0x2
    db 'glVertexAttribI4i', 0
opaque 0x4879, 0xb4c7e, 0x2
    db 'glVertexAttribI1ui', 0
opaque 0x488e, 0xb4c93, 0x1
    db 'glVertexAttribI2ui', 0
opaque 0x48a2, 0xb4ca7, 0x1
    db 'glVertexAttribI3ui', 0
opaque 0x48b6, 0xb4cbb, 0x1
    db 'glVertexAttribI4ui', 0
opaque 0x48ca, 0xb4ccf, 0x1
    db 'glVertexAttribI1iv', 0
opaque 0x48de, 0xb4ce3, 0x1
    db 'glVertexAttribI2iv', 0
opaque 0x48f2, 0xb4cf7, 0x1
    db 'glVertexAttribI3iv', 0
opaque 0x4906, 0xb4d0b, 0x1
    db 'glVertexAttribI4iv', 0
opaque 0x491a, 0xb4d1f, 0x1
    db 'glVertexAttribI1uiv', 0
    db 'glVertexAttribI2uiv', 0
    db 'glVertexAttribI3uiv', 0
    db 'glVertexAttribI4uiv', 0
    db 'glVertexAttribI4bv', 0
opaque 0x497e, 0xb4d83, 0x1
    db 'glVertexAttribI4sv', 0
opaque 0x4992, 0xb4d97, 0x1
    db 'glVertexAttribI4ubv', 0
    db 'glVertexAttribI4usv', 0
    db 'glVertexAttribIPointer', 0
opaque 0x49d2, 0xb4dd7, 0x1
    db 'glGetVertexAttribIiv', 0
opaque 0x49e8, 0xb4ded, 0x3
    db 'glGetVertexAttribIuiv', 0
opaque 0x4a01, 0xb4e06, 0x2
    db 'glUniform1ui', 0
opaque 0x4a10, 0xb4e15, 0x3
    db 'glUniform2ui', 0
opaque 0x4a20, 0xb4e25, 0x3
    db 'glUniform3ui', 0
opaque 0x4a30, 0xb4e35, 0x3
    db 'glUniform4ui', 0
opaque 0x4a40, 0xb4e45, 0x3
    db 'glUniform1uiv', 0
opaque 0x4a51, 0xb4e56, 0x2
    db 'glUniform2uiv', 0
opaque 0x4a61, 0xb4e66, 0x2
    db 'glUniform3uiv', 0
opaque 0x4a71, 0xb4e76, 0x2
    db 'glUniform4uiv', 0
opaque 0x4a81, 0xb4e86, 0x2
    db 'glGetUniformuiv', 0
    db 'glBindFragDataLocation', 0
opaque 0x4aaa, 0xb4eaf, 0x1
    db 'glGetFragDataLocation', 0
opaque 0x4ac1, 0xb4ec6, 0x2
    db 'glBeginConditionalRender', 0
opaque 0x4adc, 0xb4ee1, 0x3
    db 'glEndConditionalRender', 0
opaque 0x4af6, 0xb4efb, 0x1
    db 'glClampColor', 0
opaque 0x4b04, 0xb4f09, 0x3
    db 'glTexParameterIiv', 0
opaque 0x4b19, 0xb4f1e, 0x2
    db 'glTexParameterIuiv', 0
opaque 0x4b2e, 0xb4f33, 0x1
    db 'glGetTexParameterIiv', 0
opaque 0x4b44, 0xb4f49, 0x3
    db 'glGetTexParameterIuiv', 0
opaque 0x4b5d, 0xb4f62, 0x2
    db 'glColorMaski', 0
opaque 0x4b6c, 0xb4f71, 0x3
    db 'glGetBooleani_v', 0
    db 'glGetIntegeri_v', 0
    db 'glEnablei', 0
opaque 0x4b99, 0xb4f9e, 0x2
    db 'glDisablei', 0
opaque 0x4ba6, 0xb4fab, 0x1
    db 'glIsEnabledi', 0
opaque 0x4bb4, 0xb4fb9, 0x3
    db 'glBindBufferRange', 0
opaque 0x4bc9, 0xb4fce, 0x2
    db 'glBindBufferBase', 0
opaque 0x4bdc, 0xb4fe1, 0x3
    db 'glBeginTransformFeedback', 0
opaque 0x4bf8, 0xb4ffd, 0x3
    db 'glEndTransformFeedback', 0
opaque 0x4c12, 0xb5017, 0x1
    db 'glTransformFeedbackVaryings', 0
    db 'glGetTransformFeedbackVarying', 0
opaque 0x4c4d, 0xb5052, 0x2
    db 'glClearBufferiv', 0
    db 'glClearBufferuiv', 0
opaque 0x4c70, 0xb5075, 0x3
    db 'glClearBufferfv', 0
    db 'glClearBufferfi', 0
    db 'glGetStringi', 0
opaque 0x4ca0, 0xb50a5, 0x3
    db 'glDrawArraysInstanced', 0
opaque 0x4cb9, 0xb50be, 0x2
    db 'glDrawElementsInstanced', 0
    db 'glTexBuffer', 0
    db 'glPrimitiveRestartIndex', 0
    db 'glGetInteger64i_v', 0
opaque 0x4d09, 0xb510e, 0x2
    db 'glGetBufferParameteri64v', 0
opaque 0x4d24, 0xb5129, 0x3
    db 'glProgramParameteri', 0
    db 'glFramebufferTexture', 0
opaque 0x4d50, 0xb5155, 0x3
    db 'glVertexAttribDivisor', 0
opaque 0x4d69, 0xb516e, 0x2
    db 'glBlendEquationi', 0
opaque 0x4d7c, 0xb5181, 0x3
    db 'glBlendEquationSeparatei', 0
opaque 0x4d98, 0xb519d, 0x3
    db 'glBlendFunci', 0
opaque 0x4da8, 0xb51ad, 0x3
    db 'glBlendFuncSeparatei', 0
opaque 0x4dc0, 0xb51c5, 0x3
    db 'glMinSampleShading', 0
opaque 0x4dd6, 0xb51db, 0x1
    db 'gluNurbsCallbackDataEXT', 0
    db 'gluNewNurbsTessellatorEXT', 0
opaque 0x4e09, 0xb520e, 0x2
    db 'gluDeleteNurbsTessellatorEXT', 0
opaque 0x4e28, 0xb522d, 0x3
    db 'glActiveTextureARB', 0
opaque 0x4e3e, 0xb5243, 0x1
    db 'glClientActiveTextureARB', 0
opaque 0x4e58, 0xb525d, 0x3
    db 'glMultiTexCoord1dARB', 0
opaque 0x4e70, 0xb5275, 0x3
    db 'glMultiTexCoord1dVARB', 0
opaque 0x4e89, 0xb528e, 0x2
    db 'glMultiTexCoord1fARB', 0
opaque 0x4ea0, 0xb52a5, 0x3
    db 'glMultiTexCoord1fVARB', 0
opaque 0x4eb9, 0xb52be, 0x2
    db 'glMultiTexCoord1iARB', 0
opaque 0x4ed0, 0xb52d5, 0x3
    db 'glMultiTexCoord1iVARB', 0
opaque 0x4ee9, 0xb52ee, 0x2
    db 'glMultiTexCoord1sARB', 0
opaque 0x4f00, 0xb5305, 0x3
    db 'glMultiTexCoord1sVARB', 0
opaque 0x4f19, 0xb531e, 0x2
    db 'glMultiTexCoord2dARB', 0
opaque 0x4f30, 0xb5335, 0x3
    db 'glMultiTexCoord2dvARB', 0
opaque 0x4f49, 0xb534e, 0x2
    db 'glMultiTexCoord2fARB', 0
opaque 0x4f60, 0xb5365, 0x3
    db 'glMultiTexCoord2fvARB', 0
opaque 0x4f79, 0xb537e, 0x2
    db 'glMultiTexCoord2iARB', 0
opaque 0x4f90, 0xb5395, 0x3
    db 'glMultiTexCoord2ivARB', 0
opaque 0x4fa9, 0xb53ae, 0x2
    db 'glMultiTexCoord2sARB', 0
opaque 0x4fc0, 0xb53c5, 0x3
    db 'glMultiTexCoord2svARB', 0
opaque 0x4fd9, 0xb53de, 0x2
    db 'glMultiTexCoord3dARB', 0
opaque 0x4ff0, 0xb53f5, 0x3
    db 'glMultiTexCoord3dvARB', 0
opaque 0x5009, 0xb540e, 0x2
    db 'glMultiTexCoord3fARB', 0
opaque 0x5020, 0xb5425, 0x3
    db 'glMultiTexCoord3fvARB', 0
opaque 0x5039, 0xb543e, 0x2
    db 'glMultiTexCoord3iARB', 0
opaque 0x5050, 0xb5455, 0x3
    db 'glMultiTexCoord3ivARB', 0
opaque 0x5069, 0xb546e, 0x2
    db 'glMultiTexCoord3sARB', 0
opaque 0x5080, 0xb5485, 0x3
    db 'glMultiTexCoord3svARB', 0
opaque 0x5099, 0xb549e, 0x2
    db 'glMultiTexCoord4dARB', 0
opaque 0x50b0, 0xb54b5, 0x3
    db 'glMultiTexCoord4dvARB', 0
opaque 0x50c9, 0xb54ce, 0x2
    db 'glMultiTexCoord4fARB', 0
opaque 0x50e0, 0xb54e5, 0x3
    db 'glMultiTexCoord4fvARB', 0
opaque 0x50f9, 0xb54fe, 0x2
    db 'glMultiTexCoord4iARB', 0
opaque 0x5110, 0xb5515, 0x3
    db 'glMultiTexCoord4ivARB', 0
opaque 0x5129, 0xb552e, 0x2
    db 'glMultiTexCoord4sARB', 0
opaque 0x5140, 0xb5545, 0x3
    db 'glMultiTexCoord4svARB', 0
opaque 0x5159, 0xb555e, 0x2
    db 'glLoadTransposeMatrixfARB', 0
opaque 0x5175, 0xb557a, 0x2
    db 'glLoadTransposeMatrixdARB', 0
opaque 0x5191, 0xb5596, 0x2
    db 'glMultTransposeMatrixfARB', 0
opaque 0x51ad, 0xb55b2, 0x2
    db 'glMultTransposeMatrixdARB', 0
opaque 0x51c9, 0xb55ce, 0x2
    db 'glSampleCoverageARB', 0
    db 'glCompressedTexImage3DARB', 0
opaque 0x51f9, 0xb55fe, 0x2
    db 'glCompressedTexImage2DARB', 0
opaque 0x5215, 0xb561a, 0x2
    db 'glCompressedTexImage1DARB', 0
opaque 0x5231, 0xb5636, 0x2
    db 'glCompressedTexSubImage3DARB', 0
opaque 0x5250, 0xb5655, 0x3
    db 'glCompressedTexSubImage2DARB', 0
opaque 0x5270, 0xb5675, 0x3
    db 'glCompressedTexSubImage1DARB', 0
opaque 0x5290, 0xb5695, 0x3
    db 'glGetCompressedTexImageARB', 0
opaque 0x52ae, 0xb56b3, 0x1
    db 'glPointParameterfARB', 0
opaque 0x52c4, 0xb56c9, 0x3
    db 'glPointParameterfvARB', 0
opaque 0x52dd, 0xb56e2, 0x2
    db 'glWeightbvARB', 0
opaque 0x52ed, 0xb56f2, 0x2
    db 'glWeightsvARB', 0
opaque 0x52fd, 0xb5702, 0x2
    db 'glWeightivARB', 0
opaque 0x530d, 0xb5712, 0x2
    db 'glWeightfvARB', 0
opaque 0x531d, 0xb5722, 0x2
    db 'glWeightdvARB', 0
opaque 0x532d, 0xb5732, 0x2
    db 'glWeightubvARB', 0
opaque 0x533e, 0xb5743, 0x1
    db 'glWeightusvARB', 0
opaque 0x534e, 0xb5753, 0x1
    db 'glWeightuivARB', 0
opaque 0x535e, 0xb5763, 0x1
    db 'glWeightPointerARB', 0
opaque 0x5372, 0xb5777, 0x1
    db 'glVertexBlendARB', 0
opaque 0x5384, 0xb5789, 0x3
    db 'glCurrentPaletteMatrixARB', 0
opaque 0x53a1, 0xb57a6, 0x2
    db 'glMatrixIndexubvARB', 0
    db 'glMatrixIndexusvARB', 0
    db 'glMatrixIndexuivARB', 0
    db 'glMatrixIndexPointerARB', 0
    db 'glWindowPos2dARB', 0
opaque 0x5408, 0xb580d, 0x3
    db 'glWindowPos2dvARB', 0
opaque 0x541d, 0xb5822, 0x2
    db 'glWindowPos2fARB', 0
opaque 0x5430, 0xb5835, 0x3
    db 'glWindowPos2fvARB', 0
opaque 0x5445, 0xb584a, 0x2
    db 'glWindowPos2iARB', 0
opaque 0x5458, 0xb585d, 0x3
    db 'glWindowPos2ivARB', 0
opaque 0x546d, 0xb5872, 0x2
    db 'glWindowPos2sARB', 0
opaque 0x5480, 0xb5885, 0x3
    db 'glWindowPos2svARB', 0
opaque 0x5495, 0xb589a, 0x2
    db 'glWindowPos3dARB', 0
opaque 0x54a8, 0xb58ad, 0x3
    db 'glWindowPos3dvARB', 0
opaque 0x54bd, 0xb58c2, 0x2
    db 'glWindowPos3fARB', 0
opaque 0x54d0, 0xb58d5, 0x3
    db 'glWindowPos3fvARB', 0
opaque 0x54e5, 0xb58ea, 0x2
    db 'glWindowPos3iARB', 0
opaque 0x54f8, 0xb58fd, 0x3
    db 'glWindowPos3ivARB', 0
opaque 0x550d, 0xb5912, 0x2
    db 'glWindowPos3sARB', 0
opaque 0x5520, 0xb5925, 0x3
    db 'glWindowPos3svARB', 0
opaque 0x5535, 0xb593a, 0x2
    db 'glVertexAttrib1dARB', 0
    db 'glVertexAttrib1dvARB', 0
opaque 0x5560, 0xb5965, 0x3
    db 'glVertexAttrib1fARB', 0
    db 'glVertexAttrib1fvARB', 0
opaque 0x558c, 0xb5991, 0x3
    db 'glVertexAttrib1sARB', 0
    db 'glVertexAttrib1svARB', 0
opaque 0x55b8, 0xb59bd, 0x3
    db 'glVertexAttrib2dARB', 0
    db 'glVertexAttrib2dvARB', 0
opaque 0x55e4, 0xb59e9, 0x3
    db 'glVertexAttrib2fARB', 0
    db 'glVertexAttrib2fvARB', 0
opaque 0x5610, 0xb5a15, 0x3
    db 'glVertexAttrib2sARB', 0
    db 'glVertexAttrib2svARB', 0
opaque 0x563c, 0xb5a41, 0x3
    db 'glVertexAttrib3dARB', 0
    db 'glVertexAttrib3dvARB', 0
opaque 0x5668, 0xb5a6d, 0x3
    db 'glVertexAttrib3fARB', 0
    db 'glVertexAttrib3fvARB', 0
opaque 0x5694, 0xb5a99, 0x3
    db 'glVertexAttrib3sARB', 0
    db 'glVertexAttrib3svARB', 0
opaque 0x56c0, 0xb5ac5, 0x3
    db 'glVertexAttrib4NbvARB', 0
opaque 0x56d9, 0xb5ade, 0x2
    db 'glVertexAttrib4NivARB', 0
opaque 0x56f1, 0xb5af6, 0x2
    db 'glVertexAttrib4NsvARB', 0
opaque 0x5709, 0xb5b0e, 0x2
    db 'glVertexAttrib4NubARB', 0
opaque 0x5721, 0xb5b26, 0x2
    db 'glVertexAttrib4NubvARB', 0
opaque 0x573a, 0xb5b3f, 0x1
    db 'glVertexAttrib4NuivARB', 0
opaque 0x5752, 0xb5b57, 0x1
    db 'glVertexAttrib4NusvARB', 0
opaque 0x576a, 0xb5b6f, 0x1
    db 'glVertexAttrib4bvARB', 0
opaque 0x5780, 0xb5b85, 0x3
    db 'glVertexAttrib4dARB', 0
    db 'glVertexAttrib4dvARB', 0
opaque 0x57ac, 0xb5bb1, 0x3
    db 'glVertexAttrib4fARB', 0
    db 'glVertexAttrib4fvARB', 0
opaque 0x57d8, 0xb5bdd, 0x3
    db 'glVertexAttrib4ivARB', 0
opaque 0x57f0, 0xb5bf5, 0x3
    db 'glVertexAttrib4sARB', 0
    db 'glVertexAttrib4svARB', 0
opaque 0x581c, 0xb5c21, 0x3
    db 'glVertexAttrib4ubvARB', 0
opaque 0x5835, 0xb5c3a, 0x2
    db 'glVertexAttrib4uivARB', 0
opaque 0x584d, 0xb5c52, 0x2
    db 'glVertexAttrib4usvARB', 0
opaque 0x5865, 0xb5c6a, 0x2
    db 'glVertexAttribPointerARB', 0
opaque 0x5880, 0xb5c85, 0x3
    db 'glEnableVertexAttribArrayARB', 0
opaque 0x58a0, 0xb5ca5, 0x3
    db 'glDisableVertexAttribArrayARB', 0
opaque 0x58c1, 0xb5cc6, 0x2
    db 'glProgramStringARB', 0
opaque 0x58d6, 0xb5cdb, 0x1
    db 'glBindProgramARB', 0
opaque 0x58e8, 0xb5ced, 0x3
    db 'glDeleteProgramsARB', 0
    db 'glGenProgramsARB', 0
opaque 0x5910, 0xb5d15, 0x3
    db 'glProgramEnvParameter4dARB', 0
opaque 0x592e, 0xb5d33, 0x1
    db 'glProgramEnvParameter4dvARB', 0
    db 'glProgramEnvParameter4fARB', 0
opaque 0x5966, 0xb5d6b, 0x1
    db 'glProgramEnvParameter4fvARB', 0
    db 'glProgramLocalParameter4dARB', 0
opaque 0x59a0, 0xb5da5, 0x3
    db 'glProgramLocalParameter4dvARB', 0
opaque 0x59c1, 0xb5dc6, 0x2
    db 'glProgramLocalParameter4fARB', 0
opaque 0x59e0, 0xb5de5, 0x3
    db 'glProgramLocalParameter4fvARB', 0
opaque 0x5a01, 0xb5e06, 0x2
    db 'glGetProgramEnvParameterdvARB', 0
opaque 0x5a21, 0xb5e26, 0x2
    db 'glGetProgramEnvParameterfvARB', 0
opaque 0x5a41, 0xb5e46, 0x2
    db 'glGetProgramLocalParameterdvARB', 0
    db 'glGetProgramLocalParameterfvARB', 0
    db 'glGetProgramivARB', 0
opaque 0x5a95, 0xb5e9a, 0x2
    db 'glGetProgramStringARB', 0
opaque 0x5aad, 0xb5eb2, 0x2
    db 'glGetVertexAttribdvARB', 0
opaque 0x5ac6, 0xb5ecb, 0x1
    db 'glGetVertexAttribfvARB', 0
opaque 0x5ade, 0xb5ee3, 0x1
    db 'glGetVertexAttribivARB', 0
opaque 0x5af6, 0xb5efb, 0x1
    db 'glGetVertexAttribPointervARB', 0
opaque 0x5b14, 0xb5f19, 0x3
    db 'glIsProgramARB', 0
opaque 0x5b26, 0xb5f2b, 0x1
    db 'glBindBufferARB', 0
    db 'glDeleteBuffersARB', 0
opaque 0x5b4a, 0xb5f4f, 0x1
    db 'glGenBuffersARB', 0
    db 'glIsBufferARB', 0
opaque 0x5b69, 0xb5f6e, 0x2
    db 'glBufferDataARB', 0
    db 'glBufferSubDataARB', 0
opaque 0x5b8e, 0xb5f93, 0x1
    db 'glGetBufferSubDataARB', 0
opaque 0x5ba5, 0xb5faa, 0x2
    db 'glMapBufferARB', 0
opaque 0x5bb6, 0xb5fbb, 0x1
    db 'glUnmapBufferARB', 0
opaque 0x5bc8, 0xb5fcd, 0x3
    db 'glGetBufferParameterivARB', 0
opaque 0x5be5, 0xb5fea, 0x2
    db 'glGetBufferPointervARB', 0
opaque 0x5bfe, 0xb6003, 0x1
    db 'glGenQueriesARB', 0
    db 'glDeleteQueriesARB', 0
opaque 0x5c22, 0xb6027, 0x1
    db 'glIsQueryARB', 0
opaque 0x5c30, 0xb6035, 0x3
    db 'glBeginQueryARB', 0
    db 'glEndQueryARB', 0
opaque 0x5c51, 0xb6056, 0x2
    db 'glGetQueryivARB', 0
    db 'glGetQueryObjectivARB', 0
opaque 0x5c79, 0xb607e, 0x2
    db 'glGetQueryObjectuivARB', 0
opaque 0x5c92, 0xb6097, 0x1
    db 'glDeleteObjectARB', 0
opaque 0x5ca5, 0xb60aa, 0x2
    db 'glGetHandleARB', 0
opaque 0x5cb6, 0xb60bb, 0x1
    db 'glDetachObjectARB', 0
opaque 0x5cc9, 0xb60ce, 0x2
    db 'glCreateShaderObjectARB', 0
    db 'glShaderSourceARB', 0
opaque 0x5cf5, 0xb60fa, 0x2
    db 'glCompileShaderARB', 0
opaque 0x5d0a, 0xb610f, 0x1
    db 'glCreateProgramObjectARB', 0
opaque 0x5d24, 0xb6129, 0x3
    db 'glAttachObjectARB', 0
opaque 0x5d39, 0xb613e, 0x2
    db 'glLinkProgramARB', 0
opaque 0x5d4c, 0xb6151, 0x3
    db 'glUseProgramObjectARB', 0
opaque 0x5d65, 0xb616a, 0x2
    db 'glValidateProgramARB', 0
opaque 0x5d7c, 0xb6181, 0x3
    db 'glUniform1fARB', 0
opaque 0x5d8e, 0xb6193, 0x1
    db 'glUniform2fARB', 0
opaque 0x5d9e, 0xb61a3, 0x1
    db 'glUniform3fARB', 0
opaque 0x5dae, 0xb61b3, 0x1
    db 'glUniform4fARB', 0
opaque 0x5dbe, 0xb61c3, 0x1
    db 'glUniform1iARB', 0
opaque 0x5dce, 0xb61d3, 0x1
    db 'glUniform2iARB', 0
opaque 0x5dde, 0xb61e3, 0x1
    db 'glUniform3iARB', 0
opaque 0x5dee, 0xb61f3, 0x1
    db 'glUniform4iARB', 0
opaque 0x5dfe, 0xb6203, 0x1
    db 'glUniform1fvARB', 0
    db 'glUniform2fvARB', 0
    db 'glUniform3fvARB', 0
    db 'glUniform4fvARB', 0
    db 'glUniform1ivARB', 0
    db 'glUniform2ivARB', 0
    db 'glUniform3ivARB', 0
    db 'glUniform4ivARB', 0
    db 'glUniformMatrix2fvARB', 0
opaque 0x5e95, 0xb629a, 0x2
    db 'glUniformMatrix3fvARB', 0
opaque 0x5ead, 0xb62b2, 0x2
    db 'glUniformMatrix4fvARB', 0
opaque 0x5ec5, 0xb62ca, 0x2
    db 'glGetObjectParameterfvARB', 0
opaque 0x5ee1, 0xb62e6, 0x2
    db 'glGetObjectParameterivARB', 0
opaque 0x5efd, 0xb6302, 0x2
    db 'glGetInfoLogARB', 0
    db 'glGetAttachedObjectsARB', 0
    db 'glGetUniformLocationARB', 0
    db 'glGetActiveUniformARB', 0
opaque 0x5f55, 0xb635a, 0x2
    db 'glGetUniformfvARB', 0
opaque 0x5f69, 0xb636e, 0x2
    db 'glGetUniformivARB', 0
opaque 0x5f7d, 0xb6382, 0x2
    db 'glGetShaderSourceARB', 0
opaque 0x5f94, 0xb6399, 0x3
    db 'glBindAttribLocationARB', 0
    db 'glGetActiveAttribARB', 0
opaque 0x5fc4, 0xb63c9, 0x3
    db 'glGetAttribLocationARB', 0
opaque 0x5fde, 0xb63e3, 0x1
    db 'glDrawBuffersARB', 0
opaque 0x5ff0, 0xb63f5, 0x3
    db 'glClampColorARB', 0
    db 'glDrawArraysInstancedARB', 0
opaque 0x601c, 0xb6421, 0x3
    db 'glDrawElementsInstancedARB', 0
opaque 0x603a, 0xb643f, 0x1
    db 'glIsRenderbuffer', 0
opaque 0x604c, 0xb6451, 0x3
    db 'glBindRenderbuffer', 0
opaque 0x6062, 0xb6467, 0x1
    db 'glDeleteRenderbuffers', 0
opaque 0x6079, 0xb647e, 0x2
    db 'glGenRenderbuffers', 0
opaque 0x608e, 0xb6493, 0x1
    db 'glRenderbufferStorage', 0
opaque 0x60a5, 0xb64aa, 0x2
    db 'glRenderbufferStorageMultisample', 0
opaque 0x60c8, 0xb64cd, 0x3
    db 'glGetRenderbufferParameteriv', 0
opaque 0x60e8, 0xb64ed, 0x3
    db 'glIsFramebuffer', 0
    db 'glBindFramebuffer', 0
opaque 0x610d, 0xb6512, 0x2
    db 'glDeleteFramebuffers', 0
opaque 0x6124, 0xb6529, 0x3
    db 'glGenFramebuffers', 0
opaque 0x6139, 0xb653e, 0x2
    db 'glCheckFramebufferStatus', 0
opaque 0x6154, 0xb6559, 0x3
    db 'glFramebufferTexture1D', 0
opaque 0x616e, 0xb6573, 0x1
    db 'glFramebufferTexture2D', 0
opaque 0x6186, 0xb658b, 0x1
    db 'glFramebufferTexture3D', 0
opaque 0x619e, 0xb65a3, 0x1
    db 'glFramebufferTextureLayer', 0
opaque 0x61b9, 0xb65be, 0x2
    db 'glFramebufferRenderbuffer', 0
opaque 0x61d5, 0xb65da, 0x2
    db 'glGetFramebufferAttachmentParameteriv', 0
opaque 0x61fd, 0xb6602, 0x2
    db 'glBlitFramebuffer', 0
opaque 0x6211, 0xb6616, 0x2
    db 'glGenerateMipmap', 0
opaque 0x6224, 0xb6629, 0x3
    db 'glProgramParameteriARB', 0
opaque 0x623e, 0xb6643, 0x1
    db 'glFramebufferTextureARB', 0
    db 'glFramebufferTextureLayerARB', 0
opaque 0x6274, 0xb6679, 0x3
    db 'glFramebufferTextureFaceARB', 0
    db 'glVertexAttribDivisorARB', 0
opaque 0x62ac, 0xb66b1, 0x3
    db 'glMapBufferRange', 0
opaque 0x62c0, 0xb66c5, 0x3
    db 'glFlushMappedBufferRange', 0
opaque 0x62dc, 0xb66e1, 0x3
    db 'glTexBufferARB', 0
opaque 0x62ee, 0xb66f3, 0x1
    db 'glBindVertexArray', 0
opaque 0x6301, 0xb6706, 0x2
    db 'glDeleteVertexArrays', 0
opaque 0x6318, 0xb671d, 0x3
    db 'glGenVertexArrays', 0
opaque 0x632d, 0xb6732, 0x2
    db 'glIsVertexArray', 0
    db 'glGetUniformIndices', 0
    db 'glGetActiveUniformsiv', 0
opaque 0x6369, 0xb676e, 0x2
    db 'glGetActiveUniformName', 0
opaque 0x6382, 0xb6787, 0x1
    db 'glGetUniformBlockIndex', 0
opaque 0x639a, 0xb679f, 0x1
    db 'glGetActiveUniformBlockiv', 0
opaque 0x63b5, 0xb67ba, 0x2
    db 'glGetActiveUniformBlockName', 0
    db 'glUniformBlockBinding', 0
opaque 0x63e9, 0xb67ee, 0x2
    db 'glCopyBufferSubData', 0
    db 'glDrawElementsBaseVertex', 0
opaque 0x6418, 0xb681d, 0x3
    db 'glDrawRangeElementsBaseVertex', 0
opaque 0x6439, 0xb683e, 0x2
    db 'glDrawElementsInstancedBaseVertex', 0
opaque 0x645d, 0xb6862, 0x2
    db 'glMultiDrawElementsBaseVertex', 0
opaque 0x647d, 0xb6882, 0x2
    db 'glProvokingVertex', 0
opaque 0x6491, 0xb6896, 0x2
    db 'glFenceSync', 0
    db 'glIsSync', 0
opaque 0x64a8, 0xb68ad, 0x3
    db 'glDeleteSync', 0
opaque 0x64b8, 0xb68bd, 0x3
    db 'glClientWaitSync', 0
opaque 0x64cc, 0xb68d1, 0x3
    db 'glWaitSync', 0
opaque 0x64da, 0xb68df, 0x1
    db 'glGetInteger64v', 0
    db 'glGetSynciv', 0
    db 'glTexImage2DMultisample', 0
    db 'glTexImage3DMultisample', 0
    db 'glGetMultisamplefv', 0
opaque 0x653a, 0xb693f, 0x1
    db 'glSampleMaski', 0
opaque 0x6549, 0xb694e, 0x2
    db 'glBlendEquationiARB', 0
    db 'glBlendEquationSeparateiARB', 0
    db 'glBlendFunciARB', 0
    db 'glBlendFuncSeparateiARB', 0
    db 'glMinSampleShadingARB', 0
opaque 0x65b9, 0xb69be, 0x2
    db 'glBindFragDataLocationIndexed', 0
opaque 0x65d9, 0xb69de, 0x2
    db 'glGetFragDataIndex', 0
opaque 0x65ee, 0xb69f3, 0x1
    db 'glGenSamplers', 0
opaque 0x65fd, 0xb6a02, 0x2
    db 'glDeleteSamplers', 0
opaque 0x6610, 0xb6a15, 0x3
    db 'glIsSampler', 0
    db 'glBindSampler', 0
opaque 0x662d, 0xb6a32, 0x2
    db 'glSamplerParameteri', 0
    db 'glSamplerParameteriv', 0
opaque 0x6658, 0xb6a5d, 0x3
    db 'glSamplerParameterf', 0
    db 'glSamplerParameterfv', 0
opaque 0x6684, 0xb6a89, 0x3
    db 'glSamplerParameterIiv', 0
opaque 0x669d, 0xb6aa2, 0x2
    db 'glSamplerParameterIuiv', 0
opaque 0x66b6, 0xb6abb, 0x1
    db 'glGetSamplerParameteriv', 0
    db 'glGetSamplerParameterIiv', 0
opaque 0x66e8, 0xb6aed, 0x3
    db 'glGetSamplerParameterfv', 0
    db 'glGetSamplerParameterIfv', 0
opaque 0x671c, 0xb6b21, 0x3
    db 'glQueryCounter', 0
opaque 0x672e, 0xb6b33, 0x1
    db 'glGetQueryObjecti64v', 0
opaque 0x6744, 0xb6b49, 0x3
    db 'glGetQueryObjectui64v', 0
opaque 0x675d, 0xb6b62, 0x2
    db 'glVertexP2ui', 0
opaque 0x676c, 0xb6b71, 0x3
    db 'glVertexP2uiv', 0
opaque 0x677d, 0xb6b82, 0x2
    db 'glVertexP3ui', 0
opaque 0x678c, 0xb6b91, 0x3
    db 'glVertexP3uiv', 0
opaque 0x679d, 0xb6ba2, 0x2
    db 'glVertexP4ui', 0
opaque 0x67ac, 0xb6bb1, 0x3
    db 'glVertexP4uiv', 0
opaque 0x67bd, 0xb6bc2, 0x2
    db 'glTexCoordP1ui', 0
opaque 0x67ce, 0xb6bd3, 0x1
    db 'glTexCoordP1uiv', 0
    db 'glTexCoordP2ui', 0
opaque 0x67ee, 0xb6bf3, 0x1
    db 'glTexCoordP2uiv', 0
    db 'glTexCoordP3ui', 0
opaque 0x680e, 0xb6c13, 0x1
    db 'glTexCoordP3uiv', 0
    db 'glTexCoordP4ui', 0
opaque 0x682e, 0xb6c33, 0x1
    db 'glTexCoordP4uiv', 0
    db 'glMultiTexCoordP1ui', 0
    db 'glMultiTexCoordP1uiv', 0
opaque 0x6868, 0xb6c6d, 0x3
    db 'glMultiTexCoordP2ui', 0
    db 'glMultiTexCoordP2uiv', 0
opaque 0x6894, 0xb6c99, 0x3
    db 'glMultiTexCoordP3ui', 0
    db 'glMultiTexCoordP3uiv', 0
opaque 0x68c0, 0xb6cc5, 0x3
    db 'glMultiTexCoordP4ui', 0
    db 'glMultiTexCoordP4uiv', 0
opaque 0x68ec, 0xb6cf1, 0x3
    db 'glNormalP3ui', 0
opaque 0x68fc, 0xb6d01, 0x3
    db 'glNormalP3uiv', 0
opaque 0x690d, 0xb6d12, 0x2
    db 'glColorP3ui', 0
    db 'glColorP3uiv', 0
opaque 0x6928, 0xb6d2d, 0x3
    db 'glColorP4ui', 0
    db 'glColorP4uiv', 0
opaque 0x6944, 0xb6d49, 0x3
    db 'glSecondaryColorP3ui', 0
opaque 0x695c, 0xb6d61, 0x3
    db 'glSecondaryColorP3uiv', 0
opaque 0x6975, 0xb6d7a, 0x2
    db 'glVertexAttribP1ui', 0
opaque 0x698a, 0xb6d8f, 0x1
    db 'glVertexAttribP1uiv', 0
    db 'glVertexAttribP2ui', 0
opaque 0x69b2, 0xb6db7, 0x1
    db 'glVertexAttribP2uiv', 0
    db 'glVertexAttribP3ui', 0
opaque 0x69da, 0xb6ddf, 0x1
    db 'glVertexAttribP3uiv', 0
    db 'glVertexAttribP4ui', 0
opaque 0x6a02, 0xb6e07, 0x1
    db 'glVertexAttribP4uiv', 0
    db 'glDrawArraysIndirect', 0
opaque 0x6a2c, 0xb6e31, 0x3
    db 'glDrawElementsIndirect', 0
opaque 0x6a46, 0xb6e4b, 0x1
    db 'glUniform1d', 0
    db 'glUniform2d', 0
    db 'glUniform3d', 0
    db 'glUniform4d', 0
    db 'glUniform1dv', 0
opaque 0x6a84, 0xb6e89, 0x3
    db 'glUniform2dv', 0
opaque 0x6a94, 0xb6e99, 0x3
    db 'glUniform3dv', 0
opaque 0x6aa4, 0xb6ea9, 0x3
    db 'glUniform4dv', 0
opaque 0x6ab4, 0xb6eb9, 0x3
    db 'glUniformMatrix2dv', 0
opaque 0x6aca, 0xb6ecf, 0x1
    db 'glUniformMatrix3dv', 0
opaque 0x6ade, 0xb6ee3, 0x1
    db 'glUniformMatrix4dv', 0
opaque 0x6af2, 0xb6ef7, 0x1
    db 'glUniformMatrix2x3dv', 0
opaque 0x6b08, 0xb6f0d, 0x3
    db 'glUniformMatrix2x4dv', 0
opaque 0x6b20, 0xb6f25, 0x3
    db 'glUniformMatrix3x2dv', 0
opaque 0x6b38, 0xb6f3d, 0x3
    db 'glUniformMatrix3x4dv', 0
opaque 0x6b50, 0xb6f55, 0x3
    db 'glUniformMatrix4x2dv', 0
opaque 0x6b68, 0xb6f6d, 0x3
    db 'glUniformMatrix4x3dv', 0
opaque 0x6b80, 0xb6f85, 0x3
    db 'glGetUniformdv', 0
opaque 0x6b92, 0xb6f97, 0x1
    db 'glProgramUniform1dEXT', 0
opaque 0x6ba9, 0xb6fae, 0x2
    db 'glProgramUniform2dEXT', 0
opaque 0x6bc1, 0xb6fc6, 0x2
    db 'glProgramUniform3dEXT', 0
opaque 0x6bd9, 0xb6fde, 0x2
    db 'glProgramUniform4dEXT', 0
opaque 0x6bf1, 0xb6ff6, 0x2
    db 'glProgramUniform1dvEXT', 0
opaque 0x6c0a, 0xb700f, 0x1
    db 'glProgramUniform2dvEXT', 0
opaque 0x6c22, 0xb7027, 0x1
    db 'glProgramUniform3dvEXT', 0
opaque 0x6c3a, 0xb703f, 0x1
    db 'glProgramUniform4dvEXT', 0
opaque 0x6c52, 0xb7057, 0x1
    db 'glProgramUniformMatrix2dvEXT', 0
opaque 0x6c70, 0xb7075, 0x3
    db 'glProgramUniformMatrix3dvEXT', 0
opaque 0x6c90, 0xb7095, 0x3
    db 'glProgramUniformMatrix4dvEXT', 0
opaque 0x6cb0, 0xb70b5, 0x3
    db 'glProgramUniformMatrix2x3dvEXT', 0
opaque 0x6cd2, 0xb70d7, 0x1
    db 'glProgramUniformMatrix2x4dvEXT', 0
opaque 0x6cf2, 0xb70f7, 0x1
    db 'glProgramUniformMatrix3x2dvEXT', 0
opaque 0x6d12, 0xb7117, 0x1
    db 'glProgramUniformMatrix3x4dvEXT', 0
opaque 0x6d32, 0xb7137, 0x1
    db 'glProgramUniformMatrix4x2dvEXT', 0
opaque 0x6d52, 0xb7157, 0x1
    db 'glProgramUniformMatrix4x3dvEXT', 0
opaque 0x6d72, 0xb7177, 0x1
    db 'glGetSubroutineUniformLocation', 0
opaque 0x6d92, 0xb7197, 0x1
    db 'glGetSubroutineIndex', 0
opaque 0x6da8, 0xb71ad, 0x3
    db 'glGetActiveSubroutineUniformiv', 0
opaque 0x6dca, 0xb71cf, 0x1
    db 'glGetActiveSubroutineUniformName', 0
opaque 0x6dec, 0xb71f1, 0x3
    db 'glGetActiveSubroutineName', 0
opaque 0x6e09, 0xb720e, 0x2
    db 'glUniformSubroutinesuiv', 0
    db 'glGetUniformSubroutineuiv', 0
opaque 0x6e3d, 0xb7242, 0x2
    db 'glGetProgramStageiv', 0
    db 'glPatchParameteri', 0
opaque 0x6e65, 0xb726a, 0x2
    db 'glPatchParameterfv', 0
opaque 0x6e7a, 0xb727f, 0x1
    db 'glBindTransformFeedback', 0
    db 'glDeleteTransformFeedbacks', 0
opaque 0x6eae, 0xb72b3, 0x1
    db 'glGenTransformFeedbacks', 0
    db 'glIsTransformFeedback', 0
opaque 0x6edd, 0xb72e2, 0x2
    db 'glPauseTransformFeedback', 0
opaque 0x6ef8, 0xb72fd, 0x3
    db 'glResumeTransformFeedback', 0
opaque 0x6f15, 0xb731a, 0x2
    db 'glDrawTransformFeedback', 0
    db 'glDrawTransformFeedbackStream', 0
opaque 0x6f4d, 0xb7352, 0x2
    db 'glBeginQueryIndexed', 0
    db 'glEndQueryIndexed', 0
opaque 0x6f75, 0xb737a, 0x2
    db 'glGetQueryIndexediv', 0
    db 'glReleaseShaderCompiler', 0
    db 'glShaderBinary', 0
opaque 0x6fb2, 0xb73b7, 0x1
    db 'glGetShaderPrecisionFormat', 0
opaque 0x6fce, 0xb73d3, 0x1
    db 'glDepthRangef', 0
opaque 0x6fdd, 0xb73e2, 0x2
    db 'glClearDepthf', 0
opaque 0x6fed, 0xb73f2, 0x2
    db 'glGetProgramBinary', 0
opaque 0x7002, 0xb7407, 0x1
    db 'glProgramBinary', 0
    db 'glUseProgramStages', 0
opaque 0x7026, 0xb742b, 0x1
    db 'glActiveShaderProgram', 0
opaque 0x703d, 0xb7442, 0x2
    db 'glCreateShaderProgramv', 0
opaque 0x7056, 0xb745b, 0x1
    db 'glBindProgramPipeline', 0
opaque 0x706d, 0xb7472, 0x2
    db 'glDeleteProgramPipelines', 0
opaque 0x7088, 0xb748d, 0x3
    db 'glGenProgramPipelines', 0
opaque 0x70a1, 0xb74a6, 0x2
    db 'glIsProgramPipeline', 0
    db 'glGetProgramPipelineiv', 0
opaque 0x70ce, 0xb74d3, 0x1
    db 'glProgramUniform1i', 0
opaque 0x70e2, 0xb74e7, 0x1
    db 'glProgramUniform1iv', 0
    db 'glProgramUniform1f', 0
opaque 0x710a, 0xb750f, 0x1
    db 'glProgramUniform1fv', 0
    db 'glProgramUniform1d', 0
opaque 0x7132, 0xb7537, 0x1
    db 'glProgramUniform1dv', 0
    db 'glProgramUniform1ui', 0
    db 'glProgramUniform1uiv', 0
opaque 0x7170, 0xb7575, 0x3
    db 'glProgramUniform2i', 0
opaque 0x7186, 0xb758b, 0x1
    db 'glProgramUniform2iv', 0
    db 'glProgramUniform2f', 0
opaque 0x71ae, 0xb75b3, 0x1
    db 'glProgramUniform2fv', 0
    db 'glProgramUniform2d', 0
opaque 0x71d6, 0xb75db, 0x1
    db 'glProgramUniform2dv', 0
    db 'glProgramUniform2ui', 0
    db 'glProgramUniform2uiv', 0
opaque 0x7214, 0xb7619, 0x3
    db 'glProgramUniform3i', 0
opaque 0x722a, 0xb762f, 0x1
    db 'glProgramUniform3iv', 0
    db 'glProgramUniform3f', 0
opaque 0x7252, 0xb7657, 0x1
    db 'glProgramUniform3fv', 0
    db 'glProgramUniform3d', 0
opaque 0x727a, 0xb767f, 0x1
    db 'glProgramUniform3dv', 0
    db 'glProgramUniform3ui', 0
    db 'glProgramUniform3uiv', 0
opaque 0x72b8, 0xb76bd, 0x3
    db 'glProgramUniform4i', 0
opaque 0x72ce, 0xb76d3, 0x1
    db 'glProgramUniform4iv', 0
    db 'glProgramUniform4f', 0
opaque 0x72f6, 0xb76fb, 0x1
    db 'glProgramUniform4fv', 0
    db 'glProgramUniform4d', 0
opaque 0x731e, 0xb7723, 0x1
    db 'glProgramUniform4dv', 0
    db 'glProgramUniform4ui', 0
    db 'glProgramUniform4uiv', 0
opaque 0x735c, 0xb7761, 0x3
    db 'glProgramUniformMatrix2fv', 0
opaque 0x7379, 0xb777e, 0x2
    db 'glProgramUniformMatrix3fv', 0
opaque 0x7395, 0xb779a, 0x2
    db 'glProgramUniformMatrix4fv', 0
opaque 0x73b1, 0xb77b6, 0x2
    db 'glProgramUniformMatrix2dv', 0
opaque 0x73cd, 0xb77d2, 0x2
    db 'glProgramUniformMatrix3dv', 0
opaque 0x73e9, 0xb77ee, 0x2
    db 'glProgramUniformMatrix4dv', 0
opaque 0x7405, 0xb780a, 0x2
    db 'glProgramUniformMatrix2x3fv', 0
    db 'glProgramUniformMatrix3x2fv', 0
    db 'glProgramUniformMatrix2x4fv', 0
    db 'glProgramUniformMatrix4x2fv', 0
    db 'glProgramUniformMatrix3x4fv', 0
    db 'glProgramUniformMatrix4x3fv', 0
    db 'glProgramUniformMatrix2x3dv', 0
    db 'glProgramUniformMatrix3x2dv', 0
    db 'glProgramUniformMatrix2x4dv', 0
    db 'glProgramUniformMatrix4x2dv', 0
    db 'glProgramUniformMatrix3x4dv', 0
    db 'glProgramUniformMatrix4x3dv', 0
    db 'glValidateProgramPipeline', 0
opaque 0x7571, 0xb7976, 0x2
    db 'glGetProgramPipelineInfoLog', 0
    db 'glVertexAttribL1d', 0
opaque 0x75a1, 0xb79a6, 0x2
    db 'glVertexAttribL2d', 0
opaque 0x75b5, 0xb79ba, 0x2
    db 'glVertexAttribL3d', 0
opaque 0x75c9, 0xb79ce, 0x2
    db 'glVertexAttribL4d', 0
opaque 0x75dd, 0xb79e2, 0x2
    db 'glVertexAttribL1dv', 0
opaque 0x75f2, 0xb79f7, 0x1
    db 'glVertexAttribL2dv', 0
opaque 0x7606, 0xb7a0b, 0x1
    db 'glVertexAttribL3dv', 0
opaque 0x761a, 0xb7a1f, 0x1
    db 'glVertexAttribL4dv', 0
opaque 0x762e, 0xb7a33, 0x1
    db 'glVertexAttribLPointer', 0
opaque 0x7646, 0xb7a4b, 0x1
    db 'glGetVertexAttribLdv', 0
opaque 0x765c, 0xb7a61, 0x3
    db 'glVertexArrayVertexAttribLOffsetEXT', 0
    db 'glViewportArrayv', 0
opaque 0x7694, 0xb7a99, 0x3
    db 'glViewportIndexedf', 0
opaque 0x76aa, 0xb7aaf, 0x1
    db 'glViewportIndexedfv', 0
    db 'glScissorArrayv', 0
    db 'glScissorIndexed', 0
opaque 0x76e0, 0xb7ae5, 0x3
    db 'glScissorIndexedv', 0
opaque 0x76f5, 0xb7afa, 0x2
    db 'glDepthRangeArrayv', 0
opaque 0x770a, 0xb7b0f, 0x1
    db 'glDepthRangeIndexed', 0
    db 'glGetFloati_v', 0
opaque 0x772d, 0xb7b32, 0x2
    db 'glGetDoublei_v', 0
opaque 0x773e, 0xb7b43, 0x1
    db 'glDebugMessageControlARB', 0
opaque 0x7758, 0xb7b5d, 0x3
    db 'glDebugMessageInsertARB', 0
    db 'glDebugMessageCallbackARB', 0
opaque 0x778d, 0xb7b92, 0x2
    db 'glGetDebugMessageLogARB', 0
    db 'glGetGraphicsResetStatusARB', 0
    db 'glGetnMapdvARB', 0
opaque 0x77d2, 0xb7bd7, 0x1
    db 'glGetnMapfvARB', 0
opaque 0x77e2, 0xb7be7, 0x1
    db 'glGetnMapivARB', 0
opaque 0x77f2, 0xb7bf7, 0x1
    db 'glGetnPixelMapfvARB', 0
    db 'glGetnPixelMapuivARB', 0
opaque 0x781c, 0xb7c21, 0x3
    db 'glGetnPixelMapusvARB', 0
opaque 0x7834, 0xb7c39, 0x3
    db 'glGetnPolygonStippleARB', 0
    db 'glGetnColorTableARB', 0
    db 'glGetnConvolutionFilterARB', 0
opaque 0x787e, 0xb7c83, 0x1
    db 'glGetnSeparableFilterARB', 0
opaque 0x7898, 0xb7c9d, 0x3
    db 'glGetnHistogramARB', 0
opaque 0x78ae, 0xb7cb3, 0x1
    db 'glGetnMinmaxARB', 0
    db 'glGetnTexImageARB', 0
opaque 0x78d1, 0xb7cd6, 0x2
    db 'glReadnPixelsARB', 0
opaque 0x78e4, 0xb7ce9, 0x3
    db 'glGetnCompressedTexImageARB', 0
    db 'glGetnUniformfvARB', 0
opaque 0x7916, 0xb7d1b, 0x1
    db 'glGetnUniformivARB', 0
opaque 0x792a, 0xb7d2f, 0x1
    db 'glGetnUniformuivARB', 0
    db 'glGetnUniformdvARB', 0
opaque 0x7952, 0xb7d57, 0x1
    db 'glSamplePassARB', 0
    db 'glArrayElementArrayEXT', 0
opaque 0x797a, 0xb7d7f, 0x1
    db 'glAddSwapHintRectWIN', 0
opaque 0x7990, 0xb7d95, 0x3
    db 'glBlendColorEXT', 0
    db 'glPolygonOffsetEXT', 0
opaque 0x79b6, 0xb7dbb, 0x1
    db 'glTexImage3DEXT', 0
    db 'glTexSubImage1DEXT', 0
opaque 0x79da, 0xb7ddf, 0x1
    db 'glTexSubImage2DEXT', 0
opaque 0x79ee, 0xb7df3, 0x1
    db 'glTexSubImage3DEXT', 0
opaque 0x7a02, 0xb7e07, 0x1
    db 'glCopyTexImage1DEXT', 0
    db 'glCopyTexImage2DEXT', 0
    db 'glCopyTexSubImage1DEXT', 0
opaque 0x7a42, 0xb7e47, 0x1
    db 'glCopyTexSubImage2DEXT', 0
opaque 0x7a5a, 0xb7e5f, 0x1
    db 'glCopyTexSubImage3DEXT', 0
opaque 0x7a72, 0xb7e77, 0x1
    db 'glGenTexturesEXT', 0
opaque 0x7a84, 0xb7e89, 0x3
    db 'glDeleteTexturesEXT', 0
    db 'glBindTextureEXT', 0
opaque 0x7aac, 0xb7eb1, 0x3
    db 'glPrioritizeTexturesEXT', 0
    db 'glAreTexturesResidentEXT', 0
opaque 0x7ae0, 0xb7ee5, 0x3
    db 'glIsTextureEXT', 0
opaque 0x7af2, 0xb7ef7, 0x1
    db 'glSampleMaskSGIS', 0
opaque 0x7b04, 0xb7f09, 0x3
    db 'glSamplePatternSGIS', 0
    db 'glBlendEquationEXT', 0
opaque 0x7b2e, 0xb7f33, 0x1
    db 'glColorTableEXT', 0
    db 'glColorSubTableEXT', 0
opaque 0x7b52, 0xb7f57, 0x1
    db 'glGetColorTableEXT', 0
opaque 0x7b66, 0xb7f6b, 0x1
    db 'glGetColorTableParameterivEXT', 0
opaque 0x7b85, 0xb7f8a, 0x2
    db 'glGetColorTableParameterfvEXT', 0
opaque 0x7ba5, 0xb7faa, 0x2
    db 'glIndexMaterialEXT', 0
opaque 0x7bba, 0xb7fbf, 0x1
    db 'glIndexFuncEXT', 0
opaque 0x7bca, 0xb7fcf, 0x1
    db 'glLockArraysEXT', 0
    db 'glUnlockArraysEXT', 0
opaque 0x7bed, 0xb7ff2, 0x2
    db 'glDrawRangeElementsEXT', 0
opaque 0x7c06, 0xb800b, 0x1
    db 'glSecondaryColor3bEXT', 0
opaque 0x7c1d, 0xb8022, 0x2
    db 'glSecondaryColor3bvEXT', 0
opaque 0x7c36, 0xb803b, 0x1
    db 'glSecondaryColor3dEXT', 0
opaque 0x7c4d, 0xb8052, 0x2
    db 'glSecondaryColor3dvEXT', 0
opaque 0x7c66, 0xb806b, 0x1
    db 'glSecondaryColor3fEXT', 0
opaque 0x7c7d, 0xb8082, 0x2
    db 'glSecondaryColor3fvEXT', 0
opaque 0x7c96, 0xb809b, 0x1
    db 'glSecondaryColor3iEXT', 0
opaque 0x7cad, 0xb80b2, 0x2
    db 'glSecondaryColor3ivEXT', 0
opaque 0x7cc6, 0xb80cb, 0x1
    db 'glSecondaryColor3sEXT', 0
opaque 0x7cdd, 0xb80e2, 0x2
    db 'glSecondaryColor3svEXT', 0
opaque 0x7cf6, 0xb80fb, 0x1
    db 'glSecondaryColor3ubEXT', 0
opaque 0x7d0e, 0xb8113, 0x1
    db 'glSecondaryColor3ubvEXT', 0
    db 'glSecondaryColor3uiEXT', 0
opaque 0x7d3e, 0xb8143, 0x1
    db 'glSecondaryColor3uivEXT', 0
    db 'glSecondaryColor3usEXT', 0
opaque 0x7d6e, 0xb8173, 0x1
    db 'glSecondaryColor3usvEXT', 0
    db 'glSecondaryColorPointerEXT', 0
opaque 0x7da2, 0xb81a7, 0x1
    db 'glMultiDrawArraysEXT', 0
opaque 0x7db8, 0xb81bd, 0x3
    db 'glMultiDrawElementsEXT', 0
opaque 0x7dd2, 0xb81d7, 0x1
    db 'glFogCoordfEXT', 0
opaque 0x7de2, 0xb81e7, 0x1
    db 'glFogCoordfvEXT', 0
    db 'glFogCoorddEXT', 0
opaque 0x7e02, 0xb8207, 0x1
    db 'glFogCoorddvEXT', 0
    db 'glFogCoordPointerEXT', 0
opaque 0x7e28, 0xb822d, 0x3
    db 'glBlendFuncSeparateEXT', 0
opaque 0x7e42, 0xb8247, 0x1
    db 'glFlushVertexArrayRangeNV', 0
opaque 0x7e5d, 0xb8262, 0x2
    db 'glVertexArrayRangeNV', 0
opaque 0x7e74, 0xb8279, 0x3
    db 'wglAllocateMemoryNV', 0
    db 'wglFreeMemoryNV', 0
    db 'glCombinerParameterfvNV', 0
    db 'glCombinerParameterfNV', 0
opaque 0x7eca, 0xb82cf, 0x1
    db 'glCombinerParameterivNV', 0
    db 'glCombinerParameteriNV', 0
opaque 0x7efa, 0xb82ff, 0x1
    db 'glCombinerInputNV', 0
opaque 0x7f0d, 0xb8312, 0x2
    db 'glCombinerOutputNV', 0
opaque 0x7f22, 0xb8327, 0x1
    db 'glFinalCombinerInputNV', 0
opaque 0x7f3a, 0xb833f, 0x1
    db 'glGetCombinerInputParameterfvNV', 0
    db 'glGetCombinerInputParameterivNV', 0
    db 'glGetCombinerOutputParameterfvNV', 0
opaque 0x7f9c, 0xb83a1, 0x3
    db 'glGetCombinerOutputParameterivNV', 0
opaque 0x7fc0, 0xb83c5, 0x3
    db 'glGetFinalCombinerInputParameterfvNV', 0
opaque 0x7fe8, 0xb83ed, 0x3
    db 'glGetFinalCombinerInputParameterivNV', 0
opaque 0x8010, 0xb8415, 0x3
    db 'glResizeBuffersMESA', 0
    db 'glTbufferMask3DFX', 0
opaque 0x8039, 0xb843e, 0x2
    db 'glSampleMaskEXT', 0
    db 'glSamplePatternEXT', 0
opaque 0x805e, 0xb8463, 0x1
    db 'glTextureColorMaskSGIS', 0
opaque 0x8076, 0xb847b, 0x1
    db 'glGenFencesNV', 0
opaque 0x8085, 0xb848a, 0x2
    db 'glDeleteFencesNV', 0
opaque 0x8098, 0xb849d, 0x3
    db 'glSetFenceNV', 0
opaque 0x80a8, 0xb84ad, 0x3
    db 'glTestFenceNV', 0
opaque 0x80b9, 0xb84be, 0x2
    db 'glFinishFenceNV', 0
    db 'glIsFenceNV', 0
    db 'glGetFenceivNV', 0
opaque 0x80e6, 0xb84eb, 0x1
    db 'glRenderbufferStorageMultisampleCoverageNV', 0
opaque 0x8112, 0xb8517, 0x1
    db 'glAreProgramsResidentNV', 0
    db 'glBindProgramNV', 0
    db 'glDeleteProgramsNV', 0
opaque 0x814e, 0xb8553, 0x1
    db 'glExecuteProgramNV', 0
opaque 0x8162, 0xb8567, 0x1
    db 'glGenProgramsNV', 0
    db 'glGetProgramParameterdvNV', 0
opaque 0x818d, 0xb8592, 0x2
    db 'glGetProgramParameterfvNV', 0
opaque 0x81a9, 0xb85ae, 0x2
    db 'glGetProgramivNV', 0
opaque 0x81bc, 0xb85c1, 0x3
    db 'glGetProgramStringNV', 0
opaque 0x81d4, 0xb85d9, 0x3
    db 'glGetTrackMatrixivNV', 0
opaque 0x81ec, 0xb85f1, 0x3
    db 'glGetVertexAttribdvNV', 0
opaque 0x8205, 0xb860a, 0x2
    db 'glGetVertexAttribfvNV', 0
opaque 0x821d, 0xb8622, 0x2
    db 'glGetVertexAttribivNV', 0
opaque 0x8235, 0xb863a, 0x2
    db 'glGetVertexAttribPointervNV', 0
    db 'glIsProgramNV', 0
opaque 0x8261, 0xb8666, 0x2
    db 'glLoadProgramNV', 0
    db 'glProgramParameter4dNV', 0
opaque 0x828a, 0xb868f, 0x1
    db 'glProgramParameter4dvNV', 0
    db 'glProgramParameter4fNV', 0
opaque 0x82ba, 0xb86bf, 0x1
    db 'glProgramParameter4fvNV', 0
    db 'glProgramParameters4dvNV', 0
opaque 0x82ec, 0xb86f1, 0x3
    db 'glProgramParameters4fvNV', 0
opaque 0x8308, 0xb870d, 0x3
    db 'glRequestResidentProgramsNV', 0
    db 'glTrackMatrixNV', 0
    db 'glVertexAttribPointerNV', 0
    db 'glVertexAttrib1dNV', 0
opaque 0x8362, 0xb8767, 0x1
    db 'glVertexAttrib1dvNV', 0
    db 'glVertexAttrib1fNV', 0
opaque 0x838a, 0xb878f, 0x1
    db 'glVertexAttrib1fvNV', 0
    db 'glVertexAttrib1sNV', 0
opaque 0x83b2, 0xb87b7, 0x1
    db 'glVertexAttrib1svNV', 0
    db 'glVertexAttrib2dNV', 0
opaque 0x83da, 0xb87df, 0x1
    db 'glVertexAttrib2dvNV', 0
    db 'glVertexAttrib2fNV', 0
opaque 0x8402, 0xb8807, 0x1
    db 'glVertexAttrib2fvNV', 0
    db 'glVertexAttrib2sNV', 0
opaque 0x842a, 0xb882f, 0x1
    db 'glVertexAttrib2svNV', 0
    db 'glVertexAttrib3dNV', 0
opaque 0x8452, 0xb8857, 0x1
    db 'glVertexAttrib3dvNV', 0
    db 'glVertexAttrib3fNV', 0
opaque 0x847a, 0xb887f, 0x1
    db 'glVertexAttrib3fvNV', 0
    db 'glVertexAttrib3sNV', 0
opaque 0x84a2, 0xb88a7, 0x1
    db 'glVertexAttrib3svNV', 0
    db 'glVertexAttrib4dNV', 0
opaque 0x84ca, 0xb88cf, 0x1
    db 'glVertexAttrib4dvNV', 0
    db 'glVertexAttrib4fNV', 0
opaque 0x84f2, 0xb88f7, 0x1
    db 'glVertexAttrib4fvNV', 0
    db 'glVertexAttrib4sNV', 0
opaque 0x851a, 0xb891f, 0x1
    db 'glVertexAttrib4svNV', 0
    db 'glVertexAttrib4ubvNV', 0
opaque 0x8544, 0xb8949, 0x3
    db 'glVertexAttribs1dvNV', 0
opaque 0x855c, 0xb8961, 0x3
    db 'glVertexAttribs1fvNV', 0
opaque 0x8574, 0xb8979, 0x3
    db 'glVertexAttribs1svNV', 0
opaque 0x858c, 0xb8991, 0x3
    db 'glVertexAttribs2dvNV', 0
opaque 0x85a4, 0xb89a9, 0x3
    db 'glVertexAttribs2fvNV', 0
opaque 0x85bc, 0xb89c1, 0x3
    db 'glVertexAttribs2svNV', 0
opaque 0x85d4, 0xb89d9, 0x3
    db 'glVertexAttribs3dvNV', 0
opaque 0x85ec, 0xb89f1, 0x3
    db 'glVertexAttribs3fvNV', 0
opaque 0x8604, 0xb8a09, 0x3
    db 'glVertexAttribs3svNV', 0
opaque 0x861c, 0xb8a21, 0x3
    db 'glVertexAttribs4dvNV', 0
opaque 0x8634, 0xb8a39, 0x3
    db 'glVertexAttribs4fvNV', 0
opaque 0x864c, 0xb8a51, 0x3
    db 'glVertexAttribs4svNV', 0
opaque 0x8664, 0xb8a69, 0x3
    db 'glVertexAttribs4ubvN', 0
opaque 0x867c, 0xb8a81, 0x3
    db 'glGenOcclusionQueriesNV', 0
    db 'glDeleteOcclusionQueriesNV', 0
opaque 0x86b2, 0xb8ab7, 0x1
    db 'glIsOcclusionQueryNV', 0
opaque 0x86c8, 0xb8acd, 0x3
    db 'glBeginOcclusionQueryNV', 0
    db 'glEndOcclusionQueryNV', 0
opaque 0x86f9, 0xb8afe, 0x2
    db 'glGetOcclusionQueryivNV', 0
    db 'glGetOcclusionQueryuivNV', 0
opaque 0x872c, 0xb8b31, 0x3
    db 'glPointParameteriNV', 0
    db 'glPointParameterivNV', 0
opaque 0x8758, 0xb8b5d, 0x3
    db 'glActiveStencilFaceEXT', 0
opaque 0x8772, 0xb8b77, 0x1
    db 'glDrawBuffersATI', 0
opaque 0x8784, 0xb8b89, 0x3
    db 'glPrimitiveRestartNV', 0
opaque 0x879c, 0xb8ba1, 0x3
    db 'glPrimitiveRestartIndexNV', 0
opaque 0x87b9, 0xb8bbe, 0x2
    db 'glDepthBoundsEXT', 0
opaque 0x87cc, 0xb8bd1, 0x3
    db 'glBlendEquationSeparateEXT', 0
opaque 0x87ea, 0xb8bef, 0x1
    db 'glIsRenderbufferEXT', 0
    db 'glBindRenderbufferEXT', 0
opaque 0x8815, 0xb8c1a, 0x2
    db 'glDeleteRenderbuffersEXT', 0
opaque 0x8830, 0xb8c35, 0x3
    db 'glGenRenderbuffersEXT', 0
opaque 0x8849, 0xb8c4e, 0x2
    db 'glRenderbufferStorageEXT', 0
opaque 0x8864, 0xb8c69, 0x3
    db 'glGetRenderbufferParameterivEXT', 0
    db 'glIsFramebufferEXT', 0
opaque 0x889a, 0xb8c9f, 0x1
    db 'glBindFramebufferEXT', 0
opaque 0x88b0, 0xb8cb5, 0x3
    db 'glDeleteFramebuffersEXT', 0
    db 'glGenFramebuffersEXT', 0
opaque 0x88e0, 0xb8ce5, 0x3
    db 'glCheckFramebufferStatusEXT', 0
    db 'glFramebufferTexture1DEXT', 0
opaque 0x8919, 0xb8d1e, 0x2
    db 'glFramebufferTexture2DEXT', 0
opaque 0x8935, 0xb8d3a, 0x2
    db 'glFramebufferTexture3DEXT', 0
opaque 0x8951, 0xb8d56, 0x2
    db 'glFramebufferRenderbufferEXT', 0
opaque 0x8970, 0xb8d75, 0x3
    db 'glGetFramebufferAttachmentParameterivEXT', 0
opaque 0x899c, 0xb8da1, 0x3
    db 'glGenerateMipmapEXT', 0
    db 'glStringMarkerGREMEDY', 0
opaque 0x89c9, 0xb8dce, 0x2
    db 'glStencilClearTagEXT', 0
opaque 0x89e0, 0xb8de5, 0x3
    db 'glBlitFramebufferEXT', 0
opaque 0x89f8, 0xb8dfd, 0x3
    db 'glRenderbufferStorageMultisampleEXT', 0
    db 'glGetQueryObjecti64vEXT', 0
    db 'glGetQueryObjectui64vEXT', 0
opaque 0x8a50, 0xb8e55, 0x3
    db 'glProgramEnvParameters4fvEXT', 0
opaque 0x8a70, 0xb8e75, 0x3
    db 'glProgramLocalParameters4fvEXT', 0
opaque 0x8a92, 0xb8e97, 0x1
    db 'glProgramVertexLimitNV', 0
opaque 0x8aaa, 0xb8eaf, 0x1
    db 'glProgramParameteriEXT', 0
opaque 0x8ac2, 0xb8ec7, 0x1
    db 'glFramebufferTextureEXT', 0
    db 'glFramebufferTextureLayerEXT', 0
opaque 0x8af8, 0xb8efd, 0x3
    db 'glFramebufferTextureFaceEXT', 0
    db 'glVertexAttribI1iEXT', 0
opaque 0x8b2c, 0xb8f31, 0x3
    db 'glVertexAttribI2iEXT', 0
opaque 0x8b44, 0xb8f49, 0x3
    db 'glVertexAttribI3iEXT', 0
opaque 0x8b5c, 0xb8f61, 0x3
    db 'glVertexAttribI4iEXT', 0
opaque 0x8b74, 0xb8f79, 0x3
    db 'glVertexAttribI1uiEXT', 0
opaque 0x8b8d, 0xb8f92, 0x2
    db 'glVertexAttribI2uiEXT', 0
opaque 0x8ba5, 0xb8faa, 0x2
    db 'glVertexAttribI3uiEXT', 0
opaque 0x8bbd, 0xb8fc2, 0x2
    db 'glVertexAttribI4uiEXT', 0
opaque 0x8bd5, 0xb8fda, 0x2
    db 'glVertexAttribI1ivEXT', 0
opaque 0x8bed, 0xb8ff2, 0x2
    db 'glVertexAttribI2ivEXT', 0
opaque 0x8c05, 0xb900a, 0x2
    db 'glVertexAttribI3ivEXT', 0
opaque 0x8c1d, 0xb9022, 0x2
    db 'glVertexAttribI4ivEXT', 0
opaque 0x8c35, 0xb903a, 0x2
    db 'glVertexAttribI1uivEXT', 0
opaque 0x8c4e, 0xb9053, 0x1
    db 'glVertexAttribI2uivEXT', 0
opaque 0x8c66, 0xb906b, 0x1
    db 'glVertexAttribI3uivEXT', 0
opaque 0x8c7e, 0xb9083, 0x1
    db 'glVertexAttribI4uivEXT', 0
opaque 0x8c96, 0xb909b, 0x1
    db 'glVertexAttribI4bvEXT', 0
opaque 0x8cad, 0xb90b2, 0x2
    db 'glVertexAttribI4svEXT', 0
opaque 0x8cc5, 0xb90ca, 0x2
    db 'glVertexAttribI4ubvEXT', 0
opaque 0x8cde, 0xb90e3, 0x1
    db 'glVertexAttribI4usvEXT', 0
opaque 0x8cf6, 0xb90fb, 0x1
    db 'glVertexAttribIPointerEXT', 0
opaque 0x8d11, 0xb9116, 0x2
    db 'glGetVertexAttribIivEXT', 0
    db 'glGetVertexAttribIuivEXT', 0
opaque 0x8d44, 0xb9149, 0x3
    db 'glUniform1uiEXT', 0
    db 'glUniform2uiEXT', 0
    db 'glUniform3uiEXT', 0
    db 'glUniform4uiEXT', 0
    db 'glUniform1uivEXT', 0
opaque 0x8d98, 0xb919d, 0x3
    db 'glUniform2uivEXT', 0
opaque 0x8dac, 0xb91b1, 0x3
    db 'glUniform3uivEXT', 0
opaque 0x8dc0, 0xb91c5, 0x3
    db 'glUniform4uivEXT', 0
opaque 0x8dd4, 0xb91d9, 0x3
    db 'glGetUniformuivEXT', 0
opaque 0x8dea, 0xb91ef, 0x1
    db 'glBindFragDataLocationEXT', 0
opaque 0x8e05, 0xb920a, 0x2
    db 'glGetFragDataLocationEXT', 0
opaque 0x8e20, 0xb9225, 0x3
    db 'glDrawArraysInstancedEXT', 0
opaque 0x8e3c, 0xb9241, 0x3
    db 'glDrawElementsInstancedEXT', 0
opaque 0x8e5a, 0xb925f, 0x1
    db 'glTexBufferEXT', 0
opaque 0x8e6a, 0xb926f, 0x1
    db 'glColorMaskIndexedEXT', 0
opaque 0x8e81, 0xb9286, 0x2
    db 'glGetBooleanIndexedvEXT', 0
    db 'glGetIntegerIndexedvEXT', 0
    db 'glEnableIndexedEXT', 0
opaque 0x8ec6, 0xb92cb, 0x1
    db 'glDisableIndexedEXT', 0
    db 'glIsEnabledIndexedEXT', 0
opaque 0x8ef1, 0xb92f6, 0x2
    db 'glBindBufferRangeNV', 0
    db 'glBindBufferOffsetNV', 0
opaque 0x8f1c, 0xb9321, 0x3
    db 'glBindBufferBaseNV', 0
opaque 0x8f32, 0xb9337, 0x1
    db 'glTransformFeedbackAttribsNV', 0
opaque 0x8f50, 0xb9355, 0x3
    db 'glTransformFeedbackVaryingsNV', 0
opaque 0x8f71, 0xb9376, 0x2
    db 'glBeginTransformFeedbackNV', 0
opaque 0x8f8e, 0xb9393, 0x1
    db 'glEndTransformFeedbackNV', 0
opaque 0x8fa8, 0xb93ad, 0x3
    db 'glGetVaryingLocationNV', 0
opaque 0x8fc2, 0xb93c7, 0x1
    db 'glGetActiveVaryingNV', 0
opaque 0x8fd8, 0xb93dd, 0x3
    db 'glActiveVaryingNV', 0
opaque 0x8fed, 0xb93f2, 0x2
    db 'glGetTransformFeedbackVaryingNV', 0
    db 'glUniformBufferEXT', 0
opaque 0x9022, 0xb9427, 0x1
    db 'glGetUniformBufferSizeEXT', 0
opaque 0x903d, 0xb9442, 0x2
    db 'glGetUniformOffsetEXT', 0
opaque 0x9055, 0xb945a, 0x2
    db 'glClearColorIiEXT', 0
opaque 0x9069, 0xb946e, 0x2
    db 'glClearColorIuiEXT', 0
opaque 0x907e, 0xb9483, 0x1
    db 'glTexParameterIivEXT', 0
opaque 0x9094, 0xb9499, 0x3
    db 'glTexParameterIuivEXT', 0
opaque 0x90ad, 0xb94b2, 0x2
    db 'glGetTexParameterIivEXT', 0
    db 'glGetTexParameterIuivEXT', 0
opaque 0x90e0, 0xb94e5, 0x3
    db 'glFrameTerminatorGREMEDY', 0
opaque 0x90fc, 0xb9501, 0x3
    db 'glBeginConditionalRenderNV', 0
opaque 0x911a, 0xb951f, 0x1
    db 'glEndConditionalRenderNV', 0
opaque 0x9134, 0xb9539, 0x3
    db 'glBindBufferRangeEXT', 0
opaque 0x914c, 0xb9551, 0x3
    db 'glBindBufferOffsetEXT', 0
opaque 0x9165, 0xb956a, 0x2
    db 'glBindBufferBaseEXT', 0
    db 'glBeginTransformFeedbackEXT', 0
    db 'glEndTransformFeedbackEXT', 0
opaque 0x91b1, 0xb95b6, 0x2
    db 'glTransformFeedbackVaryingsEXT', 0
opaque 0x91d2, 0xb95d7, 0x1
    db 'glGetTransformFeedbackVaryingEXT', 0
opaque 0x91f4, 0xb95f9, 0x3
    db 'glTessellationFactorAMD', 0
    db 'glTessellationModeAMD', 0
opaque 0x9225, 0xb962a, 0x2
    db 'glCopyImageSubDataNV', 0
opaque 0x923c, 0xb9641, 0x3
    db 'glMakeBufferResidentNV', 0
opaque 0x9256, 0xb965b, 0x1
    db 'glMakeBufferNonResidentNV', 0
opaque 0x9271, 0xb9676, 0x2
    db 'glIsBufferResidentNV', 0
opaque 0x9288, 0xb968d, 0x3
    db 'glMakeNamedBufferResidentNV', 0
    db 'glMakeNamedBufferNonResidentNV', 0
opaque 0x92c6, 0xb96cb, 0x1
    db 'glIsNamedBufferResidentNV', 0
opaque 0x92e1, 0xb96e6, 0x2
    db 'glGetBufferParameterui64vNV', 0
    db 'glGetNamedBufferParameterui64vNV', 0
opaque 0x9320, 0xb9725, 0x3
    db 'glGetIntegerui64vNV', 0
    db 'glUniformui64NV', 0
    db 'glUniformui64vNV', 0
opaque 0x9358, 0xb975d, 0x3
    db 'glGetUniformui64vNV', 0
    db 'glProgramUniformui64NV', 0
opaque 0x9386, 0xb978b, 0x1
    db 'glProgramUniformui64vNV', 0
    db 'glBufferAddressRangeNV', 0
opaque 0x93b6, 0xb97bb, 0x1
    db 'glVertexFormatNV', 0
opaque 0x93c8, 0xb97cd, 0x3
    db 'glNormalFormatNV', 0
opaque 0x93dc, 0xb97e1, 0x3
    db 'glColorFormatNV', 0
    db 'glIndexFormatNV', 0
    db 'glTexCoordFormatNV', 0
opaque 0x9412, 0xb9817, 0x1
    db 'glEdgeFlagFormatNV', 0
opaque 0x9426, 0xb982b, 0x1
    db 'glSecondaryColorFormatNV', 0
opaque 0x9440, 0xb9845, 0x3
    db 'glFogCoordFormatNV', 0
opaque 0x9456, 0xb985b, 0x1
    db 'glVertexAttribFormatNV', 0
opaque 0x946e, 0xb9873, 0x1
    db 'glVertexAttribIFormatNV', 0
    db 'glGetIntegerui64i_vNV', 0
opaque 0x949d, 0xb98a2, 0x2
c3_at 0x949f, 5, mov eax, strict dword 0x4ba62c ; VA=004BA4A4
c3_at 0x94a4, 5, call near 0x4b02fc ; VA=004BA4A9
c3_at 0x94a9, 5, mov dword [dword 0x902104], eax ; VA=004BA4AE
c3_at 0x94ae, 5, mov eax, strict dword 0x4ba648 ; VA=004BA4B3
c3_at 0x94b3, 5, call near 0x4b02fc ; VA=004BA4B8
c3_at 0x94b8, 5, mov dword [dword 0x902108], eax ; VA=004BA4BD
c3_at 0x94bd, 5, mov eax, strict dword 0x4ba664 ; VA=004BA4C2
c3_at 0x94c2, 5, call near 0x4b02fc ; VA=004BA4C7
c3_at 0x94c7, 5, mov dword [dword 0x90210c], eax ; VA=004BA4CC
c3_at 0x94cc, 5, mov eax, strict dword 0x4ba67c ; VA=004BA4D1
c3_at 0x94d1, 5, call near 0x4b02fc ; VA=004BA4D6
c3_at 0x94d6, 5, mov dword [dword 0x902110], eax ; VA=004BA4DB
c3_at 0x94db, 5, mov eax, strict dword 0x4ba698 ; VA=004BA4E0
c3_at 0x94e0, 5, call near 0x4b02fc ; VA=004BA4E5
c3_at 0x94e5, 5, mov dword [dword 0x902114], eax ; VA=004BA4EA
c3_at 0x94ea, 5, mov eax, strict dword 0x4ba6b4 ; VA=004BA4EF
c3_at 0x94ef, 5, call near 0x4b02fc ; VA=004BA4F4
c3_at 0x94f4, 5, mov dword [dword 0x902118], eax ; VA=004BA4F9
c3_at 0x94f9, 5, mov eax, strict dword 0x4ba6d4 ; VA=004BA4FE
c3_at 0x94fe, 5, call near 0x4b02fc ; VA=004BA503
c3_at 0x9503, 5, mov dword [dword 0x90211c], eax ; VA=004BA508
c3_at 0x9508, 5, mov eax, strict dword 0x4ba6f4 ; VA=004BA50D
c3_at 0x950d, 5, call near 0x4b02fc ; VA=004BA512
c3_at 0x9512, 5, mov dword [dword 0x902120], eax ; VA=004BA517
c3_at 0x9517, 5, mov eax, strict dword 0x4ba70c ; VA=004BA51C
c3_at 0x951c, 5, call near 0x4b02fc ; VA=004BA521
c3_at 0x9521, 5, mov dword [dword 0x902124], eax ; VA=004BA526
c3_at 0x9526, 5, mov eax, strict dword 0x4ba728 ; VA=004BA52B
c3_at 0x952b, 5, call near 0x4b02fc ; VA=004BA530
c3_at 0x9530, 5, mov dword [dword 0x902128], eax ; VA=004BA535
c3_at 0x9535, 5, mov eax, strict dword 0x4ba740 ; VA=004BA53A
c3_at 0x953a, 5, call near 0x4b02fc ; VA=004BA53F
c3_at 0x953f, 5, mov dword [dword 0x90212c], eax ; VA=004BA544
c3_at 0x9544, 5, mov eax, strict dword 0x4ba754 ; VA=004BA549
c3_at 0x9549, 5, call near 0x4b02fc ; VA=004BA54E
c3_at 0x954e, 5, mov dword [dword 0x902130], eax ; VA=004BA553
c3_at 0x9553, 5, mov eax, strict dword 0x4ba768 ; VA=004BA558
c3_at 0x9558, 5, call near 0x4b02fc ; VA=004BA55D
c3_at 0x955d, 5, mov dword [dword 0x902134], eax ; VA=004BA562
c3_at 0x9562, 5, mov eax, strict dword 0x4ba780 ; VA=004BA567
c3_at 0x9567, 5, call near 0x4b02fc ; VA=004BA56C
c3_at 0x956c, 5, mov dword [dword 0x902138], eax ; VA=004BA571
c3_at 0x9571, 5, mov eax, strict dword 0x4ba798 ; VA=004BA576
c3_at 0x9576, 5, call near 0x4b02fc ; VA=004BA57B
c3_at 0x957b, 5, mov dword [dword 0x90213c], eax ; VA=004BA580
c3_at 0x9580, 5, mov eax, strict dword 0x4ba7ac ; VA=004BA585
c3_at 0x9585, 5, call near 0x4b02fc ; VA=004BA58A
c3_at 0x958a, 5, mov dword [dword 0x902140], eax ; VA=004BA58F
c3_at 0x958f, 5, mov eax, strict dword 0x4ba7c0 ; VA=004BA594
c3_at 0x9594, 5, call near 0x4b02fc ; VA=004BA599
c3_at 0x9599, 5, mov dword [dword 0x902144], eax ; VA=004BA59E
c3_at 0x959e, 5, mov eax, strict dword 0x4ba7d8 ; VA=004BA5A3
c3_at 0x95a3, 5, call near 0x4b02fc ; VA=004BA5A8
c3_at 0x95a8, 5, mov dword [dword 0x902148], eax ; VA=004BA5AD
c3_at 0x95ad, 5, mov eax, strict dword 0x4ba7f0 ; VA=004BA5B2
c3_at 0x95b2, 5, call near 0x4b02fc ; VA=004BA5B7
c3_at 0x95b7, 5, mov dword [dword 0x90214c], eax ; VA=004BA5BC
c3_at 0x95bc, 5, mov eax, strict dword 0x4ba80c ; VA=004BA5C1
c3_at 0x95c1, 5, call near 0x4b02fc ; VA=004BA5C6
c3_at 0x95c6, 5, mov dword [dword 0x902164], eax ; VA=004BA5CB
c3_at 0x95cb, 5, mov eax, strict dword 0x4ba820 ; VA=004BA5D0
c3_at 0x95d0, 5, call near 0x4b02fc ; VA=004BA5D5
c3_at 0x95d5, 5, mov dword [dword 0x902168], eax ; VA=004BA5DA
c3_at 0x95da, 5, mov eax, strict dword 0x4ba838 ; VA=004BA5DF
c3_at 0x95df, 5, call near 0x4b02fc ; VA=004BA5E4
c3_at 0x95e4, 5, mov dword [dword 0x902150], eax ; VA=004BA5E9
c3_at 0x95e9, 5, mov eax, strict dword 0x4ba848 ; VA=004BA5EE
c3_at 0x95ee, 5, call near 0x4b02fc ; VA=004BA5F3
c3_at 0x95f3, 5, mov dword [dword 0x902154], eax ; VA=004BA5F8
c3_at 0x95f8, 5, mov eax, strict dword 0x4ba85c ; VA=004BA5FD
c3_at 0x95fd, 5, call near 0x4b02fc ; VA=004BA602
c3_at 0x9602, 5, mov dword [dword 0x902158], eax ; VA=004BA607
c3_at 0x9607, 5, mov eax, strict dword 0x4ba874 ; VA=004BA60C
c3_at 0x960c, 5, call near 0x4b02fc ; VA=004BA611
c3_at 0x9611, 5, mov dword [dword 0x90215c], eax ; VA=004BA616
c3_at 0x9616, 5, mov eax, strict dword 0x4ba890 ; VA=004BA61B
c3_at 0x961b, 5, call near 0x4b02fc ; VA=004BA620
c3_at 0x9620, 5, mov dword [dword 0x902160], eax ; VA=004BA625
c3_at 0x9625, 1, ret ; VA=004BA62A
opaque 0x9626, 0xb9a2b, 0x1
    db 'wglCreateBufferRegionARB', 0
opaque 0x9640, 0xb9a45, 0x3
    db 'wglDeleteBufferRegionARB', 0
opaque 0x965c, 0xb9a61, 0x3
    db 'wglSaveBufferRegionARB', 0
opaque 0x9676, 0xb9a7b, 0x1
    db 'wglRestoreBufferRegionARB', 0
opaque 0x9691, 0xb9a96, 0x2
    db 'wglGetExtensionsStringARB', 0
opaque 0x96ad, 0xb9ab2, 0x2
    db 'wglGetPixelFormatAttribivARB', 0
opaque 0x96cc, 0xb9ad1, 0x3
    db 'wglGetPixelFormatAttribfvARB', 0
opaque 0x96ec, 0xb9af1, 0x3
    db 'wglChoosePixelFormatARB', 0
    db 'wglMakeContextCurrentARB', 0
opaque 0x9720, 0xb9b25, 0x3
    db 'wglGetCurrentReadDCARB', 0
opaque 0x973a, 0xb9b3f, 0x1
    db 'wglCreatePbufferARB', 0
    db 'wglGetPbufferDCARB', 0
opaque 0x9762, 0xb9b67, 0x1
    db 'wglReleasePbufferDCARB', 0
opaque 0x977a, 0xb9b7f, 0x1
    db 'wglDestroyPbufferARB', 0
opaque 0x9790, 0xb9b95, 0x3
    db 'wglQueryPbufferARB', 0
opaque 0x97a6, 0xb9bab, 0x1
    db 'wglBindTexImageARB', 0
opaque 0x97ba, 0xb9bbf, 0x1
    db 'wglReleaseTexImageARB', 0
opaque 0x97d1, 0xb9bd6, 0x2
    db 'wglSetPbufferAttribARB', 0
opaque 0x97ea, 0xb9bef, 0x1
    db 'wglCreateContextAttribsARB', 0
opaque 0x9806, 0xb9c0b, 0x1
    db 'wglSwapIntervalEXT', 0
opaque 0x981a, 0xb9c1f, 0x1
    db 'wglGetSwapIntervalEXT', 0
opaque 0x9831, 0xb9c36, 0x2
    db 'wglEnumGpusNV', 0
opaque 0x9841, 0xb9c46, 0x2
    db 'wglEnumGpuDevicesNV', 0
    db 'wglCreateAffinityDCNV', 0
opaque 0x986d, 0xb9c72, 0x2
    db 'wglEnumGpusFromAffinityDCNV', 0
    db 'wglDeleteDCNV', 0
opaque 0x9899, 0xb9c9e, 0x2
c3_at 0x989b, 1, push ebp ; VA=004BA8A0
c3_at 0x989c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BA8A1
c3_at 0x989e, 3, add esp, strict byte -0x14 ; VA=004BA8A3
c3_at 0x98a1, 1, push ebx ; VA=004BA8A6
c3_at 0x98a2, 1, push esi ; VA=004BA8A7
c3_at 0x98a3, 1, push edi ; VA=004BA8A8
c3_at 0x98a4, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004BA8A9
c3_at 0x98a6, 3, mov dword [byte ebp - 0x14], ebx ; VA=004BA8AB
c3_at 0x98a9, 3, mov dword [byte ebp - 0x10], ebx ; VA=004BA8AE
c3_at 0x98ac, 3, mov dword [byte ebp - 0xc], ecx ; VA=004BA8B1
c3_at 0x98af, 3, mov dword [byte ebp - 8], edx ; VA=004BA8B4
c3_at 0x98b2, 3, mov dword [byte ebp - 4], eax ; VA=004BA8B7
c3_at 0x98b5, 3, mov eax, dword [byte ebp - 4] ; VA=004BA8BA
c3_at 0x98b8, 5, call near 0x4058b0 ; VA=004BA8BD
c3_at 0x98bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BA8C2
c3_at 0x98bf, 1, push ebp ; VA=004BA8C4
c3_at 0x98c0, 5, push strict dword 0x4baa23 ; VA=004BA8C5
c3_at 0x98c5, 3, push dword fs:[eax] ; VA=004BA8CA
c3_at 0x98c8, 3, mov dword fs:[eax], esp ; VA=004BA8CD
c3_at 0x98cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BA8D0
c3_at 0x98cd, 1, push ebp ; VA=004BA8D2
c3_at 0x98ce, 5, push strict dword 0x4ba9e8 ; VA=004BA8D3
c3_at 0x98d3, 3, push dword fs:[eax] ; VA=004BA8D8
c3_at 0x98d6, 3, mov dword fs:[eax], esp ; VA=004BA8DB
c3_at 0x98d9, 3, mov edx, dword [byte ebp - 4] ; VA=004BA8DE
c3_at 0x98dc, 5, mov eax, strict dword 0x4baa3c ; VA=004BA8E1
c3_at 0x98e1, 5, call near 0x405a04 ; VA=004BA8E6
c3_at 0x98e6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BA8EB
c3_at 0x98e8, 3, cmp ebx, strict byte 1 ; VA=004BA8ED
c3_at 0x98eb, 6, jle near 0x4ba9d9 ; VA=004BA8F0
c3_at 0x98f1, 3, mov eax, dword [byte ebp - 4] ; VA=004BA8F6
c3_at 0x98f4, 5, call near 0x4056c0 ; VA=004BA8F9
c3_at 0x98f9, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=004BA8FE
c3_at 0x98fb, 6, jge near 0x4ba9d9 ; VA=004BA900
c3_at 0x9901, 3, mov eax, dword [byte ebp - 4] ; VA=004BA906
c3_at 0x9904, 4, mov al, byte [byte eax + ebx - 2] ; VA=004BA909
c3_at 0x9908, 2, add al, strict byte 0xd0 ; VA=004BA90D
c3_at 0x990a, 2, sub al, strict byte 0xa ; VA=004BA90F
c3_at 0x990c, 6, jae near 0x4ba9d9 ; VA=004BA911
c3_at 0x9912, 3, mov eax, dword [byte ebp - 4] ; VA=004BA917
c3_at 0x9915, 3, mov al, byte [eax + ebx] ; VA=004BA91A
c3_at 0x9918, 2, add al, strict byte 0xd0 ; VA=004BA91D
c3_at 0x991a, 2, sub al, strict byte 0xa ; VA=004BA91F
c3_at 0x991c, 6, jae near 0x4ba9d9 ; VA=004BA921
c3_at 0x9922, 1, dec ebx ; VA=004BA927
c3_at 0x9923, 2, jmp short 0x4ba92b ; VA=004BA928
c3_at 0x9925, 1, dec ebx ; VA=004BA92A
c3_at 0x9926, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BA92B
c3_at 0x9928, 2, jle short 0x4ba93c ; VA=004BA92D
c3_at 0x992a, 3, mov eax, dword [byte ebp - 4] ; VA=004BA92F
c3_at 0x992d, 4, mov al, byte [byte eax + ebx - 1] ; VA=004BA932
c3_at 0x9931, 2, add al, strict byte 0xd0 ; VA=004BA936
c3_at 0x9933, 2, sub al, strict byte 0xa ; VA=004BA938
c3_at 0x9935, 2, jb short 0x4ba92a ; VA=004BA93A
c3_at 0x9937, 3, lea eax, [byte ebp - 4] ; VA=004BA93C
c3_at 0x993a, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=004BA93F
c3_at 0x993c, 5, mov edx, strict dword 1 ; VA=004BA941
c3_at 0x9941, 5, call near 0x405960 ; VA=004BA946
c3_at 0x9946, 3, mov edx, dword [byte ebp - 4] ; VA=004BA94B
c3_at 0x9949, 5, mov eax, strict dword 0x4baa3c ; VA=004BA94E
c3_at 0x994e, 5, call near 0x405a04 ; VA=004BA953
c3_at 0x9953, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BA958
c3_at 0x9955, 1, inc ebx ; VA=004BA95A
c3_at 0x9956, 2, jmp short 0x4ba95e ; VA=004BA95B
c3_at 0x9958, 1, inc ebx ; VA=004BA95D
c3_at 0x9959, 3, mov eax, dword [byte ebp - 4] ; VA=004BA95E
c3_at 0x995c, 5, call near 0x4056c0 ; VA=004BA961
c3_at 0x9961, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=004BA966
c3_at 0x9963, 2, jg short 0x4ba977 ; VA=004BA968
c3_at 0x9965, 3, mov eax, dword [byte ebp - 4] ; VA=004BA96A
c3_at 0x9968, 4, mov al, byte [byte eax + ebx - 1] ; VA=004BA96D
c3_at 0x996c, 2, add al, strict byte 0xd0 ; VA=004BA971
c3_at 0x996e, 2, sub al, strict byte 0xa ; VA=004BA973
c3_at 0x9970, 2, jb short 0x4ba95d ; VA=004BA975
c3_at 0x9972, 3, lea eax, [byte ebp - 4] ; VA=004BA977
c3_at 0x9975, 5, mov ecx, strict dword 0xff ; VA=004BA97A
c3_at 0x997a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004BA97F
c3_at 0x997c, 5, call near 0x405960 ; VA=004BA981
c3_at 0x9981, 3, mov edx, dword [byte ebp - 4] ; VA=004BA986
c3_at 0x9984, 5, mov eax, strict dword 0x4baa3c ; VA=004BA989
c3_at 0x9989, 5, call near 0x405a04 ; VA=004BA98E
c3_at 0x998e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BA993
c3_at 0x9990, 3, lea eax, [byte ebp - 0x10] ; VA=004BA995
c3_at 0x9993, 1, push eax ; VA=004BA998
c3_at 0x9994, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=004BA999
c3_at 0x9996, 1, dec ecx ; VA=004BA99B
c3_at 0x9997, 5, mov edx, strict dword 1 ; VA=004BA99C
c3_at 0x999c, 3, mov eax, dword [byte ebp - 4] ; VA=004BA9A1
c3_at 0x999f, 5, call near 0x405920 ; VA=004BA9A4
c3_at 0x99a4, 3, mov eax, dword [byte ebp - 0x10] ; VA=004BA9A9
c3_at 0x99a7, 5, call near 0x40c978 ; VA=004BA9AC
c3_at 0x99ac, 3, mov edx, dword [byte ebp - 8] ; VA=004BA9B1
c3_at 0x99af, 2, mov dword [edx], eax ; VA=004BA9B4
c3_at 0x99b1, 3, lea eax, [byte ebp - 0x14] ; VA=004BA9B6
c3_at 0x99b4, 1, push eax ; VA=004BA9B9
c3_at 0x99b5, 3, lea edx, [byte ebx + 1] ; VA=004BA9BA
c3_at 0x99b8, 5, mov ecx, strict dword 0xff ; VA=004BA9BD
c3_at 0x99bd, 3, mov eax, dword [byte ebp - 4] ; VA=004BA9C2
c3_at 0x99c0, 5, call near 0x405920 ; VA=004BA9C5
c3_at 0x99c5, 3, mov eax, dword [byte ebp - 0x14] ; VA=004BA9CA
c3_at 0x99c8, 5, call near 0x40c978 ; VA=004BA9CD
c3_at 0x99cd, 3, mov edx, dword [byte ebp - 0xc] ; VA=004BA9D2
c3_at 0x99d0, 2, mov dword [edx], eax ; VA=004BA9D5
c3_at 0x99d2, 2, jmp short 0x4ba9de ; VA=004BA9D7
c3_at 0x99d4, 5, call near 0x410db4 ; VA=004BA9D9
c3_at 0x99d9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BA9DE
c3_at 0x99db, 1, pop edx ; VA=004BA9E0
c3_at 0x99dc, 1, pop ecx ; VA=004BA9E1
c3_at 0x99dd, 1, pop ecx ; VA=004BA9E2
c3_at 0x99de, 3, mov dword fs:[eax], edx ; VA=004BA9E3
c3_at 0x99e1, 2, jmp short 0x4baa00 ; VA=004BA9E6
opaque 0x99e3, 0xb9de8, 0x18
c3_at 0x99fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BAA00
c3_at 0x99fd, 1, pop edx ; VA=004BAA02
c3_at 0x99fe, 1, pop ecx ; VA=004BAA03
c3_at 0x99ff, 1, pop ecx ; VA=004BAA04
c3_at 0x9a00, 3, mov dword fs:[eax], edx ; VA=004BAA05
c3_at 0x9a03, 5, push strict dword 0x4baa2a ; VA=004BAA08
c3_at 0x9a08, 3, lea eax, [byte ebp - 0x14] ; VA=004BAA0D
c3_at 0x9a0b, 5, mov edx, strict dword 2 ; VA=004BAA10
c3_at 0x9a10, 5, call near 0x405424 ; VA=004BAA15
c3_at 0x9a15, 3, lea eax, [byte ebp - 4] ; VA=004BAA1A
c3_at 0x9a18, 5, call near 0x405400 ; VA=004BAA1D
c3_at 0x9a1d, 1, ret ; VA=004BAA22
opaque 0x9a1e, 0xb9e23, 0x11
    dd -1 ; AnsiString passed to system.@LStrPos by 0x4ba8a0 at 0x4ba8e6
    dd 0x4baa3d - 0x4baa3c ; payload extent ; AnsiString passed to system.@LStrPos by 0x4ba8a0 at 0x4ba8e6
opaque 0x9a37, 0xb9e3c, 0x1
    db 0 ; AnsiString passed to system.@LStrPos by 0x4ba8a0 at 0x4ba8e6
opaque 0x9a39, 0xb9e3e, 0x2
c3_at 0x9a3b, 1, push ebp ; VA=004BAA40
c3_at 0x9a3c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BAA41
c3_at 0x9a3e, 2, c3rr 0x3b, eax, ecx ; cmp eax, ecx ; VA=004BAA43
c3_at 0x9a40, 2, jl short 0x4baa54 ; VA=004BAA45
c3_at 0x9a42, 2, c3rr 0x3b, eax, ecx ; cmp eax, ecx ; VA=004BAA47
c3_at 0x9a44, 2, jne short 0x4baa50 ; VA=004BAA49
c3_at 0x9a46, 3, cmp edx, dword [byte ebp + 8] ; VA=004BAA4B
c3_at 0x9a49, 2, jle short 0x4baa54 ; VA=004BAA4E
c3_at 0x9a4b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BAA50
c3_at 0x9a4d, 2, jmp short 0x4baa56 ; VA=004BAA52
c3_at 0x9a4f, 2, mov al, strict byte 1 ; VA=004BAA54
c3_at 0x9a51, 1, pop ebp ; VA=004BAA56
c3_at 0x9a52, 3, ret 4 ; VA=004BAA57
    D7_linker_align 2
c3_at 0x9a57, 1, push ebp ; VA=004BAA5C
c3_at 0x9a58, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BAA5D
c3_at 0x9a5a, 1, push ebx ; VA=004BAA5F
c3_at 0x9a5b, 1, push esi ; VA=004BAA60
c3_at 0x9a5c, 1, push edi ; VA=004BAA61
c3_at 0x9a5d, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BAA62
c3_at 0x9a5f, 3, mov eax, dword [byte ebp + 8] ; VA=004BAA64
c3_at 0x9a62, 3, mov edx, dword [byte eax - 4] ; VA=004BAA67
c3_at 0x9a65, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BAA6A
c3_at 0x9a67, 5, call near 0x405a04 ; VA=004BAA6C
c3_at 0x9a6c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BAA71
c3_at 0x9a6e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BAA73
c3_at 0x9a70, 3, setg al ; VA=004BAA75
c3_at 0x9a73, 2, c3rr 0x84, al, al ; test al, al ; VA=004BAA78
c3_at 0x9a75, 2, je short 0x4baab3 ; VA=004BAA7A
c3_at 0x9a77, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BAA7C
c3_at 0x9a79, 5, call near 0x4056c0 ; VA=004BAA7E
c3_at 0x9a7e, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=004BAA83
c3_at 0x9a80, 2, c3rr 0x03, edi, ebx ; add edi, ebx ; VA=004BAA85
c3_at 0x9a82, 1, dec edi ; VA=004BAA87
c3_at 0x9a83, 3, mov eax, dword [byte ebp + 8] ; VA=004BAA88
c3_at 0x9a86, 3, mov eax, dword [byte eax - 4] ; VA=004BAA8B
c3_at 0x9a89, 5, call near 0x4056c0 ; VA=004BAA8E
c3_at 0x9a8e, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=004BAA93
c3_at 0x9a90, 2, je short 0x4baab1 ; VA=004BAA95
c3_at 0x9a92, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BAA97
c3_at 0x9a94, 5, call near 0x4056c0 ; VA=004BAA99
c3_at 0x9a99, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=004BAA9E
c3_at 0x9a9b, 3, mov eax, dword [byte ebp + 8] ; VA=004BAAA0
c3_at 0x9a9e, 3, mov eax, dword [byte eax - 4] ; VA=004BAAA3
c3_at 0x9aa1, 5, cmp byte [byte eax + ebx - 1], strict byte 0x20 ; VA=004BAAA6
c3_at 0x9aa6, 2, je short 0x4baab1 ; VA=004BAAAB
c3_at 0x9aa8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BAAAD
c3_at 0x9aaa, 2, jmp short 0x4baab3 ; VA=004BAAAF
c3_at 0x9aac, 2, mov al, strict byte 1 ; VA=004BAAB1
c3_at 0x9aae, 1, pop edi ; VA=004BAAB3
c3_at 0x9aaf, 1, pop esi ; VA=004BAAB4
c3_at 0x9ab0, 1, pop ebx ; VA=004BAAB5
c3_at 0x9ab1, 1, pop ebp ; VA=004BAAB6
c3_at 0x9ab2, 1, ret ; VA=004BAAB7
c3_at 0x9ab3, 1, push ebp ; VA=004BAAB8
c3_at 0x9ab4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BAAB9
c3_at 0x9ab6, 3, add esp, strict byte -0xc ; VA=004BAABB
c3_at 0x9ab9, 1, push ebx ; VA=004BAABE
c3_at 0x9aba, 1, push esi ; VA=004BAABF
c3_at 0x9abb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BAAC0
c3_at 0x9abd, 3, mov dword [byte ebp - 4], eax ; VA=004BAAC2
c3_at 0x9ac0, 3, lea ebx, [byte ebp - 8] ; VA=004BAAC5
c3_at 0x9ac3, 3, lea esi, [byte ebp - 0xc] ; VA=004BAAC8
c3_at 0x9ac6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BAACB
c3_at 0x9ac8, 1, push ebp ; VA=004BAACD
c3_at 0x9ac9, 5, push strict dword 0x4bbb21 ; VA=004BAACE
c3_at 0x9ace, 3, push dword fs:[eax] ; VA=004BAAD3
c3_at 0x9ad1, 3, mov dword fs:[eax], esp ; VA=004BAAD6
c3_at 0x9ad4, 5, push strict dword 0x1f02 ; VA=004BAAD9
c3_at 0x9ad9, 5, call near 0x4afbcc ; VA=004BAADE
c3_at 0x9ade, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BAAE3
c3_at 0x9ae0, 3, lea eax, [byte ebp - 4] ; VA=004BAAE5
c3_at 0x9ae3, 5, call near 0x4055f8 ; VA=004BAAE8
c3_at 0x9ae8, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=004BAAED
c3_at 0x9aea, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004BAAEF
c3_at 0x9aec, 3, mov eax, dword [byte ebp - 4] ; VA=004BAAF1
c3_at 0x9aef, 5, call near 0x4ba8a0 ; VA=004BAAF4
c3_at 0x9af4, 7, mov byte [dword 0x901b04], strict byte 1 ; VA=004BAAF9
c3_at 0x9afb, 2, mov eax, dword [esi] ; VA=004BAB00
c3_at 0x9afd, 1, push eax ; VA=004BAB02
c3_at 0x9afe, 2, mov ecx, dword [ebx] ; VA=004BAB03
c3_at 0x9b00, 5, mov edx, strict dword 1 ; VA=004BAB05
c3_at 0x9b05, 5, mov eax, strict dword 1 ; VA=004BAB0A
c3_at 0x9b0a, 5, call near 0x4baa40 ; VA=004BAB0F
c3_at 0x9b0f, 5, mov byte [dword 0x901b05], al ; VA=004BAB14
c3_at 0x9b14, 2, mov eax, dword [esi] ; VA=004BAB19
c3_at 0x9b16, 1, push eax ; VA=004BAB1B
c3_at 0x9b17, 2, mov ecx, dword [ebx] ; VA=004BAB1C
c3_at 0x9b19, 5, mov edx, strict dword 2 ; VA=004BAB1E
c3_at 0x9b1e, 5, mov eax, strict dword 1 ; VA=004BAB23
c3_at 0x9b23, 5, call near 0x4baa40 ; VA=004BAB28
c3_at 0x9b28, 5, mov byte [dword 0x901b06], al ; VA=004BAB2D
c3_at 0x9b2d, 2, mov eax, dword [esi] ; VA=004BAB32
c3_at 0x9b2f, 1, push eax ; VA=004BAB34
c3_at 0x9b30, 2, mov ecx, dword [ebx] ; VA=004BAB35
c3_at 0x9b32, 5, mov edx, strict dword 3 ; VA=004BAB37
c3_at 0x9b37, 5, mov eax, strict dword 1 ; VA=004BAB3C
c3_at 0x9b3c, 5, call near 0x4baa40 ; VA=004BAB41
c3_at 0x9b41, 5, mov byte [dword 0x901b07], al ; VA=004BAB46
c3_at 0x9b46, 2, mov eax, dword [esi] ; VA=004BAB4B
c3_at 0x9b48, 1, push eax ; VA=004BAB4D
c3_at 0x9b49, 2, mov ecx, dword [ebx] ; VA=004BAB4E
c3_at 0x9b4b, 5, mov edx, strict dword 4 ; VA=004BAB50
c3_at 0x9b50, 5, mov eax, strict dword 1 ; VA=004BAB55
c3_at 0x9b55, 5, call near 0x4baa40 ; VA=004BAB5A
c3_at 0x9b5a, 5, mov byte [dword 0x901b08], al ; VA=004BAB5F
c3_at 0x9b5f, 2, mov eax, dword [esi] ; VA=004BAB64
c3_at 0x9b61, 1, push eax ; VA=004BAB66
c3_at 0x9b62, 2, mov ecx, dword [ebx] ; VA=004BAB67
c3_at 0x9b64, 5, mov edx, strict dword 5 ; VA=004BAB69
c3_at 0x9b69, 5, mov eax, strict dword 1 ; VA=004BAB6E
c3_at 0x9b6e, 5, call near 0x4baa40 ; VA=004BAB73
c3_at 0x9b73, 5, mov byte [dword 0x901b09], al ; VA=004BAB78
c3_at 0x9b78, 2, mov eax, dword [esi] ; VA=004BAB7D
c3_at 0x9b7a, 1, push eax ; VA=004BAB7F
c3_at 0x9b7b, 2, mov ecx, dword [ebx] ; VA=004BAB80
c3_at 0x9b7d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004BAB82
c3_at 0x9b7f, 5, mov eax, strict dword 2 ; VA=004BAB84
c3_at 0x9b84, 5, call near 0x4baa40 ; VA=004BAB89
c3_at 0x9b89, 5, mov byte [dword 0x901b0a], al ; VA=004BAB8E
c3_at 0x9b8e, 2, mov eax, dword [esi] ; VA=004BAB93
c3_at 0x9b90, 1, push eax ; VA=004BAB95
c3_at 0x9b91, 2, mov ecx, dword [ebx] ; VA=004BAB96
c3_at 0x9b93, 5, mov edx, strict dword 1 ; VA=004BAB98
c3_at 0x9b98, 5, mov eax, strict dword 2 ; VA=004BAB9D
c3_at 0x9b9d, 5, call near 0x4baa40 ; VA=004BABA2
c3_at 0x9ba2, 5, mov byte [dword 0x901b0b], al ; VA=004BABA7
c3_at 0x9ba7, 2, mov eax, dword [esi] ; VA=004BABAC
c3_at 0x9ba9, 1, push eax ; VA=004BABAE
c3_at 0x9baa, 2, mov ecx, dword [ebx] ; VA=004BABAF
c3_at 0x9bac, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004BABB1
c3_at 0x9bae, 5, mov eax, strict dword 3 ; VA=004BABB3
c3_at 0x9bb3, 5, call near 0x4baa40 ; VA=004BABB8
c3_at 0x9bb8, 5, mov byte [dword 0x901b0c], al ; VA=004BABBD
c3_at 0x9bbd, 2, mov eax, dword [esi] ; VA=004BABC2
c3_at 0x9bbf, 1, push eax ; VA=004BABC4
c3_at 0x9bc0, 2, mov ecx, dword [ebx] ; VA=004BABC5
c3_at 0x9bc2, 5, mov edx, strict dword 1 ; VA=004BABC7
c3_at 0x9bc7, 5, mov eax, strict dword 3 ; VA=004BABCC
c3_at 0x9bcc, 5, call near 0x4baa40 ; VA=004BABD1
c3_at 0x9bd1, 5, mov byte [dword 0x901b0d], al ; VA=004BABD6
c3_at 0x9bd6, 2, mov eax, dword [esi] ; VA=004BABDB
c3_at 0x9bd8, 1, push eax ; VA=004BABDD
c3_at 0x9bd9, 2, mov ecx, dword [ebx] ; VA=004BABDE
c3_at 0x9bdb, 5, mov edx, strict dword 2 ; VA=004BABE0
c3_at 0x9be0, 5, mov eax, strict dword 3 ; VA=004BABE5
c3_at 0x9be5, 5, call near 0x4baa40 ; VA=004BABEA
c3_at 0x9bea, 5, mov byte [dword 0x901b0e], al ; VA=004BABEF
c3_at 0x9bef, 2, mov eax, dword [esi] ; VA=004BABF4
c3_at 0x9bf1, 1, push eax ; VA=004BABF6
c3_at 0x9bf2, 2, mov ecx, dword [ebx] ; VA=004BABF7
c3_at 0x9bf4, 5, mov edx, strict dword 3 ; VA=004BABF9
c3_at 0x9bf9, 5, mov eax, strict dword 3 ; VA=004BABFE
c3_at 0x9bfe, 5, call near 0x4baa40 ; VA=004BAC03
c3_at 0x9c03, 5, mov byte [dword 0x901b0f], al ; VA=004BAC08
c3_at 0x9c08, 2, mov eax, dword [esi] ; VA=004BAC0D
c3_at 0x9c0a, 1, push eax ; VA=004BAC0F
c3_at 0x9c0b, 2, mov ecx, dword [ebx] ; VA=004BAC10
c3_at 0x9c0d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004BAC12
c3_at 0x9c0f, 5, mov eax, strict dword 4 ; VA=004BAC14
c3_at 0x9c14, 5, call near 0x4baa40 ; VA=004BAC19
c3_at 0x9c19, 5, mov byte [dword 0x901b10], al ; VA=004BAC1E
c3_at 0x9c1e, 2, mov eax, dword [esi] ; VA=004BAC23
c3_at 0x9c20, 1, push eax ; VA=004BAC25
c3_at 0x9c21, 2, mov ecx, dword [ebx] ; VA=004BAC26
c3_at 0x9c23, 5, mov edx, strict dword 1 ; VA=004BAC28
c3_at 0x9c28, 5, mov eax, strict dword 4 ; VA=004BAC2D
c3_at 0x9c2d, 5, call near 0x4baa40 ; VA=004BAC32
c3_at 0x9c32, 5, mov byte [dword 0x901b11], al ; VA=004BAC37
c3_at 0x9c37, 5, push strict dword 0x189c0 ; VA=004BAC3C
c3_at 0x9c3c, 5, call near 0x4afec4 ; VA=004BAC41
c3_at 0x9c41, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BAC46
c3_at 0x9c43, 3, lea eax, [byte ebp - 4] ; VA=004BAC48
c3_at 0x9c46, 5, call near 0x4055f8 ; VA=004BAC4B
c3_at 0x9c4b, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=004BAC50
c3_at 0x9c4d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004BAC52
c3_at 0x9c4f, 3, mov eax, dword [byte ebp - 4] ; VA=004BAC54
c3_at 0x9c52, 5, call near 0x4ba8a0 ; VA=004BAC57
c3_at 0x9c57, 7, mov byte [dword 0x901b12], strict byte 1 ; VA=004BAC5C
c3_at 0x9c5e, 2, mov eax, dword [esi] ; VA=004BAC63
c3_at 0x9c60, 1, push eax ; VA=004BAC65
c3_at 0x9c61, 2, mov ecx, dword [ebx] ; VA=004BAC66
c3_at 0x9c63, 5, mov edx, strict dword 2 ; VA=004BAC68
c3_at 0x9c68, 5, mov eax, strict dword 1 ; VA=004BAC6D
c3_at 0x9c6d, 5, call near 0x4baa40 ; VA=004BAC72
c3_at 0x9c72, 5, mov byte [dword 0x901b13], al ; VA=004BAC77
c3_at 0x9c77, 2, mov eax, dword [esi] ; VA=004BAC7C
c3_at 0x9c79, 1, push eax ; VA=004BAC7E
c3_at 0x9c7a, 2, mov ecx, dword [ebx] ; VA=004BAC7F
c3_at 0x9c7c, 5, mov edx, strict dword 3 ; VA=004BAC81
c3_at 0x9c81, 5, mov eax, strict dword 1 ; VA=004BAC86
c3_at 0x9c86, 5, call near 0x4baa40 ; VA=004BAC8B
c3_at 0x9c8b, 5, mov byte [dword 0x901b14], al ; VA=004BAC90
c3_at 0x9c90, 5, push strict dword 0x1f03 ; VA=004BAC95
c3_at 0x9c95, 5, call near 0x4afbcc ; VA=004BAC9A
c3_at 0x9c9a, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BAC9F
c3_at 0x9c9c, 3, lea eax, [byte ebp - 4] ; VA=004BACA1
c3_at 0x9c9f, 5, call near 0x4055f8 ; VA=004BACA4
c3_at 0x9ca4, 1, push ebp ; VA=004BACA9
c3_at 0x9ca5, 5, mov eax, strict dword 0x4bbb38 ; VA=004BACAA
c3_at 0x9caa, 5, call near 0x4baa5c ; VA=004BACAF
c3_at 0x9caf, 1, pop ecx ; VA=004BACB4
c3_at 0x9cb0, 5, mov byte [dword 0x901b15], al ; VA=004BACB5
c3_at 0x9cb5, 1, push ebp ; VA=004BACBA
c3_at 0x9cb6, 5, mov eax, strict dword 0x4bbb5c ; VA=004BACBB
c3_at 0x9cbb, 5, call near 0x4baa5c ; VA=004BACC0
c3_at 0x9cc0, 1, pop ecx ; VA=004BACC5
c3_at 0x9cc1, 5, mov byte [dword 0x901b16], al ; VA=004BACC6
c3_at 0x9cc6, 1, push ebp ; VA=004BACCB
c3_at 0x9cc7, 5, mov eax, strict dword 0x4bbb80 ; VA=004BACCC
c3_at 0x9ccc, 5, call near 0x4baa5c ; VA=004BACD1
c3_at 0x9cd1, 1, pop ecx ; VA=004BACD6
c3_at 0x9cd2, 5, mov byte [dword 0x901b17], al ; VA=004BACD7
c3_at 0x9cd7, 1, push ebp ; VA=004BACDC
c3_at 0x9cd8, 5, mov eax, strict dword 0x4bbba0 ; VA=004BACDD
c3_at 0x9cdd, 5, call near 0x4baa5c ; VA=004BACE2
c3_at 0x9ce2, 1, pop ecx ; VA=004BACE7
c3_at 0x9ce3, 5, mov byte [dword 0x901b18], al ; VA=004BACE8
c3_at 0x9ce8, 1, push ebp ; VA=004BACED
c3_at 0x9ce9, 5, mov eax, strict dword 0x4bbbbc ; VA=004BACEE
c3_at 0x9cee, 5, call near 0x4baa5c ; VA=004BACF3
c3_at 0x9cf3, 1, pop ecx ; VA=004BACF8
c3_at 0x9cf4, 5, mov byte [dword 0x901b19], al ; VA=004BACF9
c3_at 0x9cf9, 1, push ebp ; VA=004BACFE
c3_at 0x9cfa, 5, mov eax, strict dword 0x4bbbd8 ; VA=004BACFF
c3_at 0x9cff, 5, call near 0x4baa5c ; VA=004BAD04
c3_at 0x9d04, 1, pop ecx ; VA=004BAD09
c3_at 0x9d05, 5, mov byte [dword 0x901b1a], al ; VA=004BAD0A
c3_at 0x9d0a, 1, push ebp ; VA=004BAD0F
c3_at 0x9d0b, 5, mov eax, strict dword 0x4bbbfc ; VA=004BAD10
c3_at 0x9d10, 5, call near 0x4baa5c ; VA=004BAD15
c3_at 0x9d15, 1, pop ecx ; VA=004BAD1A
c3_at 0x9d16, 5, mov byte [dword 0x901b1b], al ; VA=004BAD1B
c3_at 0x9d1b, 1, push ebp ; VA=004BAD20
c3_at 0x9d1c, 5, mov eax, strict dword 0x4bbc18 ; VA=004BAD21
c3_at 0x9d21, 5, call near 0x4baa5c ; VA=004BAD26
c3_at 0x9d26, 1, pop ecx ; VA=004BAD2B
c3_at 0x9d27, 5, mov byte [dword 0x901b1c], al ; VA=004BAD2C
c3_at 0x9d2c, 1, push ebp ; VA=004BAD31
c3_at 0x9d2d, 5, mov eax, strict dword 0x4bbc38 ; VA=004BAD32
c3_at 0x9d32, 5, call near 0x4baa5c ; VA=004BAD37
c3_at 0x9d37, 1, pop ecx ; VA=004BAD3C
c3_at 0x9d38, 5, mov byte [dword 0x901b1d], al ; VA=004BAD3D
c3_at 0x9d3d, 1, push ebp ; VA=004BAD42
c3_at 0x9d3e, 5, mov eax, strict dword 0x4bbc54 ; VA=004BAD43
c3_at 0x9d43, 5, call near 0x4baa5c ; VA=004BAD48
c3_at 0x9d48, 1, pop ecx ; VA=004BAD4D
c3_at 0x9d49, 5, mov byte [dword 0x901b1e], al ; VA=004BAD4E
c3_at 0x9d4e, 1, push ebp ; VA=004BAD53
c3_at 0x9d4f, 5, mov eax, strict dword 0x4bbc78 ; VA=004BAD54
c3_at 0x9d54, 5, call near 0x4baa5c ; VA=004BAD59
c3_at 0x9d59, 1, pop ecx ; VA=004BAD5E
c3_at 0x9d5a, 5, mov byte [dword 0x901b1f], al ; VA=004BAD5F
c3_at 0x9d5f, 1, push ebp ; VA=004BAD64
c3_at 0x9d60, 5, mov eax, strict dword 0x4bbca4 ; VA=004BAD65
c3_at 0x9d65, 5, call near 0x4baa5c ; VA=004BAD6A
c3_at 0x9d6a, 1, pop ecx ; VA=004BAD6F
c3_at 0x9d6b, 5, mov byte [dword 0x901b20], al ; VA=004BAD70
c3_at 0x9d70, 1, push ebp ; VA=004BAD75
c3_at 0x9d71, 5, mov eax, strict dword 0x4bbcc4 ; VA=004BAD76
c3_at 0x9d76, 5, call near 0x4baa5c ; VA=004BAD7B
c3_at 0x9d7b, 1, pop ecx ; VA=004BAD80
c3_at 0x9d7c, 5, mov byte [dword 0x901b21], al ; VA=004BAD81
c3_at 0x9d81, 1, push ebp ; VA=004BAD86
c3_at 0x9d82, 5, mov eax, strict dword 0x4bbce4 ; VA=004BAD87
c3_at 0x9d87, 5, call near 0x4baa5c ; VA=004BAD8C
c3_at 0x9d8c, 1, pop ecx ; VA=004BAD91
c3_at 0x9d8d, 5, mov byte [dword 0x901b22], al ; VA=004BAD92
c3_at 0x9d92, 1, push ebp ; VA=004BAD97
c3_at 0x9d93, 5, mov eax, strict dword 0x4bbd08 ; VA=004BAD98
c3_at 0x9d98, 5, call near 0x4baa5c ; VA=004BAD9D
c3_at 0x9d9d, 1, pop ecx ; VA=004BADA2
c3_at 0x9d9e, 5, mov byte [dword 0x901b23], al ; VA=004BADA3
c3_at 0x9da3, 1, push ebp ; VA=004BADA8
c3_at 0x9da4, 5, mov eax, strict dword 0x4bbd30 ; VA=004BADA9
c3_at 0x9da9, 5, call near 0x4baa5c ; VA=004BADAE
c3_at 0x9dae, 1, pop ecx ; VA=004BADB3
c3_at 0x9daf, 5, mov byte [dword 0x901b24], al ; VA=004BADB4
c3_at 0x9db4, 1, push ebp ; VA=004BADB9
c3_at 0x9db5, 5, mov eax, strict dword 0x4bbd5c ; VA=004BADBA
c3_at 0x9dba, 5, call near 0x4baa5c ; VA=004BADBF
c3_at 0x9dbf, 1, pop ecx ; VA=004BADC4
c3_at 0x9dc0, 5, mov byte [dword 0x901b25], al ; VA=004BADC5
c3_at 0x9dc5, 1, push ebp ; VA=004BADCA
c3_at 0x9dc6, 5, mov eax, strict dword 0x4bbd7c ; VA=004BADCB
c3_at 0x9dcb, 5, call near 0x4baa5c ; VA=004BADD0
c3_at 0x9dd0, 1, pop ecx ; VA=004BADD5
c3_at 0x9dd1, 5, mov byte [dword 0x901b26], al ; VA=004BADD6
c3_at 0x9dd6, 1, push ebp ; VA=004BADDB
c3_at 0x9dd7, 5, mov eax, strict dword 0x4bbda4 ; VA=004BADDC
c3_at 0x9ddc, 5, call near 0x4baa5c ; VA=004BADE1
c3_at 0x9de1, 1, pop ecx ; VA=004BADE6
c3_at 0x9de2, 5, mov byte [dword 0x901b27], al ; VA=004BADE7
c3_at 0x9de7, 1, push ebp ; VA=004BADEC
c3_at 0x9de8, 5, mov eax, strict dword 0x4bbdc4 ; VA=004BADED
c3_at 0x9ded, 5, call near 0x4baa5c ; VA=004BADF2
c3_at 0x9df2, 1, pop ecx ; VA=004BADF7
c3_at 0x9df3, 5, mov byte [dword 0x901b28], al ; VA=004BADF8
c3_at 0x9df8, 1, push ebp ; VA=004BADFD
c3_at 0x9df9, 5, mov eax, strict dword 0x4bbde8 ; VA=004BADFE
c3_at 0x9dfe, 5, call near 0x4baa5c ; VA=004BAE03
c3_at 0x9e03, 1, pop ecx ; VA=004BAE08
c3_at 0x9e04, 5, mov byte [dword 0x901b29], al ; VA=004BAE09
c3_at 0x9e09, 1, push ebp ; VA=004BAE0E
c3_at 0x9e0a, 5, mov eax, strict dword 0x4bbe08 ; VA=004BAE0F
c3_at 0x9e0f, 5, call near 0x4baa5c ; VA=004BAE14
c3_at 0x9e14, 1, pop ecx ; VA=004BAE19
c3_at 0x9e15, 5, mov byte [dword 0x901b2a], al ; VA=004BAE1A
c3_at 0x9e1a, 1, push ebp ; VA=004BAE1F
c3_at 0x9e1b, 5, mov eax, strict dword 0x4bbe28 ; VA=004BAE20
c3_at 0x9e20, 5, call near 0x4baa5c ; VA=004BAE25
c3_at 0x9e25, 1, pop ecx ; VA=004BAE2A
c3_at 0x9e26, 5, mov byte [dword 0x901b2b], al ; VA=004BAE2B
c3_at 0x9e2b, 1, push ebp ; VA=004BAE30
c3_at 0x9e2c, 5, mov eax, strict dword 0x4bbe4c ; VA=004BAE31
c3_at 0x9e31, 5, call near 0x4baa5c ; VA=004BAE36
c3_at 0x9e36, 1, pop ecx ; VA=004BAE3B
c3_at 0x9e37, 5, mov byte [dword 0x901b2c], al ; VA=004BAE3C
c3_at 0x9e3c, 1, push ebp ; VA=004BAE41
c3_at 0x9e3d, 5, mov eax, strict dword 0x4bbe6c ; VA=004BAE42
c3_at 0x9e42, 5, call near 0x4baa5c ; VA=004BAE47
c3_at 0x9e47, 1, pop ecx ; VA=004BAE4C
c3_at 0x9e48, 5, mov byte [dword 0x901b2d], al ; VA=004BAE4D
c3_at 0x9e4d, 1, push ebp ; VA=004BAE52
c3_at 0x9e4e, 5, mov eax, strict dword 0x4bbe88 ; VA=004BAE53
c3_at 0x9e53, 5, call near 0x4baa5c ; VA=004BAE58
c3_at 0x9e58, 1, pop ecx ; VA=004BAE5D
c3_at 0x9e59, 5, mov byte [dword 0x901b2e], al ; VA=004BAE5E
c3_at 0x9e5e, 1, push ebp ; VA=004BAE63
c3_at 0x9e5f, 5, mov eax, strict dword 0x4bbea8 ; VA=004BAE64
c3_at 0x9e64, 5, call near 0x4baa5c ; VA=004BAE69
c3_at 0x9e69, 1, pop ecx ; VA=004BAE6E
c3_at 0x9e6a, 5, mov byte [dword 0x901b2f], al ; VA=004BAE6F
c3_at 0x9e6f, 1, push ebp ; VA=004BAE74
c3_at 0x9e70, 5, mov eax, strict dword 0x4bbecc ; VA=004BAE75
c3_at 0x9e75, 5, call near 0x4baa5c ; VA=004BAE7A
c3_at 0x9e7a, 1, pop ecx ; VA=004BAE7F
c3_at 0x9e7b, 5, mov byte [dword 0x901b30], al ; VA=004BAE80
c3_at 0x9e80, 1, push ebp ; VA=004BAE85
c3_at 0x9e81, 5, mov eax, strict dword 0x4bbee4 ; VA=004BAE86
c3_at 0x9e86, 5, call near 0x4baa5c ; VA=004BAE8B
c3_at 0x9e8b, 1, pop ecx ; VA=004BAE90
c3_at 0x9e8c, 5, mov byte [dword 0x901b31], al ; VA=004BAE91
c3_at 0x9e91, 1, push ebp ; VA=004BAE96
c3_at 0x9e92, 5, mov eax, strict dword 0x4bbf04 ; VA=004BAE97
c3_at 0x9e97, 5, call near 0x4baa5c ; VA=004BAE9C
c3_at 0x9e9c, 1, pop ecx ; VA=004BAEA1
c3_at 0x9e9d, 5, mov byte [dword 0x901b32], al ; VA=004BAEA2
c3_at 0x9ea2, 1, push ebp ; VA=004BAEA7
c3_at 0x9ea3, 5, mov eax, strict dword 0x4bbf24 ; VA=004BAEA8
c3_at 0x9ea8, 5, call near 0x4baa5c ; VA=004BAEAD
c3_at 0x9ead, 1, pop ecx ; VA=004BAEB2
c3_at 0x9eae, 5, mov byte [dword 0x901b33], al ; VA=004BAEB3
c3_at 0x9eb3, 1, push ebp ; VA=004BAEB8
c3_at 0x9eb4, 5, mov eax, strict dword 0x4bbf44 ; VA=004BAEB9
c3_at 0x9eb9, 5, call near 0x4baa5c ; VA=004BAEBE
c3_at 0x9ebe, 1, pop ecx ; VA=004BAEC3
c3_at 0x9ebf, 5, mov byte [dword 0x901b34], al ; VA=004BAEC4
c3_at 0x9ec4, 1, push ebp ; VA=004BAEC9
c3_at 0x9ec5, 5, mov eax, strict dword 0x4bbf60 ; VA=004BAECA
c3_at 0x9eca, 5, call near 0x4baa5c ; VA=004BAECF
c3_at 0x9ecf, 1, pop ecx ; VA=004BAED4
c3_at 0x9ed0, 5, mov byte [dword 0x901b35], al ; VA=004BAED5
c3_at 0x9ed5, 1, push ebp ; VA=004BAEDA
c3_at 0x9ed6, 5, mov eax, strict dword 0x4bbf7c ; VA=004BAEDB
c3_at 0x9edb, 5, call near 0x4baa5c ; VA=004BAEE0
c3_at 0x9ee0, 1, pop ecx ; VA=004BAEE5
c3_at 0x9ee1, 5, mov byte [dword 0x901b36], al ; VA=004BAEE6
c3_at 0x9ee6, 1, push ebp ; VA=004BAEEB
c3_at 0x9ee7, 5, mov eax, strict dword 0x4bbf9c ; VA=004BAEEC
c3_at 0x9eec, 5, call near 0x4baa5c ; VA=004BAEF1
c3_at 0x9ef1, 1, pop ecx ; VA=004BAEF6
c3_at 0x9ef2, 5, mov byte [dword 0x901b37], al ; VA=004BAEF7
c3_at 0x9ef7, 1, push ebp ; VA=004BAEFC
c3_at 0x9ef8, 5, mov eax, strict dword 0x4bbfbc ; VA=004BAEFD
c3_at 0x9efd, 5, call near 0x4baa5c ; VA=004BAF02
c3_at 0x9f02, 1, pop ecx ; VA=004BAF07
c3_at 0x9f03, 5, mov byte [dword 0x901b38], al ; VA=004BAF08
c3_at 0x9f08, 1, push ebp ; VA=004BAF0D
c3_at 0x9f09, 5, mov eax, strict dword 0x4bbfe0 ; VA=004BAF0E
c3_at 0x9f0e, 5, call near 0x4baa5c ; VA=004BAF13
c3_at 0x9f13, 1, pop ecx ; VA=004BAF18
c3_at 0x9f14, 5, mov byte [dword 0x901b39], al ; VA=004BAF19
c3_at 0x9f19, 1, push ebp ; VA=004BAF1E
c3_at 0x9f1a, 5, mov eax, strict dword 0x4bc000 ; VA=004BAF1F
c3_at 0x9f1f, 5, call near 0x4baa5c ; VA=004BAF24
c3_at 0x9f24, 1, pop ecx ; VA=004BAF29
c3_at 0x9f25, 5, mov byte [dword 0x901b3a], al ; VA=004BAF2A
c3_at 0x9f2a, 1, push ebp ; VA=004BAF2F
c3_at 0x9f2b, 5, mov eax, strict dword 0x4bc01c ; VA=004BAF30
c3_at 0x9f30, 5, call near 0x4baa5c ; VA=004BAF35
c3_at 0x9f35, 1, pop ecx ; VA=004BAF3A
c3_at 0x9f36, 5, mov byte [dword 0x901b3b], al ; VA=004BAF3B
c3_at 0x9f3b, 1, push ebp ; VA=004BAF40
c3_at 0x9f3c, 5, mov eax, strict dword 0x4bc03c ; VA=004BAF41
c3_at 0x9f41, 5, call near 0x4baa5c ; VA=004BAF46
c3_at 0x9f46, 1, pop ecx ; VA=004BAF4B
c3_at 0x9f47, 5, mov byte [dword 0x901b3c], al ; VA=004BAF4C
c3_at 0x9f4c, 1, push ebp ; VA=004BAF51
c3_at 0x9f4d, 5, mov eax, strict dword 0x4bc058 ; VA=004BAF52
c3_at 0x9f52, 5, call near 0x4baa5c ; VA=004BAF57
c3_at 0x9f57, 1, pop ecx ; VA=004BAF5C
c3_at 0x9f58, 5, mov byte [dword 0x901b3d], al ; VA=004BAF5D
c3_at 0x9f5d, 1, push ebp ; VA=004BAF62
c3_at 0x9f5e, 5, mov eax, strict dword 0x4bc078 ; VA=004BAF63
c3_at 0x9f63, 5, call near 0x4baa5c ; VA=004BAF68
c3_at 0x9f68, 1, pop ecx ; VA=004BAF6D
c3_at 0x9f69, 5, mov byte [dword 0x901b3e], al ; VA=004BAF6E
c3_at 0x9f6e, 1, push ebp ; VA=004BAF73
c3_at 0x9f6f, 5, mov eax, strict dword 0x4bc098 ; VA=004BAF74
c3_at 0x9f74, 5, call near 0x4baa5c ; VA=004BAF79
c3_at 0x9f79, 1, pop ecx ; VA=004BAF7E
c3_at 0x9f7a, 5, mov byte [dword 0x901b3f], al ; VA=004BAF7F
c3_at 0x9f7f, 1, push ebp ; VA=004BAF84
c3_at 0x9f80, 5, mov eax, strict dword 0x4bc0bc ; VA=004BAF85
c3_at 0x9f85, 5, call near 0x4baa5c ; VA=004BAF8A
c3_at 0x9f8a, 1, pop ecx ; VA=004BAF8F
c3_at 0x9f8b, 5, mov byte [dword 0x901b40], al ; VA=004BAF90
c3_at 0x9f90, 1, push ebp ; VA=004BAF95
c3_at 0x9f91, 5, mov eax, strict dword 0x4bc0e4 ; VA=004BAF96
c3_at 0x9f96, 5, call near 0x4baa5c ; VA=004BAF9B
c3_at 0x9f9b, 1, pop ecx ; VA=004BAFA0
c3_at 0x9f9c, 5, mov byte [dword 0x901b41], al ; VA=004BAFA1
c3_at 0x9fa1, 1, push ebp ; VA=004BAFA6
c3_at 0x9fa2, 5, mov eax, strict dword 0x4bc108 ; VA=004BAFA7
c3_at 0x9fa7, 5, call near 0x4baa5c ; VA=004BAFAC
c3_at 0x9fac, 1, pop ecx ; VA=004BAFB1
c3_at 0x9fad, 5, mov byte [dword 0x901b42], al ; VA=004BAFB2
c3_at 0x9fb2, 1, push ebp ; VA=004BAFB7
c3_at 0x9fb3, 5, mov eax, strict dword 0x4bc128 ; VA=004BAFB8
c3_at 0x9fb8, 5, call near 0x4baa5c ; VA=004BAFBD
c3_at 0x9fbd, 1, pop ecx ; VA=004BAFC2
c3_at 0x9fbe, 5, mov byte [dword 0x901b49], al ; VA=004BAFC3
c3_at 0x9fc3, 1, push ebp ; VA=004BAFC8
c3_at 0x9fc4, 5, mov eax, strict dword 0x4bc148 ; VA=004BAFC9
c3_at 0x9fc9, 5, call near 0x4baa5c ; VA=004BAFCE
c3_at 0x9fce, 1, pop ecx ; VA=004BAFD3
c3_at 0x9fcf, 5, mov byte [dword 0x901b43], al ; VA=004BAFD4
c3_at 0x9fd4, 1, push ebp ; VA=004BAFD9
c3_at 0x9fd5, 5, mov eax, strict dword 0x4bc170 ; VA=004BAFDA
c3_at 0x9fda, 5, call near 0x4baa5c ; VA=004BAFDF
c3_at 0x9fdf, 1, pop ecx ; VA=004BAFE4
c3_at 0x9fe0, 5, mov byte [dword 0x901b44], al ; VA=004BAFE5
c3_at 0x9fe5, 1, push ebp ; VA=004BAFEA
c3_at 0x9fe6, 5, mov eax, strict dword 0x4bc194 ; VA=004BAFEB
c3_at 0x9feb, 5, call near 0x4baa5c ; VA=004BAFF0
c3_at 0x9ff0, 1, pop ecx ; VA=004BAFF5
c3_at 0x9ff1, 5, mov byte [dword 0x901b45], al ; VA=004BAFF6
c3_at 0x9ff6, 1, push ebp ; VA=004BAFFB
c3_at 0x9ff7, 5, mov eax, strict dword 0x4bc1b8 ; VA=004BAFFC
c3_at 0x9ffc, 5, call near 0x4baa5c ; VA=004BB001
c3_at 0xa001, 1, pop ecx ; VA=004BB006
c3_at 0xa002, 5, mov byte [dword 0x901b46], al ; VA=004BB007
c3_at 0xa007, 1, push ebp ; VA=004BB00C
c3_at 0xa008, 5, mov eax, strict dword 0x4bc1dc ; VA=004BB00D
c3_at 0xa00d, 5, call near 0x4baa5c ; VA=004BB012
c3_at 0xa012, 1, pop ecx ; VA=004BB017
c3_at 0xa013, 5, mov byte [dword 0x901b47], al ; VA=004BB018
c3_at 0xa018, 1, push ebp ; VA=004BB01D
c3_at 0xa019, 5, mov eax, strict dword 0x4bc1f4 ; VA=004BB01E
c3_at 0xa01e, 5, call near 0x4baa5c ; VA=004BB023
c3_at 0xa023, 1, pop ecx ; VA=004BB028
c3_at 0xa024, 5, mov byte [dword 0x901b48], al ; VA=004BB029
c3_at 0xa029, 1, push ebp ; VA=004BB02E
c3_at 0xa02a, 5, mov eax, strict dword 0x4bc214 ; VA=004BB02F
c3_at 0xa02f, 5, call near 0x4baa5c ; VA=004BB034
c3_at 0xa034, 1, pop ecx ; VA=004BB039
c3_at 0xa035, 5, mov byte [dword 0x901b4a], al ; VA=004BB03A
c3_at 0xa03a, 1, push ebp ; VA=004BB03F
c3_at 0xa03b, 5, mov eax, strict dword 0x4bc228 ; VA=004BB040
c3_at 0xa040, 5, call near 0x4baa5c ; VA=004BB045
c3_at 0xa045, 1, pop ecx ; VA=004BB04A
c3_at 0xa046, 5, mov byte [dword 0x901b4b], al ; VA=004BB04B
c3_at 0xa04b, 1, push ebp ; VA=004BB050
c3_at 0xa04c, 5, mov eax, strict dword 0x4bc24c ; VA=004BB051
c3_at 0xa051, 5, call near 0x4baa5c ; VA=004BB056
c3_at 0xa056, 1, pop ecx ; VA=004BB05B
c3_at 0xa057, 5, mov byte [dword 0x901b4c], al ; VA=004BB05C
c3_at 0xa05c, 1, push ebp ; VA=004BB061
c3_at 0xa05d, 5, mov eax, strict dword 0x4bc270 ; VA=004BB062
c3_at 0xa062, 5, call near 0x4baa5c ; VA=004BB067
c3_at 0xa067, 1, pop ecx ; VA=004BB06C
c3_at 0xa068, 5, mov byte [dword 0x901b4d], al ; VA=004BB06D
c3_at 0xa06d, 1, push ebp ; VA=004BB072
c3_at 0xa06e, 5, mov eax, strict dword 0x4bc298 ; VA=004BB073
c3_at 0xa073, 5, call near 0x4baa5c ; VA=004BB078
c3_at 0xa078, 1, pop ecx ; VA=004BB07D
c3_at 0xa079, 5, mov byte [dword 0x901b4e], al ; VA=004BB07E
c3_at 0xa07e, 1, push ebp ; VA=004BB083
c3_at 0xa07f, 5, mov eax, strict dword 0x4bc2c4 ; VA=004BB084
c3_at 0xa084, 5, call near 0x4baa5c ; VA=004BB089
c3_at 0xa089, 1, pop ecx ; VA=004BB08E
c3_at 0xa08a, 5, mov byte [dword 0x901b4f], al ; VA=004BB08F
c3_at 0xa08f, 1, push ebp ; VA=004BB094
c3_at 0xa090, 5, mov eax, strict dword 0x4bc2e8 ; VA=004BB095
c3_at 0xa095, 5, call near 0x4baa5c ; VA=004BB09A
c3_at 0xa09a, 1, pop ecx ; VA=004BB09F
c3_at 0xa09b, 5, mov byte [dword 0x901b50], al ; VA=004BB0A0
c3_at 0xa0a0, 1, push ebp ; VA=004BB0A5
c3_at 0xa0a1, 5, mov eax, strict dword 0x4bc310 ; VA=004BB0A6
c3_at 0xa0a6, 5, call near 0x4baa5c ; VA=004BB0AB
c3_at 0xa0ab, 1, pop ecx ; VA=004BB0B0
c3_at 0xa0ac, 5, mov byte [dword 0x901b51], al ; VA=004BB0B1
c3_at 0xa0b1, 1, push ebp ; VA=004BB0B6
c3_at 0xa0b2, 5, mov eax, strict dword 0x4bc330 ; VA=004BB0B7
c3_at 0xa0b7, 5, call near 0x4baa5c ; VA=004BB0BC
c3_at 0xa0bc, 1, pop ecx ; VA=004BB0C1
c3_at 0xa0bd, 5, mov byte [dword 0x901b52], al ; VA=004BB0C2
c3_at 0xa0c2, 1, push ebp ; VA=004BB0C7
c3_at 0xa0c3, 5, mov eax, strict dword 0x4bc358 ; VA=004BB0C8
c3_at 0xa0c8, 5, call near 0x4baa5c ; VA=004BB0CD
c3_at 0xa0cd, 1, pop ecx ; VA=004BB0D2
c3_at 0xa0ce, 5, mov byte [dword 0x901b53], al ; VA=004BB0D3
c3_at 0xa0d3, 1, push ebp ; VA=004BB0D8
c3_at 0xa0d4, 5, mov eax, strict dword 0x4bc378 ; VA=004BB0D9
c3_at 0xa0d9, 5, call near 0x4baa5c ; VA=004BB0DE
c3_at 0xa0de, 1, pop ecx ; VA=004BB0E3
c3_at 0xa0df, 5, mov byte [dword 0x901b54], al ; VA=004BB0E4
c3_at 0xa0e4, 1, push ebp ; VA=004BB0E9
c3_at 0xa0e5, 5, mov eax, strict dword 0x4bc39c ; VA=004BB0EA
c3_at 0xa0ea, 5, call near 0x4baa5c ; VA=004BB0EF
c3_at 0xa0ef, 1, pop ecx ; VA=004BB0F4
c3_at 0xa0f0, 5, mov byte [dword 0x901b55], al ; VA=004BB0F5
c3_at 0xa0f5, 1, push ebp ; VA=004BB0FA
c3_at 0xa0f6, 5, mov eax, strict dword 0x4bc3c0 ; VA=004BB0FB
c3_at 0xa0fb, 5, call near 0x4baa5c ; VA=004BB100
c3_at 0xa100, 1, pop ecx ; VA=004BB105
c3_at 0xa101, 5, mov byte [dword 0x901b56], al ; VA=004BB106
c3_at 0xa106, 1, push ebp ; VA=004BB10B
c3_at 0xa107, 5, mov eax, strict dword 0x4bc3e0 ; VA=004BB10C
c3_at 0xa10c, 5, call near 0x4baa5c ; VA=004BB111
c3_at 0xa111, 1, pop ecx ; VA=004BB116
c3_at 0xa112, 5, mov byte [dword 0x901b57], al ; VA=004BB117
c3_at 0xa117, 1, push ebp ; VA=004BB11C
c3_at 0xa118, 5, mov eax, strict dword 0x4bc400 ; VA=004BB11D
c3_at 0xa11d, 5, call near 0x4baa5c ; VA=004BB122
c3_at 0xa122, 1, pop ecx ; VA=004BB127
c3_at 0xa123, 5, mov byte [dword 0x901b58], al ; VA=004BB128
c3_at 0xa128, 1, push ebp ; VA=004BB12D
c3_at 0xa129, 5, mov eax, strict dword 0x4bc420 ; VA=004BB12E
c3_at 0xa12e, 5, call near 0x4baa5c ; VA=004BB133
c3_at 0xa133, 1, pop ecx ; VA=004BB138
c3_at 0xa134, 5, mov byte [dword 0x901b59], al ; VA=004BB139
c3_at 0xa139, 1, push ebp ; VA=004BB13E
c3_at 0xa13a, 5, mov eax, strict dword 0x4bc448 ; VA=004BB13F
c3_at 0xa13f, 5, call near 0x4baa5c ; VA=004BB144
c3_at 0xa144, 1, pop ecx ; VA=004BB149
c3_at 0xa145, 5, mov byte [dword 0x901b5a], al ; VA=004BB14A
c3_at 0xa14a, 1, push ebp ; VA=004BB14F
c3_at 0xa14b, 5, mov eax, strict dword 0x4bc46c ; VA=004BB150
c3_at 0xa150, 5, call near 0x4baa5c ; VA=004BB155
c3_at 0xa155, 1, pop ecx ; VA=004BB15A
c3_at 0xa156, 5, mov byte [dword 0x901b5b], al ; VA=004BB15B
c3_at 0xa15b, 1, push ebp ; VA=004BB160
c3_at 0xa15c, 5, mov eax, strict dword 0x4bc494 ; VA=004BB161
c3_at 0xa161, 5, call near 0x4baa5c ; VA=004BB166
c3_at 0xa166, 1, pop ecx ; VA=004BB16B
c3_at 0xa167, 5, mov byte [dword 0x901b5c], al ; VA=004BB16C
c3_at 0xa16c, 1, push ebp ; VA=004BB171
c3_at 0xa16d, 5, mov eax, strict dword 0x4bc4b8 ; VA=004BB172
c3_at 0xa172, 5, call near 0x4baa5c ; VA=004BB177
c3_at 0xa177, 1, pop ecx ; VA=004BB17C
c3_at 0xa178, 5, mov byte [dword 0x901b5d], al ; VA=004BB17D
c3_at 0xa17d, 1, push ebp ; VA=004BB182
c3_at 0xa17e, 5, mov eax, strict dword 0x4bc4dc ; VA=004BB183
c3_at 0xa183, 5, call near 0x4baa5c ; VA=004BB188
c3_at 0xa188, 1, pop ecx ; VA=004BB18D
c3_at 0xa189, 5, mov byte [dword 0x901b5e], al ; VA=004BB18E
c3_at 0xa18e, 1, push ebp ; VA=004BB193
c3_at 0xa18f, 5, mov eax, strict dword 0x4bc4f8 ; VA=004BB194
c3_at 0xa194, 5, call near 0x4baa5c ; VA=004BB199
c3_at 0xa199, 1, pop ecx ; VA=004BB19E
c3_at 0xa19a, 5, mov byte [dword 0x901b5f], al ; VA=004BB19F
c3_at 0xa19f, 1, push ebp ; VA=004BB1A4
c3_at 0xa1a0, 5, mov eax, strict dword 0x4bc51c ; VA=004BB1A5
c3_at 0xa1a5, 5, call near 0x4baa5c ; VA=004BB1AA
c3_at 0xa1aa, 1, pop ecx ; VA=004BB1AF
c3_at 0xa1ab, 5, mov byte [dword 0x901b60], al ; VA=004BB1B0
c3_at 0xa1b0, 1, push ebp ; VA=004BB1B5
c3_at 0xa1b1, 5, mov eax, strict dword 0x4bc53c ; VA=004BB1B6
c3_at 0xa1b6, 5, call near 0x4baa5c ; VA=004BB1BB
c3_at 0xa1bb, 1, pop ecx ; VA=004BB1C0
c3_at 0xa1bc, 5, mov byte [dword 0x901b61], al ; VA=004BB1C1
c3_at 0xa1c1, 1, push ebp ; VA=004BB1C6
c3_at 0xa1c2, 5, mov eax, strict dword 0x4bc558 ; VA=004BB1C7
c3_at 0xa1c7, 5, call near 0x4baa5c ; VA=004BB1CC
c3_at 0xa1cc, 1, pop ecx ; VA=004BB1D1
c3_at 0xa1cd, 5, mov byte [dword 0x901b62], al ; VA=004BB1D2
c3_at 0xa1d2, 1, push ebp ; VA=004BB1D7
c3_at 0xa1d3, 5, mov eax, strict dword 0x4bc57c ; VA=004BB1D8
c3_at 0xa1d8, 5, call near 0x4baa5c ; VA=004BB1DD
c3_at 0xa1dd, 1, pop ecx ; VA=004BB1E2
c3_at 0xa1de, 5, mov byte [dword 0x901b63], al ; VA=004BB1E3
c3_at 0xa1e3, 1, push ebp ; VA=004BB1E8
c3_at 0xa1e4, 5, mov eax, strict dword 0x4bc5a0 ; VA=004BB1E9
c3_at 0xa1e9, 5, call near 0x4baa5c ; VA=004BB1EE
c3_at 0xa1ee, 1, pop ecx ; VA=004BB1F3
c3_at 0xa1ef, 5, mov byte [dword 0x901b64], al ; VA=004BB1F4
c3_at 0xa1f4, 1, push ebp ; VA=004BB1F9
c3_at 0xa1f5, 5, mov eax, strict dword 0x4bc5c0 ; VA=004BB1FA
c3_at 0xa1fa, 5, call near 0x4baa5c ; VA=004BB1FF
c3_at 0xa1ff, 1, pop ecx ; VA=004BB204
c3_at 0xa200, 5, mov byte [dword 0x901b65], al ; VA=004BB205
c3_at 0xa205, 1, push ebp ; VA=004BB20A
c3_at 0xa206, 5, mov eax, strict dword 0x4bc5e8 ; VA=004BB20B
c3_at 0xa20b, 5, call near 0x4baa5c ; VA=004BB210
c3_at 0xa210, 1, pop ecx ; VA=004BB215
c3_at 0xa211, 5, mov byte [dword 0x901b66], al ; VA=004BB216
c3_at 0xa216, 1, push ebp ; VA=004BB21B
c3_at 0xa217, 5, mov eax, strict dword 0x4bc60c ; VA=004BB21C
c3_at 0xa21c, 5, call near 0x4baa5c ; VA=004BB221
c3_at 0xa221, 1, pop ecx ; VA=004BB226
c3_at 0xa222, 5, mov byte [dword 0x901b67], al ; VA=004BB227
c3_at 0xa227, 1, push ebp ; VA=004BB22C
c3_at 0xa228, 5, mov eax, strict dword 0x4bc630 ; VA=004BB22D
c3_at 0xa22d, 5, call near 0x4baa5c ; VA=004BB232
c3_at 0xa232, 1, pop ecx ; VA=004BB237
c3_at 0xa233, 5, mov byte [dword 0x901b68], al ; VA=004BB238
c3_at 0xa238, 1, push ebp ; VA=004BB23D
c3_at 0xa239, 5, mov eax, strict dword 0x4bc654 ; VA=004BB23E
c3_at 0xa23e, 5, call near 0x4baa5c ; VA=004BB243
c3_at 0xa243, 1, pop ecx ; VA=004BB248
c3_at 0xa244, 5, mov byte [dword 0x901b69], al ; VA=004BB249
c3_at 0xa249, 1, push ebp ; VA=004BB24E
c3_at 0xa24a, 5, mov eax, strict dword 0x4bc670 ; VA=004BB24F
c3_at 0xa24f, 5, call near 0x4baa5c ; VA=004BB254
c3_at 0xa254, 1, pop ecx ; VA=004BB259
c3_at 0xa255, 5, mov byte [dword 0x901b6a], al ; VA=004BB25A
c3_at 0xa25a, 1, push ebp ; VA=004BB25F
c3_at 0xa25b, 5, mov eax, strict dword 0x4bc694 ; VA=004BB260
c3_at 0xa260, 5, call near 0x4baa5c ; VA=004BB265
c3_at 0xa265, 1, pop ecx ; VA=004BB26A
c3_at 0xa266, 5, mov byte [dword 0x901b6b], al ; VA=004BB26B
c3_at 0xa26b, 1, push ebp ; VA=004BB270
c3_at 0xa26c, 5, mov eax, strict dword 0x4bc6b4 ; VA=004BB271
c3_at 0xa271, 5, call near 0x4baa5c ; VA=004BB276
c3_at 0xa276, 1, pop ecx ; VA=004BB27B
c3_at 0xa277, 5, mov byte [dword 0x901b6c], al ; VA=004BB27C
c3_at 0xa27c, 1, push ebp ; VA=004BB281
c3_at 0xa27d, 5, mov eax, strict dword 0x4bc6d4 ; VA=004BB282
c3_at 0xa282, 5, call near 0x4baa5c ; VA=004BB287
c3_at 0xa287, 1, pop ecx ; VA=004BB28C
c3_at 0xa288, 5, mov byte [dword 0x901b6d], al ; VA=004BB28D
c3_at 0xa28d, 1, push ebp ; VA=004BB292
c3_at 0xa28e, 5, mov eax, strict dword 0x4bc700 ; VA=004BB293
c3_at 0xa293, 5, call near 0x4baa5c ; VA=004BB298
c3_at 0xa298, 1, pop ecx ; VA=004BB29D
c3_at 0xa299, 5, mov byte [dword 0x901b6e], al ; VA=004BB29E
c3_at 0xa29e, 1, push ebp ; VA=004BB2A3
c3_at 0xa29f, 5, mov eax, strict dword 0x4bc720 ; VA=004BB2A4
c3_at 0xa2a4, 5, call near 0x4baa5c ; VA=004BB2A9
c3_at 0xa2a9, 1, pop ecx ; VA=004BB2AE
c3_at 0xa2aa, 5, mov byte [dword 0x901b6f], al ; VA=004BB2AF
c3_at 0xa2af, 1, push ebp ; VA=004BB2B4
c3_at 0xa2b0, 5, mov eax, strict dword 0x4bc73c ; VA=004BB2B5
c3_at 0xa2b5, 5, call near 0x4baa5c ; VA=004BB2BA
c3_at 0xa2ba, 1, pop ecx ; VA=004BB2BF
c3_at 0xa2bb, 5, mov byte [dword 0x901b70], al ; VA=004BB2C0
c3_at 0xa2c0, 1, push ebp ; VA=004BB2C5
c3_at 0xa2c1, 5, mov eax, strict dword 0x4bc764 ; VA=004BB2C6
c3_at 0xa2c6, 5, call near 0x4baa5c ; VA=004BB2CB
c3_at 0xa2cb, 1, pop ecx ; VA=004BB2D0
c3_at 0xa2cc, 5, mov byte [dword 0x901b71], al ; VA=004BB2D1
c3_at 0xa2d1, 1, push ebp ; VA=004BB2D6
c3_at 0xa2d2, 5, mov eax, strict dword 0x4bc780 ; VA=004BB2D7
c3_at 0xa2d7, 5, call near 0x4baa5c ; VA=004BB2DC
c3_at 0xa2dc, 1, pop ecx ; VA=004BB2E1
c3_at 0xa2dd, 5, mov byte [dword 0x901b72], al ; VA=004BB2E2
c3_at 0xa2e2, 1, push ebp ; VA=004BB2E7
c3_at 0xa2e3, 5, mov eax, strict dword 0x4bc798 ; VA=004BB2E8
c3_at 0xa2e8, 5, call near 0x4baa5c ; VA=004BB2ED
c3_at 0xa2ed, 1, pop ecx ; VA=004BB2F2
c3_at 0xa2ee, 5, mov byte [dword 0x901b73], al ; VA=004BB2F3
c3_at 0xa2f3, 1, push ebp ; VA=004BB2F8
c3_at 0xa2f4, 5, mov eax, strict dword 0x4bc7c4 ; VA=004BB2F9
c3_at 0xa2f9, 5, call near 0x4baa5c ; VA=004BB2FE
c3_at 0xa2fe, 1, pop ecx ; VA=004BB303
c3_at 0xa2ff, 5, mov byte [dword 0x901b74], al ; VA=004BB304
c3_at 0xa304, 1, push ebp ; VA=004BB309
c3_at 0xa305, 5, mov eax, strict dword 0x4bc7e0 ; VA=004BB30A
c3_at 0xa30a, 5, call near 0x4baa5c ; VA=004BB30F
c3_at 0xa30f, 1, pop ecx ; VA=004BB314
c3_at 0xa310, 5, mov byte [dword 0x901b75], al ; VA=004BB315
c3_at 0xa315, 1, push ebp ; VA=004BB31A
c3_at 0xa316, 5, mov eax, strict dword 0x4bc808 ; VA=004BB31B
c3_at 0xa31b, 5, call near 0x4baa5c ; VA=004BB320
c3_at 0xa320, 1, pop ecx ; VA=004BB325
c3_at 0xa321, 5, mov byte [dword 0x901b76], al ; VA=004BB326
c3_at 0xa326, 1, push ebp ; VA=004BB32B
c3_at 0xa327, 5, mov eax, strict dword 0x4bc828 ; VA=004BB32C
c3_at 0xa32c, 5, call near 0x4baa5c ; VA=004BB331
c3_at 0xa331, 1, pop ecx ; VA=004BB336
c3_at 0xa332, 5, mov byte [dword 0x901b77], al ; VA=004BB337
c3_at 0xa337, 1, push ebp ; VA=004BB33C
c3_at 0xa338, 5, mov eax, strict dword 0x4bc84c ; VA=004BB33D
c3_at 0xa33d, 5, call near 0x4baa5c ; VA=004BB342
c3_at 0xa342, 1, pop ecx ; VA=004BB347
c3_at 0xa343, 5, mov byte [dword 0x901b78], al ; VA=004BB348
c3_at 0xa348, 1, push ebp ; VA=004BB34D
c3_at 0xa349, 5, mov eax, strict dword 0x4bc860 ; VA=004BB34E
c3_at 0xa34e, 5, call near 0x4baa5c ; VA=004BB353
c3_at 0xa353, 1, pop ecx ; VA=004BB358
c3_at 0xa354, 5, mov byte [dword 0x901b79], al ; VA=004BB359
c3_at 0xa359, 1, push ebp ; VA=004BB35E
c3_at 0xa35a, 5, mov eax, strict dword 0x4bc874 ; VA=004BB35F
c3_at 0xa35f, 5, call near 0x4baa5c ; VA=004BB364
c3_at 0xa364, 1, pop ecx ; VA=004BB369
c3_at 0xa365, 5, mov byte [dword 0x901b7a], al ; VA=004BB36A
c3_at 0xa36a, 1, push ebp ; VA=004BB36F
c3_at 0xa36b, 5, mov eax, strict dword 0x4bc888 ; VA=004BB370
c3_at 0xa370, 5, call near 0x4baa5c ; VA=004BB375
c3_at 0xa375, 1, pop ecx ; VA=004BB37A
c3_at 0xa376, 5, mov byte [dword 0x901b7b], al ; VA=004BB37B
c3_at 0xa37b, 1, push ebp ; VA=004BB380
c3_at 0xa37c, 5, mov eax, strict dword 0x4bc8a8 ; VA=004BB381
c3_at 0xa381, 5, call near 0x4baa5c ; VA=004BB386
c3_at 0xa386, 1, pop ecx ; VA=004BB38B
c3_at 0xa387, 5, mov byte [dword 0x901b7c], al ; VA=004BB38C
c3_at 0xa38c, 1, push ebp ; VA=004BB391
c3_at 0xa38d, 5, mov eax, strict dword 0x4bc8c4 ; VA=004BB392
c3_at 0xa392, 5, call near 0x4baa5c ; VA=004BB397
c3_at 0xa397, 1, pop ecx ; VA=004BB39C
c3_at 0xa398, 5, mov byte [dword 0x901b7d], al ; VA=004BB39D
c3_at 0xa39d, 1, push ebp ; VA=004BB3A2
c3_at 0xa39e, 5, mov eax, strict dword 0x4bc8ec ; VA=004BB3A3
c3_at 0xa3a3, 5, call near 0x4baa5c ; VA=004BB3A8
c3_at 0xa3a8, 1, pop ecx ; VA=004BB3AD
c3_at 0xa3a9, 5, mov byte [dword 0x901b7e], al ; VA=004BB3AE
c3_at 0xa3ae, 1, push ebp ; VA=004BB3B3
c3_at 0xa3af, 5, mov eax, strict dword 0x4bc910 ; VA=004BB3B4
c3_at 0xa3b4, 5, call near 0x4baa5c ; VA=004BB3B9
c3_at 0xa3b9, 1, pop ecx ; VA=004BB3BE
c3_at 0xa3ba, 5, mov byte [dword 0x901b7f], al ; VA=004BB3BF
c3_at 0xa3bf, 1, push ebp ; VA=004BB3C4
c3_at 0xa3c0, 5, mov eax, strict dword 0x4bc930 ; VA=004BB3C5
c3_at 0xa3c5, 5, call near 0x4baa5c ; VA=004BB3CA
c3_at 0xa3ca, 1, pop ecx ; VA=004BB3CF
c3_at 0xa3cb, 5, mov byte [dword 0x901b80], al ; VA=004BB3D0
c3_at 0xa3d0, 1, push ebp ; VA=004BB3D5
c3_at 0xa3d1, 5, mov eax, strict dword 0x4bc94c ; VA=004BB3D6
c3_at 0xa3d6, 5, call near 0x4baa5c ; VA=004BB3DB
c3_at 0xa3db, 1, pop ecx ; VA=004BB3E0
c3_at 0xa3dc, 5, mov byte [dword 0x901b81], al ; VA=004BB3E1
c3_at 0xa3e1, 1, push ebp ; VA=004BB3E6
c3_at 0xa3e2, 5, mov eax, strict dword 0x4bc96c ; VA=004BB3E7
c3_at 0xa3e7, 5, call near 0x4baa5c ; VA=004BB3EC
c3_at 0xa3ec, 1, pop ecx ; VA=004BB3F1
c3_at 0xa3ed, 5, mov byte [dword 0x901b82], al ; VA=004BB3F2
c3_at 0xa3f2, 1, push ebp ; VA=004BB3F7
c3_at 0xa3f3, 5, mov eax, strict dword 0x4bc988 ; VA=004BB3F8
c3_at 0xa3f8, 5, call near 0x4baa5c ; VA=004BB3FD
c3_at 0xa3fd, 1, pop ecx ; VA=004BB402
c3_at 0xa3fe, 5, mov byte [dword 0x901b83], al ; VA=004BB403
c3_at 0xa403, 1, push ebp ; VA=004BB408
c3_at 0xa404, 5, mov eax, strict dword 0x4bc9a8 ; VA=004BB409
c3_at 0xa409, 5, call near 0x4baa5c ; VA=004BB40E
c3_at 0xa40e, 1, pop ecx ; VA=004BB413
c3_at 0xa40f, 5, mov byte [dword 0x901b84], al ; VA=004BB414
c3_at 0xa414, 1, push ebp ; VA=004BB419
c3_at 0xa415, 5, mov eax, strict dword 0x4bc9d0 ; VA=004BB41A
c3_at 0xa41a, 5, call near 0x4baa5c ; VA=004BB41F
c3_at 0xa41f, 1, pop ecx ; VA=004BB424
c3_at 0xa420, 5, mov byte [dword 0x901b85], al ; VA=004BB425
c3_at 0xa425, 1, push ebp ; VA=004BB42A
c3_at 0xa426, 5, mov eax, strict dword 0x4bc9ec ; VA=004BB42B
c3_at 0xa42b, 5, call near 0x4baa5c ; VA=004BB430
c3_at 0xa430, 1, pop ecx ; VA=004BB435
c3_at 0xa431, 5, mov byte [dword 0x901b86], al ; VA=004BB436
c3_at 0xa436, 1, push ebp ; VA=004BB43B
c3_at 0xa437, 5, mov eax, strict dword 0x4bca10 ; VA=004BB43C
c3_at 0xa43c, 5, call near 0x4baa5c ; VA=004BB441
c3_at 0xa441, 1, pop ecx ; VA=004BB446
c3_at 0xa442, 5, mov byte [dword 0x901b87], al ; VA=004BB447
c3_at 0xa447, 1, push ebp ; VA=004BB44C
c3_at 0xa448, 5, mov eax, strict dword 0x4bca30 ; VA=004BB44D
c3_at 0xa44d, 5, call near 0x4baa5c ; VA=004BB452
c3_at 0xa452, 1, pop ecx ; VA=004BB457
c3_at 0xa453, 5, mov byte [dword 0x901b88], al ; VA=004BB458
c3_at 0xa458, 1, push ebp ; VA=004BB45D
c3_at 0xa459, 5, mov eax, strict dword 0x4bca50 ; VA=004BB45E
c3_at 0xa45e, 5, call near 0x4baa5c ; VA=004BB463
c3_at 0xa463, 1, pop ecx ; VA=004BB468
c3_at 0xa464, 5, mov byte [dword 0x901b89], al ; VA=004BB469
c3_at 0xa469, 1, push ebp ; VA=004BB46E
c3_at 0xa46a, 5, mov eax, strict dword 0x4bca74 ; VA=004BB46F
c3_at 0xa46f, 5, call near 0x4baa5c ; VA=004BB474
c3_at 0xa474, 1, pop ecx ; VA=004BB479
c3_at 0xa475, 5, mov byte [dword 0x901b8a], al ; VA=004BB47A
c3_at 0xa47a, 1, push ebp ; VA=004BB47F
c3_at 0xa47b, 5, mov eax, strict dword 0x4bca90 ; VA=004BB480
c3_at 0xa480, 5, call near 0x4baa5c ; VA=004BB485
c3_at 0xa485, 1, pop ecx ; VA=004BB48A
c3_at 0xa486, 5, mov byte [dword 0x901b8b], al ; VA=004BB48B
c3_at 0xa48b, 1, push ebp ; VA=004BB490
c3_at 0xa48c, 5, mov eax, strict dword 0x4bcab0 ; VA=004BB491
c3_at 0xa491, 5, call near 0x4baa5c ; VA=004BB496
c3_at 0xa496, 1, pop ecx ; VA=004BB49B
c3_at 0xa497, 5, mov byte [dword 0x901b8c], al ; VA=004BB49C
c3_at 0xa49c, 1, push ebp ; VA=004BB4A1
c3_at 0xa49d, 5, mov eax, strict dword 0x4bcad8 ; VA=004BB4A2
c3_at 0xa4a2, 5, call near 0x4baa5c ; VA=004BB4A7
c3_at 0xa4a7, 1, pop ecx ; VA=004BB4AC
c3_at 0xa4a8, 5, mov byte [dword 0x901b8d], al ; VA=004BB4AD
c3_at 0xa4ad, 1, push ebp ; VA=004BB4B2
c3_at 0xa4ae, 5, mov eax, strict dword 0x4bcafc ; VA=004BB4B3
c3_at 0xa4b3, 5, call near 0x4baa5c ; VA=004BB4B8
c3_at 0xa4b8, 1, pop ecx ; VA=004BB4BD
c3_at 0xa4b9, 5, mov byte [dword 0x901b8e], al ; VA=004BB4BE
c3_at 0xa4be, 1, push ebp ; VA=004BB4C3
c3_at 0xa4bf, 5, mov eax, strict dword 0x4bcb1c ; VA=004BB4C4
c3_at 0xa4c4, 5, call near 0x4baa5c ; VA=004BB4C9
c3_at 0xa4c9, 1, pop ecx ; VA=004BB4CE
c3_at 0xa4ca, 5, mov byte [dword 0x901b8f], al ; VA=004BB4CF
c3_at 0xa4cf, 1, push ebp ; VA=004BB4D4
c3_at 0xa4d0, 5, mov eax, strict dword 0x4bcb3c ; VA=004BB4D5
c3_at 0xa4d5, 5, call near 0x4baa5c ; VA=004BB4DA
c3_at 0xa4da, 1, pop ecx ; VA=004BB4DF
c3_at 0xa4db, 5, mov byte [dword 0x901b90], al ; VA=004BB4E0
c3_at 0xa4e0, 1, push ebp ; VA=004BB4E5
c3_at 0xa4e1, 5, mov eax, strict dword 0x4bcb64 ; VA=004BB4E6
c3_at 0xa4e6, 5, call near 0x4baa5c ; VA=004BB4EB
c3_at 0xa4eb, 1, pop ecx ; VA=004BB4F0
c3_at 0xa4ec, 5, mov byte [dword 0x901b91], al ; VA=004BB4F1
c3_at 0xa4f1, 1, push ebp ; VA=004BB4F6
c3_at 0xa4f2, 5, mov eax, strict dword 0x4bcb80 ; VA=004BB4F7
c3_at 0xa4f7, 5, call near 0x4baa5c ; VA=004BB4FC
c3_at 0xa4fc, 1, pop ecx ; VA=004BB501
c3_at 0xa4fd, 5, mov byte [dword 0x901b92], al ; VA=004BB502
c3_at 0xa502, 1, push ebp ; VA=004BB507
c3_at 0xa503, 5, mov eax, strict dword 0x4bcba4 ; VA=004BB508
c3_at 0xa508, 5, call near 0x4baa5c ; VA=004BB50D
c3_at 0xa50d, 1, pop ecx ; VA=004BB512
c3_at 0xa50e, 5, mov byte [dword 0x901b93], al ; VA=004BB513
c3_at 0xa513, 1, push ebp ; VA=004BB518
c3_at 0xa514, 5, mov eax, strict dword 0x4bcbc0 ; VA=004BB519
c3_at 0xa519, 5, call near 0x4baa5c ; VA=004BB51E
c3_at 0xa51e, 1, pop ecx ; VA=004BB523
c3_at 0xa51f, 5, mov byte [dword 0x901b94], al ; VA=004BB524
c3_at 0xa524, 1, push ebp ; VA=004BB529
c3_at 0xa525, 5, mov eax, strict dword 0x4bcbe4 ; VA=004BB52A
c3_at 0xa52a, 5, call near 0x4baa5c ; VA=004BB52F
c3_at 0xa52f, 1, pop ecx ; VA=004BB534
c3_at 0xa530, 5, mov byte [dword 0x901b95], al ; VA=004BB535
c3_at 0xa535, 1, push ebp ; VA=004BB53A
c3_at 0xa536, 5, mov eax, strict dword 0x4bcc00 ; VA=004BB53B
c3_at 0xa53b, 5, call near 0x4baa5c ; VA=004BB540
c3_at 0xa540, 1, pop ecx ; VA=004BB545
c3_at 0xa541, 5, mov byte [dword 0x901b96], al ; VA=004BB546
c3_at 0xa546, 1, push ebp ; VA=004BB54B
c3_at 0xa547, 5, mov eax, strict dword 0x4bcc20 ; VA=004BB54C
c3_at 0xa54c, 5, call near 0x4baa5c ; VA=004BB551
c3_at 0xa551, 1, pop ecx ; VA=004BB556
c3_at 0xa552, 5, mov byte [dword 0x901b97], al ; VA=004BB557
c3_at 0xa557, 1, push ebp ; VA=004BB55C
c3_at 0xa558, 5, mov eax, strict dword 0x4bcc40 ; VA=004BB55D
c3_at 0xa55d, 5, call near 0x4baa5c ; VA=004BB562
c3_at 0xa562, 1, pop ecx ; VA=004BB567
c3_at 0xa563, 5, mov byte [dword 0x901b98], al ; VA=004BB568
c3_at 0xa568, 1, push ebp ; VA=004BB56D
c3_at 0xa569, 5, mov eax, strict dword 0x4bcc64 ; VA=004BB56E
c3_at 0xa56e, 5, call near 0x4baa5c ; VA=004BB573
c3_at 0xa573, 1, pop ecx ; VA=004BB578
c3_at 0xa574, 5, mov byte [dword 0x901b99], al ; VA=004BB579
c3_at 0xa579, 1, push ebp ; VA=004BB57E
c3_at 0xa57a, 5, mov eax, strict dword 0x4bcc84 ; VA=004BB57F
c3_at 0xa57f, 5, call near 0x4baa5c ; VA=004BB584
c3_at 0xa584, 1, pop ecx ; VA=004BB589
c3_at 0xa585, 5, mov byte [dword 0x901b9a], al ; VA=004BB58A
c3_at 0xa58a, 1, push ebp ; VA=004BB58F
c3_at 0xa58b, 5, mov eax, strict dword 0x4bcca4 ; VA=004BB590
c3_at 0xa590, 5, call near 0x4baa5c ; VA=004BB595
c3_at 0xa595, 1, pop ecx ; VA=004BB59A
c3_at 0xa596, 5, mov byte [dword 0x901b9b], al ; VA=004BB59B
c3_at 0xa59b, 1, push ebp ; VA=004BB5A0
c3_at 0xa59c, 5, mov eax, strict dword 0x4bccc4 ; VA=004BB5A1
c3_at 0xa5a1, 5, call near 0x4baa5c ; VA=004BB5A6
c3_at 0xa5a6, 1, pop ecx ; VA=004BB5AB
c3_at 0xa5a7, 5, mov byte [dword 0x901b9c], al ; VA=004BB5AC
c3_at 0xa5ac, 1, push ebp ; VA=004BB5B1
c3_at 0xa5ad, 5, mov eax, strict dword 0x4bccec ; VA=004BB5B2
c3_at 0xa5b2, 5, call near 0x4baa5c ; VA=004BB5B7
c3_at 0xa5b7, 1, pop ecx ; VA=004BB5BC
c3_at 0xa5b8, 5, mov byte [dword 0x901b9d], al ; VA=004BB5BD
c3_at 0xa5bd, 1, push ebp ; VA=004BB5C2
c3_at 0xa5be, 5, mov eax, strict dword 0x4bcd08 ; VA=004BB5C3
c3_at 0xa5c3, 5, call near 0x4baa5c ; VA=004BB5C8
c3_at 0xa5c8, 1, pop ecx ; VA=004BB5CD
c3_at 0xa5c9, 5, mov byte [dword 0x901b9e], al ; VA=004BB5CE
c3_at 0xa5ce, 1, push ebp ; VA=004BB5D3
c3_at 0xa5cf, 5, mov eax, strict dword 0x4bcd30 ; VA=004BB5D4
c3_at 0xa5d4, 5, call near 0x4baa5c ; VA=004BB5D9
c3_at 0xa5d9, 1, pop ecx ; VA=004BB5DE
c3_at 0xa5da, 5, mov byte [dword 0x901b9f], al ; VA=004BB5DF
c3_at 0xa5df, 1, push ebp ; VA=004BB5E4
c3_at 0xa5e0, 5, mov eax, strict dword 0x4bcd54 ; VA=004BB5E5
c3_at 0xa5e5, 5, call near 0x4baa5c ; VA=004BB5EA
c3_at 0xa5ea, 1, pop ecx ; VA=004BB5EF
c3_at 0xa5eb, 5, mov byte [dword 0x901ba0], al ; VA=004BB5F0
c3_at 0xa5f0, 1, push ebp ; VA=004BB5F5
c3_at 0xa5f1, 5, mov eax, strict dword 0x4bcd74 ; VA=004BB5F6
c3_at 0xa5f6, 5, call near 0x4baa5c ; VA=004BB5FB
c3_at 0xa5fb, 1, pop ecx ; VA=004BB600
c3_at 0xa5fc, 5, mov byte [dword 0x901ba1], al ; VA=004BB601
c3_at 0xa601, 1, push ebp ; VA=004BB606
c3_at 0xa602, 5, mov eax, strict dword 0x4bcd90 ; VA=004BB607
c3_at 0xa607, 5, call near 0x4baa5c ; VA=004BB60C
c3_at 0xa60c, 1, pop ecx ; VA=004BB611
c3_at 0xa60d, 5, mov byte [dword 0x901ba2], al ; VA=004BB612
c3_at 0xa612, 1, push ebp ; VA=004BB617
c3_at 0xa613, 5, mov eax, strict dword 0x4bcdac ; VA=004BB618
c3_at 0xa618, 5, call near 0x4baa5c ; VA=004BB61D
c3_at 0xa61d, 1, pop ecx ; VA=004BB622
c3_at 0xa61e, 5, mov byte [dword 0x901ba3], al ; VA=004BB623
c3_at 0xa623, 1, push ebp ; VA=004BB628
c3_at 0xa624, 5, mov eax, strict dword 0x4bcdcc ; VA=004BB629
c3_at 0xa629, 5, call near 0x4baa5c ; VA=004BB62E
c3_at 0xa62e, 1, pop ecx ; VA=004BB633
c3_at 0xa62f, 5, mov byte [dword 0x901ba4], al ; VA=004BB634
c3_at 0xa634, 1, push ebp ; VA=004BB639
c3_at 0xa635, 5, mov eax, strict dword 0x4bcdf4 ; VA=004BB63A
c3_at 0xa63a, 5, call near 0x4baa5c ; VA=004BB63F
c3_at 0xa63f, 1, pop ecx ; VA=004BB644
c3_at 0xa640, 5, mov byte [dword 0x901ba5], al ; VA=004BB645
c3_at 0xa645, 1, push ebp ; VA=004BB64A
c3_at 0xa646, 5, mov eax, strict dword 0x4bce1c ; VA=004BB64B
c3_at 0xa64b, 5, call near 0x4baa5c ; VA=004BB650
c3_at 0xa650, 1, pop ecx ; VA=004BB655
c3_at 0xa651, 5, mov byte [dword 0x901ba6], al ; VA=004BB656
c3_at 0xa656, 1, push ebp ; VA=004BB65B
c3_at 0xa657, 5, mov eax, strict dword 0x4bce44 ; VA=004BB65C
c3_at 0xa65c, 5, call near 0x4baa5c ; VA=004BB661
c3_at 0xa661, 1, pop ecx ; VA=004BB666
c3_at 0xa662, 5, mov byte [dword 0x901ba7], al ; VA=004BB667
c3_at 0xa667, 1, push ebp ; VA=004BB66C
c3_at 0xa668, 5, mov eax, strict dword 0x4bce6c ; VA=004BB66D
c3_at 0xa66d, 5, call near 0x4baa5c ; VA=004BB672
c3_at 0xa672, 1, pop ecx ; VA=004BB677
c3_at 0xa673, 5, mov byte [dword 0x901ba8], al ; VA=004BB678
c3_at 0xa678, 1, push ebp ; VA=004BB67D
c3_at 0xa679, 5, mov eax, strict dword 0x4bce8c ; VA=004BB67E
c3_at 0xa67e, 5, call near 0x4baa5c ; VA=004BB683
c3_at 0xa683, 1, pop ecx ; VA=004BB688
c3_at 0xa684, 5, mov byte [dword 0x901ba9], al ; VA=004BB689
c3_at 0xa689, 1, push ebp ; VA=004BB68E
c3_at 0xa68a, 5, mov eax, strict dword 0x4bceb0 ; VA=004BB68F
c3_at 0xa68f, 5, call near 0x4baa5c ; VA=004BB694
c3_at 0xa694, 1, pop ecx ; VA=004BB699
c3_at 0xa695, 5, mov byte [dword 0x901baa], al ; VA=004BB69A
c3_at 0xa69a, 1, push ebp ; VA=004BB69F
c3_at 0xa69b, 5, mov eax, strict dword 0x4bced0 ; VA=004BB6A0
c3_at 0xa6a0, 5, call near 0x4baa5c ; VA=004BB6A5
c3_at 0xa6a5, 1, pop ecx ; VA=004BB6AA
c3_at 0xa6a6, 5, mov byte [dword 0x901bab], al ; VA=004BB6AB
c3_at 0xa6ab, 1, push ebp ; VA=004BB6B0
c3_at 0xa6ac, 5, mov eax, strict dword 0x4bcef4 ; VA=004BB6B1
c3_at 0xa6b1, 5, call near 0x4baa5c ; VA=004BB6B6
c3_at 0xa6b6, 1, pop ecx ; VA=004BB6BB
c3_at 0xa6b7, 5, mov byte [dword 0x901bac], al ; VA=004BB6BC
c3_at 0xa6bc, 1, push ebp ; VA=004BB6C1
c3_at 0xa6bd, 5, mov eax, strict dword 0x4bcf14 ; VA=004BB6C2
c3_at 0xa6c2, 5, call near 0x4baa5c ; VA=004BB6C7
c3_at 0xa6c7, 1, pop ecx ; VA=004BB6CC
c3_at 0xa6c8, 5, mov byte [dword 0x901bad], al ; VA=004BB6CD
c3_at 0xa6cd, 7, cmp byte [dword 0x901bad], strict byte 0 ; VA=004BB6D2
c3_at 0xa6d4, 2, je short 0x4bb6ec ; VA=004BB6D9
c3_at 0xa6d6, 5, push strict dword 0x8f4c8c ; VA=004BB6DB
c3_at 0xa6db, 5, push strict dword 0x84ff ; VA=004BB6E0
c3_at 0xa6e0, 5, call near 0x4afbbc ; VA=004BB6E5
c3_at 0xa6e5, 2, jmp short 0x4bb6f6 ; VA=004BB6EA
c3_at 0xa6e7, 10, mov dword [dword 0x8f4c8c], strict dword 0x3f800000 ; VA=004BB6EC
c3_at 0xa6f1, 1, push ebp ; VA=004BB6F6
c3_at 0xa6f2, 5, mov eax, strict dword 0x4bcf40 ; VA=004BB6F7
c3_at 0xa6f7, 5, call near 0x4baa5c ; VA=004BB6FC
c3_at 0xa6fc, 1, pop ecx ; VA=004BB701
c3_at 0xa6fd, 5, mov byte [dword 0x901bae], al ; VA=004BB702
c3_at 0xa702, 1, push ebp ; VA=004BB707
c3_at 0xa703, 5, mov eax, strict dword 0x4bcf60 ; VA=004BB708
c3_at 0xa708, 5, call near 0x4baa5c ; VA=004BB70D
c3_at 0xa70d, 1, pop ecx ; VA=004BB712
c3_at 0xa70e, 5, mov byte [dword 0x901baf], al ; VA=004BB713
c3_at 0xa713, 1, push ebp ; VA=004BB718
c3_at 0xa714, 5, mov eax, strict dword 0x4bcf7c ; VA=004BB719
c3_at 0xa719, 5, call near 0x4baa5c ; VA=004BB71E
c3_at 0xa71e, 1, pop ecx ; VA=004BB723
c3_at 0xa71f, 5, mov byte [dword 0x901bb0], al ; VA=004BB724
c3_at 0xa724, 1, push ebp ; VA=004BB729
c3_at 0xa725, 5, mov eax, strict dword 0x4bcf9c ; VA=004BB72A
c3_at 0xa72a, 5, call near 0x4baa5c ; VA=004BB72F
c3_at 0xa72f, 1, pop ecx ; VA=004BB734
c3_at 0xa730, 5, mov byte [dword 0x901bb1], al ; VA=004BB735
c3_at 0xa735, 1, push ebp ; VA=004BB73A
c3_at 0xa736, 5, mov eax, strict dword 0x4bcfc0 ; VA=004BB73B
c3_at 0xa73b, 5, call near 0x4baa5c ; VA=004BB740
c3_at 0xa740, 1, pop ecx ; VA=004BB745
c3_at 0xa741, 5, mov byte [dword 0x901bb2], al ; VA=004BB746
c3_at 0xa746, 1, push ebp ; VA=004BB74B
c3_at 0xa747, 5, mov eax, strict dword 0x4bcfe0 ; VA=004BB74C
c3_at 0xa74c, 5, call near 0x4baa5c ; VA=004BB751
c3_at 0xa751, 1, pop ecx ; VA=004BB756
c3_at 0xa752, 5, mov byte [dword 0x901bb3], al ; VA=004BB757
c3_at 0xa757, 1, push ebp ; VA=004BB75C
c3_at 0xa758, 5, mov eax, strict dword 0x4bd004 ; VA=004BB75D
c3_at 0xa75d, 5, call near 0x4baa5c ; VA=004BB762
c3_at 0xa762, 1, pop ecx ; VA=004BB767
c3_at 0xa763, 5, mov byte [dword 0x901bb4], al ; VA=004BB768
c3_at 0xa768, 1, push ebp ; VA=004BB76D
c3_at 0xa769, 5, mov eax, strict dword 0x4bd020 ; VA=004BB76E
c3_at 0xa76e, 5, call near 0x4baa5c ; VA=004BB773
c3_at 0xa773, 1, pop ecx ; VA=004BB778
c3_at 0xa774, 5, mov byte [dword 0x901bb5], al ; VA=004BB779
c3_at 0xa779, 1, push ebp ; VA=004BB77E
c3_at 0xa77a, 5, mov eax, strict dword 0x4bd048 ; VA=004BB77F
c3_at 0xa77f, 5, call near 0x4baa5c ; VA=004BB784
c3_at 0xa784, 1, pop ecx ; VA=004BB789
c3_at 0xa785, 5, mov byte [dword 0x901bb6], al ; VA=004BB78A
c3_at 0xa78a, 1, push ebp ; VA=004BB78F
c3_at 0xa78b, 5, mov eax, strict dword 0x4bd064 ; VA=004BB790
c3_at 0xa790, 5, call near 0x4baa5c ; VA=004BB795
c3_at 0xa795, 1, pop ecx ; VA=004BB79A
c3_at 0xa796, 5, mov byte [dword 0x901bb7], al ; VA=004BB79B
c3_at 0xa79b, 1, push ebp ; VA=004BB7A0
c3_at 0xa79c, 5, mov eax, strict dword 0x4bd088 ; VA=004BB7A1
c3_at 0xa7a1, 5, call near 0x4baa5c ; VA=004BB7A6
c3_at 0xa7a6, 1, pop ecx ; VA=004BB7AB
c3_at 0xa7a7, 5, mov byte [dword 0x901bb8], al ; VA=004BB7AC
c3_at 0xa7ac, 1, push ebp ; VA=004BB7B1
c3_at 0xa7ad, 5, mov eax, strict dword 0x4bd0a4 ; VA=004BB7B2
c3_at 0xa7b2, 5, call near 0x4baa5c ; VA=004BB7B7
c3_at 0xa7b7, 1, pop ecx ; VA=004BB7BC
c3_at 0xa7b8, 5, mov byte [dword 0x901bb9], al ; VA=004BB7BD
c3_at 0xa7bd, 1, push ebp ; VA=004BB7C2
c3_at 0xa7be, 5, mov eax, strict dword 0x4bd0c4 ; VA=004BB7C3
c3_at 0xa7c3, 5, call near 0x4baa5c ; VA=004BB7C8
c3_at 0xa7c8, 1, pop ecx ; VA=004BB7CD
c3_at 0xa7c9, 5, mov byte [dword 0x901bba], al ; VA=004BB7CE
c3_at 0xa7ce, 1, push ebp ; VA=004BB7D3
c3_at 0xa7cf, 5, mov eax, strict dword 0x4bd0e4 ; VA=004BB7D4
c3_at 0xa7d4, 5, call near 0x4baa5c ; VA=004BB7D9
c3_at 0xa7d9, 1, pop ecx ; VA=004BB7DE
c3_at 0xa7da, 5, mov byte [dword 0x901bbb], al ; VA=004BB7DF
c3_at 0xa7df, 1, push ebp ; VA=004BB7E4
c3_at 0xa7e0, 5, mov eax, strict dword 0x4bd104 ; VA=004BB7E5
c3_at 0xa7e5, 5, call near 0x4baa5c ; VA=004BB7EA
c3_at 0xa7ea, 1, pop ecx ; VA=004BB7EF
c3_at 0xa7eb, 5, mov byte [dword 0x901bbc], al ; VA=004BB7F0
c3_at 0xa7f0, 1, push ebp ; VA=004BB7F5
c3_at 0xa7f1, 5, mov eax, strict dword 0x4bd124 ; VA=004BB7F6
c3_at 0xa7f6, 5, call near 0x4baa5c ; VA=004BB7FB
c3_at 0xa7fb, 1, pop ecx ; VA=004BB800
c3_at 0xa7fc, 5, mov byte [dword 0x901bbd], al ; VA=004BB801
c3_at 0xa801, 1, push ebp ; VA=004BB806
c3_at 0xa802, 5, mov eax, strict dword 0x4bd140 ; VA=004BB807
c3_at 0xa807, 5, call near 0x4baa5c ; VA=004BB80C
c3_at 0xa80c, 1, pop ecx ; VA=004BB811
c3_at 0xa80d, 5, mov byte [dword 0x901bbe], al ; VA=004BB812
c3_at 0xa812, 1, push ebp ; VA=004BB817
c3_at 0xa813, 5, mov eax, strict dword 0x4bd164 ; VA=004BB818
c3_at 0xa818, 5, call near 0x4baa5c ; VA=004BB81D
c3_at 0xa81d, 1, pop ecx ; VA=004BB822
c3_at 0xa81e, 5, mov byte [dword 0x901bbf], al ; VA=004BB823
c3_at 0xa823, 1, push ebp ; VA=004BB828
c3_at 0xa824, 5, mov eax, strict dword 0x4bd180 ; VA=004BB829
c3_at 0xa829, 5, call near 0x4baa5c ; VA=004BB82E
c3_at 0xa82e, 1, pop ecx ; VA=004BB833
c3_at 0xa82f, 5, mov byte [dword 0x901bc0], al ; VA=004BB834
c3_at 0xa834, 1, push ebp ; VA=004BB839
c3_at 0xa835, 5, mov eax, strict dword 0x4bd1a4 ; VA=004BB83A
c3_at 0xa83a, 5, call near 0x4baa5c ; VA=004BB83F
c3_at 0xa83f, 1, pop ecx ; VA=004BB844
c3_at 0xa840, 5, mov byte [dword 0x901bc1], al ; VA=004BB845
c3_at 0xa845, 1, push ebp ; VA=004BB84A
c3_at 0xa846, 5, mov eax, strict dword 0x4bd1b8 ; VA=004BB84B
c3_at 0xa84b, 5, call near 0x4baa5c ; VA=004BB850
c3_at 0xa850, 1, pop ecx ; VA=004BB855
c3_at 0xa851, 5, mov byte [dword 0x901bc2], al ; VA=004BB856
c3_at 0xa856, 1, push ebp ; VA=004BB85B
c3_at 0xa857, 5, mov eax, strict dword 0x4bd1d4 ; VA=004BB85C
c3_at 0xa85c, 5, call near 0x4baa5c ; VA=004BB861
c3_at 0xa861, 1, pop ecx ; VA=004BB866
c3_at 0xa862, 5, mov byte [dword 0x901bc3], al ; VA=004BB867
c3_at 0xa867, 1, push ebp ; VA=004BB86C
c3_at 0xa868, 5, mov eax, strict dword 0x4bd1f0 ; VA=004BB86D
c3_at 0xa86d, 5, call near 0x4baa5c ; VA=004BB872
c3_at 0xa872, 1, pop ecx ; VA=004BB877
c3_at 0xa873, 5, mov byte [dword 0x901bc4], al ; VA=004BB878
c3_at 0xa878, 1, push ebp ; VA=004BB87D
c3_at 0xa879, 5, mov eax, strict dword 0x4bd210 ; VA=004BB87E
c3_at 0xa87e, 5, call near 0x4baa5c ; VA=004BB883
c3_at 0xa883, 1, pop ecx ; VA=004BB888
c3_at 0xa884, 5, mov byte [dword 0x901bc5], al ; VA=004BB889
c3_at 0xa889, 1, push ebp ; VA=004BB88E
c3_at 0xa88a, 5, mov eax, strict dword 0x4bd234 ; VA=004BB88F
c3_at 0xa88f, 5, call near 0x4baa5c ; VA=004BB894
c3_at 0xa894, 1, pop ecx ; VA=004BB899
c3_at 0xa895, 5, mov byte [dword 0x901bc6], al ; VA=004BB89A
c3_at 0xa89a, 1, push ebp ; VA=004BB89F
c3_at 0xa89b, 5, mov eax, strict dword 0x4bd25c ; VA=004BB8A0
c3_at 0xa8a0, 5, call near 0x4baa5c ; VA=004BB8A5
c3_at 0xa8a5, 1, pop ecx ; VA=004BB8AA
c3_at 0xa8a6, 5, mov byte [dword 0x901bc7], al ; VA=004BB8AB
c3_at 0xa8ab, 1, push ebp ; VA=004BB8B0
c3_at 0xa8ac, 5, mov eax, strict dword 0x4bd27c ; VA=004BB8B1
c3_at 0xa8b1, 5, call near 0x4baa5c ; VA=004BB8B6
c3_at 0xa8b6, 1, pop ecx ; VA=004BB8BB
c3_at 0xa8b7, 5, mov byte [dword 0x901bc8], al ; VA=004BB8BC
c3_at 0xa8bc, 1, push ebp ; VA=004BB8C1
c3_at 0xa8bd, 5, mov eax, strict dword 0x4bd298 ; VA=004BB8C2
c3_at 0xa8c2, 5, call near 0x4baa5c ; VA=004BB8C7
c3_at 0xa8c7, 1, pop ecx ; VA=004BB8CC
c3_at 0xa8c8, 5, mov byte [dword 0x901bc9], al ; VA=004BB8CD
c3_at 0xa8cd, 1, push ebp ; VA=004BB8D2
c3_at 0xa8ce, 5, mov eax, strict dword 0x4bd2b8 ; VA=004BB8D3
c3_at 0xa8d3, 5, call near 0x4baa5c ; VA=004BB8D8
c3_at 0xa8d8, 1, pop ecx ; VA=004BB8DD
c3_at 0xa8d9, 5, mov byte [dword 0x901bca], al ; VA=004BB8DE
c3_at 0xa8de, 1, push ebp ; VA=004BB8E3
c3_at 0xa8df, 5, mov eax, strict dword 0x4bd2dc ; VA=004BB8E4
c3_at 0xa8e4, 5, call near 0x4baa5c ; VA=004BB8E9
c3_at 0xa8e9, 1, pop ecx ; VA=004BB8EE
c3_at 0xa8ea, 5, mov byte [dword 0x901bcb], al ; VA=004BB8EF
c3_at 0xa8ef, 1, push ebp ; VA=004BB8F4
c3_at 0xa8f0, 5, mov eax, strict dword 0x4bd300 ; VA=004BB8F5
c3_at 0xa8f5, 5, call near 0x4baa5c ; VA=004BB8FA
c3_at 0xa8fa, 1, pop ecx ; VA=004BB8FF
c3_at 0xa8fb, 5, mov byte [dword 0x901bcc], al ; VA=004BB900
c3_at 0xa900, 1, push ebp ; VA=004BB905
c3_at 0xa901, 5, mov eax, strict dword 0x4bd320 ; VA=004BB906
c3_at 0xa906, 5, call near 0x4baa5c ; VA=004BB90B
c3_at 0xa90b, 1, pop ecx ; VA=004BB910
c3_at 0xa90c, 5, mov byte [dword 0x901bcd], al ; VA=004BB911
c3_at 0xa911, 1, push ebp ; VA=004BB916
c3_at 0xa912, 5, mov eax, strict dword 0x4bd348 ; VA=004BB917
c3_at 0xa917, 5, call near 0x4baa5c ; VA=004BB91C
c3_at 0xa91c, 1, pop ecx ; VA=004BB921
c3_at 0xa91d, 5, mov byte [dword 0x901bce], al ; VA=004BB922
c3_at 0xa922, 1, push ebp ; VA=004BB927
c3_at 0xa923, 5, mov eax, strict dword 0x4bd36c ; VA=004BB928
c3_at 0xa928, 5, call near 0x4baa5c ; VA=004BB92D
c3_at 0xa92d, 1, pop ecx ; VA=004BB932
c3_at 0xa92e, 5, mov byte [dword 0x901bcf], al ; VA=004BB933
c3_at 0xa933, 1, push ebp ; VA=004BB938
c3_at 0xa934, 5, mov eax, strict dword 0x4bd38c ; VA=004BB939
c3_at 0xa939, 5, call near 0x4baa5c ; VA=004BB93E
c3_at 0xa93e, 1, pop ecx ; VA=004BB943
c3_at 0xa93f, 5, mov byte [dword 0x901bd0], al ; VA=004BB944
c3_at 0xa944, 1, push ebp ; VA=004BB949
c3_at 0xa945, 5, mov eax, strict dword 0x4bd3ac ; VA=004BB94A
c3_at 0xa94a, 5, call near 0x4baa5c ; VA=004BB94F
c3_at 0xa94f, 1, pop ecx ; VA=004BB954
c3_at 0xa950, 5, mov byte [dword 0x901bd1], al ; VA=004BB955
c3_at 0xa955, 1, push ebp ; VA=004BB95A
c3_at 0xa956, 5, mov eax, strict dword 0x4bd3cc ; VA=004BB95B
c3_at 0xa95b, 5, call near 0x4baa5c ; VA=004BB960
c3_at 0xa960, 1, pop ecx ; VA=004BB965
c3_at 0xa961, 5, mov byte [dword 0x901bd2], al ; VA=004BB966
c3_at 0xa966, 1, push ebp ; VA=004BB96B
c3_at 0xa967, 5, mov eax, strict dword 0x4bd3ec ; VA=004BB96C
c3_at 0xa96c, 5, call near 0x4baa5c ; VA=004BB971
c3_at 0xa971, 1, pop ecx ; VA=004BB976
c3_at 0xa972, 5, mov byte [dword 0x901bd3], al ; VA=004BB977
c3_at 0xa977, 1, push ebp ; VA=004BB97C
c3_at 0xa978, 5, mov eax, strict dword 0x4bd410 ; VA=004BB97D
c3_at 0xa97d, 5, call near 0x4baa5c ; VA=004BB982
c3_at 0xa982, 1, pop ecx ; VA=004BB987
c3_at 0xa983, 5, mov byte [dword 0x901bd4], al ; VA=004BB988
c3_at 0xa988, 1, push ebp ; VA=004BB98D
c3_at 0xa989, 5, mov eax, strict dword 0x4bd434 ; VA=004BB98E
c3_at 0xa98e, 5, call near 0x4baa5c ; VA=004BB993
c3_at 0xa993, 1, pop ecx ; VA=004BB998
c3_at 0xa994, 5, mov byte [dword 0x901bd5], al ; VA=004BB999
c3_at 0xa999, 1, push ebp ; VA=004BB99E
c3_at 0xa99a, 5, mov eax, strict dword 0x4bd458 ; VA=004BB99F
c3_at 0xa99f, 5, call near 0x4baa5c ; VA=004BB9A4
c3_at 0xa9a4, 1, pop ecx ; VA=004BB9A9
c3_at 0xa9a5, 5, mov byte [dword 0x901bd6], al ; VA=004BB9AA
c3_at 0xa9aa, 1, push ebp ; VA=004BB9AF
c3_at 0xa9ab, 5, mov eax, strict dword 0x4bd484 ; VA=004BB9B0
c3_at 0xa9b0, 5, call near 0x4baa5c ; VA=004BB9B5
c3_at 0xa9b5, 1, pop ecx ; VA=004BB9BA
c3_at 0xa9b6, 5, mov byte [dword 0x901bd7], al ; VA=004BB9BB
c3_at 0xa9bb, 1, push ebp ; VA=004BB9C0
c3_at 0xa9bc, 5, mov eax, strict dword 0x4bd4a4 ; VA=004BB9C1
c3_at 0xa9c1, 5, call near 0x4baa5c ; VA=004BB9C6
c3_at 0xa9c6, 1, pop ecx ; VA=004BB9CB
c3_at 0xa9c7, 5, mov byte [dword 0x901bd8], al ; VA=004BB9CC
c3_at 0xa9cc, 1, push ebp ; VA=004BB9D1
c3_at 0xa9cd, 5, mov eax, strict dword 0x4bd4d4 ; VA=004BB9D2
c3_at 0xa9d2, 5, call near 0x4baa5c ; VA=004BB9D7
c3_at 0xa9d7, 1, pop ecx ; VA=004BB9DC
c3_at 0xa9d8, 5, mov byte [dword 0x901bd9], al ; VA=004BB9DD
c3_at 0xa9dd, 1, push ebp ; VA=004BB9E2
c3_at 0xa9de, 5, mov eax, strict dword 0x4bd4f0 ; VA=004BB9E3
c3_at 0xa9e3, 5, call near 0x4baa5c ; VA=004BB9E8
c3_at 0xa9e8, 1, pop ecx ; VA=004BB9ED
c3_at 0xa9e9, 5, mov byte [dword 0x901bda], al ; VA=004BB9EE
c3_at 0xa9ee, 1, push ebp ; VA=004BB9F3
c3_at 0xa9ef, 5, mov eax, strict dword 0x4bd510 ; VA=004BB9F4
c3_at 0xa9f4, 5, call near 0x4baa5c ; VA=004BB9F9
c3_at 0xa9f9, 1, pop ecx ; VA=004BB9FE
c3_at 0xa9fa, 5, mov byte [dword 0x901bdb], al ; VA=004BB9FF
c3_at 0xa9ff, 1, push ebp ; VA=004BBA04
c3_at 0xaa00, 5, mov eax, strict dword 0x4bd52c ; VA=004BBA05
c3_at 0xaa05, 5, call near 0x4baa5c ; VA=004BBA0A
c3_at 0xaa0a, 1, pop ecx ; VA=004BBA0F
c3_at 0xaa0b, 5, mov byte [dword 0x901bdc], al ; VA=004BBA10
c3_at 0xaa10, 1, push ebp ; VA=004BBA15
c3_at 0xaa11, 5, mov eax, strict dword 0x4bd554 ; VA=004BBA16
c3_at 0xaa16, 5, call near 0x4baa5c ; VA=004BBA1B
c3_at 0xaa1b, 1, pop ecx ; VA=004BBA20
c3_at 0xaa1c, 5, mov byte [dword 0x901bdd], al ; VA=004BBA21
c3_at 0xaa21, 1, push ebp ; VA=004BBA26
c3_at 0xaa22, 5, mov eax, strict dword 0x4bd578 ; VA=004BBA27
c3_at 0xaa27, 5, call near 0x4baa5c ; VA=004BBA2C
c3_at 0xaa2c, 1, pop ecx ; VA=004BBA31
c3_at 0xaa2d, 5, mov byte [dword 0x901bde], al ; VA=004BBA32
c3_at 0xaa32, 1, push ebp ; VA=004BBA37
c3_at 0xaa33, 5, mov eax, strict dword 0x4bd59c ; VA=004BBA38
c3_at 0xaa38, 5, call near 0x4baa5c ; VA=004BBA3D
c3_at 0xaa3d, 1, pop ecx ; VA=004BBA42
c3_at 0xaa3e, 5, mov byte [dword 0x901bdf], al ; VA=004BBA43
c3_at 0xaa43, 1, push ebp ; VA=004BBA48
c3_at 0xaa44, 5, mov eax, strict dword 0x4bd5b8 ; VA=004BBA49
c3_at 0xaa49, 5, call near 0x4baa5c ; VA=004BBA4E
c3_at 0xaa4e, 1, pop ecx ; VA=004BBA53
c3_at 0xaa4f, 5, mov byte [dword 0x901be0], al ; VA=004BBA54
c3_at 0xaa54, 1, push ebp ; VA=004BBA59
c3_at 0xaa55, 5, mov eax, strict dword 0x4bd5d8 ; VA=004BBA5A
c3_at 0xaa5a, 5, call near 0x4baa5c ; VA=004BBA5F
c3_at 0xaa5f, 1, pop ecx ; VA=004BBA64
c3_at 0xaa60, 5, mov byte [dword 0x901be1], al ; VA=004BBA65
c3_at 0xaa65, 1, push ebp ; VA=004BBA6A
c3_at 0xaa66, 5, mov eax, strict dword 0x4bd5f0 ; VA=004BBA6B
c3_at 0xaa6b, 5, call near 0x4baa5c ; VA=004BBA70
c3_at 0xaa70, 1, pop ecx ; VA=004BBA75
c3_at 0xaa71, 5, mov byte [dword 0x901be2], al ; VA=004BBA76
c3_at 0xaa76, 1, push ebp ; VA=004BBA7B
c3_at 0xaa77, 5, mov eax, strict dword 0x4bd610 ; VA=004BBA7C
c3_at 0xaa7c, 5, call near 0x4baa5c ; VA=004BBA81
c3_at 0xaa81, 1, pop ecx ; VA=004BBA86
c3_at 0xaa82, 5, mov byte [dword 0x901be3], al ; VA=004BBA87
c3_at 0xaa87, 1, push ebp ; VA=004BBA8C
c3_at 0xaa88, 5, mov eax, strict dword 0x4bd63c ; VA=004BBA8D
c3_at 0xaa8d, 5, call near 0x4baa5c ; VA=004BBA92
c3_at 0xaa92, 1, pop ecx ; VA=004BBA97
c3_at 0xaa93, 5, mov byte [dword 0x901be4], al ; VA=004BBA98
c3_at 0xaa98, 1, push ebp ; VA=004BBA9D
c3_at 0xaa99, 5, mov eax, strict dword 0x4bd658 ; VA=004BBA9E
c3_at 0xaa9e, 5, call near 0x4baa5c ; VA=004BBAA3
c3_at 0xaaa3, 1, pop ecx ; VA=004BBAA8
c3_at 0xaaa4, 5, mov byte [dword 0x901bf8], al ; VA=004BBAA9
c3_at 0xaaa9, 1, push ebp ; VA=004BBAAE
c3_at 0xaaaa, 5, mov eax, strict dword 0x4bd67c ; VA=004BBAAF
c3_at 0xaaaf, 5, call near 0x4baa5c ; VA=004BBAB4
c3_at 0xaab4, 1, pop ecx ; VA=004BBAB9
c3_at 0xaab5, 5, mov byte [dword 0x901bf9], al ; VA=004BBABA
c3_at 0xaaba, 5, push strict dword 0x189c1 ; VA=004BBABF
c3_at 0xaabf, 5, call near 0x4afec4 ; VA=004BBAC4
c3_at 0xaac4, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BBAC9
c3_at 0xaac6, 3, lea eax, [byte ebp - 4] ; VA=004BBACB
c3_at 0xaac9, 5, call near 0x4055f8 ; VA=004BBACE
c3_at 0xaace, 1, push ebp ; VA=004BBAD3
c3_at 0xaacf, 5, mov eax, strict dword 0x4bd6a0 ; VA=004BBAD4
c3_at 0xaad4, 5, call near 0x4baa5c ; VA=004BBAD9
c3_at 0xaad9, 1, pop ecx ; VA=004BBADE
c3_at 0xaada, 5, mov byte [dword 0x901bfb], al ; VA=004BBADF
c3_at 0xaadf, 1, push ebp ; VA=004BBAE4
c3_at 0xaae0, 5, mov eax, strict dword 0x4bd6c4 ; VA=004BBAE5
c3_at 0xaae5, 5, call near 0x4baa5c ; VA=004BBAEA
c3_at 0xaaea, 1, pop ecx ; VA=004BBAEF
c3_at 0xaaeb, 5, mov byte [dword 0x901bfa], al ; VA=004BBAF0
c3_at 0xaaf0, 1, push ebp ; VA=004BBAF5
c3_at 0xaaf1, 5, mov eax, strict dword 0x4bd6e8 ; VA=004BBAF6
c3_at 0xaaf6, 5, call near 0x4baa5c ; VA=004BBAFB
c3_at 0xaafb, 1, pop ecx ; VA=004BBB00
c3_at 0xaafc, 5, mov byte [dword 0x901bfc], al ; VA=004BBB01
c3_at 0xab01, 5, call near 0x4bd754 ; VA=004BBB06
c3_at 0xab06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BBB0B
c3_at 0xab08, 1, pop edx ; VA=004BBB0D
c3_at 0xab09, 1, pop ecx ; VA=004BBB0E
c3_at 0xab0a, 1, pop ecx ; VA=004BBB0F
c3_at 0xab0b, 3, mov dword fs:[eax], edx ; VA=004BBB10
c3_at 0xab0e, 5, push strict dword 0x4bbb28 ; VA=004BBB13
c3_at 0xab13, 3, lea eax, [byte ebp - 4] ; VA=004BBB18
c3_at 0xab16, 5, call near 0x405400 ; VA=004BBB1B
c3_at 0xab1b, 1, ret ; VA=004BBB20
opaque 0xab1c, 0xbaf21, 0xf
; Pascal string operand C3GLProcedures.ReadImplementationProperties[499], VA 004BBB30..004BBB53
    dd -1, 26
    db `GL_ARB_blend_func_extended`
    db 0
opaque 0xab4e, 0xbaf53, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[516], VA 004BBB54..004BBB76
    dd -1, 25
    db `GL_ARB_color_buffer_float`
    db 0
opaque 0xab71, 0xbaf76, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[533], VA 004BBB78..004BBB95
    dd -1, 20
    db `GL_ARB_compatibility`
    db 0
opaque 0xab90, 0xbaf95, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[550], VA 004BBB98..004BBBB3
    dd -1, 18
    db `GL_ARB_copy_buffer`
    db 0
opaque 0xabae, 0xbafb3, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[567], VA 004BBBB4..004BBBD0
    dd -1, 19
    db `GL_ARB_debug_output`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[584], VA 004BBBD0..004BBBF2
    dd -1, 25
    db `GL_ARB_depth_buffer_float`
    db 0
opaque 0xabed, 0xbaff2, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[601], VA 004BBBF4..004BBC0F
    dd -1, 18
    db `GL_ARB_depth_clamp`
    db 0
opaque 0xac0a, 0xbb00f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[618], VA 004BBC10..004BBC2D
    dd -1, 20
    db `GL_ARB_depth_texture`
    db 0
opaque 0xac28, 0xbb02d, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[635], VA 004BBC30..004BBC4C
    dd -1, 19
    db `GL_ARB_draw_buffers`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[652], VA 004BBC4C..004BBC6E
    dd -1, 25
    db `GL_ARB_draw_buffers_blend`
    db 0
opaque 0xac69, 0xbb06e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[669], VA 004BBC70..004BBC99
    dd -1, 32
    db `GL_ARB_draw_elements_base_vertex`
    db 0
opaque 0xac94, 0xbb099, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[686], VA 004BBC9C..004BBCB9
    dd -1, 20
    db `GL_ARB_draw_indirect`
    db 0
opaque 0xacb4, 0xbb0b9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[703], VA 004BBCBC..004BBCDA
    dd -1, 21
    db `GL_ARB_draw_instanced`
    db 0
opaque 0xacd5, 0xbb0da, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[720], VA 004BBCDC..004BBCFD
    dd -1, 24
    db `GL_ARB_ES2_compatibility`
    db 0
opaque 0xacf8, 0xbb0fd, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[737], VA 004BBD00..004BBD28
    dd -1, 31
    db `GL_ARB_explicit_attrib_location`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[754], VA 004BBD28..004BBD52
    dd -1, 33
    db `GL_ARB_fragment_coord_conventions`
    db 0
opaque 0xad4d, 0xbb152, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[771], VA 004BBD54..004BBD74
    dd -1, 23
    db `GL_ARB_fragment_program`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[788], VA 004BBD74..004BBD9B
    dd -1, 30
    db `GL_ARB_fragment_program_shadow`
    db 0
opaque 0xad96, 0xbb19b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[805], VA 004BBD9C..004BBDBB
    dd -1, 22
    db `GL_ARB_fragment_shader`
    db 0
opaque 0xadb6, 0xbb1bb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[822], VA 004BBDBC..004BBDDE
    dd -1, 25
    db `GL_ARB_framebuffer_object`
    db 0
opaque 0xadd9, 0xbb1de, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[839], VA 004BBDE0..004BBE00
    dd -1, 23
    db `GL_ARB_framebuffer_sRGB`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[856], VA 004BBE00..004BBE20
    dd -1, 23
    db `GL_ARB_geometry_shader4`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[873], VA 004BBE20..004BBE42
    dd -1, 25
    db `GL_ARB_get_program_binary`
    db 0
opaque 0xae3d, 0xbb242, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[890], VA 004BBE44..004BBE63
    dd -1, 22
    db `GL_ARB_gpu_shader_fp64`
    db 0
opaque 0xae5e, 0xbb263, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[907], VA 004BBE64..004BBE7F
    dd -1, 18
    db `GL_ARB_gpu_shader5`
    db 0
opaque 0xae7a, 0xbb27f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[924], VA 004BBE80..004BBEA0
    dd -1, 23
    db `GL_ARB_half_float_pixel`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[941], VA 004BBEA0..004BBEC1
    dd -1, 24
    db `GL_ARB_half_float_vertex`
    db 0
opaque 0xaebc, 0xbb2c1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[958], VA 004BBEC4..004BBEDB
    dd -1, 14
    db `GL_ARB_imaging`
    db 0
opaque 0xaed6, 0xbb2db, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[975], VA 004BBEDC..004BBEFC
    dd -1, 23
    db `GL_ARB_instanced_arrays`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[992], VA 004BBEFC..004BBF1C
    dd -1, 23
    db `GL_ARB_map_buffer_range`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1009], VA 004BBF1C..004BBF3A
    dd -1, 21
    db `GL_ARB_matrix_palette`
    db 0
opaque 0xaf35, 0xbb33a, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1026], VA 004BBF3C..004BBF58
    dd -1, 19
    db ` GL_ARB_multisample`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1043], VA 004BBF58..004BBF74
    dd -1, 19
    db `GL_ARB_multitexture`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1060], VA 004BBF74..004BBF93
    dd -1, 22
    db `GL_ARB_occlusion_query`
    db 0
opaque 0xaf8e, 0xbb393, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1077], VA 004BBF94..004BBFB4
    dd -1, 23
    db `GL_ARB_occlusion_query2`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1094], VA 004BBFB4..004BBFD7
    dd -1, 26
    db `GL_ARB_pixel_buffer_object`
    db 0
opaque 0xafd2, 0xbb3d7, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1111], VA 004BBFD8..004BBFF8
    dd -1, 23
    db `GL_ARB_point_parameters`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1128], VA 004BBFF8..004BC014
    dd -1, 19
    db `GL_ARB_point_sprite`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1145], VA 004BC014..004BC034
    dd -1, 23
    db `GL_ARB_provoking_vertex`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1162], VA 004BC034..004BC04E
    dd -1, 17
    db `GL_ARB_robustness`
    db 0
opaque 0xb049, 0xbb44e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1179], VA 004BC050..004BC06E
    dd -1, 21
    db `GL_ARB_sample_shading`
    db 0
opaque 0xb069, 0xbb46e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1196], VA 004BC070..004BC08F
    dd -1, 22
    db `GL_ARB_sampler_objects`
    db 0
opaque 0xb08a, 0xbb48f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1213], VA 004BC090..004BC0B1
    dd -1, 24
    db `GL_ARB_seamless_cube_map`
    db 0
opaque 0xb0ac, 0xbb4b1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1230], VA 004BC0B4..004BC0DB
    dd -1, 30
    db `GL_ARB_separate_shader_objects`
    db 0
opaque 0xb0d6, 0xbb4db, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1247], VA 004BC0DC..004BC0FF
    dd -1, 26
    db `GL_ARB_shader_bit_encoding`
    db 0
opaque 0xb0fa, 0xbb4ff, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1264], VA 004BC100..004BC120
    dd -1, 23
    db `GL_ARB_shader_precision`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1281], VA 004BC120..004BC13E
    dd -1, 21
    db `GL_ARB_shader_objects`
    db 0
opaque 0xb139, 0xbb53e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1298], VA 004BC140..004BC165
    dd -1, 28
    db `GL_ARB_shader_stencil_export`
    db 0
opaque 0xb160, 0xbb565, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1315], VA 004BC168..004BC189
    dd -1, 24
    db `GL_ARB_shader_subroutine`
    db 0
opaque 0xb184, 0xbb589, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1332], VA 004BC18C..004BC1AE
    dd -1, 25
    db `GL_ARB_shader_texture_lod`
    db 0
opaque 0xb1a9, 0xbb5ae, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1349], VA 004BC1B0..004BC1D4
    dd -1, 27
    db `GL_ARB_shading_language_100`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1366], VA 004BC1D4..004BC1EA
    dd -1, 13
    db `GL_ARB_shadow`
    db 0
opaque 0xb1e5, 0xbb5ea, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1383], VA 004BC1EC..004BC20A
    dd -1, 21
    db `GL_ARB_shadow_ambient`
    db 0
opaque 0xb205, 0xbb60a, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1400], VA 004BC20C..004BC220
    dd -1, 11
    db `GL_ARB_sync`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1417], VA 004BC220..004BC243
    dd -1, 26
    db `GL_ARB_tessellation_shader`
    db 0
opaque 0xb23e, 0xbb643, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1434], VA 004BC244..004BC268
    dd -1, 27
    db `GL_ARB_texture_border_clamp`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1451], VA 004BC268..004BC28D
    dd -1, 28
    db `GL_ARB_texture_buffer_object`
    db 0
opaque 0xb288, 0xbb68d, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1468], VA 004BC290..004BC2BB
    dd -1, 34
    db `GL_ARB_texture_buffer_object_rgb32`
    db 0
opaque 0xb2b6, 0xbb6bb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1485], VA 004BC2BC..004BC2DF
    dd -1, 26
    db `GL_ARB_texture_compression`
    db 0
opaque 0xb2da, 0xbb6df, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1502], VA 004BC2E0..004BC308
    dd -1, 31
    db `GL_ARB_texture_compression_rgtc`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1519], VA 004BC308..004BC328
    dd -1, 23
    db `GL_ARB_texture_cube_map`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1536], VA 004BC328..004BC34E
    dd -1, 29
    db `GL_ARB_texture_cube_map_array`
    db 0
opaque 0xb349, 0xbb74e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1553], VA 004BC350..004BC36F
    dd -1, 22
    db `GL_ARB_texture_env_add`
    db 0
opaque 0xb36a, 0xbb76f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1570], VA 004BC370..004BC393
    dd -1, 26
    db `GL_ARB_texture_env_combine`
    db 0
opaque 0xb38e, 0xbb793, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1587], VA 004BC394..004BC3B8
    dd -1, 27
    db `GL_ARB_texture_env_crossbar`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1604], VA 004BC3B8..004BC3D8
    dd -1, 23
    db `GL_ARB_texture_env_dot3`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1621], VA 004BC3D8..004BC3F5
    dd -1, 20
    db `GL_ARB_texture_float`
    db 0
opaque 0xb3f0, 0xbb7f5, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1638], VA 004BC3F8..004BC416
    dd -1, 21
    db `GL_ARB_texture_gather`
    db 0
opaque 0xb411, 0xbb816, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1655], VA 004BC418..004BC43F
    dd -1, 30
    db `GL_ARB_texture_mirrored_repeat`
    db 0
opaque 0xb43a, 0xbb83f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1672], VA 004BC440..004BC463
    dd -1, 26
    db `GL_ARB_texture_multisample`
    db 0
opaque 0xb45e, 0xbb863, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1689], VA 004BC464..004BC48C
    dd -1, 31
    db `GL_ARB_texture_non_power_of_two`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1706], VA 004BC48C..004BC4AD
    dd -1, 24
    db `GL_ARB_texture_query_lod`
    db 0
opaque 0xb4a8, 0xbb8ad, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1723], VA 004BC4B0..004BC4D1
    dd -1, 24
    db `GL_ARB_texture_rectangle`
    db 0
opaque 0xb4cc, 0xbb8d1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1740], VA 004BC4D4..004BC4EE
    dd -1, 17
    db `GL_ARB_texture_rg`
    db 0
opaque 0xb4e9, 0xbb8ee, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1757], VA 004BC4F0..004BC512
    dd -1, 25
    db `GL_ARB_texture_rgb10_a2ui`
    db 0
opaque 0xb50d, 0xbb912, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1774], VA 004BC514..004BC533
    dd -1, 22
    db `GL_ARB_texture_swizzle`
    db 0
opaque 0xb52e, 0xbb933, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1791], VA 004BC534..004BC54F
    dd -1, 18
    db `GL_ARB_timer_query`
    db 0
opaque 0xb54a, 0xbb94f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1808], VA 004BC550..004BC573
    dd -1, 26
    db `GL_ARB_transform_feedback2`
    db 0
opaque 0xb56e, 0xbb973, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1825], VA 004BC574..004BC597
    dd -1, 26
    db `GL_ARB_transform_feedback3`
    db 0
opaque 0xb592, 0xbb997, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1842], VA 004BC598..004BC5B8
    dd -1, 23
    db `GL_ARB_transpose_matrix`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1859], VA 004BC5B8..004BC5DD
    dd -1, 28
    db `GL_ARB_uniform_buffer_object`
    db 0
opaque 0xb5d8, 0xbb9dd, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1876], VA 004BC5E0..004BC601
    dd -1, 24
    db `GL_ARB_vertex_array_bgra`
    db 0
opaque 0xb5fc, 0xbba01, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1893], VA 004BC604..004BC627
    dd -1, 26
    db `GL_ARB_vertex_array_object`
    db 0
opaque 0xb622, 0xbba27, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1910], VA 004BC628..004BC64B
    dd -1, 26
    db `GL_ARB_vertex_attrib_64bit`
    db 0
opaque 0xb646, 0xbba4b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1927], VA 004BC64C..004BC668
    dd -1, 19
    db `GL_ARB_vertex_blend`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1944], VA 004BC668..004BC68C
    dd -1, 27
    db `GL_ARB_vertex_buffer_object`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1961], VA 004BC68C..004BC6AA
    dd -1, 21
    db `GL_ARB_vertex_program`
    db 0
opaque 0xb6a5, 0xbbaaa, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1978], VA 004BC6AC..004BC6C9
    dd -1, 20
    db `GL_ARB_vertex_shader`
    db 0
opaque 0xb6c4, 0xbbac9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[1995], VA 004BC6CC..004BC6F6
    dd -1, 33
    db `GL_ARB_vertex_type_2_10_10_10_rev`
    db 0
opaque 0xb6f1, 0xbbaf6, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2012], VA 004BC6F8..004BC716
    dd -1, 21
    db `GL_ARB_viewport_array`
    db 0
opaque 0xb711, 0xbbb16, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2029], VA 004BC718..004BC732
    dd -1, 17
    db `GL_ARB_window_pos`
    db 0
opaque 0xb72d, 0xbbb32, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2046], VA 004BC734..004BC75C
    dd -1, 31
    db `GL_ARB_texture_compression_bptc`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2063], VA 004BC75C..004BC778
    dd -1, 19
    db `GL_3DFX_multisample`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2080], VA 004BC778..004BC790
    dd -1, 15
    db `GL_3DFX_tbuffer`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2097], VA 004BC790..004BC7B9
    dd -1, 32
    db `GL_3DFX_texture_compression_FXT1`
    db 0
opaque 0xb7b4, 0xbbbb9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2114], VA 004BC7BC..004BC7D8
    dd -1, 19
    db `GL_ATI_draw_buffers`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2131], VA 004BC7D8..004BC7FF
    dd -1, 30
    db `GL_ATI_texture_compression_3dc`
    db 0
opaque 0xb7fa, 0xbbbff, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2148], VA 004BC800..004BC81D
    dd -1, 20
    db `GL_ATI_texture_float`
    db 0
opaque 0xb818, 0xbbc1d, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2165], VA 004BC820..004BC843
    dd -1, 26
    db `GL_ATI_texture_mirror_once`
    db 0
opaque 0xb83e, 0xbbc43, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2182], VA 004BC844..004BC857
    dd -1, 10
    db `GL_S3_s3tc`
    db 0
opaque 0xb852, 0xbbc57, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2199], VA 004BC858..004BC86C
    dd -1, 11
    db `GL_EXT_abgr`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2216], VA 004BC86C..004BC880
    dd -1, 11
    db `GL_EXT_bgra`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2233], VA 004BC880..004BC8A0
    dd -1, 23
    db `GL_EXT_bindable_uniform`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2250], VA 004BC8A0..004BC8BB
    dd -1, 18
    db `GL_EXT_blend_color`
    db 0
opaque 0xb8b6, 0xbbcbb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2267], VA 004BC8BC..004BC8E3
    dd -1, 30
    db `GL_EXT_blend_equation_separate`
    db 0
opaque 0xb8de, 0xbbce3, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2284], VA 004BC8E4..004BC907
    dd -1, 26
    db `GL_EXT_blend_func_separate`
    db 0
opaque 0xb902, 0xbbd07, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2301], VA 004BC908..004BC926
    dd -1, 21
    db `GL_EXT_blend_logic_op`
    db 0
opaque 0xb921, 0xbbd26, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2318], VA 004BC928..004BC944
    dd -1, 19
    db `GL_EXT_blend_minmax`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2335], VA 004BC944..004BC962
    dd -1, 21
    db `GL_EXT_blend_subtract`
    db 0
opaque 0xb95d, 0xbbd62, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2352], VA 004BC964..004BC97D
    dd -1, 16
    db `GL_EXT_Cg_shader`
    db 0
opaque 0xb978, 0xbbd7d, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2369], VA 004BC980..004BC9A0
    dd -1, 23
    db `GL_EXT_clip_volume_hint`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2386], VA 004BC9A0..004BC9C5
    dd -1, 28
    db `GL_EXT_compiled_vertex_array`
    db 0
opaque 0xb9c0, 0xbbdc5, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2403], VA 004BC9C8..004BC9E4
    dd -1, 19
    db `GL_EXT_copy_texture`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2420], VA 004BC9E4..004BCA05
    dd -1, 24
    db `GL_EXT_depth_bounds_test`
    db 0
opaque 0xba00, 0xbbe05, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2437], VA 004BCA08..004BCA25
    dd -1, 20
    db `GL_EXT_draw_buffers2`
    db 0
opaque 0xba20, 0xbbe25, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2454], VA 004BCA28..004BCA46
    dd -1, 21
    db `GL_EXT_draw_instanced`
    db 0
opaque 0xba41, 0xbbe46, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2471], VA 004BCA48..004BCA6B
    dd -1, 26
    db `GL_EXT_draw_range_elements`
    db 0
opaque 0xba66, 0xbbe6b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2488], VA 004BCA6C..004BCA85
    dd -1, 16
    db `GL_EXT_fog_coord`
    db 0
opaque 0xba80, 0xbbe85, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2505], VA 004BCA88..004BCAA8
    dd -1, 23
    db `GL_EXT_framebuffer_blit`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2522], VA 004BCAA8..004BCACF
    dd -1, 30
    db `GL_EXT_framebuffer_multisample`
    db 0
opaque 0xbaca, 0xbbecf, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2539], VA 004BCAD0..004BCAF2
    dd -1, 25
    db `GL_EXT_framebuffer_object`
    db 0
opaque 0xbaed, 0xbbef2, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2556], VA 004BCAF4..004BCB14
    dd -1, 23
    db `GL_EXT_framebuffer_sRGB`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2573], VA 004BCB14..004BCB34
    dd -1, 23
    db `GL_EXT_geometry_shader4`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2590], VA 004BCB34..004BCB5A
    dd -1, 29
    db `GL_EXT_gpu_program_parameters`
    db 0
opaque 0xbb55, 0xbbf5a, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2607], VA 004BCB5C..004BCB77
    dd -1, 18
    db `GL_EXT_gpu_shader4`
    db 0
opaque 0xbb72, 0xbbf77, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2624], VA 004BCB78..004BCB99
    dd -1, 24
    db `GL_EXT_multi_draw_arrays`
    db 0
opaque 0xbb94, 0xbbf99, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2641], VA 004BCB9C..004BCBB7
    dd -1, 18
    db `GL_EXT_multisample`
    db 0
opaque 0xbbb2, 0xbbfb7, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2658], VA 004BCBB8..004BCBDC
    dd -1, 27
    db `GL_EXT_packed_depth_stencil`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2675], VA 004BCBDC..004BCBF8
    dd -1, 19
    db `GL_EXT_packed_float`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2692], VA 004BCBF8..004BCC15
    dd -1, 20
    db `GL_EXT_packed_pixels`
    db 0
opaque 0xbc10, 0xbc015, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2709], VA 004BCC18..004BCC38
    dd -1, 23
    db `GL_EXT_paletted_texture`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2726], VA 004BCC38..004BCC5B
    dd -1, 26
    db `GL_EXT_pixel_buffer_object`
    db 0
opaque 0xbc56, 0xbc05b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2743], VA 004BCC5C..004BCC7A
    dd -1, 21
    db `GL_EXT_polygon_offset`
    db 0
opaque 0xbc75, 0xbc07a, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2760], VA 004BCC7C..004BCC9A
    dd -1, 21
    db `GL_EXT_rescale_normal`
    db 0
opaque 0xbc95, 0xbc09a, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2777], VA 004BCC9C..004BCCBB
    dd -1, 22
    db `GL_EXT_secondary_color`
    db 0
opaque 0xbcb6, 0xbc0bb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2794], VA 004BCCBC..004BCCE3
    dd -1, 30
    db `GL_EXT_separate_specular_color`
    db 0
opaque 0xbcde, 0xbc0e3, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2811], VA 004BCCE4..004BCD00
    dd -1, 19
    db `GL_EXT_shadow_funcs`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2828], VA 004BCD00..004BCD26
    dd -1, 29
    db `GL_EXT_shared_texture_palette`
    db 0
opaque 0xbd21, 0xbc126, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2845], VA 004BCD28..004BCD49
    dd -1, 24
    db `GL_EXT_stencil_clear_tag`
    db 0
opaque 0xbd44, 0xbc149, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2862], VA 004BCD4C..004BCD69
    dd -1, 20
    db `EXT_stencil_two_side`
    db 0
opaque 0xbd64, 0xbc169, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2879], VA 004BCD6C..004BCD88
    dd -1, 19
    db `GL_EXT_stencil_wrap`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2896], VA 004BCD88..004BCDA1
    dd -1, 16
    db `GL_EXT_texture3D`
    db 0
opaque 0xbd9c, 0xbc1a1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2913], VA 004BCDA4..004BCDC1
    dd -1, 20
    db `GL_EXT_texture_array`
    db 0
opaque 0xbdbc, 0xbc1c1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2930], VA 004BCDC4..004BCDE9
    dd -1, 28
    db `GL_EXT_texture_buffer_object`
    db 0
opaque 0xbde4, 0xbc1e9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2947], VA 004BCDEC..004BCE14
    dd -1, 31
    db `GL_EXT_texture_compression_latc`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2964], VA 004BCE14..004BCE3C
    dd -1, 31
    db `GL_EXT_texture_compression_rgtc`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2981], VA 004BCE3C..004BCE64
    dd -1, 31
    db `GL_EXT_texture_compression_s3tc`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[2998], VA 004BCE64..004BCE84
    dd -1, 23
    db `GL_EXT_texture_cube_map`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3015], VA 004BCE84..004BCEA6
    dd -1, 25
    db `GL_EXT_texture_edge_clamp`
    db 0
opaque 0xbea1, 0xbc2a6, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3032], VA 004BCEA8..004BCEC7
    dd -1, 22
    db `GL_EXT_texture_env_add`
    db 0
opaque 0xbec2, 0xbc2c7, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3049], VA 004BCEC8..004BCEEB
    dd -1, 26
    db `GL_EXT_texture_env_combine`
    db 0
opaque 0xbee6, 0xbc2eb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3066], VA 004BCEEC..004BCF0C
    dd -1, 23
    db `GL_EXT_texture_env_dot3`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3083], VA 004BCF0C..004BCF36
    dd -1, 33
    db `GL_EXT_texture_filter_anisotropic`
    db 0
opaque 0xbf31, 0xbc336, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3136], VA 004BCF38..004BCF57
    dd -1, 22
    db `GL_EXT_texture_integer`
    db 0
opaque 0xbf52, 0xbc357, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3153], VA 004BCF58..004BCF73
    dd -1, 18
    db `GL_EXT_texture_lod`
    db 0
opaque 0xbf6e, 0xbc373, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3170], VA 004BCF74..004BCF94
    dd -1, 23
    db `GL_EXT_texture_lod_bias`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3187], VA 004BCF94..004BCFB8
    dd -1, 27
    db `GL_EXT_texture_mirror_clamp`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3204], VA 004BCFB8..004BCFD6
    dd -1, 21
    db `GL_EXT_texture_object`
    db 0
opaque 0xbfd1, 0xbc3d6, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3221], VA 004BCFD8..004BCFF9
    dd -1, 24
    db `GL_EXT_texture_rectangle`
    db 0
opaque 0xbff4, 0xbc3f9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3238], VA 004BCFFC..004BD018
    dd -1, 19
    db `GL_EXT_texture_sRGB`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3255], VA 004BD018..004BD03F
    dd -1, 30
    db `GL_EXT_texture_shared_exponent`
    db 0
opaque 0xc03a, 0xbc43f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3272], VA 004BD040..004BD05B
    dd -1, 18
    db `GL_EXT_timer_query`
    db 0
opaque 0xc056, 0xbc45b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3289], VA 004BD05C..004BD07E
    dd -1, 25
    db `GL_EXT_transform_feedback`
    db 0
opaque 0xc079, 0xbc47e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3306], VA 004BD080..004BD09C
    dd -1, 19
    db `GL_EXT_vertex_array`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3323], VA 004BD09C..004BD0B9
    dd -1, 20
    db `GL_HP_occlusion_test`
    db 0
opaque 0xc0b4, 0xbc4b9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3340], VA 004BD0BC..004BD0DA
    dd -1, 21
    db `GL_IBM_rasterpos_clip`
    db 0
opaque 0xc0d5, 0xbc4da, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3357], VA 004BD0DC..004BD0F9
    dd -1, 20
    db `GL_KTX_buffer_region`
    db 0
opaque 0xc0f4, 0xbc4f9, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3374], VA 004BD0FC..004BD11B
    dd -1, 22
    db `GL_MESA_resize_buffers`
    db 0
opaque 0xc116, 0xbc51b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3391], VA 004BD11C..004BD137
    dd -1, 18
    db `GL_NV_blend_square`
    db 0
opaque 0xc132, 0xbc537, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3408], VA 004BD138..004BD159
    dd -1, 24
    db `GL_NV_conditional_render`
    db 0
opaque 0xc154, 0xbc559, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3425], VA 004BD15C..004BD175
    dd -1, 16
    db `GL_NV_copy_image`
    db 0
opaque 0xc170, 0xbc575, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3442], VA 004BD178..004BD199
    dd -1, 24
    db `GL_NV_depth_buffer_float`
    db 0
opaque 0xc194, 0xbc599, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3459], VA 004BD19C..004BD1B0
    dd -1, 11
    db `GL_NV_fence`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3476], VA 004BD1B0..004BD1CB
    dd -1, 18
    db `GL_NV_float_buffer`
    db 0
opaque 0xc1c6, 0xbc5cb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3493], VA 004BD1CC..004BD1E7
    dd -1, 18
    db `GL_NV_fog_distance`
    db 0
opaque 0xc1e2, 0xbc5e7, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3510], VA 004BD1E8..004BD208
    dd -1, 23
    db `GL_NV_geometry_program4`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3527], VA 004BD208..004BD229
    dd -1, 24
    db `GL_NV_light_max_exponent`
    db 0
opaque 0xc224, 0xbc629, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3544], VA 004BD22C..004BD252
    dd -1, 29
    db `GL_NV_multisample_filter_hint`
    db 0
opaque 0xc24d, 0xbc652, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3561], VA 004BD254..004BD272
    dd -1, 21
    db `GL_NV_occlusion_query`
    db 0
opaque 0xc26d, 0xbc672, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3578], VA 004BD274..004BD28F
    dd -1, 18
    db `GL_NV_point_sprite`
    db 0
opaque 0xc28a, 0xbc68f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3595], VA 004BD290..004BD2B0
    dd -1, 23
    db `GL_NV_primitive_restart`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3612], VA 004BD2B0..004BD2D1
    dd -1, 24
    db `GL_NV_register_combiners`
    db 0
opaque 0xc2cc, 0xbc6d1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3629], VA 004BD2D4..004BD2F5
    dd -1, 24
    db `GL_NV_shader_buffer_load`
    db 0
opaque 0xc2f0, 0xbc6f5, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3646], VA 004BD2F8..004BD318
    dd -1, 23
    db `GL_NV_texgen_reflection`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3663], VA 004BD318..004BD33E
    dd -1, 29
    db `GL_NV_texture_compression_vtc`
    db 0
opaque 0xc339, 0xbc73e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3680], VA 004BD340..004BD363
    dd -1, 26
    db `GL_NV_texture_env_combine4`
    db 0
opaque 0xc35e, 0xbc763, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3697], VA 004BD364..004BD384
    dd -1, 23
    db `GL_NV_texture_rectangle`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3714], VA 004BD384..004BD3A1
    dd -1, 20
    db `GL_NV_texture_shader`
    db 0
opaque 0xc39c, 0xbc7a1, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3731], VA 004BD3A4..004BD3C2
    dd -1, 21
    db `GL_NV_texture_shader2`
    db 0
opaque 0xc3bd, 0xbc7c2, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3748], VA 004BD3C4..004BD3E2
    dd -1, 21
    db `GL_NV_texture_shader3`
    db 0
opaque 0xc3dd, 0xbc7e2, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3765], VA 004BD3E4..004BD405
    dd -1, 24
    db `GL_NV_transform_feedback`
    db 0
opaque 0xc400, 0xbc805, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3782], VA 004BD408..004BD429
    dd -1, 24
    db `GL_NV_vertex_array_range`
    db 0
opaque 0xc424, 0xbc829, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3799], VA 004BD42C..004BD44E
    dd -1, 25
    db `GL_NV_vertex_array_range2`
    db 0
opaque 0xc449, 0xbc84e, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3816], VA 004BD450..004BD47B
    dd -1, 34
    db `GL_NV_vertex_buffer_unified_memory`
    db 0
opaque 0xc476, 0xbc87b, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3833], VA 004BD47C..004BD499
    dd -1, 20
    db `GL_NV_vertex_program`
    db 0
opaque 0xc494, 0xbc899, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3850], VA 004BD49C..004BD4CB
    dd -1, 38
    db `GL_NV_framebuffer_multisample_coverage`
    db 0
opaque 0xc4c6, 0xbc8cb, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3867], VA 004BD4CC..004BD4E8
    dd -1, 19
    db `GL_SGI_color_matrix`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3884], VA 004BD4E8..004BD508
    dd -1, 23
    db `GL_SGIS_generate_mipmap`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3901], VA 004BD508..004BD524
    dd -1, 19
    db `GL_SGIS_multisample`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3918], VA 004BD524..004BD549
    dd -1, 28
    db `GL_SGIS_texture_border_clamp`
    db 0
opaque 0xc544, 0xbc949, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3935], VA 004BD54C..004BD56F
    dd -1, 26
    db `GL_SGIS_texture_color_mask`
    db 0
opaque 0xc56a, 0xbc96f, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3952], VA 004BD570..004BD593
    dd -1, 26
    db `GL_SGIS_texture_edge_clamp`
    db 0
opaque 0xc58e, 0xbc993, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3969], VA 004BD594..004BD5B0
    dd -1, 19
    db `GL_SGIS_texture_lod`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[3986], VA 004BD5B0..004BD5CE
    dd -1, 21
    db `GL_SGIX_depth_texture`
    db 0
opaque 0xc5c9, 0xbc9ce, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4003], VA 004BD5D0..004BD5E7
    dd -1, 14
    db `GL_SGIX_shadow`
    db 0
opaque 0xc5e2, 0xbc9e7, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4020], VA 004BD5E8..004BD607
    dd -1, 22
    db `GL_SGIX_shadow_ambient`
    db 0
opaque 0xc602, 0xbca07, 0x1
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4037], VA 004BD608..004BD631
    dd -1, 32
    db `GL_AMD_vertex_shader_tessellator`
    db 0
opaque 0xc62c, 0xbca31, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4054], VA 004BD634..004BD64D
    dd -1, 16
    db `GL_WIN_swap_hint`
    db 0
opaque 0xc648, 0xbca4d, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4071], VA 004BD650..004BD674
    dd -1, 27
    db `GL_GREMEDY_frame_terminator`
    db 0
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4088], VA 004BD674..004BD695
    dd -1, 24
    db `GL_GREMEDY_string_marker`
    db 0
opaque 0xc690, 0xbca95, 0x3
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4125], VA 004BD698..004BD6BA
    dd -1, 25
    db `GLU_EXT_nurbs_tessellator`
    db 0
opaque 0xc6b5, 0xbcaba, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4142], VA 004BD6BC..004BD6DE
    dd -1, 25
    db `GLU_EXT_object_space_tess`
    db 0
opaque 0xc6d9, 0xbcade, 0x2
; Pascal string operand C3GLProcedures.ReadImplementationProperties[4159], VA 004BD6E0..004BD6F8
    dd -1, 15
    db `GLU_EXT_TEXTURE`
    db 0
c3_at 0xc6f3, 1, push ebp ; VA=004BD6F8
c3_at 0xc6f4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BD6F9
c3_at 0xc6f6, 1, push ebx ; VA=004BD6FB
c3_at 0xc6f7, 1, push esi ; VA=004BD6FC
c3_at 0xc6f8, 1, push edi ; VA=004BD6FD
c3_at 0xc6f9, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BD6FE
c3_at 0xc6fb, 3, mov eax, dword [byte ebp + 8] ; VA=004BD700
c3_at 0xc6fe, 3, mov edx, dword [byte eax - 4] ; VA=004BD703
c3_at 0xc701, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BD706
c3_at 0xc703, 5, call near 0x405a04 ; VA=004BD708
c3_at 0xc708, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BD70D
c3_at 0xc70a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BD70F
c3_at 0xc70c, 3, setg al ; VA=004BD711
c3_at 0xc70f, 2, c3rr 0x84, al, al ; test al, al ; VA=004BD714
c3_at 0xc711, 2, je short 0x4bd74f ; VA=004BD716
c3_at 0xc713, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BD718
c3_at 0xc715, 5, call near 0x4056c0 ; VA=004BD71A
c3_at 0xc71a, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=004BD71F
c3_at 0xc71c, 2, c3rr 0x03, edi, ebx ; add edi, ebx ; VA=004BD721
c3_at 0xc71e, 1, dec edi ; VA=004BD723
c3_at 0xc71f, 3, mov eax, dword [byte ebp + 8] ; VA=004BD724
c3_at 0xc722, 3, mov eax, dword [byte eax - 4] ; VA=004BD727
c3_at 0xc725, 5, call near 0x4056c0 ; VA=004BD72A
c3_at 0xc72a, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=004BD72F
c3_at 0xc72c, 2, je short 0x4bd74d ; VA=004BD731
c3_at 0xc72e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BD733
c3_at 0xc730, 5, call near 0x4056c0 ; VA=004BD735
c3_at 0xc735, 2, c3rr 0x03, ebx, eax ; add ebx, eax ; VA=004BD73A
c3_at 0xc737, 3, mov eax, dword [byte ebp + 8] ; VA=004BD73C
c3_at 0xc73a, 3, mov eax, dword [byte eax - 4] ; VA=004BD73F
c3_at 0xc73d, 5, cmp byte [byte eax + ebx - 1], strict byte 0x20 ; VA=004BD742
c3_at 0xc742, 2, je short 0x4bd74d ; VA=004BD747
c3_at 0xc744, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BD749
c3_at 0xc746, 2, jmp short 0x4bd74f ; VA=004BD74B
c3_at 0xc748, 2, mov al, strict byte 1 ; VA=004BD74D
c3_at 0xc74a, 1, pop edi ; VA=004BD74F
c3_at 0xc74b, 1, pop esi ; VA=004BD750
c3_at 0xc74c, 1, pop ebx ; VA=004BD751
c3_at 0xc74d, 1, pop ebp ; VA=004BD752
c3_at 0xc74e, 1, ret ; VA=004BD753
c3_at 0xc74f, 1, push ebp ; VA=004BD754
c3_at 0xc750, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BD755
c3_at 0xc752, 2, push strict byte 0 ; VA=004BD757
c3_at 0xc754, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BD759
c3_at 0xc756, 1, push ebp ; VA=004BD75B
c3_at 0xc757, 5, push strict dword 0x4bd8e9 ; VA=004BD75C
c3_at 0xc75c, 3, push dword fs:[eax] ; VA=004BD761
c3_at 0xc75f, 3, mov dword fs:[eax], esp ; VA=004BD764
c3_at 0xc762, 7, cmp dword [dword 0x902114], strict byte 0 ; VA=004BD767
c3_at 0xc769, 2, je short 0x4bd788 ; VA=004BD76E
c3_at 0xc76b, 5, call near 0x4aff54 ; VA=004BD770
c3_at 0xc770, 1, push eax ; VA=004BD775
c3_at 0xc771, 6, call dword [dword 0x902114] ; VA=004BD776
c3_at 0xc777, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BD77C
c3_at 0xc779, 3, lea eax, [byte ebp - 4] ; VA=004BD77E
c3_at 0xc77c, 5, call near 0x4055f8 ; VA=004BD781
c3_at 0xc781, 2, jmp short 0x4bd790 ; VA=004BD786
c3_at 0xc783, 3, lea eax, [byte ebp - 4] ; VA=004BD788
c3_at 0xc786, 5, call near 0x405400 ; VA=004BD78B
c3_at 0xc78b, 1, push ebp ; VA=004BD790
c3_at 0xc78c, 5, mov eax, strict dword 0x4bd8fc ; VA=004BD791
c3_at 0xc791, 5, call near 0x4bd6f8 ; VA=004BD796
c3_at 0xc796, 1, pop ecx ; VA=004BD79B
c3_at 0xc797, 5, mov byte [dword 0x901be5], al ; VA=004BD79C
c3_at 0xc79c, 1, push ebp ; VA=004BD7A1
c3_at 0xc79d, 5, mov eax, strict dword 0x4bd91c ; VA=004BD7A2
c3_at 0xc7a2, 5, call near 0x4bd6f8 ; VA=004BD7A7
c3_at 0xc7a7, 1, pop ecx ; VA=004BD7AC
c3_at 0xc7a8, 5, mov byte [dword 0x901be6], al ; VA=004BD7AD
c3_at 0xc7ad, 1, push ebp ; VA=004BD7B2
c3_at 0xc7ae, 5, mov eax, strict dword 0x4bd93c ; VA=004BD7B3
c3_at 0xc7b3, 5, call near 0x4bd6f8 ; VA=004BD7B8
c3_at 0xc7b8, 1, pop ecx ; VA=004BD7BD
c3_at 0xc7b9, 5, mov byte [dword 0x901be7], al ; VA=004BD7BE
c3_at 0xc7be, 1, push ebp ; VA=004BD7C3
c3_at 0xc7bf, 5, mov eax, strict dword 0x4bd964 ; VA=004BD7C4
c3_at 0xc7c4, 5, call near 0x4bd6f8 ; VA=004BD7C9
c3_at 0xc7c9, 1, pop ecx ; VA=004BD7CE
c3_at 0xc7ca, 5, mov byte [dword 0x901be8], al ; VA=004BD7CF
c3_at 0xc7cf, 1, push ebp ; VA=004BD7D4
c3_at 0xc7d0, 5, mov eax, strict dword 0x4bd988 ; VA=004BD7D5
c3_at 0xc7d5, 5, call near 0x4bd6f8 ; VA=004BD7DA
c3_at 0xc7da, 1, pop ecx ; VA=004BD7DF
c3_at 0xc7db, 5, mov byte [dword 0x901be9], al ; VA=004BD7E0
c3_at 0xc7e0, 1, push ebp ; VA=004BD7E5
c3_at 0xc7e1, 5, mov eax, strict dword 0x4bd9ac ; VA=004BD7E6
c3_at 0xc7e6, 5, call near 0x4bd6f8 ; VA=004BD7EB
c3_at 0xc7eb, 1, pop ecx ; VA=004BD7F0
c3_at 0xc7ec, 5, mov byte [dword 0x901bea], al ; VA=004BD7F1
c3_at 0xc7f1, 1, push ebp ; VA=004BD7F6
c3_at 0xc7f2, 5, mov eax, strict dword 0x4bd9d0 ; VA=004BD7F7
c3_at 0xc7f7, 5, call near 0x4bd6f8 ; VA=004BD7FC
c3_at 0xc7fc, 1, pop ecx ; VA=004BD801
c3_at 0xc7fd, 5, mov byte [dword 0x901beb], al ; VA=004BD802
c3_at 0xc802, 1, push ebp ; VA=004BD807
c3_at 0xc803, 5, mov eax, strict dword 0x4bd9ec ; VA=004BD808
c3_at 0xc808, 5, call near 0x4bd6f8 ; VA=004BD80D
c3_at 0xc80d, 1, pop ecx ; VA=004BD812
c3_at 0xc80e, 5, mov byte [dword 0x901bec], al ; VA=004BD813
c3_at 0xc813, 1, push ebp ; VA=004BD818
c3_at 0xc814, 5, mov eax, strict dword 0x4bda04 ; VA=004BD819
c3_at 0xc819, 5, call near 0x4bd6f8 ; VA=004BD81E
c3_at 0xc81e, 1, pop ecx ; VA=004BD823
c3_at 0xc81f, 5, mov byte [dword 0x901bed], al ; VA=004BD824
c3_at 0xc824, 1, push ebp ; VA=004BD829
c3_at 0xc825, 5, mov eax, strict dword 0x4bda24 ; VA=004BD82A
c3_at 0xc82a, 5, call near 0x4bd6f8 ; VA=004BD82F
c3_at 0xc82f, 1, pop ecx ; VA=004BD834
c3_at 0xc830, 5, mov byte [dword 0x901bee], al ; VA=004BD835
c3_at 0xc835, 1, push ebp ; VA=004BD83A
c3_at 0xc836, 5, mov eax, strict dword 0x4bda48 ; VA=004BD83B
c3_at 0xc83b, 5, call near 0x4bd6f8 ; VA=004BD840
c3_at 0xc840, 1, pop ecx ; VA=004BD845
c3_at 0xc841, 5, mov byte [dword 0x901bef], al ; VA=004BD846
c3_at 0xc846, 1, push ebp ; VA=004BD84B
c3_at 0xc847, 5, mov eax, strict dword 0x4bda68 ; VA=004BD84C
c3_at 0xc84c, 5, call near 0x4bd6f8 ; VA=004BD851
c3_at 0xc851, 1, pop ecx ; VA=004BD856
c3_at 0xc852, 5, mov byte [dword 0x901bf0], al ; VA=004BD857
c3_at 0xc857, 1, push ebp ; VA=004BD85C
c3_at 0xc858, 5, mov eax, strict dword 0x4bda8c ; VA=004BD85D
c3_at 0xc85d, 5, call near 0x4bd6f8 ; VA=004BD862
c3_at 0xc862, 1, pop ecx ; VA=004BD867
c3_at 0xc863, 5, mov byte [dword 0x901bf1], al ; VA=004BD868
c3_at 0xc868, 1, push ebp ; VA=004BD86D
c3_at 0xc869, 5, mov eax, strict dword 0x4bdab0 ; VA=004BD86E
c3_at 0xc86e, 5, call near 0x4bd6f8 ; VA=004BD873
c3_at 0xc873, 1, pop ecx ; VA=004BD878
c3_at 0xc874, 5, mov byte [dword 0x901bf2], al ; VA=004BD879
c3_at 0xc879, 1, push ebp ; VA=004BD87E
c3_at 0xc87a, 5, mov eax, strict dword 0x4bdadc ; VA=004BD87F
c3_at 0xc87f, 5, call near 0x4bd6f8 ; VA=004BD884
c3_at 0xc884, 1, pop ecx ; VA=004BD889
c3_at 0xc885, 5, mov byte [dword 0x901bf3], al ; VA=004BD88A
c3_at 0xc88a, 1, push ebp ; VA=004BD88F
c3_at 0xc88b, 5, mov eax, strict dword 0x4bdafc ; VA=004BD890
c3_at 0xc890, 5, call near 0x4bd6f8 ; VA=004BD895
c3_at 0xc895, 1, pop ecx ; VA=004BD89A
c3_at 0xc896, 5, mov byte [dword 0x901bf4], al ; VA=004BD89B
c3_at 0xc89b, 1, push ebp ; VA=004BD8A0
c3_at 0xc89c, 5, mov eax, strict dword 0x4bdb18 ; VA=004BD8A1
c3_at 0xc8a1, 5, call near 0x4bd6f8 ; VA=004BD8A6
c3_at 0xc8a6, 1, pop ecx ; VA=004BD8AB
c3_at 0xc8a7, 5, mov byte [dword 0x901bf5], al ; VA=004BD8AC
c3_at 0xc8ac, 1, push ebp ; VA=004BD8B1
c3_at 0xc8ad, 5, mov eax, strict dword 0x4bdb3c ; VA=004BD8B2
c3_at 0xc8b2, 5, call near 0x4bd6f8 ; VA=004BD8B7
c3_at 0xc8b7, 1, pop ecx ; VA=004BD8BC
c3_at 0xc8b8, 5, mov byte [dword 0x901bf6], al ; VA=004BD8BD
c3_at 0xc8bd, 1, push ebp ; VA=004BD8C2
c3_at 0xc8be, 5, mov eax, strict dword 0x4bdb64 ; VA=004BD8C3
c3_at 0xc8c3, 5, call near 0x4bd6f8 ; VA=004BD8C8
c3_at 0xc8c8, 1, pop ecx ; VA=004BD8CD
c3_at 0xc8c9, 5, mov byte [dword 0x901bf7], al ; VA=004BD8CE
c3_at 0xc8ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BD8D3
c3_at 0xc8d0, 1, pop edx ; VA=004BD8D5
c3_at 0xc8d1, 1, pop ecx ; VA=004BD8D6
c3_at 0xc8d2, 1, pop ecx ; VA=004BD8D7
c3_at 0xc8d3, 3, mov dword fs:[eax], edx ; VA=004BD8D8
c3_at 0xc8d6, 5, push strict dword 0x4bd8f0 ; VA=004BD8DB
c3_at 0xc8db, 3, lea eax, [byte ebp - 4] ; VA=004BD8E0
c3_at 0xc8de, 5, call near 0x405400 ; VA=004BD8E3
c3_at 0xc8e3, 1, ret ; VA=004BD8E8
c3_at 0xc8e4, 5, jmp near 0x404d1c ; VA=004BD8E9
c3_at 0xc8e9, 2, jmp short 0x4bd8e0 ; VA=004BD8EE
c3_at 0xc8eb, 1, pop ecx ; VA=004BD8F0
c3_at 0xc8ec, 1, pop ebp ; VA=004BD8F1
c3_at 0xc8ed, 1, ret ; VA=004BD8F2
opaque 0xc8ee, 0xbccf3, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[62], VA 004BD8F4..004BD912
    dd -1, 21
    db `WGL_ARB_buffer_region`
    db 0
opaque 0xc90d, 0xbcd12, 0x2
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[79], VA 004BD914..004BD933
    dd -1, 22
    db `WGL_ARB_create_context`
    db 0
opaque 0xc92e, 0xbcd33, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[96], VA 004BD934..004BD95B
    dd -1, 30
    db `WGL_ARB_create_context_profile`
    db 0
opaque 0xc956, 0xbcd5b, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[113], VA 004BD95C..004BD97E
    dd -1, 25
    db `WGL_ARB_extensions_string`
    db 0
opaque 0xc979, 0xbcd7e, 0x2
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[130], VA 004BD980..004BD9A1
    dd -1, 24
    db `WGL_ARB_framebuffer_sRGB`
    db 0
opaque 0xc99c, 0xbcda1, 0x3
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[147], VA 004BD9A4..004BD9C6
    dd -1, 25
    db `WGL_ARB_make_current_read`
    db 0
opaque 0xc9c1, 0xbcdc6, 0x2
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[164], VA 004BD9C8..004BD9E4
    dd -1, 19
    db `WGL_ARB_multisample`
    db 0
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[181], VA 004BD9E4..004BD9FC
    dd -1, 15
    db `WGL_ARB_pbuffer`
    db 0
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[198], VA 004BD9FC..004BDA19
    dd -1, 20
    db `WGL_ARB_pixel_format`
    db 0
opaque 0xca14, 0xbce19, 0x3
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[215], VA 004BDA1C..004BDA3F
    dd -1, 26
    db `WGL_ARB_pixel_format_float`
    db 0
opaque 0xca3a, 0xbce3f, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[232], VA 004BDA40..004BDA5F
    dd -1, 22
    db `WGL_ARB_render_texture`
    db 0
opaque 0xca5a, 0xbce5f, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[249], VA 004BDA60..004BDA83
    dd -1, 26
    db `WGL_ATI_pixel_format_float`
    db 0
opaque 0xca7e, 0xbce83, 0x1
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[266], VA 004BDA84..004BDAA5
    dd -1, 24
    db `WGL_EXT_framebuffer_sRGB`
    db 0
opaque 0xcaa0, 0xbcea5, 0x3
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[283], VA 004BDAA8..004BDAD2
    dd -1, 33
    db `WGL_EXT_pixel_format_packed_float`
    db 0
opaque 0xcacd, 0xbced2, 0x2
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[300], VA 004BDAD4..004BDAF1
    dd -1, 20
    db `WGL_EXT_swap_control`
    db 0
opaque 0xcaec, 0xbcef1, 0x3
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[317], VA 004BDAF4..004BDB10
    dd -1, 19
    db `WGL_NV_gpu_affinity`
    db 0
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[334], VA 004BDB10..004BDB34
    dd -1, 27
    db `WGL_NV_render_depth_texture`
    db 0
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[351], VA 004BDB34..004BDB5C
    dd -1, 31
    db `WGL_NV_render_texture_rectangle`
    db 0
; Pascal string operand C3GLProcedures.ReadWGLImplementationProperties[368], VA 004BDB5C..004BDB78
    dd -1, 19
    db `WGL_NV_float_buffer`
    db 0
c3_at 0xcb73, 7, cmp dword [dword 0x902dfc], strict byte 0 ; VA=004BDB78
c3_at 0xcb7a, 2, je short 0x4bdb93 ; VA=004BDB7F
c3_at 0xcb7c, 5, mov eax, dword [dword 0x902dfc] ; VA=004BDB81
c3_at 0xcb81, 1, push eax ; VA=004BDB86
c3_at 0xcb82, 5, call near 0x4081ec ; VA=004BDB87
c3_at 0xcb87, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BDB8C
c3_at 0xcb89, 5, mov dword [dword 0x902dfc], eax ; VA=004BDB8E
c3_at 0xcb8e, 7, cmp dword [dword 0x902e00], strict byte 0 ; VA=004BDB93
c3_at 0xcb95, 2, je short 0x4bdbae ; VA=004BDB9A
c3_at 0xcb97, 5, mov eax, dword [dword 0x902e00] ; VA=004BDB9C
c3_at 0xcb9c, 1, push eax ; VA=004BDBA1
c3_at 0xcb9d, 5, call near 0x4081ec ; VA=004BDBA2
c3_at 0xcba2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BDBA7
c3_at 0xcba4, 5, mov dword [dword 0x902e00], eax ; VA=004BDBA9
c3_at 0xcba9, 1, ret ; VA=004BDBAE
opaque 0xcbaa, 0xbcfaf, 0x1
c3_at 0xcbab, 7, cmp dword [dword 0x902dfc], strict byte 0 ; VA=004BDBB0
c3_at 0xcbb2, 2, je short 0x4bdbc2 ; VA=004BDBB7
c3_at 0xcbb4, 7, cmp dword [dword 0x902e00], strict byte 0 ; VA=004BDBB9
c3_at 0xcbbb, 2, jne short 0x4bdbd2 ; VA=004BDBC0
c3_at 0xcbbd, 5, mov edx, strict dword 0x4bdbe0 ; VA=004BDBC2
c3_at 0xcbc2, 5, mov eax, strict dword 0x4bdbf4 ; VA=004BDBC7
c3_at 0xcbc7, 5, call near 0x4bdc04 ; VA=004BDBCC
c3_at 0xcbcc, 1, ret ; VA=004BDBD1
c3_at 0xcbcd, 2, mov al, strict byte 1 ; VA=004BDBD2
c3_at 0xcbcf, 1, ret ; VA=004BDBD4
opaque 0xcbd0, 0xbcfd5, 0x2f
c3_at 0xcbff, 1, push ebx ; VA=004BDC04
c3_at 0xcc00, 1, push esi ; VA=004BDC05
c3_at 0xcc01, 1, push edi ; VA=004BDC06
c3_at 0xcc02, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=004BDC07
c3_at 0xcc04, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BDC09
c3_at 0xcc06, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004BDC0B
c3_at 0xcc08, 5, call near 0x4bdb78 ; VA=004BDC0D
c3_at 0xcc0d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BDC12
c3_at 0xcc0f, 5, call near 0x4058c0 ; VA=004BDC14
c3_at 0xcc14, 1, push eax ; VA=004BDC19
c3_at 0xcc15, 5, call near 0x40836c ; VA=004BDC1A
c3_at 0xcc1a, 5, mov dword [dword 0x902dfc], eax ; VA=004BDC1F
c3_at 0xcc1f, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=004BDC24
c3_at 0xcc21, 5, call near 0x4058c0 ; VA=004BDC26
c3_at 0xcc26, 1, push eax ; VA=004BDC2B
c3_at 0xcc27, 5, call near 0x40836c ; VA=004BDC2C
c3_at 0xcc2c, 5, mov dword [dword 0x902e00], eax ; VA=004BDC31
c3_at 0xcc31, 7, cmp dword [dword 0x902dfc], strict byte 0 ; VA=004BDC36
c3_at 0xcc38, 2, je short 0x4bdc4c ; VA=004BDC3D
c3_at 0xcc3a, 7, cmp dword [dword 0x902e00], strict byte 0 ; VA=004BDC3F
c3_at 0xcc41, 2, je short 0x4bdc4c ; VA=004BDC46
c3_at 0xcc43, 2, mov bl, strict byte 1 ; VA=004BDC48
c3_at 0xcc45, 2, jmp short 0x4bdc74 ; VA=004BDC4A
c3_at 0xcc47, 7, cmp dword [dword 0x902dfc], strict byte 0 ; VA=004BDC4C
c3_at 0xcc4e, 2, je short 0x4bdc60 ; VA=004BDC53
c3_at 0xcc50, 5, mov eax, dword [dword 0x902dfc] ; VA=004BDC55
c3_at 0xcc55, 1, push eax ; VA=004BDC5A
c3_at 0xcc56, 5, call near 0x4081ec ; VA=004BDC5B
c3_at 0xcc5b, 7, cmp dword [dword 0x902e00], strict byte 0 ; VA=004BDC60
c3_at 0xcc62, 2, je short 0x4bdc74 ; VA=004BDC67
c3_at 0xcc64, 5, mov eax, dword [dword 0x902e00] ; VA=004BDC69
c3_at 0xcc69, 1, push eax ; VA=004BDC6E
c3_at 0xcc6a, 5, call near 0x4081ec ; VA=004BDC6F
c3_at 0xcc6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BDC74
c3_at 0xcc71, 1, pop edi ; VA=004BDC76
c3_at 0xcc72, 1, pop esi ; VA=004BDC77
c3_at 0xcc73, 1, pop ebx ; VA=004BDC78
c3_at 0xcc74, 1, ret ; VA=004BDC79
opaque 0xcc75, 0xbd07a, 0x2
c3_at 0xcc77, 5, call near 0x4bdbb0 ; VA=004BDC7C
c3_at 0xcc7c, 1, ret ; VA=004BDC81
opaque 0xcc7d, 0xbd082, 0x2
c3_at 0xcc7f, 5, mov eax, strict dword 0x4bdc94 ; VA=004BDC84
c3_at 0xcc84, 5, call near 0x4b02fc ; VA=004BDC89
c3_at 0xcc89, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004BDC8E
c3_at 0xcc8b, 3, setne al ; VA=004BDC90
c3_at 0xcc8e, 1, ret ; VA=004BDC93
opaque 0xcc8f, 0xbd094, 0xb8
    dd 0x4bdd4c+4 ; tkEnumeration.TMapTexCoordMode.self
    db 3 ; tkEnumeration ; tkEnumeration.TMapTexCoordMode.kind
    db 16, "TMapTexCoordMode" ; tkEnumeration.TMapTexCoordMode.name
opaque 0xcd5d, 0xbd162, 0x156
c3_at 0xceb3, 1, push ebp ; VA=004BDEB8
c3_at 0xceb4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BDEB9
c3_at 0xceb6, 1, push ebx ; VA=004BDEBB
c3_at 0xceb7, 1, push esi ; VA=004BDEBC
c3_at 0xceb8, 1, push edi ; VA=004BDEBD
c3_at 0xceb9, 3, mov edi, dword [byte ebp + 8] ; VA=004BDEBE
c3_at 0xcebc, 6, mov ebx, dword [dword 0x902e58] ; VA=004BDEC1
c3_at 0xcec2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BDEC7
c3_at 0xcec4, 2, jl short 0x4bdee5 ; VA=004BDEC9
c3_at 0xcec6, 1, inc ebx ; VA=004BDECB
c3_at 0xcec7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BDECC
c3_at 0xcec9, 1, push edi ; VA=004BDECE
c3_at 0xceca, 5, mov eax, dword [dword 0x902e54] ; VA=004BDECF
c3_at 0xcecf, 3, mov eax, dword [eax + esi*4] ; VA=004BDED4
c3_at 0xced2, 1, push eax ; VA=004BDED7
c3_at 0xced3, 5, mov eax, dword [dword 0x8fca08] ; VA=004BDED8
c3_at 0xced8, 2, mov eax, dword [eax] ; VA=004BDEDD
c3_at 0xceda, 2, call eax ; VA=004BDEDF
c3_at 0xcedc, 1, inc esi ; VA=004BDEE1
c3_at 0xcedd, 1, dec ebx ; VA=004BDEE2
c3_at 0xcede, 2, jne short 0x4bdece ; VA=004BDEE3
c3_at 0xcee0, 1, pop edi ; VA=004BDEE5
c3_at 0xcee1, 1, pop esi ; VA=004BDEE6
c3_at 0xcee2, 1, pop ebx ; VA=004BDEE7
c3_at 0xcee3, 1, pop ebp ; VA=004BDEE8
c3_at 0xcee4, 3, ret 4 ; VA=004BDEE9
c3_at 0xcee7, 1, push ebp ; VA=004BDEEC
c3_at 0xcee8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BDEED
c3_at 0xceea, 1, push ebx ; VA=004BDEEF
c3_at 0xceeb, 1, push esi ; VA=004BDEF0
c3_at 0xceec, 6, mov ebx, dword [dword 0x902e58] ; VA=004BDEF1
c3_at 0xcef2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BDEF7
c3_at 0xcef4, 2, jl short 0x4bdf1d ; VA=004BDEF9
c3_at 0xcef6, 1, inc ebx ; VA=004BDEFB
c3_at 0xcef7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BDEFC
c3_at 0xcef9, 3, push dword [byte ebp + 0x10] ; VA=004BDEFE
c3_at 0xcefc, 3, push dword [byte ebp + 0xc] ; VA=004BDF01
c3_at 0xceff, 3, push dword [byte ebp + 8] ; VA=004BDF04
c3_at 0xcf02, 5, mov eax, dword [dword 0x902e54] ; VA=004BDF07
c3_at 0xcf07, 3, mov eax, dword [eax + esi*4] ; VA=004BDF0C
c3_at 0xcf0a, 1, push eax ; VA=004BDF0F
c3_at 0xcf0b, 5, mov eax, dword [dword 0x8fbd14] ; VA=004BDF10
c3_at 0xcf10, 2, mov eax, dword [eax] ; VA=004BDF15
c3_at 0xcf12, 2, call eax ; VA=004BDF17
c3_at 0xcf14, 1, inc esi ; VA=004BDF19
c3_at 0xcf15, 1, dec ebx ; VA=004BDF1A
c3_at 0xcf16, 2, jne short 0x4bdefe ; VA=004BDF1B
c3_at 0xcf18, 1, pop esi ; VA=004BDF1D
c3_at 0xcf19, 1, pop ebx ; VA=004BDF1E
c3_at 0xcf1a, 1, pop ebp ; VA=004BDF1F
c3_at 0xcf1b, 3, ret 0xc ; VA=004BDF20
    D7_linker_align 1
c3_at 0xcf1f, 1, push ebp ; VA=004BDF24
c3_at 0xcf20, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BDF25
c3_at 0xcf22, 1, push ebx ; VA=004BDF27
c3_at 0xcf23, 1, push esi ; VA=004BDF28
c3_at 0xcf24, 1, push edi ; VA=004BDF29
c3_at 0xcf25, 3, mov edi, dword [byte ebp + 8] ; VA=004BDF2A
c3_at 0xcf28, 6, mov ebx, dword [dword 0x902e58] ; VA=004BDF2D
c3_at 0xcf2e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BDF33
c3_at 0xcf30, 2, jl short 0x4bdf51 ; VA=004BDF35
c3_at 0xcf32, 1, inc ebx ; VA=004BDF37
c3_at 0xcf33, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BDF38
c3_at 0xcf35, 1, push edi ; VA=004BDF3A
c3_at 0xcf36, 5, mov eax, dword [dword 0x902e54] ; VA=004BDF3B
c3_at 0xcf3b, 3, mov eax, dword [eax + esi*4] ; VA=004BDF40
c3_at 0xcf3e, 1, push eax ; VA=004BDF43
c3_at 0xcf3f, 5, mov eax, dword [dword 0x8fc304] ; VA=004BDF44
c3_at 0xcf44, 2, mov eax, dword [eax] ; VA=004BDF49
c3_at 0xcf46, 2, call eax ; VA=004BDF4B
c3_at 0xcf48, 1, inc esi ; VA=004BDF4D
c3_at 0xcf49, 1, dec ebx ; VA=004BDF4E
c3_at 0xcf4a, 2, jne short 0x4bdf3a ; VA=004BDF4F
c3_at 0xcf4c, 1, pop edi ; VA=004BDF51
c3_at 0xcf4d, 1, pop esi ; VA=004BDF52
c3_at 0xcf4e, 1, pop ebx ; VA=004BDF53
c3_at 0xcf4f, 1, pop ebp ; VA=004BDF54
c3_at 0xcf50, 3, ret 4 ; VA=004BDF55
c3_at 0xcf53, 1, push ebp ; VA=004BDF58
c3_at 0xcf54, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BDF59
c3_at 0xcf56, 1, push ebx ; VA=004BDF5B
c3_at 0xcf57, 1, push esi ; VA=004BDF5C
c3_at 0xcf58, 6, mov ebx, dword [dword 0x902e58] ; VA=004BDF5D
c3_at 0xcf5e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BDF63
c3_at 0xcf60, 2, jl short 0x4bdf8c ; VA=004BDF65
c3_at 0xcf62, 1, inc ebx ; VA=004BDF67
c3_at 0xcf63, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BDF68
c3_at 0xcf65, 3, push dword [byte ebp + 0x14] ; VA=004BDF6A
c3_at 0xcf68, 3, push dword [byte ebp + 0x10] ; VA=004BDF6D
c3_at 0xcf6b, 3, push dword [byte ebp + 0xc] ; VA=004BDF70
c3_at 0xcf6e, 3, push dword [byte ebp + 8] ; VA=004BDF73
c3_at 0xcf71, 5, mov eax, dword [dword 0x902e54] ; VA=004BDF76
c3_at 0xcf76, 3, mov eax, dword [eax + esi*4] ; VA=004BDF7B
c3_at 0xcf79, 1, push eax ; VA=004BDF7E
c3_at 0xcf7a, 5, mov eax, dword [dword 0x8fcc74] ; VA=004BDF7F
c3_at 0xcf7f, 2, mov eax, dword [eax] ; VA=004BDF84
c3_at 0xcf81, 2, call eax ; VA=004BDF86
c3_at 0xcf83, 1, inc esi ; VA=004BDF88
c3_at 0xcf84, 1, dec ebx ; VA=004BDF89
c3_at 0xcf85, 2, jne short 0x4bdf6a ; VA=004BDF8A
c3_at 0xcf87, 1, pop esi ; VA=004BDF8C
c3_at 0xcf88, 1, pop ebx ; VA=004BDF8D
c3_at 0xcf89, 1, pop ebp ; VA=004BDF8E
c3_at 0xcf8a, 3, ret 0x10 ; VA=004BDF8F
    D7_linker_align 2
opaque 0xcf8f, 0xbd394, 0x34
c3_at 0xcfc3, 1, push ebp ; VA=004BDFC8
c3_at 0xcfc4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BDFC9
c3_at 0xcfc6, 1, push ebx ; VA=004BDFCB
c3_at 0xcfc7, 1, push esi ; VA=004BDFCC
c3_at 0xcfc8, 1, push edi ; VA=004BDFCD
c3_at 0xcfc9, 3, mov edi, dword [byte ebp + 8] ; VA=004BDFCE
c3_at 0xcfcc, 6, mov ebx, dword [dword 0x902e58] ; VA=004BDFD1
c3_at 0xcfd2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BDFD7
c3_at 0xcfd4, 2, jl short 0x4be001 ; VA=004BDFD9
c3_at 0xcfd6, 1, inc ebx ; VA=004BDFDB
c3_at 0xcfd7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BDFDC
c3_at 0xcfd9, 5, mov eax, dword [dword 0x902e54] ; VA=004BDFDE
c3_at 0xcfde, 3, mov eax, dword [eax + esi*4] ; VA=004BDFE3
c3_at 0xcfe1, 1, push eax ; VA=004BDFE6
c3_at 0xcfe2, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BDFE7
c3_at 0xcfe7, 2, mov eax, dword [eax] ; VA=004BDFEC
c3_at 0xcfe9, 2, call eax ; VA=004BDFEE
c3_at 0xcfeb, 3, push dword [byte ebp + 0x10] ; VA=004BDFF0
c3_at 0xcfee, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BDFF3
c3_at 0xcff1, 1, push eax ; VA=004BDFF6
c3_at 0xcff2, 1, push edi ; VA=004BDFF7
c3_at 0xcff3, 5, call near 0x4afe4c ; VA=004BDFF8
c3_at 0xcff8, 1, inc esi ; VA=004BDFFD
c3_at 0xcff9, 1, dec ebx ; VA=004BDFFE
c3_at 0xcffa, 2, jne short 0x4bdfde ; VA=004BDFFF
c3_at 0xcffc, 5, push strict dword 0x84c0 ; VA=004BE001
c3_at 0xd001, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE006
c3_at 0xd006, 2, mov eax, dword [eax] ; VA=004BE00B
c3_at 0xd008, 2, call eax ; VA=004BE00D
c3_at 0xd00a, 1, pop edi ; VA=004BE00F
c3_at 0xd00b, 1, pop esi ; VA=004BE010
c3_at 0xd00c, 1, pop ebx ; VA=004BE011
c3_at 0xd00d, 1, pop ebp ; VA=004BE012
c3_at 0xd00e, 3, ret 0xc ; VA=004BE013
    D7_linker_align 2
opaque 0xd013, 0xbd418, 0x4f
    D7_linker_align 1
c3_at 0xd063, 1, push ebp ; VA=004BE068
c3_at 0xd064, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE069
c3_at 0xd066, 1, push ebx ; VA=004BE06B
c3_at 0xd067, 1, push esi ; VA=004BE06C
c3_at 0xd068, 1, push edi ; VA=004BE06D
c3_at 0xd069, 3, mov edi, dword [byte ebp + 8] ; VA=004BE06E
c3_at 0xd06c, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE071
c3_at 0xd072, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE077
c3_at 0xd074, 2, jl short 0x4be0a2 ; VA=004BE079
c3_at 0xd076, 1, inc ebx ; VA=004BE07B
c3_at 0xd077, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE07C
c3_at 0xd079, 5, mov eax, dword [dword 0x902e54] ; VA=004BE07E
c3_at 0xd07e, 3, mov eax, dword [eax + esi*4] ; VA=004BE083
c3_at 0xd081, 1, push eax ; VA=004BE086
c3_at 0xd082, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE087
c3_at 0xd087, 2, mov eax, dword [eax] ; VA=004BE08C
c3_at 0xd089, 2, call eax ; VA=004BE08E
c3_at 0xd08b, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE090
c3_at 0xd08e, 1, push eax ; VA=004BE093
c3_at 0xd08f, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE094
c3_at 0xd092, 1, push eax ; VA=004BE097
c3_at 0xd093, 1, push edi ; VA=004BE098
c3_at 0xd094, 5, call near 0x4afe5c ; VA=004BE099
c3_at 0xd099, 1, inc esi ; VA=004BE09E
c3_at 0xd09a, 1, dec ebx ; VA=004BE09F
c3_at 0xd09b, 2, jne short 0x4be07e ; VA=004BE0A0
c3_at 0xd09d, 5, push strict dword 0x84c0 ; VA=004BE0A2
c3_at 0xd0a2, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE0A7
c3_at 0xd0a7, 2, mov eax, dword [eax] ; VA=004BE0AC
c3_at 0xd0a9, 2, call eax ; VA=004BE0AE
c3_at 0xd0ab, 1, pop edi ; VA=004BE0B0
c3_at 0xd0ac, 1, pop esi ; VA=004BE0B1
c3_at 0xd0ad, 1, pop ebx ; VA=004BE0B2
c3_at 0xd0ae, 1, pop ebp ; VA=004BE0B3
c3_at 0xd0af, 3, ret 0xc ; VA=004BE0B4
    D7_linker_align 1
c3_at 0xd0b3, 1, push ebp ; VA=004BE0B8
c3_at 0xd0b4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE0B9
c3_at 0xd0b6, 1, push ebx ; VA=004BE0BB
c3_at 0xd0b7, 1, push esi ; VA=004BE0BC
c3_at 0xd0b8, 1, push edi ; VA=004BE0BD
c3_at 0xd0b9, 3, mov edi, dword [byte ebp + 8] ; VA=004BE0BE
c3_at 0xd0bc, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE0C1
c3_at 0xd0c2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE0C7
c3_at 0xd0c4, 2, jl short 0x4be0f2 ; VA=004BE0C9
c3_at 0xd0c6, 1, inc ebx ; VA=004BE0CB
c3_at 0xd0c7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE0CC
c3_at 0xd0c9, 5, mov eax, dword [dword 0x902e54] ; VA=004BE0CE
c3_at 0xd0ce, 3, mov eax, dword [eax + esi*4] ; VA=004BE0D3
c3_at 0xd0d1, 1, push eax ; VA=004BE0D6
c3_at 0xd0d2, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE0D7
c3_at 0xd0d7, 2, mov eax, dword [eax] ; VA=004BE0DC
c3_at 0xd0d9, 2, call eax ; VA=004BE0DE
c3_at 0xd0db, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE0E0
c3_at 0xd0de, 1, push eax ; VA=004BE0E3
c3_at 0xd0df, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE0E4
c3_at 0xd0e2, 1, push eax ; VA=004BE0E7
c3_at 0xd0e3, 1, push edi ; VA=004BE0E8
c3_at 0xd0e4, 5, call near 0x4afe64 ; VA=004BE0E9
c3_at 0xd0e9, 1, inc esi ; VA=004BE0EE
c3_at 0xd0ea, 1, dec ebx ; VA=004BE0EF
c3_at 0xd0eb, 2, jne short 0x4be0ce ; VA=004BE0F0
c3_at 0xd0ed, 5, push strict dword 0x84c0 ; VA=004BE0F2
c3_at 0xd0f2, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE0F7
c3_at 0xd0f7, 2, mov eax, dword [eax] ; VA=004BE0FC
c3_at 0xd0f9, 2, call eax ; VA=004BE0FE
c3_at 0xd0fb, 1, pop edi ; VA=004BE100
c3_at 0xd0fc, 1, pop esi ; VA=004BE101
c3_at 0xd0fd, 1, pop ebx ; VA=004BE102
c3_at 0xd0fe, 1, pop ebp ; VA=004BE103
c3_at 0xd0ff, 3, ret 0xc ; VA=004BE104
    D7_linker_align 1
c3_at 0xd103, 1, push ebp ; VA=004BE108
c3_at 0xd104, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE109
c3_at 0xd106, 1, push ebx ; VA=004BE10B
c3_at 0xd107, 1, push esi ; VA=004BE10C
c3_at 0xd108, 1, push edi ; VA=004BE10D
c3_at 0xd109, 3, mov edi, dword [byte ebp + 8] ; VA=004BE10E
c3_at 0xd10c, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE111
c3_at 0xd112, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE117
c3_at 0xd114, 2, jl short 0x4be13a ; VA=004BE119
c3_at 0xd116, 1, inc ebx ; VA=004BE11B
c3_at 0xd117, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE11C
c3_at 0xd119, 5, mov eax, dword [dword 0x902e54] ; VA=004BE11E
c3_at 0xd11e, 3, mov eax, dword [eax + esi*4] ; VA=004BE123
c3_at 0xd121, 1, push eax ; VA=004BE126
c3_at 0xd122, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE127
c3_at 0xd127, 2, mov eax, dword [eax] ; VA=004BE12C
c3_at 0xd129, 2, call eax ; VA=004BE12E
c3_at 0xd12b, 1, push edi ; VA=004BE130
c3_at 0xd12c, 5, call near 0x4afb8c ; VA=004BE131
c3_at 0xd131, 1, inc esi ; VA=004BE136
c3_at 0xd132, 1, dec ebx ; VA=004BE137
c3_at 0xd133, 2, jne short 0x4be11e ; VA=004BE138
c3_at 0xd135, 5, push strict dword 0x84c0 ; VA=004BE13A
c3_at 0xd13a, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE13F
c3_at 0xd13f, 2, mov eax, dword [eax] ; VA=004BE144
c3_at 0xd141, 2, call eax ; VA=004BE146
c3_at 0xd143, 1, pop edi ; VA=004BE148
c3_at 0xd144, 1, pop esi ; VA=004BE149
c3_at 0xd145, 1, pop ebx ; VA=004BE14A
c3_at 0xd146, 1, pop ebp ; VA=004BE14B
c3_at 0xd147, 3, ret 4 ; VA=004BE14C
    D7_linker_align 1
c3_at 0xd14b, 1, push ebp ; VA=004BE150
c3_at 0xd14c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE151
c3_at 0xd14e, 1, push ebx ; VA=004BE153
c3_at 0xd14f, 1, push esi ; VA=004BE154
c3_at 0xd150, 1, push edi ; VA=004BE155
c3_at 0xd151, 3, mov edi, dword [byte ebp + 8] ; VA=004BE156
c3_at 0xd154, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE159
c3_at 0xd15a, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE15F
c3_at 0xd15c, 2, jl short 0x4be182 ; VA=004BE161
c3_at 0xd15e, 1, inc ebx ; VA=004BE163
c3_at 0xd15f, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE164
c3_at 0xd161, 5, mov eax, dword [dword 0x902e54] ; VA=004BE166
c3_at 0xd166, 3, mov eax, dword [eax + esi*4] ; VA=004BE16B
c3_at 0xd169, 1, push eax ; VA=004BE16E
c3_at 0xd16a, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE16F
c3_at 0xd16f, 2, mov eax, dword [eax] ; VA=004BE174
c3_at 0xd171, 2, call eax ; VA=004BE176
c3_at 0xd173, 1, push edi ; VA=004BE178
c3_at 0xd174, 5, call near 0x4afb6c ; VA=004BE179
c3_at 0xd179, 1, inc esi ; VA=004BE17E
c3_at 0xd17a, 1, dec ebx ; VA=004BE17F
c3_at 0xd17b, 2, jne short 0x4be166 ; VA=004BE180
c3_at 0xd17d, 5, push strict dword 0x84c0 ; VA=004BE182
c3_at 0xd182, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE187
c3_at 0xd187, 2, mov eax, dword [eax] ; VA=004BE18C
c3_at 0xd189, 2, call eax ; VA=004BE18E
c3_at 0xd18b, 1, pop edi ; VA=004BE190
c3_at 0xd18c, 1, pop esi ; VA=004BE191
c3_at 0xd18d, 1, pop ebx ; VA=004BE192
c3_at 0xd18e, 1, pop ebp ; VA=004BE193
c3_at 0xd18f, 3, ret 4 ; VA=004BE194
    D7_linker_align 1
c3_at 0xd193, 1, push ebp ; VA=004BE198
c3_at 0xd194, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE199
c3_at 0xd196, 1, push ebx ; VA=004BE19B
c3_at 0xd197, 1, push esi ; VA=004BE19C
c3_at 0xd198, 1, push edi ; VA=004BE19D
c3_at 0xd199, 3, mov edi, dword [byte ebp + 8] ; VA=004BE19E
c3_at 0xd19c, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE1A1
c3_at 0xd1a2, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE1A7
c3_at 0xd1a4, 2, jl short 0x4be1d6 ; VA=004BE1A9
c3_at 0xd1a6, 1, inc ebx ; VA=004BE1AB
c3_at 0xd1a7, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE1AC
c3_at 0xd1a9, 5, mov eax, dword [dword 0x902e54] ; VA=004BE1AE
c3_at 0xd1ae, 3, mov eax, dword [eax + esi*4] ; VA=004BE1B3
c3_at 0xd1b1, 1, push eax ; VA=004BE1B6
c3_at 0xd1b2, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE1B7
c3_at 0xd1b7, 2, mov eax, dword [eax] ; VA=004BE1BC
c3_at 0xd1b9, 2, call eax ; VA=004BE1BE
c3_at 0xd1bb, 3, mov eax, dword [byte ebp + 0x14] ; VA=004BE1C0
c3_at 0xd1be, 1, push eax ; VA=004BE1C3
c3_at 0xd1bf, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE1C4
c3_at 0xd1c2, 1, push eax ; VA=004BE1C7
c3_at 0xd1c3, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE1C8
c3_at 0xd1c6, 1, push eax ; VA=004BE1CB
c3_at 0xd1c7, 1, push edi ; VA=004BE1CC
c3_at 0xd1c8, 5, call near 0x4afe2c ; VA=004BE1CD
c3_at 0xd1cd, 1, inc esi ; VA=004BE1D2
c3_at 0xd1ce, 1, dec ebx ; VA=004BE1D3
c3_at 0xd1cf, 2, jne short 0x4be1ae ; VA=004BE1D4
c3_at 0xd1d1, 5, push strict dword 0x84c0 ; VA=004BE1D6
c3_at 0xd1d6, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE1DB
c3_at 0xd1db, 2, mov eax, dword [eax] ; VA=004BE1E0
c3_at 0xd1dd, 2, call eax ; VA=004BE1E2
c3_at 0xd1df, 1, pop edi ; VA=004BE1E4
c3_at 0xd1e0, 1, pop esi ; VA=004BE1E5
c3_at 0xd1e1, 1, pop ebx ; VA=004BE1E6
c3_at 0xd1e2, 1, pop ebp ; VA=004BE1E7
c3_at 0xd1e3, 3, ret 0x10 ; VA=004BE1E8
    D7_linker_align 1
opaque 0xd1e7, 0xbd5ec, 0x47
    D7_linker_align 1
c3_at 0xd22f, 1, push ebp ; VA=004BE234
c3_at 0xd230, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE235
c3_at 0xd232, 1, push ebx ; VA=004BE237
c3_at 0xd233, 1, push esi ; VA=004BE238
c3_at 0xd234, 1, push edi ; VA=004BE239
c3_at 0xd235, 3, mov edi, dword [byte ebp + 8] ; VA=004BE23A
c3_at 0xd238, 6, mov ebx, dword [dword 0x902e58] ; VA=004BE23D
c3_at 0xd23e, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=004BE243
c3_at 0xd240, 2, jl short 0x4be266 ; VA=004BE245
c3_at 0xd242, 1, inc ebx ; VA=004BE247
c3_at 0xd243, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004BE248
c3_at 0xd245, 5, mov eax, dword [dword 0x902e54] ; VA=004BE24A
c3_at 0xd24a, 3, mov eax, dword [eax + esi*4] ; VA=004BE24F
c3_at 0xd24d, 1, push eax ; VA=004BE252
c3_at 0xd24e, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE253
c3_at 0xd253, 2, mov eax, dword [eax] ; VA=004BE258
c3_at 0xd255, 2, call eax ; VA=004BE25A
c3_at 0xd257, 1, push edi ; VA=004BE25C
c3_at 0xd258, 5, call near 0x4afcc4 ; VA=004BE25D
c3_at 0xd25d, 1, inc esi ; VA=004BE262
c3_at 0xd25e, 1, dec ebx ; VA=004BE263
c3_at 0xd25f, 2, jne short 0x4be24a ; VA=004BE264
c3_at 0xd261, 5, push strict dword 0x84c0 ; VA=004BE266
c3_at 0xd266, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE26B
c3_at 0xd26b, 2, mov eax, dword [eax] ; VA=004BE270
c3_at 0xd26d, 2, call eax ; VA=004BE272
c3_at 0xd26f, 1, pop edi ; VA=004BE274
c3_at 0xd270, 1, pop esi ; VA=004BE275
c3_at 0xd271, 1, pop ebx ; VA=004BE276
c3_at 0xd272, 1, pop ebp ; VA=004BE277
c3_at 0xd273, 3, ret 4 ; VA=004BE278
    D7_linker_align 1
c3_at 0xd277, 1, push ebp ; VA=004BE27C
c3_at 0xd278, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE27D
c3_at 0xd27a, 3, push dword [byte ebp + 0xc] ; VA=004BE27F
c3_at 0xd27d, 3, push dword [byte ebp + 8] ; VA=004BE282
c3_at 0xd280, 5, push strict dword 0x84c1 ; VA=004BE285
c3_at 0xd285, 5, mov eax, dword [dword 0x8fc39c] ; VA=004BE28A
c3_at 0xd28a, 2, mov eax, dword [eax] ; VA=004BE28F
c3_at 0xd28c, 2, call eax ; VA=004BE291
c3_at 0xd28e, 1, pop ebp ; VA=004BE293
c3_at 0xd28f, 3, ret 8 ; VA=004BE294
    D7_linker_align 1
c3_at 0xd293, 1, push ebp ; VA=004BE298
c3_at 0xd294, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE299
c3_at 0xd296, 3, mov eax, dword [byte ebp + 8] ; VA=004BE29B
c3_at 0xd299, 1, push eax ; VA=004BE29E
c3_at 0xd29a, 5, push strict dword 0x84c1 ; VA=004BE29F
c3_at 0xd29f, 5, mov eax, dword [dword 0x8fca08] ; VA=004BE2A4
c3_at 0xd2a4, 2, mov eax, dword [eax] ; VA=004BE2A9
c3_at 0xd2a6, 2, call eax ; VA=004BE2AB
c3_at 0xd2a8, 1, pop ebp ; VA=004BE2AD
c3_at 0xd2a9, 3, ret 4 ; VA=004BE2AE
    D7_linker_align 3
opaque 0xd2af, 0xbd6b4, 0x1e
    D7_linker_align 2
opaque 0xd2cf, 0xbd6d4, 0x19
    D7_linker_align 3
opaque 0xd2eb, 0xbd6f0, 0x21
    D7_linker_align 3
opaque 0xd30f, 0xbd714, 0x19
    D7_linker_align 3
opaque 0xd32b, 0xbd730, 0x33
    D7_linker_align 1
c3_at 0xd35f, 1, push ebp ; VA=004BE364
c3_at 0xd360, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE365
c3_at 0xd362, 5, push strict dword 0x84c1 ; VA=004BE367
c3_at 0xd367, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE36C
c3_at 0xd36c, 2, mov eax, dword [eax] ; VA=004BE371
c3_at 0xd36e, 2, call eax ; VA=004BE373
c3_at 0xd370, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE375
c3_at 0xd373, 1, push eax ; VA=004BE378
c3_at 0xd374, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE379
c3_at 0xd377, 1, push eax ; VA=004BE37C
c3_at 0xd378, 3, mov eax, dword [byte ebp + 8] ; VA=004BE37D
c3_at 0xd37b, 1, push eax ; VA=004BE380
c3_at 0xd37c, 5, call near 0x4afe54 ; VA=004BE381
c3_at 0xd381, 5, push strict dword 0x84c0 ; VA=004BE386
c3_at 0xd386, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE38B
c3_at 0xd38b, 2, mov eax, dword [eax] ; VA=004BE390
c3_at 0xd38d, 2, call eax ; VA=004BE392
c3_at 0xd38f, 1, pop ebp ; VA=004BE394
c3_at 0xd390, 3, ret 0xc ; VA=004BE395
c3_at 0xd393, 1, push ebp ; VA=004BE398
c3_at 0xd394, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE399
c3_at 0xd396, 5, push strict dword 0x84c1 ; VA=004BE39B
c3_at 0xd39b, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE3A0
c3_at 0xd3a0, 2, mov eax, dword [eax] ; VA=004BE3A5
c3_at 0xd3a2, 2, call eax ; VA=004BE3A7
c3_at 0xd3a4, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE3A9
c3_at 0xd3a7, 1, push eax ; VA=004BE3AC
c3_at 0xd3a8, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE3AD
c3_at 0xd3ab, 1, push eax ; VA=004BE3B0
c3_at 0xd3ac, 3, mov eax, dword [byte ebp + 8] ; VA=004BE3B1
c3_at 0xd3af, 1, push eax ; VA=004BE3B4
c3_at 0xd3b0, 5, call near 0x4afe5c ; VA=004BE3B5
c3_at 0xd3b5, 5, push strict dword 0x84c0 ; VA=004BE3BA
c3_at 0xd3ba, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE3BF
c3_at 0xd3bf, 2, mov eax, dword [eax] ; VA=004BE3C4
c3_at 0xd3c1, 2, call eax ; VA=004BE3C6
c3_at 0xd3c3, 1, pop ebp ; VA=004BE3C8
c3_at 0xd3c4, 3, ret 0xc ; VA=004BE3C9
c3_at 0xd3c7, 1, push ebp ; VA=004BE3CC
c3_at 0xd3c8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE3CD
c3_at 0xd3ca, 5, push strict dword 0x84c1 ; VA=004BE3CF
c3_at 0xd3cf, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE3D4
c3_at 0xd3d4, 2, mov eax, dword [eax] ; VA=004BE3D9
c3_at 0xd3d6, 2, call eax ; VA=004BE3DB
c3_at 0xd3d8, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE3DD
c3_at 0xd3db, 1, push eax ; VA=004BE3E0
c3_at 0xd3dc, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE3E1
c3_at 0xd3df, 1, push eax ; VA=004BE3E4
c3_at 0xd3e0, 3, mov eax, dword [byte ebp + 8] ; VA=004BE3E5
c3_at 0xd3e3, 1, push eax ; VA=004BE3E8
c3_at 0xd3e4, 5, call near 0x4afe64 ; VA=004BE3E9
c3_at 0xd3e9, 5, push strict dword 0x84c0 ; VA=004BE3EE
c3_at 0xd3ee, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE3F3
c3_at 0xd3f3, 2, mov eax, dword [eax] ; VA=004BE3F8
c3_at 0xd3f5, 2, call eax ; VA=004BE3FA
c3_at 0xd3f7, 1, pop ebp ; VA=004BE3FC
c3_at 0xd3f8, 3, ret 0xc ; VA=004BE3FD
c3_at 0xd3fb, 1, push ebp ; VA=004BE400
c3_at 0xd3fc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE401
c3_at 0xd3fe, 5, push strict dword 0x84c1 ; VA=004BE403
c3_at 0xd403, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE408
c3_at 0xd408, 2, mov eax, dword [eax] ; VA=004BE40D
c3_at 0xd40a, 2, call eax ; VA=004BE40F
c3_at 0xd40c, 3, mov eax, dword [byte ebp + 8] ; VA=004BE411
c3_at 0xd40f, 1, push eax ; VA=004BE414
c3_at 0xd410, 5, call near 0x4afb8c ; VA=004BE415
c3_at 0xd415, 5, push strict dword 0x84c0 ; VA=004BE41A
c3_at 0xd41a, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE41F
c3_at 0xd41f, 2, mov eax, dword [eax] ; VA=004BE424
c3_at 0xd421, 2, call eax ; VA=004BE426
c3_at 0xd423, 1, pop ebp ; VA=004BE428
c3_at 0xd424, 3, ret 4 ; VA=004BE429
c3_at 0xd427, 1, push ebp ; VA=004BE42C
c3_at 0xd428, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE42D
c3_at 0xd42a, 5, push strict dword 0x84c1 ; VA=004BE42F
c3_at 0xd42f, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE434
c3_at 0xd434, 2, mov eax, dword [eax] ; VA=004BE439
c3_at 0xd436, 2, call eax ; VA=004BE43B
c3_at 0xd438, 3, mov eax, dword [byte ebp + 8] ; VA=004BE43D
c3_at 0xd43b, 1, push eax ; VA=004BE440
c3_at 0xd43c, 5, call near 0x4afb6c ; VA=004BE441
c3_at 0xd441, 5, push strict dword 0x84c0 ; VA=004BE446
c3_at 0xd446, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE44B
c3_at 0xd44b, 2, mov eax, dword [eax] ; VA=004BE450
c3_at 0xd44d, 2, call eax ; VA=004BE452
c3_at 0xd44f, 1, pop ebp ; VA=004BE454
c3_at 0xd450, 3, ret 4 ; VA=004BE455
c3_at 0xd453, 1, push ebp ; VA=004BE458
c3_at 0xd454, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE459
c3_at 0xd456, 5, push strict dword 0x84c1 ; VA=004BE45B
c3_at 0xd45b, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE460
c3_at 0xd460, 2, mov eax, dword [eax] ; VA=004BE465
c3_at 0xd462, 2, call eax ; VA=004BE467
c3_at 0xd464, 3, mov eax, dword [byte ebp + 0x14] ; VA=004BE469
c3_at 0xd467, 1, push eax ; VA=004BE46C
c3_at 0xd468, 3, mov eax, dword [byte ebp + 0x10] ; VA=004BE46D
c3_at 0xd46b, 1, push eax ; VA=004BE470
c3_at 0xd46c, 3, mov eax, dword [byte ebp + 0xc] ; VA=004BE471
c3_at 0xd46f, 1, push eax ; VA=004BE474
c3_at 0xd470, 3, mov eax, dword [byte ebp + 8] ; VA=004BE475
c3_at 0xd473, 1, push eax ; VA=004BE478
c3_at 0xd474, 5, call near 0x4afe2c ; VA=004BE479
c3_at 0xd479, 5, push strict dword 0x84c0 ; VA=004BE47E
c3_at 0xd47e, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE483
c3_at 0xd483, 2, mov eax, dword [eax] ; VA=004BE488
c3_at 0xd485, 2, call eax ; VA=004BE48A
c3_at 0xd487, 1, pop ebp ; VA=004BE48C
c3_at 0xd488, 3, ret 0x10 ; VA=004BE48D
c3_at 0xd48b, 1, push ebp ; VA=004BE490
c3_at 0xd48c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE491
c3_at 0xd48e, 5, push strict dword 0x84c1 ; VA=004BE493
c3_at 0xd493, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE498
c3_at 0xd498, 2, mov eax, dword [eax] ; VA=004BE49D
c3_at 0xd49a, 2, call eax ; VA=004BE49F
c3_at 0xd49c, 3, mov eax, dword [byte ebp + 8] ; VA=004BE4A1
c3_at 0xd49f, 1, push eax ; VA=004BE4A4
c3_at 0xd4a0, 5, call near 0x4afccc ; VA=004BE4A5
c3_at 0xd4a5, 5, push strict dword 0x84c0 ; VA=004BE4AA
c3_at 0xd4aa, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE4AF
c3_at 0xd4af, 2, mov eax, dword [eax] ; VA=004BE4B4
c3_at 0xd4b1, 2, call eax ; VA=004BE4B6
c3_at 0xd4b3, 1, pop ebp ; VA=004BE4B8
c3_at 0xd4b4, 3, ret 4 ; VA=004BE4B9
c3_at 0xd4b7, 1, push ebp ; VA=004BE4BC
c3_at 0xd4b8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE4BD
c3_at 0xd4ba, 5, push strict dword 0x84c1 ; VA=004BE4BF
c3_at 0xd4bf, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE4C4
c3_at 0xd4c4, 2, mov eax, dword [eax] ; VA=004BE4C9
c3_at 0xd4c6, 2, call eax ; VA=004BE4CB
c3_at 0xd4c8, 3, mov eax, dword [byte ebp + 8] ; VA=004BE4CD
c3_at 0xd4cb, 1, push eax ; VA=004BE4D0
c3_at 0xd4cc, 5, call near 0x4afcc4 ; VA=004BE4D1
c3_at 0xd4d1, 5, push strict dword 0x84c0 ; VA=004BE4D6
c3_at 0xd4d6, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE4DB
c3_at 0xd4db, 2, mov eax, dword [eax] ; VA=004BE4E0
c3_at 0xd4dd, 2, call eax ; VA=004BE4E2
c3_at 0xd4df, 1, pop ebp ; VA=004BE4E4
c3_at 0xd4e0, 3, ret 4 ; VA=004BE4E5
c3_at 0xd4e3, 1, push ebp ; VA=004BE4E8
c3_at 0xd4e4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE4E9
c3_at 0xd4e6, 3, push dword [byte ebp + 0xc] ; VA=004BE4EB
c3_at 0xd4e9, 3, push dword [byte ebp + 8] ; VA=004BE4EE
c3_at 0xd4ec, 5, call near 0x4afdfc ; VA=004BE4F1
c3_at 0xd4f1, 3, push dword [byte ebp + 0xc] ; VA=004BE4F6
c3_at 0xd4f4, 3, push dword [byte ebp + 8] ; VA=004BE4F9
c3_at 0xd4f7, 5, push strict dword 0x84c1 ; VA=004BE4FC
c3_at 0xd4fc, 5, mov eax, dword [dword 0x8fc39c] ; VA=004BE501
c3_at 0xd501, 2, mov eax, dword [eax] ; VA=004BE506
c3_at 0xd503, 2, call eax ; VA=004BE508
c3_at 0xd505, 1, pop ebp ; VA=004BE50A
c3_at 0xd506, 3, ret 8 ; VA=004BE50B
    D7_linker_align 2
opaque 0xd50b, 0xbd910, 0x21
    D7_linker_align 3
opaque 0xd52f, 0xbd934, 0x2c
c3_at 0xd55b, 1, push ebp ; VA=004BE560
c3_at 0xd55c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE561
c3_at 0xd55e, 1, push ebx ; VA=004BE563
c3_at 0xd55f, 3, mov ebx, dword [byte ebp + 8] ; VA=004BE564
c3_at 0xd562, 1, push ebx ; VA=004BE567
c3_at 0xd563, 5, call near 0x4afe14 ; VA=004BE568
c3_at 0xd568, 1, push ebx ; VA=004BE56D
c3_at 0xd569, 5, push strict dword 0x84c1 ; VA=004BE56E
c3_at 0xd56e, 5, mov eax, dword [dword 0x8fc304] ; VA=004BE573
c3_at 0xd573, 2, mov eax, dword [eax] ; VA=004BE578
c3_at 0xd575, 2, call eax ; VA=004BE57A
c3_at 0xd577, 1, pop ebx ; VA=004BE57C
c3_at 0xd578, 1, pop ebp ; VA=004BE57D
c3_at 0xd579, 3, ret 4 ; VA=004BE57E
    D7_linker_align 3
opaque 0xd57f, 0xbd984, 0x32
    D7_linker_align 2
opaque 0xd5b3, 0xbd9b8, 0x21
    D7_linker_align 3
opaque 0xd5d7, 0xbd9dc, 0x41
    D7_linker_align 3
opaque 0xd61b, 0xbda20, 0x42
    D7_linker_align 2
opaque 0xd65f, 0xbda64, 0x42
    D7_linker_align 2
opaque 0xd6a3, 0xbdaa8, 0x42
    D7_linker_align 2
opaque 0xd6e7, 0xbdaec, 0x34
c3_at 0xd71b, 1, push ebp ; VA=004BE720
c3_at 0xd71c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE721
c3_at 0xd71e, 1, push ebx ; VA=004BE723
c3_at 0xd71f, 3, mov ebx, dword [byte ebp + 8] ; VA=004BE724
c3_at 0xd722, 1, push ebx ; VA=004BE727
c3_at 0xd723, 5, call near 0x4afb6c ; VA=004BE728
c3_at 0xd728, 5, push strict dword 0x84c1 ; VA=004BE72D
c3_at 0xd72d, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE732
c3_at 0xd732, 2, mov eax, dword [eax] ; VA=004BE737
c3_at 0xd734, 2, call eax ; VA=004BE739
c3_at 0xd736, 1, push ebx ; VA=004BE73B
c3_at 0xd737, 5, call near 0x4afb6c ; VA=004BE73C
c3_at 0xd73c, 5, push strict dword 0x84c0 ; VA=004BE741
c3_at 0xd741, 5, mov eax, dword [dword 0x8fc87c] ; VA=004BE746
c3_at 0xd746, 2, mov eax, dword [eax] ; VA=004BE74B
c3_at 0xd748, 2, call eax ; VA=004BE74D
c3_at 0xd74a, 1, pop ebx ; VA=004BE74F
c3_at 0xd74b, 1, pop ebp ; VA=004BE750
c3_at 0xd74c, 3, ret 4 ; VA=004BE751
c3_at 0xd74f, 1, push ebp ; VA=004BE754
c3_at 0xd750, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE755
c3_at 0xd752, 1, push ebx ; VA=004BE757
c3_at 0xd753, 1, push esi ; VA=004BE758
c3_at 0xd754, 1, push edi ; VA=004BE759
c3_at 0xd755, 3, mov edi, dword [byte ebp + 0x10] ; VA=004BE75A
c3_at 0xd758, 3, mov esi, dword [byte ebp + 0xc] ; VA=004BE75D
c3_at 0xd75b, 3, mov ebx, dword [byte ebp + 8] ; VA=004BE760
c3_at 0xd75e, 3, mov eax, dword [byte ebp + 0x14] ; VA=004BE763
c3_at 0xd761, 1, push eax ; VA=004BE766
c3_at 0xd762, 1, push edi ; VA=004BE767
c3_at 0xd763, 1, push esi ; VA=004BE768
c3_at 0xd764, 1, push ebx ; VA=004BE769
c3_at 0xd765, 5, call near 0x4afe2c ; VA=004BE76A
c3_at 0xd76a, 5, push strict dword 0x84c1 ; VA=004BE76F
c3_at 0xd76f, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE774
c3_at 0xd774, 2, mov eax, dword [eax] ; VA=004BE779
c3_at 0xd776, 2, call eax ; VA=004BE77B
c3_at 0xd778, 3, mov eax, dword [byte ebp + 0x14] ; VA=004BE77D
c3_at 0xd77b, 1, push eax ; VA=004BE780
c3_at 0xd77c, 1, push edi ; VA=004BE781
c3_at 0xd77d, 1, push esi ; VA=004BE782
c3_at 0xd77e, 1, push ebx ; VA=004BE783
c3_at 0xd77f, 5, call near 0x4afe2c ; VA=004BE784
c3_at 0xd784, 5, push strict dword 0x84c0 ; VA=004BE789
c3_at 0xd789, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE78E
c3_at 0xd78e, 2, mov eax, dword [eax] ; VA=004BE793
c3_at 0xd790, 2, call eax ; VA=004BE795
c3_at 0xd792, 1, pop edi ; VA=004BE797
c3_at 0xd793, 1, pop esi ; VA=004BE798
c3_at 0xd794, 1, pop ebx ; VA=004BE799
c3_at 0xd795, 1, pop ebp ; VA=004BE79A
c3_at 0xd796, 3, ret 0x10 ; VA=004BE79B
    D7_linker_align 2
opaque 0xd79b, 0xbdba0, 0x34
c3_at 0xd7cf, 1, push ebp ; VA=004BE7D4
c3_at 0xd7d0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE7D5
c3_at 0xd7d2, 1, push ebx ; VA=004BE7D7
c3_at 0xd7d3, 3, mov ebx, dword [byte ebp + 8] ; VA=004BE7D8
c3_at 0xd7d6, 1, push ebx ; VA=004BE7DB
c3_at 0xd7d7, 5, call near 0x4afcc4 ; VA=004BE7DC
c3_at 0xd7dc, 5, push strict dword 0x84c1 ; VA=004BE7E1
c3_at 0xd7e1, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE7E6
c3_at 0xd7e6, 2, mov eax, dword [eax] ; VA=004BE7EB
c3_at 0xd7e8, 2, call eax ; VA=004BE7ED
c3_at 0xd7ea, 1, push ebx ; VA=004BE7EF
c3_at 0xd7eb, 5, call near 0x4afcc4 ; VA=004BE7F0
c3_at 0xd7f0, 5, push strict dword 0x84c0 ; VA=004BE7F5
c3_at 0xd7f5, 5, mov eax, dword [dword 0x8fca5c] ; VA=004BE7FA
c3_at 0xd7fa, 2, mov eax, dword [eax] ; VA=004BE7FF
c3_at 0xd7fc, 2, call eax ; VA=004BE801
c3_at 0xd7fe, 1, pop ebx ; VA=004BE803
c3_at 0xd7ff, 1, pop ebp ; VA=004BE804
c3_at 0xd800, 3, ret 4 ; VA=004BE805
c3_at 0xd803, 1, push ebp ; VA=004BE808
c3_at 0xd804, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE809
c3_at 0xd806, 1, pop ebp ; VA=004BE80B
c3_at 0xd807, 3, ret 8 ; VA=004BE80C
    D7_linker_align 1
c3_at 0xd80b, 1, push ebp ; VA=004BE810
c3_at 0xd80c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE811
c3_at 0xd80e, 1, pop ebp ; VA=004BE813
c3_at 0xd80f, 3, ret 4 ; VA=004BE814
    D7_linker_align 1
c3_at 0xd813, 1, push ebp ; VA=004BE818
c3_at 0xd814, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE819
c3_at 0xd816, 1, pop ebp ; VA=004BE81B
c3_at 0xd817, 3, ret 0xc ; VA=004BE81C
    D7_linker_align 1
c3_at 0xd81b, 1, push ebp ; VA=004BE820
c3_at 0xd81c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE821
c3_at 0xd81e, 1, pop ebp ; VA=004BE823
c3_at 0xd81f, 3, ret 4 ; VA=004BE824
    D7_linker_align 1
c3_at 0xd823, 1, push ebp ; VA=004BE828
c3_at 0xd824, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE829
c3_at 0xd826, 1, pop ebp ; VA=004BE82B
c3_at 0xd827, 3, ret 0x10 ; VA=004BE82C
opaque 0xd82a, 0xbdc2f, 0x9
c3_at 0xd833, 1, push ebp ; VA=004BE838
c3_at 0xd834, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE839
c3_at 0xd836, 1, pop ebp ; VA=004BE83B
c3_at 0xd837, 3, ret 0xc ; VA=004BE83C
    D7_linker_align 1
c3_at 0xd83b, 1, push ebp ; VA=004BE840
c3_at 0xd83c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE841
c3_at 0xd83e, 1, pop ebp ; VA=004BE843
c3_at 0xd83f, 3, ret 0xc ; VA=004BE844
    D7_linker_align 1
c3_at 0xd843, 1, push ebp ; VA=004BE848
c3_at 0xd844, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE849
c3_at 0xd846, 1, pop ebp ; VA=004BE84B
c3_at 0xd847, 3, ret 0xc ; VA=004BE84C
    D7_linker_align 1
c3_at 0xd84b, 1, push ebp ; VA=004BE850
c3_at 0xd84c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE851
c3_at 0xd84e, 1, pop ebp ; VA=004BE853
c3_at 0xd84f, 3, ret 0xc ; VA=004BE854
    D7_linker_align 1
c3_at 0xd853, 1, push ebp ; VA=004BE858
c3_at 0xd854, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE859
c3_at 0xd856, 1, pop ebp ; VA=004BE85B
c3_at 0xd857, 3, ret 4 ; VA=004BE85C
    D7_linker_align 1
c3_at 0xd85b, 1, push ebp ; VA=004BE860
c3_at 0xd85c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE861
c3_at 0xd85e, 1, pop ebp ; VA=004BE863
c3_at 0xd85f, 3, ret 4 ; VA=004BE864
    D7_linker_align 1
c3_at 0xd863, 1, push ebp ; VA=004BE868
c3_at 0xd864, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE869
c3_at 0xd866, 1, pop ebp ; VA=004BE86B
c3_at 0xd867, 3, ret 0x10 ; VA=004BE86C
opaque 0xd86a, 0xbdc6f, 0x9
c3_at 0xd873, 1, push ebp ; VA=004BE878
c3_at 0xd874, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BE879
c3_at 0xd876, 1, pop ebp ; VA=004BE87B
c3_at 0xd877, 3, ret 4 ; VA=004BE87C
    D7_linker_align 1
c3_at 0xd87b, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BE880
c3_at 0xd882, 2, jne short 0x4be89e ; VA=004BE887
c3_at 0xd884, 10, mov dword [dword 0x902e48], strict dword 1 ; VA=004BE889
c3_at 0xd88e, 5, mov al, byte [dword 0x902e04] ; VA=004BE893
c3_at 0xd893, 5, mov byte [dword 0x902e4c], al ; VA=004BE898
c3_at 0xd898, 1, ret ; VA=004BE89D
c3_at 0xd899, 6, inc dword [dword 0x902e48] ; VA=004BE89E
c3_at 0xd89f, 1, ret ; VA=004BE8A4
opaque 0xd8a0, 0xbdca5, 0x3
c3_at 0xd8a3, 6, dec dword [dword 0x902e48] ; VA=004BE8A8
c3_at 0xd8a9, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BE8AE
c3_at 0xd8b0, 2, jne short 0x4be921 ; VA=004BE8B5
c3_at 0xd8b2, 5, mov al, byte [dword 0x902e4c] ; VA=004BE8B7
c3_at 0xd8b7, 6, cmp al, byte [dword 0x902e04] ; VA=004BE8BC
c3_at 0xd8bd, 2, je short 0x4be921 ; VA=004BE8C2
c3_at 0xd8bf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BE8C4
c3_at 0xd8c1, 5, mov al, byte [dword 0x902e4c] ; VA=004BE8C6
c3_at 0xd8c6, 3, cmp eax, strict byte 5 ; VA=004BE8CB
c3_at 0xd8c9, 2, ja short 0x4be921 ; VA=004BE8CE
c3_at 0xd8cb, 7, jmp dword [dword eax*4 + 0x4be8d7] ; VA=004BE8D0
opaque 0xd8d2, 0xbdcd7, 0x18
c3_at 0xd8ea, 5, call near 0x4bea50 ; VA=004BE8EF
c3_at 0xd8ef, 2, jmp short 0x4be921 ; VA=004BE8F4
c3_at 0xd8f1, 5, call near 0x4beb0c ; VA=004BE8F6
c3_at 0xd8f6, 2, jmp short 0x4be921 ; VA=004BE8FB
c3_at 0xd8f8, 5, call near 0x4bec98 ; VA=004BE8FD
c3_at 0xd8fd, 2, jmp short 0x4be921 ; VA=004BE902
c3_at 0xd8ff, 5, call near 0x4bebc8 ; VA=004BE904
c3_at 0xd904, 2, jmp short 0x4be921 ; VA=004BE909
c3_at 0xd906, 5, mov eax, dword [dword 0x902e54] ; VA=004BE90B
c3_at 0xd90b, 5, call near 0x406b7c ; VA=004BE910
c3_at 0xd910, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BE915
c3_at 0xd912, 5, mov eax, dword [dword 0x902e54] ; VA=004BE917
c3_at 0xd917, 5, call near 0x4bed68 ; VA=004BE91C
c3_at 0xd91c, 1, ret ; VA=004BE921
opaque 0xd91d, 0xbdd22, 0x2
c3_at 0xd91f, 1, push ebx ; VA=004BE924
c3_at 0xd920, 5, mov eax, dword [dword 0x902e50] ; VA=004BE925
c3_at 0xd925, 5, call near 0x406b74 ; VA=004BE92A
c3_at 0xd92a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BE92F
c3_at 0xd92c, 3, lea eax, [byte ebx + 1] ; VA=004BE931
c3_at 0xd92f, 1, push eax ; VA=004BE934
c3_at 0xd930, 5, mov eax, strict dword 0x902e50 ; VA=004BE935
c3_at 0xd935, 5, mov ecx, strict dword 1 ; VA=004BE93A
c3_at 0xd93a, 6, mov edx, dword [dword 0x4bde3c] ; VA=004BE93F
c3_at 0xd940, 5, call near 0x406d50 ; VA=004BE945
c3_at 0xd945, 3, add esp, strict byte 4 ; VA=004BE94A
c3_at 0xd948, 5, mov eax, dword [dword 0x902e50] ; VA=004BE94D
c3_at 0xd94d, 6, mov dl, byte [dword 0x902e04] ; VA=004BE952
c3_at 0xd953, 3, mov byte [eax + ebx], dl ; VA=004BE958
c3_at 0xd956, 1, pop ebx ; VA=004BE95B
c3_at 0xd957, 1, ret ; VA=004BE95C
opaque 0xd958, 0xbdd5d, 0x3
c3_at 0xd95b, 1, push ebx ; VA=004BE960
c3_at 0xd95c, 5, mov eax, dword [dword 0x902e50] ; VA=004BE961
c3_at 0xd961, 5, call near 0x406b74 ; VA=004BE966
c3_at 0xd966, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BE96B
c3_at 0xd968, 1, dec ebx ; VA=004BE96D
c3_at 0xd969, 5, mov eax, dword [dword 0x902e50] ; VA=004BE96E
c3_at 0xd96e, 4, movzx eax, byte [eax + ebx] ; VA=004BE973
c3_at 0xd972, 3, cmp eax, strict byte 5 ; VA=004BE977
c3_at 0xd975, 2, ja short 0x4be9cd ; VA=004BE97A
c3_at 0xd977, 7, jmp dword [dword eax*4 + 0x4be983] ; VA=004BE97C
opaque 0xd97e, 0xbdd83, 0x18
c3_at 0xd996, 5, call near 0x4bea50 ; VA=004BE99B
c3_at 0xd99b, 2, jmp short 0x4be9cd ; VA=004BE9A0
c3_at 0xd99d, 5, call near 0x4beb0c ; VA=004BE9A2
c3_at 0xd9a2, 2, jmp short 0x4be9cd ; VA=004BE9A7
c3_at 0xd9a4, 5, call near 0x4bec98 ; VA=004BE9A9
c3_at 0xd9a9, 2, jmp short 0x4be9cd ; VA=004BE9AE
c3_at 0xd9ab, 5, call near 0x4bebc8 ; VA=004BE9B0
c3_at 0xd9b0, 2, jmp short 0x4be9cd ; VA=004BE9B5
c3_at 0xd9b2, 5, mov eax, dword [dword 0x902e54] ; VA=004BE9B7
c3_at 0xd9b7, 5, call near 0x406b7c ; VA=004BE9BC
c3_at 0xd9bc, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BE9C1
c3_at 0xd9be, 5, mov eax, dword [dword 0x902e54] ; VA=004BE9C3
c3_at 0xd9c3, 5, call near 0x4bed68 ; VA=004BE9C8
c3_at 0xd9c8, 1, push ebx ; VA=004BE9CD
c3_at 0xd9c9, 5, mov eax, strict dword 0x902e50 ; VA=004BE9CE
c3_at 0xd9ce, 5, mov ecx, strict dword 1 ; VA=004BE9D3
c3_at 0xd9d3, 6, mov edx, dword [dword 0x4bde3c] ; VA=004BE9D8
c3_at 0xd9d9, 5, call near 0x406d50 ; VA=004BE9DE
c3_at 0xd9de, 3, add esp, strict byte 4 ; VA=004BE9E3
c3_at 0xd9e1, 1, pop ebx ; VA=004BE9E6
c3_at 0xd9e2, 1, ret ; VA=004BE9E7
c3_at 0xd9e3, 7, mov byte [dword 0x902e05], strict byte 1 ; VA=004BE9E8
c3_at 0xd9ea, 1, ret ; VA=004BE9EF
c3_at 0xd9eb, 7, mov byte [dword 0x902e05], strict byte 0 ; VA=004BE9F0
c3_at 0xd9f2, 1, ret ; VA=004BE9F7
c3_at 0xd9f3, 3, and eax, strict byte 0x7f ; VA=004BE9F8
c3_at 0xd9f6, 3, cmp eax, strict byte 5 ; VA=004BE9FB
c3_at 0xd9f9, 2, ja short 0x4bea4d ; VA=004BE9FE
c3_at 0xd9fb, 7, jmp dword [dword eax*4 + 0x4bea07] ; VA=004BEA00
opaque 0xda02, 0xbde07, 0x18
c3_at 0xda1a, 5, call near 0x4bea50 ; VA=004BEA1F
c3_at 0xda1f, 1, ret ; VA=004BEA24
c3_at 0xda20, 5, call near 0x4beb0c ; VA=004BEA25
c3_at 0xda25, 1, ret ; VA=004BEA2A
c3_at 0xda26, 5, call near 0x4bec98 ; VA=004BEA2B
c3_at 0xda2b, 1, ret ; VA=004BEA30
c3_at 0xda2c, 5, call near 0x4bebc8 ; VA=004BEA31
c3_at 0xda31, 1, ret ; VA=004BEA36
c3_at 0xda32, 5, mov eax, dword [dword 0x902e54] ; VA=004BEA37
c3_at 0xda37, 5, call near 0x406b7c ; VA=004BEA3C
c3_at 0xda3c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BEA41
c3_at 0xda3e, 5, mov eax, dword [dword 0x902e54] ; VA=004BEA43
c3_at 0xda43, 5, call near 0x4bed68 ; VA=004BEA48
c3_at 0xda48, 1, ret ; VA=004BEA4D
opaque 0xda49, 0xbde4e, 0x2
c3_at 0xda4b, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BEA50
c3_at 0xda52, 2, je short 0x4bea61 ; VA=004BEA57
c3_at 0xda54, 7, mov byte [dword 0x902e4c], strict byte 1 ; VA=004BEA59
c3_at 0xda5b, 1, ret ; VA=004BEA60
c3_at 0xda5c, 7, cmp byte [dword 0x902e04], strict byte 1 ; VA=004BEA61
c3_at 0xda63, 6, je near 0x4beb0b ; VA=004BEA68
c3_at 0xda69, 7, mov byte [dword 0x902e04], strict byte 1 ; VA=004BEA6E
c3_at 0xda70, 10, mov dword [dword 0x902e08], strict dword 0x4be808 ; VA=004BEA75
c3_at 0xda7a, 10, mov dword [dword 0x902e0c], strict dword 0x4be810 ; VA=004BEA7F
c3_at 0xda84, 10, mov dword [dword 0x902e10], strict dword 0x4be818 ; VA=004BEA89
c3_at 0xda8e, 10, mov dword [dword 0x902e14], strict dword 0x4be820 ; VA=004BEA93
c3_at 0xda98, 10, mov dword [dword 0x902e18], strict dword 0x4be828 ; VA=004BEA9D
c3_at 0xdaa2, 10, mov dword [dword 0x902e1c], strict dword 0x4be830 ; VA=004BEAA7
c3_at 0xdaac, 10, mov dword [dword 0x902e20], strict dword 0x4be838 ; VA=004BEAB1
c3_at 0xdab6, 10, mov dword [dword 0x902e24], strict dword 0x4be840 ; VA=004BEABB
c3_at 0xdac0, 10, mov dword [dword 0x902e28], strict dword 0x4be848 ; VA=004BEAC5
c3_at 0xdaca, 10, mov dword [dword 0x902e2c], strict dword 0x4be850 ; VA=004BEACF
c3_at 0xdad4, 10, mov dword [dword 0x902e30], strict dword 0x4be868 ; VA=004BEAD9
c3_at 0xdade, 10, mov dword [dword 0x902e34], strict dword 0x4be870 ; VA=004BEAE3
c3_at 0xdae8, 10, mov dword [dword 0x902e38], strict dword 0x4be878 ; VA=004BEAED
c3_at 0xdaf2, 10, mov dword [dword 0x902e3c], strict dword 0x4be858 ; VA=004BEAF7
c3_at 0xdafc, 10, mov dword [dword 0x902e40], strict dword 0x4be860 ; VA=004BEB01
c3_at 0xdb06, 1, ret ; VA=004BEB0B
c3_at 0xdb07, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BEB0C
c3_at 0xdb0e, 2, je short 0x4beb1d ; VA=004BEB13
c3_at 0xdb10, 7, mov byte [dword 0x902e4c], strict byte 2 ; VA=004BEB15
c3_at 0xdb17, 1, ret ; VA=004BEB1C
c3_at 0xdb18, 7, cmp byte [dword 0x902e04], strict byte 2 ; VA=004BEB1D
c3_at 0xdb1f, 6, je near 0x4bebc7 ; VA=004BEB24
c3_at 0xdb25, 7, mov byte [dword 0x902e04], strict byte 2 ; VA=004BEB2A
c3_at 0xdb2c, 5, mov eax, strict dword 0x4afdfc ; VA=004BEB31
c3_at 0xdb31, 5, mov dword [dword 0x902e08], eax ; VA=004BEB36
c3_at 0xdb36, 5, mov eax, strict dword 0x4afe04 ; VA=004BEB3B
c3_at 0xdb3b, 5, mov dword [dword 0x902e0c], eax ; VA=004BEB40
c3_at 0xdb40, 5, mov eax, strict dword 0x4afe0c ; VA=004BEB45
c3_at 0xdb45, 5, mov dword [dword 0x902e10], eax ; VA=004BEB4A
c3_at 0xdb4a, 5, mov eax, strict dword 0x4afe14 ; VA=004BEB4F
c3_at 0xdb4f, 5, mov dword [dword 0x902e14], eax ; VA=004BEB54
c3_at 0xdb54, 5, mov eax, strict dword 0x4afe1c ; VA=004BEB59
c3_at 0xdb59, 5, mov dword [dword 0x902e18], eax ; VA=004BEB5E
c3_at 0xdb5e, 5, mov eax, strict dword 0x4afe24 ; VA=004BEB63
c3_at 0xdb63, 5, mov dword [dword 0x902e1c], eax ; VA=004BEB68
c3_at 0xdb68, 5, mov eax, strict dword 0x4afe4c ; VA=004BEB6D
c3_at 0xdb6d, 5, mov dword [dword 0x902e20], eax ; VA=004BEB72
c3_at 0xdb72, 5, mov eax, strict dword 0x4afe54 ; VA=004BEB77
c3_at 0xdb77, 5, mov dword [dword 0x902e24], eax ; VA=004BEB7C
c3_at 0xdb7c, 5, mov eax, strict dword 0x4afe5c ; VA=004BEB81
c3_at 0xdb81, 5, mov dword [dword 0x902e28], eax ; VA=004BEB86
c3_at 0xdb86, 5, mov eax, strict dword 0x4afe64 ; VA=004BEB8B
c3_at 0xdb8b, 5, mov dword [dword 0x902e2c], eax ; VA=004BEB90
c3_at 0xdb90, 5, mov eax, strict dword 0x4afe2c ; VA=004BEB95
c3_at 0xdb95, 5, mov dword [dword 0x902e30], eax ; VA=004BEB9A
c3_at 0xdb9a, 5, mov eax, strict dword 0x4afccc ; VA=004BEB9F
c3_at 0xdb9f, 5, mov dword [dword 0x902e34], eax ; VA=004BEBA4
c3_at 0xdba4, 5, mov eax, strict dword 0x4afcc4 ; VA=004BEBA9
c3_at 0xdba9, 5, mov dword [dword 0x902e38], eax ; VA=004BEBAE
c3_at 0xdbae, 5, mov eax, strict dword 0x4afb8c ; VA=004BEBB3
c3_at 0xdbb3, 5, mov dword [dword 0x902e3c], eax ; VA=004BEBB8
c3_at 0xdbb8, 5, mov eax, strict dword 0x4afb6c ; VA=004BEBBD
c3_at 0xdbbd, 5, mov dword [dword 0x902e40], eax ; VA=004BEBC2
c3_at 0xdbc2, 1, ret ; VA=004BEBC7
c3_at 0xdbc3, 7, cmp byte [dword 0x902e05], strict byte 0 ; VA=004BEBC8
c3_at 0xdbca, 2, je short 0x4bebd7 ; VA=004BEBCF
c3_at 0xdbcc, 5, call near 0x4bea50 ; VA=004BEBD1
c3_at 0xdbd1, 1, ret ; VA=004BEBD6
c3_at 0xdbd2, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BEBD7
c3_at 0xdbd9, 2, je short 0x4bebec ; VA=004BEBDE
c3_at 0xdbdb, 7, mov byte [dword 0x902e4c], strict byte 4 ; VA=004BEBE0
c3_at 0xdbe2, 5, jmp near 0x4bec96 ; VA=004BEBE7
c3_at 0xdbe7, 7, cmp byte [dword 0x902e04], strict byte 4 ; VA=004BEBEC
c3_at 0xdbee, 6, je near 0x4bec96 ; VA=004BEBF3
c3_at 0xdbf4, 7, mov byte [dword 0x902e04], strict byte 4 ; VA=004BEBF9
c3_at 0xdbfb, 10, mov dword [dword 0x902e08], strict dword 0x4be27c ; VA=004BEC00
c3_at 0xdc05, 10, mov dword [dword 0x902e0c], strict dword 0x4be298 ; VA=004BEC0A
c3_at 0xdc0f, 10, mov dword [dword 0x902e10], strict dword 0x4be2b4 ; VA=004BEC14
c3_at 0xdc19, 10, mov dword [dword 0x902e14], strict dword 0x4be2d4 ; VA=004BEC1E
c3_at 0xdc23, 10, mov dword [dword 0x902e18], strict dword 0x4be2f0 ; VA=004BEC28
c3_at 0xdc2d, 10, mov dword [dword 0x902e1c], strict dword 0x4be314 ; VA=004BEC32
c3_at 0xdc37, 10, mov dword [dword 0x902e20], strict dword 0x4be330 ; VA=004BEC3C
c3_at 0xdc41, 10, mov dword [dword 0x902e24], strict dword 0x4be364 ; VA=004BEC46
c3_at 0xdc4b, 10, mov dword [dword 0x902e28], strict dword 0x4be398 ; VA=004BEC50
c3_at 0xdc55, 10, mov dword [dword 0x902e2c], strict dword 0x4be3cc ; VA=004BEC5A
c3_at 0xdc5f, 10, mov dword [dword 0x902e30], strict dword 0x4be458 ; VA=004BEC64
c3_at 0xdc69, 10, mov dword [dword 0x902e34], strict dword 0x4be490 ; VA=004BEC6E
c3_at 0xdc73, 10, mov dword [dword 0x902e38], strict dword 0x4be4bc ; VA=004BEC78
c3_at 0xdc7d, 10, mov dword [dword 0x902e3c], strict dword 0x4be400 ; VA=004BEC82
c3_at 0xdc87, 10, mov dword [dword 0x902e40], strict dword 0x4be42c ; VA=004BEC8C
c3_at 0xdc91, 1, ret ; VA=004BEC96
    D7_linker_align 1
c3_at 0xdc93, 7, cmp byte [dword 0x902e05], strict byte 0 ; VA=004BEC98
c3_at 0xdc9a, 2, je short 0x4beca7 ; VA=004BEC9F
c3_at 0xdc9c, 5, call near 0x4beb0c ; VA=004BECA1
c3_at 0xdca1, 1, ret ; VA=004BECA6
c3_at 0xdca2, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BECA7
c3_at 0xdca9, 2, je short 0x4becbc ; VA=004BECAE
c3_at 0xdcab, 7, mov byte [dword 0x902e4c], strict byte 3 ; VA=004BECB0
c3_at 0xdcb2, 5, jmp near 0x4bed66 ; VA=004BECB7
c3_at 0xdcb7, 7, cmp byte [dword 0x902e04], strict byte 3 ; VA=004BECBC
c3_at 0xdcbe, 6, je near 0x4bed66 ; VA=004BECC3
c3_at 0xdcc4, 7, mov byte [dword 0x902e04], strict byte 3 ; VA=004BECC9
c3_at 0xdccb, 10, mov dword [dword 0x902e08], strict dword 0x4be4e8 ; VA=004BECD0
c3_at 0xdcd5, 10, mov dword [dword 0x902e0c], strict dword 0x4be510 ; VA=004BECDA
c3_at 0xdcdf, 10, mov dword [dword 0x902e10], strict dword 0x4be534 ; VA=004BECE4
c3_at 0xdce9, 10, mov dword [dword 0x902e14], strict dword 0x4be560 ; VA=004BECEE
c3_at 0xdcf3, 10, mov dword [dword 0x902e18], strict dword 0x4be584 ; VA=004BECF8
c3_at 0xdcfd, 10, mov dword [dword 0x902e1c], strict dword 0x4be5b8 ; VA=004BED02
c3_at 0xdd07, 10, mov dword [dword 0x902e20], strict dword 0x4be5dc ; VA=004BED0C
c3_at 0xdd11, 10, mov dword [dword 0x902e24], strict dword 0x4be620 ; VA=004BED16
c3_at 0xdd1b, 10, mov dword [dword 0x902e28], strict dword 0x4be664 ; VA=004BED20
c3_at 0xdd25, 10, mov dword [dword 0x902e2c], strict dword 0x4be6a8 ; VA=004BED2A
c3_at 0xdd2f, 10, mov dword [dword 0x902e30], strict dword 0x4be754 ; VA=004BED34
c3_at 0xdd39, 10, mov dword [dword 0x902e34], strict dword 0x4be7a0 ; VA=004BED3E
c3_at 0xdd43, 10, mov dword [dword 0x902e38], strict dword 0x4be7d4 ; VA=004BED48
c3_at 0xdd4d, 10, mov dword [dword 0x902e3c], strict dword 0x4be6ec ; VA=004BED52
c3_at 0xdd57, 10, mov dword [dword 0x902e40], strict dword 0x4be720 ; VA=004BED5C
c3_at 0xdd61, 1, ret ; VA=004BED66
    D7_linker_align 1
c3_at 0xdd63, 1, push ebx ; VA=004BED68
c3_at 0xdd64, 1, push esi ; VA=004BED69
c3_at 0xdd65, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BED6A
c3_at 0xdd67, 3, lea esi, [byte edx + 1] ; VA=004BED6C
c3_at 0xdd6a, 1, push esi ; VA=004BED6F
c3_at 0xdd6b, 5, mov eax, strict dword 0x902e54 ; VA=004BED70
c3_at 0xdd70, 5, mov ecx, strict dword 1 ; VA=004BED75
c3_at 0xdd75, 6, mov edx, dword [dword 0x4bde60] ; VA=004BED7A
c3_at 0xdd7b, 5, call near 0x406d50 ; VA=004BED80
c3_at 0xdd80, 3, add esp, strict byte 4 ; VA=004BED85
c3_at 0xdd83, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=004BED88
c3_at 0xdd85, 1, dec esi ; VA=004BED8A
c3_at 0xdd86, 6, mov dword [dword 0x902e58], esi ; VA=004BED8B
c3_at 0xdd8c, 6, mov edx, dword [dword 0x902e58] ; VA=004BED91
c3_at 0xdd92, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=004BED97
c3_at 0xdd94, 2, jl short 0x4bedc1 ; VA=004BED99
c3_at 0xdd96, 1, inc edx ; VA=004BED9B
c3_at 0xdd97, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BED9C
c3_at 0xdd99, 7, cmp byte [dword 0x902e05], strict byte 0 ; VA=004BED9E
c3_at 0xdda0, 2, je short 0x4bedaf ; VA=004BEDA5
c3_at 0xdda2, 6, cmp dword [eax], strict dword 0x84c1 ; VA=004BEDA7
c3_at 0xdda8, 2, je short 0x4bedbb ; VA=004BEDAD
c3_at 0xddaa, 6, mov ebx, dword [dword 0x902e54] ; VA=004BEDAF
c3_at 0xddb0, 2, mov esi, dword [eax] ; VA=004BEDB5
c3_at 0xddb2, 3, mov dword [ebx + ecx*4], esi ; VA=004BEDB7
c3_at 0xddb5, 1, inc ecx ; VA=004BEDBA
c3_at 0xddb6, 3, add eax, strict byte 4 ; VA=004BEDBB
c3_at 0xddb9, 1, dec edx ; VA=004BEDBE
c3_at 0xddba, 2, jne short 0x4bed9e ; VA=004BEDBF
c3_at 0xddbc, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BEDC1
c3_at 0xddc3, 2, je short 0x4bedd4 ; VA=004BEDC8
c3_at 0xddc5, 7, mov byte [dword 0x902e4c], strict byte 5 ; VA=004BEDCA
c3_at 0xddcc, 1, pop esi ; VA=004BEDD1
c3_at 0xddcd, 1, pop ebx ; VA=004BEDD2
c3_at 0xddce, 1, ret ; VA=004BEDD3
c3_at 0xddcf, 7, cmp byte [dword 0x902e04], strict byte 5 ; VA=004BEDD4
c3_at 0xddd6, 6, je near 0x4bee7e ; VA=004BEDDB
c3_at 0xdddc, 7, mov byte [dword 0x902e04], strict byte 5 ; VA=004BEDE1
c3_at 0xdde3, 10, mov dword [dword 0x902e08], strict dword 0x4bde84 ; VA=004BEDE8
c3_at 0xdded, 10, mov dword [dword 0x902e0c], strict dword 0x4bdeb8 ; VA=004BEDF2
c3_at 0xddf7, 10, mov dword [dword 0x902e10], strict dword 0x4bdeec ; VA=004BEDFC
c3_at 0xde01, 10, mov dword [dword 0x902e14], strict dword 0x4bdf24 ; VA=004BEE06
c3_at 0xde0b, 10, mov dword [dword 0x902e18], strict dword 0x4bdf58 ; VA=004BEE10
c3_at 0xde15, 10, mov dword [dword 0x902e1c], strict dword 0x4bdf94 ; VA=004BEE1A
c3_at 0xde1f, 10, mov dword [dword 0x902e20], strict dword 0x4bdfc8 ; VA=004BEE24
c3_at 0xde29, 10, mov dword [dword 0x902e24], strict dword 0x4be018 ; VA=004BEE2E
c3_at 0xde33, 10, mov dword [dword 0x902e28], strict dword 0x4be068 ; VA=004BEE38
c3_at 0xde3d, 10, mov dword [dword 0x902e2c], strict dword 0x4be0b8 ; VA=004BEE42
c3_at 0xde47, 10, mov dword [dword 0x902e30], strict dword 0x4be198 ; VA=004BEE4C
c3_at 0xde51, 10, mov dword [dword 0x902e34], strict dword 0x4be1ec ; VA=004BEE56
c3_at 0xde5b, 10, mov dword [dword 0x902e38], strict dword 0x4be234 ; VA=004BEE60
c3_at 0xde65, 10, mov dword [dword 0x902e3c], strict dword 0x4be108 ; VA=004BEE6A
c3_at 0xde6f, 10, mov dword [dword 0x902e40], strict dword 0x4be150 ; VA=004BEE74
c3_at 0xde79, 1, pop esi ; VA=004BEE7E
c3_at 0xde7a, 1, pop ebx ; VA=004BEE7F
c3_at 0xde7b, 1, ret ; VA=004BEE80
opaque 0xde7c, 0xbe281, 0x27
c3_at 0xdea3, 1, push ebp ; VA=004BEEA8
c3_at 0xdea4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BEEA9
c3_at 0xdea6, 2, push strict byte 0 ; VA=004BEEAB
c3_at 0xdea8, 1, push ebx ; VA=004BEEAD
c3_at 0xdea9, 1, push esi ; VA=004BEEAE
c3_at 0xdeaa, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BEEAF
c3_at 0xdeac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BEEB1
c3_at 0xdeae, 1, push ebp ; VA=004BEEB3
c3_at 0xdeaf, 5, push strict dword 0x4bef40 ; VA=004BEEB4
c3_at 0xdeb4, 3, push dword fs:[eax] ; VA=004BEEB9
c3_at 0xdeb7, 3, mov dword fs:[eax], esp ; VA=004BEEBC
c3_at 0xdeba, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004BEEBF
c3_at 0xdebc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BEEC1
c3_at 0xdebe, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=004BEEC3
c3_at 0xdec0, 5, mov edx, strict dword 1 ; VA=004BEEC5
c3_at 0xdec5, 2, shl edx, cl ; VA=004BEECA
c3_at 0xdec7, 2, c3rr 0x85, esi, edx ; test edx, esi ; VA=004BEECC
c3_at 0xdec9, 2, je short 0x4beed1 ; VA=004BEECE
c3_at 0xdecb, 1, inc ebx ; VA=004BEED0
c3_at 0xdecc, 1, inc eax ; VA=004BEED1
c3_at 0xdecd, 3, cmp eax, strict byte 8 ; VA=004BEED2
c3_at 0xded0, 2, jne short 0x4beec3 ; VA=004BEED5
c3_at 0xded2, 1, push ebx ; VA=004BEED7
c3_at 0xded3, 3, lea eax, [byte ebp - 4] ; VA=004BEED8
c3_at 0xded6, 5, mov ecx, strict dword 1 ; VA=004BEEDB
c3_at 0xdedb, 6, mov edx, dword [dword 0x4bee84] ; VA=004BEEE0
c3_at 0xdee1, 5, call near 0x406d50 ; VA=004BEEE6
c3_at 0xdee6, 3, add esp, strict byte 4 ; VA=004BEEEB
c3_at 0xdee9, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004BEEEE
c3_at 0xdeeb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BEEF0
c3_at 0xdeed, 2, c3rr 0x8b, ecx, eax ; mov ecx, eax ; VA=004BEEF2
c3_at 0xdeef, 5, mov edx, strict dword 1 ; VA=004BEEF4
c3_at 0xdef4, 2, shl edx, cl ; VA=004BEEF9
c3_at 0xdef6, 2, c3rr 0x85, esi, edx ; test edx, esi ; VA=004BEEFB
c3_at 0xdef8, 2, je short 0x4bef0c ; VA=004BEEFD
c3_at 0xdefa, 6, lea edx, [dword eax + 0x84c0] ; VA=004BEEFF
c3_at 0xdf00, 3, mov ecx, dword [byte ebp - 4] ; VA=004BEF05
c3_at 0xdf03, 3, mov dword [ecx + ebx*4], edx ; VA=004BEF08
c3_at 0xdf06, 1, inc ebx ; VA=004BEF0B
c3_at 0xdf07, 1, inc eax ; VA=004BEF0C
c3_at 0xdf08, 3, cmp eax, strict byte 8 ; VA=004BEF0D
c3_at 0xdf0b, 2, jne short 0x4beef2 ; VA=004BEF10
c3_at 0xdf0d, 3, mov eax, dword [byte ebp - 4] ; VA=004BEF12
c3_at 0xdf10, 5, call near 0x406b7c ; VA=004BEF15
c3_at 0xdf15, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004BEF1A
c3_at 0xdf17, 3, mov eax, dword [byte ebp - 4] ; VA=004BEF1C
c3_at 0xdf1a, 5, call near 0x4bed68 ; VA=004BEF1F
c3_at 0xdf1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BEF24
c3_at 0xdf21, 1, pop edx ; VA=004BEF26
c3_at 0xdf22, 1, pop ecx ; VA=004BEF27
c3_at 0xdf23, 1, pop ecx ; VA=004BEF28
c3_at 0xdf24, 3, mov dword fs:[eax], edx ; VA=004BEF29
c3_at 0xdf27, 5, push strict dword 0x4bef47 ; VA=004BEF2C
c3_at 0xdf2c, 3, lea eax, [byte ebp - 4] ; VA=004BEF31
c3_at 0xdf2f, 6, mov edx, dword [dword 0x4bee84] ; VA=004BEF34
c3_at 0xdf35, 5, call near 0x406e7c ; VA=004BEF3A
c3_at 0xdf3a, 1, ret ; VA=004BEF3F
c3_at 0xdf3b, 5, jmp near 0x404d1c ; VA=004BEF40
c3_at 0xdf40, 2, jmp short 0x4bef31 ; VA=004BEF45
c3_at 0xdf42, 1, pop esi ; VA=004BEF47
c3_at 0xdf43, 1, pop ebx ; VA=004BEF48
c3_at 0xdf44, 1, pop ecx ; VA=004BEF49
c3_at 0xdf45, 1, pop ebp ; VA=004BEF4A
c3_at 0xdf46, 1, ret ; VA=004BEF4B
c3_at 0xdf47, 1, push ebx ; VA=004BEF4C
c3_at 0xdf48, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BEF4D
c3_at 0xdf4a, 5, call near 0x4bef60 ; VA=004BEF4F
c3_at 0xdf4f, 2, c3rr 0x0b, eax, ebx ; or eax, ebx ; VA=004BEF54
c3_at 0xdf51, 5, call near 0x4beea8 ; VA=004BEF56
c3_at 0xdf56, 1, pop ebx ; VA=004BEF5B
c3_at 0xdf57, 1, ret ; VA=004BEF5C
    D7_linker_align 3
c3_at 0xdf5b, 1, push ebx ; VA=004BEF60
c3_at 0xdf5c, 1, push esi ; VA=004BEF61
c3_at 0xdf5d, 7, cmp dword [dword 0x902e48], strict byte 0 ; VA=004BEF62
c3_at 0xdf64, 2, jle short 0x4bef73 ; VA=004BEF69
c3_at 0xdf66, 6, mov dl, byte [dword 0x902e4c] ; VA=004BEF6B
c3_at 0xdf6c, 2, jmp short 0x4bef79 ; VA=004BEF71
c3_at 0xdf6e, 6, mov dl, byte [dword 0x902e04] ; VA=004BEF73
c3_at 0xdf74, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BEF79
c3_at 0xdf76, 3, sub dl, strict byte 2 ; VA=004BEF7B
c3_at 0xdf79, 2, je short 0x4bef8e ; VA=004BEF7E
c3_at 0xdf7b, 2, dec dl ; VA=004BEF80
c3_at 0xdf7d, 2, je short 0x4bef96 ; VA=004BEF82
c3_at 0xdf7f, 2, dec dl ; VA=004BEF84
c3_at 0xdf81, 2, je short 0x4bef9e ; VA=004BEF86
c3_at 0xdf83, 2, dec dl ; VA=004BEF88
c3_at 0xdf85, 2, je short 0x4befa6 ; VA=004BEF8A
c3_at 0xdf87, 2, jmp short 0x4befcf ; VA=004BEF8C
c3_at 0xdf89, 5, mov eax, strict dword 1 ; VA=004BEF8E
c3_at 0xdf8e, 1, pop esi ; VA=004BEF93
c3_at 0xdf8f, 1, pop ebx ; VA=004BEF94
c3_at 0xdf90, 1, ret ; VA=004BEF95
c3_at 0xdf91, 5, mov eax, strict dword 3 ; VA=004BEF96
c3_at 0xdf96, 1, pop esi ; VA=004BEF9B
c3_at 0xdf97, 1, pop ebx ; VA=004BEF9C
c3_at 0xdf98, 1, ret ; VA=004BEF9D
c3_at 0xdf99, 5, mov eax, strict dword 2 ; VA=004BEF9E
c3_at 0xdf9e, 1, pop esi ; VA=004BEFA3
c3_at 0xdf9f, 1, pop ebx ; VA=004BEFA4
c3_at 0xdfa0, 1, ret ; VA=004BEFA5
c3_at 0xdfa1, 6, mov edx, dword [dword 0x902e58] ; VA=004BEFA6
c3_at 0xdfa7, 2, c3rr 0x85, edx, edx ; test edx, edx ; VA=004BEFAC
c3_at 0xdfa9, 2, jb short 0x4befcf ; VA=004BEFAE
c3_at 0xdfab, 1, inc edx ; VA=004BEFB0
c3_at 0xdfac, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004BEFB1
c3_at 0xdfae, 6, mov ecx, dword [dword 0x902e54] ; VA=004BEFB3
c3_at 0xdfb4, 3, mov ecx, dword [ecx + ebx*4] ; VA=004BEFB9
c3_at 0xdfb7, 6, sub ecx, strict dword 0x84c0 ; VA=004BEFBC
c3_at 0xdfbd, 5, mov esi, strict dword 1 ; VA=004BEFC2
c3_at 0xdfc2, 2, shl esi, cl ; VA=004BEFC7
c3_at 0xdfc4, 2, c3rr 0x0b, eax, esi ; or eax, esi ; VA=004BEFC9
c3_at 0xdfc6, 1, inc ebx ; VA=004BEFCB
c3_at 0xdfc7, 1, dec edx ; VA=004BEFCC
c3_at 0xdfc8, 2, jne short 0x4befb3 ; VA=004BEFCD
c3_at 0xdfca, 1, pop esi ; VA=004BEFCF
c3_at 0xdfcb, 1, pop ebx ; VA=004BEFD0
c3_at 0xdfcc, 1, ret ; VA=004BEFD1
opaque 0xdfcd, 0xbe3d2, 0xaa
    dd 0x4bf07c+4 ; tkEnumeration.TOSWAntiAliasing.self
    db 3 ; tkEnumeration ; tkEnumeration.TOSWAntiAliasing.kind
    db 16, "TOSWAntiAliasing" ; tkEnumeration.TOSWAntiAliasing.name
opaque 0xe08d, 0xbe492, 0x42
    dd 0x4bf0d4+4 ; tkEnumeration.TVSyncMode.self
    db 3 ; tkEnumeration ; tkEnumeration.TVSyncMode.kind
    db 10, "TVSyncMode" ; tkEnumeration.TVSyncMode.name
opaque 0xe0df, 0xbe4e4, 0x2c
    dd 0x4bf110+4 ; tkEnumeration.TOSWRenderTextureTarget.self
    db 3 ; tkEnumeration ; tkEnumeration.TOSWRenderTextureTarget.kind
    db 23, "TOSWRenderTextureTarget" ; tkEnumeration.TOSWRenderTextureTarget.name
opaque 0xe128, 0xbe52d, 0x2f
    dd 0x4bf15c+4 ; tkEnumeration.TOSWRenderTextureFormat.self
    db 3 ; tkEnumeration ; tkEnumeration.TOSWRenderTextureFormat.kind
    db 23, "TOSWRenderTextureFormat" ; tkEnumeration.TOSWRenderTextureFormat.name
opaque 0xe174, 0xbe579, 0x27
    dd C3_class_TOSWContext_4bf1ec_vmtSelfPtr
    dd C3_class_TOSWContext_4bf1ec_vmtIntfTable
    dd C3_class_TOSWContext_4bf1ec_vmtAutoTable
    dd C3_class_TOSWContext_4bf1ec_vmtInitTable
    dd C3_class_TOSWContext_4bf1ec_vmtTypeInfo
    dd C3_class_TOSWContext_4bf1ec_vmtFieldTable
    dd C3_class_TOSWContext_4bf1ec_vmtMethodTable
    dd C3_class_TOSWContext_4bf1ec_vmtDynamicTable
    dd C3_class_TOSWContext_4bf1ec_vmtClassName
opaque 0xe1bf, 0xbe5c4, 0x4
    dd C3_class_TOSWContext_4bf1ec_vmtParent
    dd C3_class_TOSWContext_4bf1ec_vmtSafeCallException
    dd C3_class_TOSWContext_4bf1ec_vmtAfterConstruction
    dd C3_class_TOSWContext_4bf1ec_vmtBeforeDestruction
    dd C3_class_TOSWContext_4bf1ec_vmtDispatch
    dd C3_class_TOSWContext_4bf1ec_vmtDefaultHandler
    dd C3_class_TOSWContext_4bf1ec_vmtNewInstance
    dd C3_class_TOSWContext_4bf1ec_vmtFreeInstance
    dd C3_class_TOSWContext_4bf1ec_vmtDestroy
opaque 0xe1e7, 0xbe5ec, 0x34
    db 11, "TOSWContext" ; D7_reflect_TOSWContext_2e_class_5b__2d_1_5d__2e_name_4bf1ec
    dd C3_class_TOSWContextHandle_4bf278_vmtSelfPtr
    dd C3_class_TOSWContextHandle_4bf278_vmtIntfTable
    dd C3_class_TOSWContextHandle_4bf278_vmtAutoTable
    dd C3_class_TOSWContextHandle_4bf278_vmtInitTable
    dd C3_class_TOSWContextHandle_4bf278_vmtTypeInfo
    dd C3_class_TOSWContextHandle_4bf278_vmtFieldTable
    dd C3_class_TOSWContextHandle_4bf278_vmtMethodTable
    dd C3_class_TOSWContextHandle_4bf278_vmtDynamicTable
    dd C3_class_TOSWContextHandle_4bf278_vmtClassName
opaque 0xe24b, 0xbe650, 0x4
    dd C3_class_TOSWContextHandle_4bf278_vmtParent
    dd C3_class_TOSWContextHandle_4bf278_vmtSafeCallException
    dd C3_class_TOSWContextHandle_4bf278_vmtAfterConstruction
    dd C3_class_TOSWContextHandle_4bf278_vmtBeforeDestruction
    dd C3_class_TOSWContextHandle_4bf278_vmtDispatch
    dd C3_class_TOSWContextHandle_4bf278_vmtDefaultHandler
    dd C3_class_TOSWContextHandle_4bf278_vmtNewInstance
    dd C3_class_TOSWContextHandle_4bf278_vmtFreeInstance
    dd C3_class_TOSWContextHandle_4bf278_vmtDestroy
opaque 0xe273, 0xbe678, 0x10
    db 17, "TOSWContextHandle" ; D7_reflect_TOSWContextHandle_2e_class_5b__2d_1_5d__2e_name_4bf278
opaque 0xe295, 0xbe69a, 0x32
    dd C3_class_TOSWVirtualHandle_4bf318_vmtSelfPtr
    dd C3_class_TOSWVirtualHandle_4bf318_vmtIntfTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtAutoTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtInitTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtTypeInfo
    dd C3_class_TOSWVirtualHandle_4bf318_vmtFieldTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtMethodTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtDynamicTable
    dd C3_class_TOSWVirtualHandle_4bf318_vmtClassName
opaque 0xe2eb, 0xbe6f0, 0x4
    dd C3_class_TOSWVirtualHandle_4bf318_vmtParent
    dd C3_class_TOSWVirtualHandle_4bf318_vmtSafeCallException
    dd C3_class_TOSWVirtualHandle_4bf318_vmtAfterConstruction
    dd C3_class_TOSWVirtualHandle_4bf318_vmtBeforeDestruction
    dd C3_class_TOSWVirtualHandle_4bf318_vmtDispatch
    dd C3_class_TOSWVirtualHandle_4bf318_vmtDefaultHandler
    dd C3_class_TOSWVirtualHandle_4bf318_vmtNewInstance
    dd C3_class_TOSWVirtualHandle_4bf318_vmtFreeInstance
    dd C3_class_TOSWVirtualHandle_4bf318_vmtDestroy
opaque 0xe313, 0xbe718, 0xc
    dd C3v_TOSWVirtualHandle_4bf318_slot3
    db 17, "TOSWVirtualHandle" ; D7_reflect_TOSWVirtualHandle_2e_class_5b__2d_1_5d__2e_name_4bf318
opaque 0xe335, 0xbe73a, 0x2
    dd C3_class_TOSWListHandle_4bf388_vmtSelfPtr
    dd C3_class_TOSWListHandle_4bf388_vmtIntfTable
    dd C3_class_TOSWListHandle_4bf388_vmtAutoTable
    dd C3_class_TOSWListHandle_4bf388_vmtInitTable
    dd C3_class_TOSWListHandle_4bf388_vmtTypeInfo
    dd C3_class_TOSWListHandle_4bf388_vmtFieldTable
    dd C3_class_TOSWListHandle_4bf388_vmtMethodTable
    dd C3_class_TOSWListHandle_4bf388_vmtDynamicTable
    dd C3_class_TOSWListHandle_4bf388_vmtClassName
opaque 0xe35b, 0xbe760, 0x4
    dd C3_class_TOSWListHandle_4bf388_vmtParent
    dd C3_class_TOSWListHandle_4bf388_vmtSafeCallException
    dd C3_class_TOSWListHandle_4bf388_vmtAfterConstruction
    dd C3_class_TOSWListHandle_4bf388_vmtBeforeDestruction
    dd C3_class_TOSWListHandle_4bf388_vmtDispatch
    dd C3_class_TOSWListHandle_4bf388_vmtDefaultHandler
    dd C3_class_TOSWListHandle_4bf388_vmtNewInstance
    dd C3_class_TOSWListHandle_4bf388_vmtFreeInstance
    dd C3_class_TOSWListHandle_4bf388_vmtDestroy
opaque 0xe383, 0xbe788, 0xc
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWListHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
opaque 0xe393, 0xbe798, 0x10
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtSelfPtr
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtIntfTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtAutoTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtInitTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtTypeInfo
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtFieldTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtMethodTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtDynamicTable
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtClassName
opaque 0xe3c7, 0xbe7cc, 0x4
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtParent
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtSafeCallException
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtAfterConstruction
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtBeforeDestruction
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtDispatch
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtDefaultHandler
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtNewInstance
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtFreeInstance
    dd C3_class_TOSWTextureHandle_4bf3f4_vmtDestroy
opaque 0xe3ef, 0xbe7f4, 0xc
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWTextureHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
opaque 0xe3ff, 0xbe804, 0x44
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtSelfPtr
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtIntfTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtAutoTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtInitTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtTypeInfo
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtFieldTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtMethodTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDynamicTable
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtClassName
opaque 0xe467, 0xbe86c, 0x4
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtParent
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtSafeCallException
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtAfterConstruction
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtBeforeDestruction
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDispatch
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDefaultHandler
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtNewInstance
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtFreeInstance
    dd C3_class_TOSWOcclusionQueryHandle_4bf494_vmtDestroy
opaque 0xe48f, 0xbe894, 0xc
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWOcclusionQueryHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
opaque 0xe49f, 0xbe8a4, 0x1c
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtSelfPtr
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtIntfTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtAutoTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtInitTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtTypeInfo
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtFieldTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtMethodTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtDynamicTable
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtClassName
opaque 0xe4df, 0xbe8e4, 0x4
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtParent
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtSafeCallException
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtAfterConstruction
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtBeforeDestruction
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtDispatch
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtDefaultHandler
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtNewInstance
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtFreeInstance
    dd C3_class_TOSWGLSLHandle_4bf50c_vmtDestroy
opaque 0xe507, 0xbe90c, 0xc
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWGLSLHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
opaque 0xe517, 0xbe91c, 0x3c
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtSelfPtr
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtIntfTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtAutoTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtInitTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtTypeInfo
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtFieldTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtMethodTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtDynamicTable
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtClassName
opaque 0xe577, 0xbe97c, 0x4
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtParent
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtSafeCallException
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtAfterConstruction
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtBeforeDestruction
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtDispatch
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtDefaultHandler
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtNewInstance
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtFreeInstance
    dd C3_class_TOSWShaderHandle_4bf5a4_vmtDestroy
opaque 0xe59f, 0xbe9a4, 0x8
    dd C3Method_C3GLContext_TGLSLHandle_DoDestroyHandle_9bf129a0 ; TOSWShaderHandle.slot2 inherits TOSWGLSLHandle.slot2 (C3GLContext.TGLSLHandle.DoDestroyHandle)
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWShaderHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
opaque 0xe5af, 0xbe9b4, 0x14
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtSelfPtr
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtIntfTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtAutoTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtInitTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtTypeInfo
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtFieldTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtMethodTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtDynamicTable
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtClassName
opaque 0xe5e7, 0xbe9ec, 0x4
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtParent
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtSafeCallException
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtAfterConstruction
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtBeforeDestruction
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtDispatch
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtDefaultHandler
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtNewInstance
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtFreeInstance
    dd C3_class_TOSWVertexShaderHandle_4bf614_vmtDestroy
opaque 0xe60f, 0xbea14, 0x4
    dd C3Method_C3GLContext_TGLShaderHandle_DoAllocateHandle_4da72bc0 ; TOSWVertexShaderHandle.slot1 inherits TOSWShaderHandle.slot1 (C3GLContext.TGLShaderHandle.DoAllocateHandle)
    dd C3Method_C3GLContext_TGLSLHandle_DoDestroyHandle_9bf129a0 ; TOSWVertexShaderHandle.slot2 inherits TOSWGLSLHandle.slot2 (C3GLContext.TGLSLHandle.DoDestroyHandle)
opaque 0xe61b, 0xbea20, 0x1c
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtSelfPtr
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtIntfTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtAutoTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtInitTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtTypeInfo
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtFieldTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtMethodTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtDynamicTable
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtClassName
opaque 0xe65b, 0xbea60, 0x4
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtParent
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtSafeCallException
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtAfterConstruction
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtBeforeDestruction
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtDispatch
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtDefaultHandler
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtNewInstance
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtFreeInstance
    dd C3_class_TOSWFragmentShaderHandle_4bf688_vmtDestroy
opaque 0xe683, 0xbea88, 0x4
    dd C3Method_C3GLContext_TGLShaderHandle_DoAllocateHandle_4da72bc0 ; TOSWFragmentShaderHandle.slot1 inherits TOSWShaderHandle.slot1 (C3GLContext.TGLShaderHandle.DoAllocateHandle)
    dd C3Method_C3GLContext_TGLSLHandle_DoDestroyHandle_9bf129a0 ; TOSWFragmentShaderHandle.slot2 inherits TOSWGLSLHandle.slot2 (C3GLContext.TGLSLHandle.DoDestroyHandle)
opaque 0xe68f, 0xbea94, 0x20
    dd C3_class_TOSWProgramHandle_4bf700_vmtSelfPtr
    dd C3_class_TOSWProgramHandle_4bf700_vmtIntfTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtAutoTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtInitTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtTypeInfo
    dd C3_class_TOSWProgramHandle_4bf700_vmtFieldTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtMethodTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtDynamicTable
    dd C3_class_TOSWProgramHandle_4bf700_vmtClassName
opaque 0xe6d3, 0xbead8, 0x4
    dd C3_class_TOSWProgramHandle_4bf700_vmtParent
    dd C3_class_TOSWProgramHandle_4bf700_vmtSafeCallException
    dd C3_class_TOSWProgramHandle_4bf700_vmtAfterConstruction
    dd C3_class_TOSWProgramHandle_4bf700_vmtBeforeDestruction
    dd C3_class_TOSWProgramHandle_4bf700_vmtDispatch
    dd C3_class_TOSWProgramHandle_4bf700_vmtDefaultHandler
    dd C3_class_TOSWProgramHandle_4bf700_vmtNewInstance
    dd C3_class_TOSWProgramHandle_4bf700_vmtFreeInstance
    dd C3_class_TOSWProgramHandle_4bf700_vmtDestroy
opaque 0xe6fb, 0xbeb00, 0x8
    dd C3Method_C3GLContext_TGLSLHandle_DoDestroyHandle_9bf129a0 ; TOSWProgramHandle.slot2 inherits TOSWGLSLHandle.slot2 (C3GLContext.TGLSLHandle.DoDestroyHandle)
    dd C3Method_C3GLContext_TGLContextHandle_Create_d6aa6d50 ; TOSWProgramHandle.slot3 inherits TOSWContextHandle.slot3 (C3GLContext.TGLContextHandle.Create)
    db 17, "TOSWProgramHandle" ; D7_reflect_TOSWProgramHandle_2e_class_5b__2d_1_5d__2e_name_4bf700
opaque 0xe71d, 0xbeb22, 0x32
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtSelfPtr
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtIntfTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtAutoTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtInitTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtTypeInfo
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtFieldTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtMethodTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtDynamicTable
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtClassName
opaque 0xe773, 0xbeb78, 0x4
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtParent
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtSafeCallException
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtAfterConstruction
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtBeforeDestruction
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtDispatch
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtDefaultHandler
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtNewInstance
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtFreeInstance
    dd C3_class_TOSWRBOHandle_4bf7a0_vmtDestroy
opaque 0xe79b, 0xbeba0, 0xc
    dd C3v_TOSWRBOHandle_4bf7a0_slot3
    db 13, "TOSWRBOHandle" ; D7_reflect_TOSWRBOHandle_2e_class_5b__2d_1_5d__2e_name_4bf7a0
opaque 0xe7b9, 0xbebbe, 0x2
    dd C3_class_TOSWFBOHandle_4bf80c_vmtSelfPtr
    dd C3_class_TOSWFBOHandle_4bf80c_vmtIntfTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtAutoTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtInitTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtTypeInfo
    dd C3_class_TOSWFBOHandle_4bf80c_vmtFieldTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtMethodTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtDynamicTable
    dd C3_class_TOSWFBOHandle_4bf80c_vmtClassName
opaque 0xe7df, 0xbebe4, 0x4
    dd C3_class_TOSWFBOHandle_4bf80c_vmtParent
    dd C3_class_TOSWFBOHandle_4bf80c_vmtSafeCallException
    dd C3_class_TOSWFBOHandle_4bf80c_vmtAfterConstruction
    dd C3_class_TOSWFBOHandle_4bf80c_vmtBeforeDestruction
    dd C3_class_TOSWFBOHandle_4bf80c_vmtDispatch
    dd C3_class_TOSWFBOHandle_4bf80c_vmtDefaultHandler
    dd C3_class_TOSWFBOHandle_4bf80c_vmtNewInstance
    dd C3_class_TOSWFBOHandle_4bf80c_vmtFreeInstance
    dd C3_class_TOSWFBOHandle_4bf80c_vmtDestroy
opaque 0xe807, 0xbec0c, 0xc
    dd C3v_TOSWFBOHandle_4bf80c_slot3
    db 13, "TOSWFBOHandle" ; D7_reflect_TOSWFBOHandle_2e_class_5b__2d_1_5d__2e_name_4bf80c
opaque 0xe825, 0xbec2a, 0x26
    dd C3_class_TOSWContextManager_4bf89c_vmtSelfPtr
    dd C3_class_TOSWContextManager_4bf89c_vmtIntfTable
    dd C3_class_TOSWContextManager_4bf89c_vmtAutoTable
    dd C3_class_TOSWContextManager_4bf89c_vmtInitTable
    dd C3_class_TOSWContextManager_4bf89c_vmtTypeInfo
    dd C3_class_TOSWContextManager_4bf89c_vmtFieldTable
    dd C3_class_TOSWContextManager_4bf89c_vmtMethodTable
    dd C3_class_TOSWContextManager_4bf89c_vmtDynamicTable
    dd C3_class_TOSWContextManager_4bf89c_vmtClassName
opaque 0xe86f, 0xbec74, 0x4
    dd C3_class_TOSWContextManager_4bf89c_vmtParent
    dd C3_class_TOSWContextManager_4bf89c_vmtSafeCallException
    dd C3_class_TOSWContextManager_4bf89c_vmtAfterConstruction
    dd C3_class_TOSWContextManager_4bf89c_vmtBeforeDestruction
    dd C3_class_TOSWContextManager_4bf89c_vmtDispatch
    dd C3_class_TOSWContextManager_4bf89c_vmtDefaultHandler
    dd C3_class_TOSWContextManager_4bf89c_vmtNewInstance
    dd C3_class_TOSWContextManager_4bf89c_vmtFreeInstance
opaque 0xe893, 0xbec98, 0x4
    dw D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_4bf89c
    dd D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_4bf89c
    dd D7_reflect_TOSWContextManager_2e_init_5b__2d_1_5d__2e_count_4bf89c
opaque 0xe8a1, 0xbeca6, 0x8
    db 18, "TOSWContextManager" ; D7_reflect_TOSWContextManager_2e_class_5b__2d_1_5d__2e_name_4bf89c
opaque 0xe8bc, 0xbecc1, 0x3
    dd C3_class_EOSWContext_4bf910_vmtSelfPtr
    dd C3_class_EOSWContext_4bf910_vmtIntfTable
    dd C3_class_EOSWContext_4bf910_vmtAutoTable
    dd C3_class_EOSWContext_4bf910_vmtInitTable
    dd C3_class_EOSWContext_4bf910_vmtTypeInfo
    dd C3_class_EOSWContext_4bf910_vmtFieldTable
    dd C3_class_EOSWContext_4bf910_vmtMethodTable
    dd C3_class_EOSWContext_4bf910_vmtDynamicTable
    dd C3_class_EOSWContext_4bf910_vmtClassName
opaque 0xe8e3, 0xbece8, 0x4
    dd C3_class_EOSWContext_4bf910_vmtParent
    dd C3_class_EOSWContext_4bf910_vmtSafeCallException
    dd C3_class_EOSWContext_4bf910_vmtAfterConstruction
    dd C3_class_EOSWContext_4bf910_vmtBeforeDestruction
    dd C3_class_EOSWContext_4bf910_vmtDispatch
    dd C3_class_EOSWContext_4bf910_vmtDefaultHandler
    dd C3_class_EOSWContext_4bf910_vmtNewInstance
    dd C3_class_EOSWContext_4bf910_vmtFreeInstance
    dd C3_class_EOSWContext_4bf910_vmtDestroy
opaque 0xe90b, 0xbed10, 0xc
    dd C3_class_EOSWShader_4bf968_vmtSelfPtr
    dd C3_class_EOSWShader_4bf968_vmtIntfTable
    dd C3_class_EOSWShader_4bf968_vmtAutoTable
    dd C3_class_EOSWShader_4bf968_vmtInitTable
    dd C3_class_EOSWShader_4bf968_vmtTypeInfo
    dd C3_class_EOSWShader_4bf968_vmtFieldTable
    dd C3_class_EOSWShader_4bf968_vmtMethodTable
    dd C3_class_EOSWShader_4bf968_vmtDynamicTable
    dd C3_class_EOSWShader_4bf968_vmtClassName
opaque 0xe93b, 0xbed40, 0x4
    dd C3_class_EOSWShader_4bf968_vmtParent
    dd C3_class_EOSWShader_4bf968_vmtSafeCallException
    dd C3_class_EOSWShader_4bf968_vmtAfterConstruction
    dd C3_class_EOSWShader_4bf968_vmtBeforeDestruction
    dd C3_class_EOSWShader_4bf968_vmtDispatch
    dd C3_class_EOSWShader_4bf968_vmtDefaultHandler
    dd C3_class_EOSWShader_4bf968_vmtNewInstance
    dd C3_class_EOSWShader_4bf968_vmtFreeInstance
    dd C3_class_EOSWShader_4bf968_vmtDestroy
opaque 0xe963, 0xbed68, 0xb4
c3_at 0xea17, 5, call near 0x407d4c ; VA=004BFA1C
c3_at 0xea1c, 6, mov eax, dword [dword eax + 0x10] ; VA=004BFA21
c3_at 0xea22, 1, ret ; VA=004BFA27
c3_at 0xea23, 1, push ebx ; VA=004BFA28
c3_at 0xea24, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFA29
c3_at 0xea26, 7, cmp dword [dword 0x8f4d24], strict byte 0 ; VA=004BFA2B
c3_at 0xea2d, 2, jne short 0x4bfa45 ; VA=004BFA32
c3_at 0xea2f, 2, mov dl, strict byte 1 ; VA=004BFA34
c3_at 0xea31, 5, mov eax, dword [dword 0x422354] ; VA=004BFA36
c3_at 0xea36, 5, call near 0x404544 ; VA=004BFA3B
c3_at 0xea3b, 5, mov dword [dword 0x8f4d24], eax ; VA=004BFA40
c3_at 0xea40, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004BFA45
c3_at 0xea42, 5, mov eax, dword [dword 0x8f4d24] ; VA=004BFA47
c3_at 0xea47, 5, call near 0x424ba4 ; VA=004BFA4C
c3_at 0xea4c, 1, pop ebx ; VA=004BFA51
c3_at 0xea4d, 1, ret ; VA=004BFA52
    D7_linker_align 1
c3_at 0xea4f, 5, mov al, byte [dword 0x8f4d28] ; VA=004BFA54
c3_at 0xea54, 1, ret ; VA=004BFA59
    D7_linker_align 2
c3_at 0xea57, 5, mov byte [dword 0x8f4d28], al ; VA=004BFA5C
c3_at 0xea5c, 1, ret ; VA=004BFA61
    D7_linker_align 2
c3_at 0xea5f, 1, push ebx ; VA=004BFA64
c3_at 0xea60, 1, push esi ; VA=004BFA65
c3_at 0xea61, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=004BFA66
c3_at 0xea63, 2, je short 0x4bfa72 ; VA=004BFA68
c3_at 0xea65, 3, add esp, strict byte -0x10 ; VA=004BFA6A
c3_at 0xea68, 5, call near 0x4048ec ; VA=004BFA6D
c3_at 0xea6d, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFA72
c3_at 0xea6f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFA74
c3_at 0xea71, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004BFA76
c3_at 0xea73, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFA78
c3_at 0xea75, 5, call near 0x404544 ; VA=004BFA7A
c3_at 0xea7a, 7, mov dword [byte esi + 4], strict dword 0x20 ; VA=004BFA7F
c3_at 0xea81, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFA86
c3_at 0xea83, 3, mov dword [byte esi + 0x10], eax ; VA=004BFA88
c3_at 0xea86, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFA8B
c3_at 0xea88, 3, mov dword [byte esi + 0x14], eax ; VA=004BFA8D
c3_at 0xea8b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFA90
c3_at 0xea8d, 3, mov dword [byte esi + 0x18], eax ; VA=004BFA92
c3_at 0xea90, 5, mov al, byte [dword 0x4bfafc] ; VA=004BFA95
c3_at 0xea95, 3, mov byte [byte esi + 0x1d], al ; VA=004BFA9A
c3_at 0xea98, 2, mov dl, strict byte 1 ; VA=004BFA9D
c3_at 0xea9a, 5, mov eax, dword [dword 0x422354] ; VA=004BFA9F
c3_at 0xea9f, 5, call near 0x404544 ; VA=004BFAA4
c3_at 0xeaa4, 3, mov dword [byte esi + 0x3c], eax ; VA=004BFAA9
c3_at 0xeaa7, 2, mov dl, strict byte 1 ; VA=004BFAAC
c3_at 0xeaa9, 5, mov eax, dword [dword 0x422354] ; VA=004BFAAE
c3_at 0xeaae, 5, call near 0x404544 ; VA=004BFAB3
c3_at 0xeab3, 3, mov dword [byte esi + 0x30], eax ; VA=004BFAB8
c3_at 0xeab6, 4, mov byte [byte esi + 0x40], strict byte 0 ; VA=004BFABB
c3_at 0xeaba, 4, mov byte [byte esi + 0x34], strict byte 0 ; VA=004BFABF
c3_at 0xeabe, 4, mov byte [byte esi + 0x35], strict byte 0 ; VA=004BFAC3
c3_at 0xeac2, 4, mov byte [byte esi + 0x36], strict byte 0 ; VA=004BFAC7
c3_at 0xeac6, 4, mov byte [byte esi + 0x37], strict byte 0 ; VA=004BFACB
c3_at 0xeaca, 4, mov byte [byte esi + 0x38], strict byte 2 ; VA=004BFACF
c3_at 0xeace, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004BFAD3
c3_at 0xead0, 5, mov eax, dword [dword 0x902e5c] ; VA=004BFAD5
c3_at 0xead5, 5, call near 0x4c1c80 ; VA=004BFADA
c3_at 0xeada, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFADF
c3_at 0xeadc, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004BFAE1
c3_at 0xeade, 2, je short 0x4bfaf4 ; VA=004BFAE3
c3_at 0xeae0, 5, call near 0x404944 ; VA=004BFAE5
c3_at 0xeae5, 7, pop dword fs:[dword 0] ; VA=004BFAEA
c3_at 0xeaec, 3, add esp, strict byte 0xc ; VA=004BFAF1
c3_at 0xeaef, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFAF4
c3_at 0xeaf1, 1, pop esi ; VA=004BFAF6
c3_at 0xeaf2, 1, pop ebx ; VA=004BFAF7
c3_at 0xeaf3, 1, ret ; VA=004BFAF8
opaque 0xeaf4, 0xbeef9, 0x7
c3_at 0xeafb, 1, push ebx ; VA=004BFB00
c3_at 0xeafc, 1, push esi ; VA=004BFB01
c3_at 0xeafd, 5, call near 0x404954 ; VA=004BFB02
c3_at 0xeb02, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFB07
c3_at 0xeb04, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFB09
c3_at 0xeb06, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFB0B
c3_at 0xeb08, 2, mov edx, dword [eax] ; VA=004BFB0D
c3_at 0xeb0a, 3, call dword [byte edx + 0x28] ; VA=004BFB0F
c3_at 0xeb0d, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFB12
c3_at 0xeb0f, 2, je short 0x4bfb1d ; VA=004BFB14
c3_at 0xeb11, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFB16
c3_at 0xeb13, 5, call near 0x4c030c ; VA=004BFB18
c3_at 0xeb18, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004BFB1D
c3_at 0xeb1a, 5, mov eax, dword [dword 0x902e5c] ; VA=004BFB1F
c3_at 0xeb1f, 5, call near 0x4c1d38 ; VA=004BFB24
c3_at 0xeb24, 3, mov eax, dword [byte esi + 0x30] ; VA=004BFB29
c3_at 0xeb27, 5, call near 0x404574 ; VA=004BFB2C
c3_at 0xeb2c, 3, mov eax, dword [byte esi + 0x3c] ; VA=004BFB31
c3_at 0xeb2f, 5, call near 0x404574 ; VA=004BFB34
c3_at 0xeb34, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004BFB39
c3_at 0xeb36, 3, and dl, strict byte 0xfc ; VA=004BFB3B
c3_at 0xeb39, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFB3E
c3_at 0xeb3b, 5, call near 0x404564 ; VA=004BFB40
c3_at 0xeb40, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004BFB45
c3_at 0xeb42, 2, jle short 0x4bfb50 ; VA=004BFB47
c3_at 0xeb44, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFB49
c3_at 0xeb46, 5, call near 0x40493c ; VA=004BFB4B
c3_at 0xeb4b, 1, pop esi ; VA=004BFB50
c3_at 0xeb4c, 1, pop ebx ; VA=004BFB51
c3_at 0xeb4d, 1, ret ; VA=004BFB52
    D7_linker_align 1
c3_at 0xeb4f, 1, push ebp ; VA=004BFB54
c3_at 0xeb50, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFB55
c3_at 0xeb52, 2, push strict byte 0 ; VA=004BFB57
c3_at 0xeb54, 1, push ebx ; VA=004BFB59
c3_at 0xeb55, 1, push esi ; VA=004BFB5A
c3_at 0xeb56, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFB5B
c3_at 0xeb58, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFB5D
c3_at 0xeb5a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFB5F
c3_at 0xeb5c, 1, push ebp ; VA=004BFB61
c3_at 0xeb5d, 5, push strict dword 0x4bfbb4 ; VA=004BFB62
c3_at 0xeb62, 3, push dword fs:[eax] ; VA=004BFB67
c3_at 0xeb65, 3, mov dword fs:[eax], esp ; VA=004BFB6A
c3_at 0xeb68, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFB6D
c3_at 0xeb6a, 5, call near 0x4c00dc ; VA=004BFB6F
c3_at 0xeb6f, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFB74
c3_at 0xeb71, 2, je short 0x4bfb9b ; VA=004BFB76
c3_at 0xeb73, 3, lea edx, [byte ebp - 4] ; VA=004BFB78
c3_at 0xeb76, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFB7B
c3_at 0xeb7b, 5, call near 0x407ae0 ; VA=004BFB80
c3_at 0xeb80, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFB85
c3_at 0xeb83, 2, mov dl, strict byte 1 ; VA=004BFB88
c3_at 0xeb85, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFB8A
c3_at 0xeb8a, 5, call near 0x410dd4 ; VA=004BFB8F
c3_at 0xeb8f, 5, call near 0x404d54 ; VA=004BFB94
c3_at 0xeb94, 2, jmp short 0x4bfb9e ; VA=004BFB99
c3_at 0xeb96, 3, mov byte [byte esi + 0x34], bl ; VA=004BFB9B
c3_at 0xeb99, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFB9E
c3_at 0xeb9b, 1, pop edx ; VA=004BFBA0
c3_at 0xeb9c, 1, pop ecx ; VA=004BFBA1
c3_at 0xeb9d, 1, pop ecx ; VA=004BFBA2
c3_at 0xeb9e, 3, mov dword fs:[eax], edx ; VA=004BFBA3
c3_at 0xeba1, 5, push strict dword 0x4bfbbb ; VA=004BFBA6
c3_at 0xeba6, 3, lea eax, [byte ebp - 4] ; VA=004BFBAB
c3_at 0xeba9, 5, call near 0x405400 ; VA=004BFBAE
c3_at 0xebae, 1, ret ; VA=004BFBB3
c3_at 0xebaf, 5, jmp near 0x404d1c ; VA=004BFBB4
c3_at 0xebb4, 2, jmp short 0x4bfbab ; VA=004BFBB9
c3_at 0xebb6, 1, pop esi ; VA=004BFBBB
c3_at 0xebb7, 1, pop ebx ; VA=004BFBBC
c3_at 0xebb8, 1, pop ecx ; VA=004BFBBD
c3_at 0xebb9, 1, pop ebp ; VA=004BFBBE
c3_at 0xebba, 1, ret ; VA=004BFBBF
c3_at 0xebbb, 1, push ebp ; VA=004BFBC0
c3_at 0xebbc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFBC1
c3_at 0xebbe, 2, push strict byte 0 ; VA=004BFBC3
c3_at 0xebc0, 1, push ebx ; VA=004BFBC5
c3_at 0xebc1, 1, push esi ; VA=004BFBC6
c3_at 0xebc2, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFBC7
c3_at 0xebc4, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFBC9
c3_at 0xebc6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFBCB
c3_at 0xebc8, 1, push ebp ; VA=004BFBCD
c3_at 0xebc9, 5, push strict dword 0x4bfc20 ; VA=004BFBCE
c3_at 0xebce, 3, push dword fs:[eax] ; VA=004BFBD3
c3_at 0xebd1, 3, mov dword fs:[eax], esp ; VA=004BFBD6
c3_at 0xebd4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFBD9
c3_at 0xebd6, 5, call near 0x4c00dc ; VA=004BFBDB
c3_at 0xebdb, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFBE0
c3_at 0xebdd, 2, je short 0x4bfc07 ; VA=004BFBE2
c3_at 0xebdf, 3, lea edx, [byte ebp - 4] ; VA=004BFBE4
c3_at 0xebe2, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFBE7
c3_at 0xebe7, 5, call near 0x407ae0 ; VA=004BFBEC
c3_at 0xebec, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFBF1
c3_at 0xebef, 2, mov dl, strict byte 1 ; VA=004BFBF4
c3_at 0xebf1, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFBF6
c3_at 0xebf6, 5, call near 0x410dd4 ; VA=004BFBFB
c3_at 0xebfb, 5, call near 0x404d54 ; VA=004BFC00
c3_at 0xec00, 2, jmp short 0x4bfc0a ; VA=004BFC05
c3_at 0xec02, 3, mov byte [byte esi + 0x35], bl ; VA=004BFC07
c3_at 0xec05, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFC0A
c3_at 0xec07, 1, pop edx ; VA=004BFC0C
c3_at 0xec08, 1, pop ecx ; VA=004BFC0D
c3_at 0xec09, 1, pop ecx ; VA=004BFC0E
c3_at 0xec0a, 3, mov dword fs:[eax], edx ; VA=004BFC0F
c3_at 0xec0d, 5, push strict dword 0x4bfc27 ; VA=004BFC12
c3_at 0xec12, 3, lea eax, [byte ebp - 4] ; VA=004BFC17
c3_at 0xec15, 5, call near 0x405400 ; VA=004BFC1A
c3_at 0xec1a, 1, ret ; VA=004BFC1F
c3_at 0xec1b, 5, jmp near 0x404d1c ; VA=004BFC20
c3_at 0xec20, 2, jmp short 0x4bfc17 ; VA=004BFC25
c3_at 0xec22, 1, pop esi ; VA=004BFC27
c3_at 0xec23, 1, pop ebx ; VA=004BFC28
c3_at 0xec24, 1, pop ecx ; VA=004BFC29
c3_at 0xec25, 1, pop ebp ; VA=004BFC2A
c3_at 0xec26, 1, ret ; VA=004BFC2B
c3_at 0xec27, 1, push ebp ; VA=004BFC2C
c3_at 0xec28, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFC2D
c3_at 0xec2a, 2, push strict byte 0 ; VA=004BFC2F
c3_at 0xec2c, 1, push ebx ; VA=004BFC31
c3_at 0xec2d, 1, push esi ; VA=004BFC32
c3_at 0xec2e, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFC33
c3_at 0xec30, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFC35
c3_at 0xec32, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFC37
c3_at 0xec34, 1, push ebp ; VA=004BFC39
c3_at 0xec35, 5, push strict dword 0x4bfc8c ; VA=004BFC3A
c3_at 0xec3a, 3, push dword fs:[eax] ; VA=004BFC3F
c3_at 0xec3d, 3, mov dword fs:[eax], esp ; VA=004BFC42
c3_at 0xec40, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFC45
c3_at 0xec42, 5, call near 0x4c00dc ; VA=004BFC47
c3_at 0xec47, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFC4C
c3_at 0xec49, 2, je short 0x4bfc73 ; VA=004BFC4E
c3_at 0xec4b, 3, lea edx, [byte ebp - 4] ; VA=004BFC50
c3_at 0xec4e, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFC53
c3_at 0xec53, 5, call near 0x407ae0 ; VA=004BFC58
c3_at 0xec58, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFC5D
c3_at 0xec5b, 2, mov dl, strict byte 1 ; VA=004BFC60
c3_at 0xec5d, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFC62
c3_at 0xec62, 5, call near 0x410dd4 ; VA=004BFC67
c3_at 0xec67, 5, call near 0x404d54 ; VA=004BFC6C
c3_at 0xec6c, 2, jmp short 0x4bfc76 ; VA=004BFC71
c3_at 0xec6e, 3, mov byte [byte esi + 0x36], bl ; VA=004BFC73
c3_at 0xec71, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFC76
c3_at 0xec73, 1, pop edx ; VA=004BFC78
c3_at 0xec74, 1, pop ecx ; VA=004BFC79
c3_at 0xec75, 1, pop ecx ; VA=004BFC7A
c3_at 0xec76, 3, mov dword fs:[eax], edx ; VA=004BFC7B
c3_at 0xec79, 5, push strict dword 0x4bfc93 ; VA=004BFC7E
c3_at 0xec7e, 3, lea eax, [byte ebp - 4] ; VA=004BFC83
c3_at 0xec81, 5, call near 0x405400 ; VA=004BFC86
c3_at 0xec86, 1, ret ; VA=004BFC8B
c3_at 0xec87, 5, jmp near 0x404d1c ; VA=004BFC8C
c3_at 0xec8c, 2, jmp short 0x4bfc83 ; VA=004BFC91
c3_at 0xec8e, 1, pop esi ; VA=004BFC93
c3_at 0xec8f, 1, pop ebx ; VA=004BFC94
c3_at 0xec90, 1, pop ecx ; VA=004BFC95
c3_at 0xec91, 1, pop ebp ; VA=004BFC96
c3_at 0xec92, 1, ret ; VA=004BFC97
c3_at 0xec93, 1, push ebp ; VA=004BFC98
c3_at 0xec94, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFC99
c3_at 0xec96, 2, push strict byte 0 ; VA=004BFC9B
c3_at 0xec98, 1, push ebx ; VA=004BFC9D
c3_at 0xec99, 1, push esi ; VA=004BFC9E
c3_at 0xec9a, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFC9F
c3_at 0xec9c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFCA1
c3_at 0xec9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFCA3
c3_at 0xeca0, 1, push ebp ; VA=004BFCA5
c3_at 0xeca1, 5, push strict dword 0x4bfcf8 ; VA=004BFCA6
c3_at 0xeca6, 3, push dword fs:[eax] ; VA=004BFCAB
c3_at 0xeca9, 3, mov dword fs:[eax], esp ; VA=004BFCAE
c3_at 0xecac, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFCB1
c3_at 0xecae, 5, call near 0x4c00dc ; VA=004BFCB3
c3_at 0xecb3, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFCB8
c3_at 0xecb5, 2, je short 0x4bfcdf ; VA=004BFCBA
c3_at 0xecb7, 3, lea edx, [byte ebp - 4] ; VA=004BFCBC
c3_at 0xecba, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFCBF
c3_at 0xecbf, 5, call near 0x407ae0 ; VA=004BFCC4
c3_at 0xecc4, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFCC9
c3_at 0xecc7, 2, mov dl, strict byte 1 ; VA=004BFCCC
c3_at 0xecc9, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFCCE
c3_at 0xecce, 5, call near 0x410dd4 ; VA=004BFCD3
c3_at 0xecd3, 5, call near 0x404d54 ; VA=004BFCD8
c3_at 0xecd8, 2, jmp short 0x4bfce2 ; VA=004BFCDD
c3_at 0xecda, 3, mov byte [byte esi + 0x37], bl ; VA=004BFCDF
c3_at 0xecdd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFCE2
c3_at 0xecdf, 1, pop edx ; VA=004BFCE4
c3_at 0xece0, 1, pop ecx ; VA=004BFCE5
c3_at 0xece1, 1, pop ecx ; VA=004BFCE6
c3_at 0xece2, 3, mov dword fs:[eax], edx ; VA=004BFCE7
c3_at 0xece5, 5, push strict dword 0x4bfcff ; VA=004BFCEA
c3_at 0xecea, 3, lea eax, [byte ebp - 4] ; VA=004BFCEF
c3_at 0xeced, 5, call near 0x405400 ; VA=004BFCF2
c3_at 0xecf2, 1, ret ; VA=004BFCF7
c3_at 0xecf3, 5, jmp near 0x404d1c ; VA=004BFCF8
c3_at 0xecf8, 2, jmp short 0x4bfcef ; VA=004BFCFD
c3_at 0xecfa, 1, pop esi ; VA=004BFCFF
c3_at 0xecfb, 1, pop ebx ; VA=004BFD00
c3_at 0xecfc, 1, pop ecx ; VA=004BFD01
c3_at 0xecfd, 1, pop ebp ; VA=004BFD02
c3_at 0xecfe, 1, ret ; VA=004BFD03
c3_at 0xecff, 1, push ebp ; VA=004BFD04
c3_at 0xed00, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFD05
c3_at 0xed02, 2, push strict byte 0 ; VA=004BFD07
c3_at 0xed04, 1, push ebx ; VA=004BFD09
c3_at 0xed05, 1, push esi ; VA=004BFD0A
c3_at 0xed06, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004BFD0B
c3_at 0xed08, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004BFD0D
c3_at 0xed0a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFD0F
c3_at 0xed0c, 1, push ebp ; VA=004BFD11
c3_at 0xed0d, 5, push strict dword 0x4bfd64 ; VA=004BFD12
c3_at 0xed12, 3, push dword fs:[eax] ; VA=004BFD17
c3_at 0xed15, 3, mov dword fs:[eax], esp ; VA=004BFD1A
c3_at 0xed18, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004BFD1D
c3_at 0xed1a, 5, call near 0x4c00dc ; VA=004BFD1F
c3_at 0xed1f, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFD24
c3_at 0xed21, 2, je short 0x4bfd4b ; VA=004BFD26
c3_at 0xed23, 3, lea edx, [byte ebp - 4] ; VA=004BFD28
c3_at 0xed26, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFD2B
c3_at 0xed2b, 5, call near 0x407ae0 ; VA=004BFD30
c3_at 0xed30, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFD35
c3_at 0xed33, 2, mov dl, strict byte 1 ; VA=004BFD38
c3_at 0xed35, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFD3A
c3_at 0xed3a, 5, call near 0x410dd4 ; VA=004BFD3F
c3_at 0xed3f, 5, call near 0x404d54 ; VA=004BFD44
c3_at 0xed44, 2, jmp short 0x4bfd4e ; VA=004BFD49
c3_at 0xed46, 3, mov byte [byte esi + 0x38], bl ; VA=004BFD4B
c3_at 0xed49, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFD4E
c3_at 0xed4b, 1, pop edx ; VA=004BFD50
c3_at 0xed4c, 1, pop ecx ; VA=004BFD51
c3_at 0xed4d, 1, pop ecx ; VA=004BFD52
c3_at 0xed4e, 3, mov dword fs:[eax], edx ; VA=004BFD53
c3_at 0xed51, 5, push strict dword 0x4bfd6b ; VA=004BFD56
c3_at 0xed56, 3, lea eax, [byte ebp - 4] ; VA=004BFD5B
c3_at 0xed59, 5, call near 0x405400 ; VA=004BFD5E
c3_at 0xed5e, 1, ret ; VA=004BFD63
c3_at 0xed5f, 5, jmp near 0x404d1c ; VA=004BFD64
c3_at 0xed64, 2, jmp short 0x4bfd5b ; VA=004BFD69
c3_at 0xed66, 1, pop esi ; VA=004BFD6B
c3_at 0xed67, 1, pop ebx ; VA=004BFD6C
c3_at 0xed68, 1, pop ecx ; VA=004BFD6D
c3_at 0xed69, 1, pop ebp ; VA=004BFD6E
c3_at 0xed6a, 1, ret ; VA=004BFD6F
c3_at 0xed6b, 1, push ebp ; VA=004BFD70
c3_at 0xed6c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFD71
c3_at 0xed6e, 2, push strict byte 0 ; VA=004BFD73
c3_at 0xed70, 1, push ebx ; VA=004BFD75
c3_at 0xed71, 1, push esi ; VA=004BFD76
c3_at 0xed72, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFD77
c3_at 0xed74, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFD79
c3_at 0xed76, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFD7B
c3_at 0xed78, 1, push ebp ; VA=004BFD7D
c3_at 0xed79, 5, push strict dword 0x4bfdd0 ; VA=004BFD7E
c3_at 0xed7e, 3, push dword fs:[eax] ; VA=004BFD83
c3_at 0xed81, 3, mov dword fs:[eax], esp ; VA=004BFD86
c3_at 0xed84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFD89
c3_at 0xed86, 5, call near 0x4c00dc ; VA=004BFD8B
c3_at 0xed8b, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFD90
c3_at 0xed8d, 2, je short 0x4bfdb7 ; VA=004BFD92
c3_at 0xed8f, 3, lea edx, [byte ebp - 4] ; VA=004BFD94
c3_at 0xed92, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFD97
c3_at 0xed97, 5, call near 0x407ae0 ; VA=004BFD9C
c3_at 0xed9c, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFDA1
c3_at 0xed9f, 2, mov dl, strict byte 1 ; VA=004BFDA4
c3_at 0xeda1, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFDA6
c3_at 0xeda6, 5, call near 0x410dd4 ; VA=004BFDAB
c3_at 0xedab, 5, call near 0x404d54 ; VA=004BFDB0
c3_at 0xedb0, 2, jmp short 0x4bfdba ; VA=004BFDB5
c3_at 0xedb2, 3, mov dword [byte ebx + 4], esi ; VA=004BFDB7
c3_at 0xedb5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFDBA
c3_at 0xedb7, 1, pop edx ; VA=004BFDBC
c3_at 0xedb8, 1, pop ecx ; VA=004BFDBD
c3_at 0xedb9, 1, pop ecx ; VA=004BFDBE
c3_at 0xedba, 3, mov dword fs:[eax], edx ; VA=004BFDBF
c3_at 0xedbd, 5, push strict dword 0x4bfdd7 ; VA=004BFDC2
c3_at 0xedc2, 3, lea eax, [byte ebp - 4] ; VA=004BFDC7
c3_at 0xedc5, 5, call near 0x405400 ; VA=004BFDCA
c3_at 0xedca, 1, ret ; VA=004BFDCF
c3_at 0xedcb, 5, jmp near 0x404d1c ; VA=004BFDD0
c3_at 0xedd0, 2, jmp short 0x4bfdc7 ; VA=004BFDD5
c3_at 0xedd2, 1, pop esi ; VA=004BFDD7
c3_at 0xedd3, 1, pop ebx ; VA=004BFDD8
c3_at 0xedd4, 1, pop ecx ; VA=004BFDD9
c3_at 0xedd5, 1, pop ebp ; VA=004BFDDA
c3_at 0xedd6, 1, ret ; VA=004BFDDB
c3_at 0xedd7, 1, push ebp ; VA=004BFDDC
c3_at 0xedd8, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFDDD
c3_at 0xedda, 2, push strict byte 0 ; VA=004BFDDF
c3_at 0xeddc, 1, push ebx ; VA=004BFDE1
c3_at 0xeddd, 1, push esi ; VA=004BFDE2
c3_at 0xedde, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFDE3
c3_at 0xede0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFDE5
c3_at 0xede2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFDE7
c3_at 0xede4, 1, push ebp ; VA=004BFDE9
c3_at 0xede5, 5, push strict dword 0x4bfe3c ; VA=004BFDEA
c3_at 0xedea, 3, push dword fs:[eax] ; VA=004BFDEF
c3_at 0xeded, 3, mov dword fs:[eax], esp ; VA=004BFDF2
c3_at 0xedf0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFDF5
c3_at 0xedf2, 5, call near 0x4c00dc ; VA=004BFDF7
c3_at 0xedf7, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFDFC
c3_at 0xedf9, 2, je short 0x4bfe23 ; VA=004BFDFE
c3_at 0xedfb, 3, lea edx, [byte ebp - 4] ; VA=004BFE00
c3_at 0xedfe, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFE03
c3_at 0xee03, 5, call near 0x407ae0 ; VA=004BFE08
c3_at 0xee08, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFE0D
c3_at 0xee0b, 2, mov dl, strict byte 1 ; VA=004BFE10
c3_at 0xee0d, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFE12
c3_at 0xee12, 5, call near 0x410dd4 ; VA=004BFE17
c3_at 0xee17, 5, call near 0x404d54 ; VA=004BFE1C
c3_at 0xee1c, 2, jmp short 0x4bfe26 ; VA=004BFE21
c3_at 0xee1e, 3, mov dword [byte ebx + 8], esi ; VA=004BFE23
c3_at 0xee21, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFE26
c3_at 0xee23, 1, pop edx ; VA=004BFE28
c3_at 0xee24, 1, pop ecx ; VA=004BFE29
c3_at 0xee25, 1, pop ecx ; VA=004BFE2A
c3_at 0xee26, 3, mov dword fs:[eax], edx ; VA=004BFE2B
c3_at 0xee29, 5, push strict dword 0x4bfe43 ; VA=004BFE2E
c3_at 0xee2e, 3, lea eax, [byte ebp - 4] ; VA=004BFE33
c3_at 0xee31, 5, call near 0x405400 ; VA=004BFE36
c3_at 0xee36, 1, ret ; VA=004BFE3B
c3_at 0xee37, 5, jmp near 0x404d1c ; VA=004BFE3C
c3_at 0xee3c, 2, jmp short 0x4bfe33 ; VA=004BFE41
c3_at 0xee3e, 1, pop esi ; VA=004BFE43
c3_at 0xee3f, 1, pop ebx ; VA=004BFE44
c3_at 0xee40, 1, pop ecx ; VA=004BFE45
c3_at 0xee41, 1, pop ebp ; VA=004BFE46
c3_at 0xee42, 1, ret ; VA=004BFE47
c3_at 0xee43, 1, push ebp ; VA=004BFE48
c3_at 0xee44, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFE49
c3_at 0xee46, 2, push strict byte 0 ; VA=004BFE4B
c3_at 0xee48, 1, push ebx ; VA=004BFE4D
c3_at 0xee49, 1, push esi ; VA=004BFE4E
c3_at 0xee4a, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFE4F
c3_at 0xee4c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFE51
c3_at 0xee4e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFE53
c3_at 0xee50, 1, push ebp ; VA=004BFE55
c3_at 0xee51, 5, push strict dword 0x4bfea8 ; VA=004BFE56
c3_at 0xee56, 3, push dword fs:[eax] ; VA=004BFE5B
c3_at 0xee59, 3, mov dword fs:[eax], esp ; VA=004BFE5E
c3_at 0xee5c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFE61
c3_at 0xee5e, 5, call near 0x4c00dc ; VA=004BFE63
c3_at 0xee63, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFE68
c3_at 0xee65, 2, je short 0x4bfe8f ; VA=004BFE6A
c3_at 0xee67, 3, lea edx, [byte ebp - 4] ; VA=004BFE6C
c3_at 0xee6a, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFE6F
c3_at 0xee6f, 5, call near 0x407ae0 ; VA=004BFE74
c3_at 0xee74, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFE79
c3_at 0xee77, 2, mov dl, strict byte 1 ; VA=004BFE7C
c3_at 0xee79, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFE7E
c3_at 0xee7e, 5, call near 0x410dd4 ; VA=004BFE83
c3_at 0xee83, 5, call near 0x404d54 ; VA=004BFE88
c3_at 0xee88, 2, jmp short 0x4bfe92 ; VA=004BFE8D
c3_at 0xee8a, 3, mov dword [byte ebx + 0xc], esi ; VA=004BFE8F
c3_at 0xee8d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFE92
c3_at 0xee8f, 1, pop edx ; VA=004BFE94
c3_at 0xee90, 1, pop ecx ; VA=004BFE95
c3_at 0xee91, 1, pop ecx ; VA=004BFE96
c3_at 0xee92, 3, mov dword fs:[eax], edx ; VA=004BFE97
c3_at 0xee95, 5, push strict dword 0x4bfeaf ; VA=004BFE9A
c3_at 0xee9a, 3, lea eax, [byte ebp - 4] ; VA=004BFE9F
c3_at 0xee9d, 5, call near 0x405400 ; VA=004BFEA2
c3_at 0xeea2, 1, ret ; VA=004BFEA7
c3_at 0xeea3, 5, jmp near 0x404d1c ; VA=004BFEA8
c3_at 0xeea8, 2, jmp short 0x4bfe9f ; VA=004BFEAD
c3_at 0xeeaa, 1, pop esi ; VA=004BFEAF
c3_at 0xeeab, 1, pop ebx ; VA=004BFEB0
c3_at 0xeeac, 1, pop ecx ; VA=004BFEB1
c3_at 0xeead, 1, pop ebp ; VA=004BFEB2
c3_at 0xeeae, 1, ret ; VA=004BFEB3
c3_at 0xeeaf, 1, push ebp ; VA=004BFEB4
c3_at 0xeeb0, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFEB5
c3_at 0xeeb2, 2, push strict byte 0 ; VA=004BFEB7
c3_at 0xeeb4, 1, push ebx ; VA=004BFEB9
c3_at 0xeeb5, 1, push esi ; VA=004BFEBA
c3_at 0xeeb6, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFEBB
c3_at 0xeeb8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFEBD
c3_at 0xeeba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFEBF
c3_at 0xeebc, 1, push ebp ; VA=004BFEC1
c3_at 0xeebd, 5, push strict dword 0x4bff14 ; VA=004BFEC2
c3_at 0xeec2, 3, push dword fs:[eax] ; VA=004BFEC7
c3_at 0xeec5, 3, mov dword fs:[eax], esp ; VA=004BFECA
c3_at 0xeec8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFECD
c3_at 0xeeca, 5, call near 0x4c00dc ; VA=004BFECF
c3_at 0xeecf, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFED4
c3_at 0xeed1, 2, je short 0x4bfefb ; VA=004BFED6
c3_at 0xeed3, 3, lea edx, [byte ebp - 4] ; VA=004BFED8
c3_at 0xeed6, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFEDB
c3_at 0xeedb, 5, call near 0x407ae0 ; VA=004BFEE0
c3_at 0xeee0, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFEE5
c3_at 0xeee3, 2, mov dl, strict byte 1 ; VA=004BFEE8
c3_at 0xeee5, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFEEA
c3_at 0xeeea, 5, call near 0x410dd4 ; VA=004BFEEF
c3_at 0xeeef, 5, call near 0x404d54 ; VA=004BFEF4
c3_at 0xeef4, 2, jmp short 0x4bfefe ; VA=004BFEF9
c3_at 0xeef6, 3, mov dword [byte ebx + 0x10], esi ; VA=004BFEFB
c3_at 0xeef9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFEFE
c3_at 0xeefb, 1, pop edx ; VA=004BFF00
c3_at 0xeefc, 1, pop ecx ; VA=004BFF01
c3_at 0xeefd, 1, pop ecx ; VA=004BFF02
c3_at 0xeefe, 3, mov dword fs:[eax], edx ; VA=004BFF03
c3_at 0xef01, 5, push strict dword 0x4bff1b ; VA=004BFF06
c3_at 0xef06, 3, lea eax, [byte ebp - 4] ; VA=004BFF0B
c3_at 0xef09, 5, call near 0x405400 ; VA=004BFF0E
c3_at 0xef0e, 1, ret ; VA=004BFF13
c3_at 0xef0f, 5, jmp near 0x404d1c ; VA=004BFF14
c3_at 0xef14, 2, jmp short 0x4bff0b ; VA=004BFF19
c3_at 0xef16, 1, pop esi ; VA=004BFF1B
c3_at 0xef17, 1, pop ebx ; VA=004BFF1C
c3_at 0xef18, 1, pop ecx ; VA=004BFF1D
c3_at 0xef19, 1, pop ebp ; VA=004BFF1E
c3_at 0xef1a, 1, ret ; VA=004BFF1F
c3_at 0xef1b, 1, push ebp ; VA=004BFF20
c3_at 0xef1c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFF21
c3_at 0xef1e, 2, push strict byte 0 ; VA=004BFF23
c3_at 0xef20, 1, push ebx ; VA=004BFF25
c3_at 0xef21, 1, push esi ; VA=004BFF26
c3_at 0xef22, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFF27
c3_at 0xef24, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFF29
c3_at 0xef26, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFF2B
c3_at 0xef28, 1, push ebp ; VA=004BFF2D
c3_at 0xef29, 5, push strict dword 0x4bff80 ; VA=004BFF2E
c3_at 0xef2e, 3, push dword fs:[eax] ; VA=004BFF33
c3_at 0xef31, 3, mov dword fs:[eax], esp ; VA=004BFF36
c3_at 0xef34, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFF39
c3_at 0xef36, 5, call near 0x4c00dc ; VA=004BFF3B
c3_at 0xef3b, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFF40
c3_at 0xef3d, 2, je short 0x4bff67 ; VA=004BFF42
c3_at 0xef3f, 3, lea edx, [byte ebp - 4] ; VA=004BFF44
c3_at 0xef42, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFF47
c3_at 0xef47, 5, call near 0x407ae0 ; VA=004BFF4C
c3_at 0xef4c, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFF51
c3_at 0xef4f, 2, mov dl, strict byte 1 ; VA=004BFF54
c3_at 0xef51, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFF56
c3_at 0xef56, 5, call near 0x410dd4 ; VA=004BFF5B
c3_at 0xef5b, 5, call near 0x404d54 ; VA=004BFF60
c3_at 0xef60, 2, jmp short 0x4bff6a ; VA=004BFF65
c3_at 0xef62, 3, mov dword [byte ebx + 0x14], esi ; VA=004BFF67
c3_at 0xef65, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFF6A
c3_at 0xef67, 1, pop edx ; VA=004BFF6C
c3_at 0xef68, 1, pop ecx ; VA=004BFF6D
c3_at 0xef69, 1, pop ecx ; VA=004BFF6E
c3_at 0xef6a, 3, mov dword fs:[eax], edx ; VA=004BFF6F
c3_at 0xef6d, 5, push strict dword 0x4bff87 ; VA=004BFF72
c3_at 0xef72, 3, lea eax, [byte ebp - 4] ; VA=004BFF77
c3_at 0xef75, 5, call near 0x405400 ; VA=004BFF7A
c3_at 0xef7a, 1, ret ; VA=004BFF7F
c3_at 0xef7b, 5, jmp near 0x404d1c ; VA=004BFF80
c3_at 0xef80, 2, jmp short 0x4bff77 ; VA=004BFF85
c3_at 0xef82, 1, pop esi ; VA=004BFF87
c3_at 0xef83, 1, pop ebx ; VA=004BFF88
c3_at 0xef84, 1, pop ecx ; VA=004BFF89
c3_at 0xef85, 1, pop ebp ; VA=004BFF8A
c3_at 0xef86, 1, ret ; VA=004BFF8B
c3_at 0xef87, 1, push ebp ; VA=004BFF8C
c3_at 0xef88, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFF8D
c3_at 0xef8a, 2, push strict byte 0 ; VA=004BFF8F
c3_at 0xef8c, 1, push ebx ; VA=004BFF91
c3_at 0xef8d, 1, push esi ; VA=004BFF92
c3_at 0xef8e, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004BFF93
c3_at 0xef90, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004BFF95
c3_at 0xef92, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFF97
c3_at 0xef94, 1, push ebp ; VA=004BFF99
c3_at 0xef95, 5, push strict dword 0x4bffec ; VA=004BFF9A
c3_at 0xef9a, 3, push dword fs:[eax] ; VA=004BFF9F
c3_at 0xef9d, 3, mov dword fs:[eax], esp ; VA=004BFFA2
c3_at 0xefa0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004BFFA5
c3_at 0xefa2, 5, call near 0x4c00dc ; VA=004BFFA7
c3_at 0xefa7, 2, c3rr 0x84, al, al ; test al, al ; VA=004BFFAC
c3_at 0xefa9, 2, je short 0x4bffd3 ; VA=004BFFAE
c3_at 0xefab, 3, lea edx, [byte ebp - 4] ; VA=004BFFB0
c3_at 0xefae, 5, mov eax, strict dword 0x4bf9fc ; VA=004BFFB3
c3_at 0xefb3, 5, call near 0x407ae0 ; VA=004BFFB8
c3_at 0xefb8, 3, mov ecx, dword [byte ebp - 4] ; VA=004BFFBD
c3_at 0xefbb, 2, mov dl, strict byte 1 ; VA=004BFFC0
c3_at 0xefbd, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004BFFC2
c3_at 0xefc2, 5, call near 0x410dd4 ; VA=004BFFC7
c3_at 0xefc7, 5, call near 0x404d54 ; VA=004BFFCC
c3_at 0xefcc, 2, jmp short 0x4bffd6 ; VA=004BFFD1
c3_at 0xefce, 3, mov dword [byte ebx + 0x18], esi ; VA=004BFFD3
c3_at 0xefd1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004BFFD6
c3_at 0xefd3, 1, pop edx ; VA=004BFFD8
c3_at 0xefd4, 1, pop ecx ; VA=004BFFD9
c3_at 0xefd5, 1, pop ecx ; VA=004BFFDA
c3_at 0xefd6, 3, mov dword fs:[eax], edx ; VA=004BFFDB
c3_at 0xefd9, 5, push strict dword 0x4bfff3 ; VA=004BFFDE
c3_at 0xefde, 3, lea eax, [byte ebp - 4] ; VA=004BFFE3
c3_at 0xefe1, 5, call near 0x405400 ; VA=004BFFE6
c3_at 0xefe6, 1, ret ; VA=004BFFEB
c3_at 0xefe7, 5, jmp near 0x404d1c ; VA=004BFFEC
c3_at 0xefec, 2, jmp short 0x4bffe3 ; VA=004BFFF1
c3_at 0xefee, 1, pop esi ; VA=004BFFF3
c3_at 0xefef, 1, pop ebx ; VA=004BFFF4
c3_at 0xeff0, 1, pop ecx ; VA=004BFFF5
c3_at 0xeff1, 1, pop ebp ; VA=004BFFF6
c3_at 0xeff2, 1, ret ; VA=004BFFF7
c3_at 0xeff3, 1, push ebp ; VA=004BFFF8
c3_at 0xeff4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004BFFF9
c3_at 0xeff6, 3, add esp, strict byte -8 ; VA=004BFFFB
c3_at 0xeff9, 1, push ebx ; VA=004BFFFE
c3_at 0xeffa, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=004BFFFF
c3_at 0xeffc, 3, mov dword [byte ebp - 8], ecx ; VA=004C0001
c3_at 0xefff, 3, mov byte [byte ebp - 1], dl ; VA=004C0004
c3_at 0xf002, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0007
c3_at 0xf004, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0009
c3_at 0xf006, 1, push ebp ; VA=004C000B
c3_at 0xf007, 5, push strict dword 0x4c0061 ; VA=004C000C
c3_at 0xf00c, 3, push dword fs:[eax] ; VA=004C0011
c3_at 0xf00f, 3, mov dword fs:[eax], esp ; VA=004C0014
c3_at 0xf012, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0017
c3_at 0xf014, 5, call near 0x4c00dc ; VA=004C0019
c3_at 0xf019, 2, c3rr 0x84, al, al ; test al, al ; VA=004C001E
c3_at 0xf01b, 2, je short 0x4c0045 ; VA=004C0020
c3_at 0xf01d, 3, lea edx, [byte ebp - 8] ; VA=004C0022
c3_at 0xf020, 5, mov eax, strict dword 0x4bf9fc ; VA=004C0025
c3_at 0xf025, 5, call near 0x407ae0 ; VA=004C002A
c3_at 0xf02a, 3, mov ecx, dword [byte ebp - 8] ; VA=004C002F
c3_at 0xf02d, 2, mov dl, strict byte 1 ; VA=004C0032
c3_at 0xf02f, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C0034
c3_at 0xf034, 5, call near 0x410dd4 ; VA=004C0039
c3_at 0xf039, 5, call near 0x404d54 ; VA=004C003E
c3_at 0xf03e, 2, jmp short 0x4c004b ; VA=004C0043
c3_at 0xf040, 3, mov al, byte [byte ebp - 1] ; VA=004C0045
c3_at 0xf043, 3, mov byte [byte ebx + 0x1d], al ; VA=004C0048
c3_at 0xf046, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C004B
c3_at 0xf048, 1, pop edx ; VA=004C004D
c3_at 0xf049, 1, pop ecx ; VA=004C004E
c3_at 0xf04a, 1, pop ecx ; VA=004C004F
c3_at 0xf04b, 3, mov dword fs:[eax], edx ; VA=004C0050
c3_at 0xf04e, 5, push strict dword 0x4c0068 ; VA=004C0053
c3_at 0xf053, 3, lea eax, [byte ebp - 8] ; VA=004C0058
c3_at 0xf056, 5, call near 0x405400 ; VA=004C005B
c3_at 0xf05b, 1, ret ; VA=004C0060
c3_at 0xf05c, 5, jmp near 0x404d1c ; VA=004C0061
c3_at 0xf061, 2, jmp short 0x4c0058 ; VA=004C0066
c3_at 0xf063, 1, pop ebx ; VA=004C0068
c3_at 0xf064, 1, pop ecx ; VA=004C0069
c3_at 0xf065, 1, pop ecx ; VA=004C006A
c3_at 0xf066, 1, pop ebp ; VA=004C006B
c3_at 0xf067, 1, ret ; VA=004C006C
    D7_linker_align 3
c3_at 0xf06b, 1, push ebp ; VA=004C0070
c3_at 0xf06c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0071
c3_at 0xf06e, 2, push strict byte 0 ; VA=004C0073
c3_at 0xf070, 1, push ebx ; VA=004C0075
c3_at 0xf071, 1, push esi ; VA=004C0076
c3_at 0xf072, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004C0077
c3_at 0xf074, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C0079
c3_at 0xf076, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C007B
c3_at 0xf078, 1, push ebp ; VA=004C007D
c3_at 0xf079, 5, push strict dword 0x4c00d0 ; VA=004C007E
c3_at 0xf07e, 3, push dword fs:[eax] ; VA=004C0083
c3_at 0xf081, 3, mov dword fs:[eax], esp ; VA=004C0086
c3_at 0xf084, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0089
c3_at 0xf086, 5, call near 0x4c00dc ; VA=004C008B
c3_at 0xf08b, 2, c3rr 0x84, al, al ; test al, al ; VA=004C0090
c3_at 0xf08d, 2, je short 0x4c00b7 ; VA=004C0092
c3_at 0xf08f, 3, lea edx, [byte ebp - 4] ; VA=004C0094
c3_at 0xf092, 5, mov eax, strict dword 0x4bf9fc ; VA=004C0097
c3_at 0xf097, 5, call near 0x407ae0 ; VA=004C009C
c3_at 0xf09c, 3, mov ecx, dword [byte ebp - 4] ; VA=004C00A1
c3_at 0xf09f, 2, mov dl, strict byte 1 ; VA=004C00A4
c3_at 0xf0a1, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C00A6
c3_at 0xf0a6, 5, call near 0x410dd4 ; VA=004C00AB
c3_at 0xf0ab, 5, call near 0x404d54 ; VA=004C00B0
c3_at 0xf0b0, 2, jmp short 0x4c00ba ; VA=004C00B5
c3_at 0xf0b2, 3, mov byte [byte esi + 0x1c], bl ; VA=004C00B7
c3_at 0xf0b5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C00BA
c3_at 0xf0b7, 1, pop edx ; VA=004C00BC
c3_at 0xf0b8, 1, pop ecx ; VA=004C00BD
c3_at 0xf0b9, 1, pop ecx ; VA=004C00BE
c3_at 0xf0ba, 3, mov dword fs:[eax], edx ; VA=004C00BF
c3_at 0xf0bd, 5, push strict dword 0x4c00d7 ; VA=004C00C2
c3_at 0xf0c2, 3, lea eax, [byte ebp - 4] ; VA=004C00C7
c3_at 0xf0c5, 5, call near 0x405400 ; VA=004C00CA
c3_at 0xf0ca, 1, ret ; VA=004C00CF
c3_at 0xf0cb, 5, jmp near 0x404d1c ; VA=004C00D0
c3_at 0xf0d0, 2, jmp short 0x4c00c7 ; VA=004C00D5
c3_at 0xf0d2, 1, pop esi ; VA=004C00D7
c3_at 0xf0d3, 1, pop ebx ; VA=004C00D8
c3_at 0xf0d4, 1, pop ecx ; VA=004C00D9
c3_at 0xf0d5, 1, pop ebp ; VA=004C00DA
c3_at 0xf0d6, 1, ret ; VA=004C00DB
c3_at 0xf0d7, 4, cmp dword [byte eax + 0x2c], strict byte 0 ; VA=004C00DC
c3_at 0xf0db, 3, setg al ; VA=004C00E0
c3_at 0xf0de, 1, ret ; VA=004C00E3
c3_at 0xf0df, 1, push ebx ; VA=004C00E4
c3_at 0xf0e0, 1, push esi ; VA=004C00E5
c3_at 0xf0e1, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004C00E6
c3_at 0xf0e3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C00E8
c3_at 0xf0e5, 2, jmp short 0x4c0100 ; VA=004C00EA
c3_at 0xf0e7, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004C00EC
c3_at 0xf0e9, 2, je short 0x4c00f9 ; VA=004C00EE
c3_at 0xf0eb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C00F0
c3_at 0xf0ed, 5, call near 0x4c0464 ; VA=004C00F2
c3_at 0xf0f2, 2, jmp short 0x4c0100 ; VA=004C00F7
c3_at 0xf0f4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C00F9
c3_at 0xf0f6, 5, call near 0x4c04c8 ; VA=004C00FB
c3_at 0xf0fb, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0100
c3_at 0xf0fd, 5, call near 0x4c00dc ; VA=004C0102
c3_at 0xf102, 2, db 0x3a,0xd8 ; VA=004C0107 OPAQUE-INSTRUCTION: NASM selects another encoding; original bytes retained explicitly
c3_at 0xf104, 2, jne short 0x4c00ec ; VA=004C0109
c3_at 0xf106, 1, pop esi ; VA=004C010B
c3_at 0xf107, 1, pop ebx ; VA=004C010C
c3_at 0xf108, 1, ret ; VA=004C010D
opaque 0xf109, 0xbf50e, 0x2
c3_at 0xf10b, 1, push ebp ; VA=004C0110
c3_at 0xf10c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0111
c3_at 0xf10e, 2, push strict byte 0 ; VA=004C0113
c3_at 0xf110, 1, push ebx ; VA=004C0115
c3_at 0xf111, 1, push esi ; VA=004C0116
c3_at 0xf112, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0117
c3_at 0xf114, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0119
c3_at 0xf116, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C011B
c3_at 0xf118, 1, push ebp ; VA=004C011D
c3_at 0xf119, 5, push strict dword 0x4c019a ; VA=004C011E
c3_at 0xf11e, 3, push dword fs:[eax] ; VA=004C0123
c3_at 0xf121, 3, mov dword fs:[eax], esp ; VA=004C0126
c3_at 0xf124, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0129
c3_at 0xf126, 2, mov edx, dword [eax] ; VA=004C012B
c3_at 0xf128, 3, call dword [byte edx + 0x28] ; VA=004C012D
c3_at 0xf12b, 2, c3rr 0x84, al, al ; test al, al ; VA=004C0130
c3_at 0xf12d, 2, je short 0x4c0155 ; VA=004C0132
c3_at 0xf12f, 3, lea edx, [byte ebp - 4] ; VA=004C0134
c3_at 0xf132, 5, mov eax, strict dword 0x4bfa0c ; VA=004C0137
c3_at 0xf137, 5, call near 0x407ae0 ; VA=004C013C
c3_at 0xf13c, 3, mov ecx, dword [byte ebp - 4] ; VA=004C0141
c3_at 0xf13f, 2, mov dl, strict byte 1 ; VA=004C0144
c3_at 0xf141, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C0146
c3_at 0xf146, 5, call near 0x410dd4 ; VA=004C014B
c3_at 0xf14b, 5, call near 0x404d54 ; VA=004C0150
c3_at 0xf150, 4, mov byte [byte ebx + 0x40], strict byte 0 ; VA=004C0155
c3_at 0xf154, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C0159
c3_at 0xf156, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C015B
c3_at 0xf158, 2, mov ecx, dword [eax] ; VA=004C015D
c3_at 0xf15a, 3, call dword [byte ecx + 0xc] ; VA=004C015F
c3_at 0xf15d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0162
c3_at 0xf15f, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0164
c3_at 0xf162, 5, call near 0x424dac ; VA=004C0167
c3_at 0xf167, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C016C
c3_at 0xf169, 2, jge short 0x4c017a ; VA=004C016E
c3_at 0xf16b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0170
c3_at 0xf16d, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0172
c3_at 0xf170, 5, call near 0x424ba4 ; VA=004C0175
c3_at 0xf175, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C017A
c3_at 0xf177, 3, mov eax, dword [byte ebx + 0x28] ; VA=004C017C
c3_at 0xf17a, 5, call near 0x4c1df0 ; VA=004C017F
c3_at 0xf17f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0184
c3_at 0xf181, 1, pop edx ; VA=004C0186
c3_at 0xf182, 1, pop ecx ; VA=004C0187
c3_at 0xf183, 1, pop ecx ; VA=004C0188
c3_at 0xf184, 3, mov dword fs:[eax], edx ; VA=004C0189
c3_at 0xf187, 5, push strict dword 0x4c01a1 ; VA=004C018C
c3_at 0xf18c, 3, lea eax, [byte ebp - 4] ; VA=004C0191
c3_at 0xf18f, 5, call near 0x405400 ; VA=004C0194
c3_at 0xf194, 1, ret ; VA=004C0199
c3_at 0xf195, 5, jmp near 0x404d1c ; VA=004C019A
c3_at 0xf19a, 2, jmp short 0x4c0191 ; VA=004C019F
c3_at 0xf19c, 1, pop esi ; VA=004C01A1
c3_at 0xf19d, 1, pop ebx ; VA=004C01A2
c3_at 0xf19e, 1, pop ecx ; VA=004C01A3
c3_at 0xf19f, 1, pop ebp ; VA=004C01A4
c3_at 0xf1a0, 1, ret ; VA=004C01A5
opaque 0xf1a1, 0xbf5a6, 0x2
c3_at 0xf1a3, 1, push ebp ; VA=004C01A8
c3_at 0xf1a4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C01A9
c3_at 0xf1a6, 2, push strict byte 0 ; VA=004C01AB
c3_at 0xf1a8, 1, push ebx ; VA=004C01AD
c3_at 0xf1a9, 1, push esi ; VA=004C01AE
c3_at 0xf1aa, 1, push edi ; VA=004C01AF
c3_at 0xf1ab, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=004C01B0
c3_at 0xf1ad, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C01B2
c3_at 0xf1af, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C01B4
c3_at 0xf1b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C01B6
c3_at 0xf1b3, 1, push ebp ; VA=004C01B8
c3_at 0xf1b4, 5, push strict dword 0x4c023f ; VA=004C01B9
c3_at 0xf1b9, 3, push dword fs:[eax] ; VA=004C01BE
c3_at 0xf1bc, 3, mov dword fs:[eax], esp ; VA=004C01C1
c3_at 0xf1bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C01C4
c3_at 0xf1c1, 2, mov edx, dword [eax] ; VA=004C01C6
c3_at 0xf1c3, 3, call dword [byte edx + 0x28] ; VA=004C01C8
c3_at 0xf1c6, 2, c3rr 0x84, al, al ; test al, al ; VA=004C01CB
c3_at 0xf1c8, 2, je short 0x4c01f0 ; VA=004C01CD
c3_at 0xf1ca, 3, lea edx, [byte ebp - 4] ; VA=004C01CF
c3_at 0xf1cd, 5, mov eax, strict dword 0x4bfa0c ; VA=004C01D2
c3_at 0xf1d2, 5, call near 0x407ae0 ; VA=004C01D7
c3_at 0xf1d7, 3, mov ecx, dword [byte ebp - 4] ; VA=004C01DC
c3_at 0xf1da, 2, mov dl, strict byte 1 ; VA=004C01DF
c3_at 0xf1dc, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C01E1
c3_at 0xf1e1, 5, call near 0x410dd4 ; VA=004C01E6
c3_at 0xf1e6, 5, call near 0x404d54 ; VA=004C01EB
c3_at 0xf1eb, 4, mov byte [byte ebx + 0x40], strict byte 0 ; VA=004C01F0
c3_at 0xf1ef, 3, mov eax, dword [byte ebp + 0xc] ; VA=004C01F4
c3_at 0xf1f2, 1, push eax ; VA=004C01F7
c3_at 0xf1f3, 3, mov eax, dword [byte ebp + 8] ; VA=004C01F8
c3_at 0xf1f6, 1, push eax ; VA=004C01FB
c3_at 0xf1f7, 2, c3rr 0x8b, ecx, edi ; mov ecx, edi ; VA=004C01FC
c3_at 0xf1f9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C01FE
c3_at 0xf1fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0200
c3_at 0xf1fd, 2, mov esi, dword [eax] ; VA=004C0202
c3_at 0xf1ff, 3, call dword [byte esi + 0x10] ; VA=004C0204
c3_at 0xf202, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0207
c3_at 0xf204, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0209
c3_at 0xf207, 5, call near 0x424dac ; VA=004C020C
c3_at 0xf20c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C0211
c3_at 0xf20e, 2, jge short 0x4c021f ; VA=004C0213
c3_at 0xf210, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0215
c3_at 0xf212, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0217
c3_at 0xf215, 5, call near 0x424ba4 ; VA=004C021A
c3_at 0xf21a, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C021F
c3_at 0xf21c, 3, mov eax, dword [byte ebx + 0x28] ; VA=004C0221
c3_at 0xf21f, 5, call near 0x4c1df0 ; VA=004C0224
c3_at 0xf224, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0229
c3_at 0xf226, 1, pop edx ; VA=004C022B
c3_at 0xf227, 1, pop ecx ; VA=004C022C
c3_at 0xf228, 1, pop ecx ; VA=004C022D
c3_at 0xf229, 3, mov dword fs:[eax], edx ; VA=004C022E
c3_at 0xf22c, 5, push strict dword 0x4c0246 ; VA=004C0231
c3_at 0xf231, 3, lea eax, [byte ebp - 4] ; VA=004C0236
c3_at 0xf234, 5, call near 0x405400 ; VA=004C0239
c3_at 0xf239, 1, ret ; VA=004C023E
c3_at 0xf23a, 5, jmp near 0x404d1c ; VA=004C023F
c3_at 0xf23f, 2, jmp short 0x4c0236 ; VA=004C0244
c3_at 0xf241, 1, pop edi ; VA=004C0246
c3_at 0xf242, 1, pop esi ; VA=004C0247
c3_at 0xf243, 1, pop ebx ; VA=004C0248
c3_at 0xf244, 1, pop ecx ; VA=004C0249
c3_at 0xf245, 1, pop ebp ; VA=004C024A
c3_at 0xf246, 3, ret 8 ; VA=004C024B
opaque 0xf249, 0xbf64e, 0x2
c3_at 0xf24b, 1, push ebx ; VA=004C0250
c3_at 0xf24c, 1, push esi ; VA=004C0251
c3_at 0xf24d, 1, push edi ; VA=004C0252
c3_at 0xf24e, 1, push ebp ; VA=004C0253
c3_at 0xf24f, 3, add esp, strict byte -8 ; VA=004C0254
c3_at 0xf252, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0257
c3_at 0xf254, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0259
c3_at 0xf257, 3, mov eax, dword [byte eax + 8] ; VA=004C025C
c3_at 0xf25a, 1, dec eax ; VA=004C025F
c3_at 0xf25b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C0260
c3_at 0xf25d, 2, jl short 0x4c02c3 ; VA=004C0262
c3_at 0xf25f, 1, inc eax ; VA=004C0264
c3_at 0xf260, 4, mov dword [byte esp + 4], eax ; VA=004C0265
c3_at 0xf264, 7, mov dword [esp], strict dword 0 ; VA=004C0269
c3_at 0xf26b, 3, mov edx, dword [esp] ; VA=004C0270
c3_at 0xf26e, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0273
c3_at 0xf271, 5, call near 0x424d50 ; VA=004C0276
c3_at 0xf276, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=004C027B
c3_at 0xf278, 2, je short 0x4c02ba ; VA=004C027D
c3_at 0xf27a, 3, mov edx, dword [esp] ; VA=004C027F
c3_at 0xf27d, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0282
c3_at 0xf280, 5, call near 0x424d50 ; VA=004C0285
c3_at 0xf285, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=004C028A
c3_at 0xf287, 3, mov eax, dword [byte ebp + 0x3c] ; VA=004C028C
c3_at 0xf28a, 2, mov edx, dword [eax] ; VA=004C028F
c3_at 0xf28c, 3, call dword [byte edx + 8] ; VA=004C0291
c3_at 0xf28f, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C0294
c3_at 0xf292, 3, mov esi, dword [byte eax + 8] ; VA=004C0297
c3_at 0xf295, 1, dec esi ; VA=004C029A
c3_at 0xf296, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=004C029B
c3_at 0xf298, 2, jl short 0x4c02ba ; VA=004C029D
c3_at 0xf29a, 1, inc esi ; VA=004C029F
c3_at 0xf29b, 2, c3rr 0x33, edi, edi ; xor edi, edi ; VA=004C02A0
c3_at 0xf29d, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=004C02A2
c3_at 0xf29f, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C02A4
c3_at 0xf2a2, 5, call near 0x424d50 ; VA=004C02A7
c3_at 0xf2a7, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004C02AC
c3_at 0xf2a9, 3, mov eax, dword [byte ebp + 0x3c] ; VA=004C02AE
c3_at 0xf2ac, 5, call near 0x424ba4 ; VA=004C02B1
c3_at 0xf2b1, 1, inc edi ; VA=004C02B6
c3_at 0xf2b2, 1, dec esi ; VA=004C02B7
c3_at 0xf2b3, 2, jne short 0x4c02a2 ; VA=004C02B8
c3_at 0xf2b5, 3, inc dword [esp] ; VA=004C02BA
c3_at 0xf2b8, 4, dec dword [byte esp + 4] ; VA=004C02BD
c3_at 0xf2bc, 2, jne short 0x4c0270 ; VA=004C02C1
c3_at 0xf2be, 1, pop ecx ; VA=004C02C3
c3_at 0xf2bf, 1, pop edx ; VA=004C02C4
c3_at 0xf2c0, 1, pop ebp ; VA=004C02C5
c3_at 0xf2c1, 1, pop edi ; VA=004C02C6
c3_at 0xf2c2, 1, pop esi ; VA=004C02C7
c3_at 0xf2c3, 1, pop ebx ; VA=004C02C8
c3_at 0xf2c4, 1, ret ; VA=004C02C9
    D7_linker_align 2
c3_at 0xf2c7, 1, push ebx ; VA=004C02CC
c3_at 0xf2c8, 1, push esi ; VA=004C02CD
c3_at 0xf2c9, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C02CE
c3_at 0xf2cb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C02D0
c3_at 0xf2cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C02D2
c3_at 0xf2cf, 2, mov edx, dword [eax] ; VA=004C02D4
c3_at 0xf2d1, 3, call dword [byte edx + 0x28] ; VA=004C02D6
c3_at 0xf2d4, 2, c3rr 0x84, al, al ; test al, al ; VA=004C02D9
c3_at 0xf2d6, 2, je short 0x4c0309 ; VA=004C02DB
c3_at 0xf2d8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C02DD
c3_at 0xf2da, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C02DF
c3_at 0xf2dd, 5, call near 0x424dac ; VA=004C02E2
c3_at 0xf2e2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C02E7
c3_at 0xf2e4, 2, jge short 0x4c0309 ; VA=004C02E9
c3_at 0xf2e6, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C02EB
c3_at 0xf2e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C02ED
c3_at 0xf2ea, 2, mov ecx, dword [eax] ; VA=004C02EF
c3_at 0xf2ec, 3, call dword [byte ecx + 0x14] ; VA=004C02F1
c3_at 0xf2ef, 2, c3rr 0x84, al, al ; test al, al ; VA=004C02F4
c3_at 0xf2f1, 2, je short 0x4c0309 ; VA=004C02F6
c3_at 0xf2f3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C02F8
c3_at 0xf2f5, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C02FA
c3_at 0xf2f8, 5, call near 0x424ba4 ; VA=004C02FD
c3_at 0xf2fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0302
c3_at 0xf2ff, 5, call near 0x4c0250 ; VA=004C0304
c3_at 0xf304, 1, pop esi ; VA=004C0309
c3_at 0xf305, 1, pop ebx ; VA=004C030A
c3_at 0xf306, 1, ret ; VA=004C030B
c3_at 0xf307, 1, push ebp ; VA=004C030C
c3_at 0xf308, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C030D
c3_at 0xf30a, 3, add esp, strict byte -8 ; VA=004C030F
c3_at 0xf30d, 1, push ebx ; VA=004C0312
c3_at 0xf30e, 1, push esi ; VA=004C0313
c3_at 0xf30f, 3, mov dword [byte ebp - 4], eax ; VA=004C0314
c3_at 0xf312, 5, call near 0x407d4c ; VA=004C0317
c3_at 0xf317, 6, mov eax, dword [dword eax + 0x10] ; VA=004C031C
c3_at 0xf31d, 3, cmp eax, dword [byte ebp - 4] ; VA=004C0322
c3_at 0xf320, 2, je short 0x4c0345 ; VA=004C0325
c3_at 0xf322, 5, call near 0x407d4c ; VA=004C0327
c3_at 0xf327, 6, mov eax, dword [dword eax + 0x10] ; VA=004C032C
c3_at 0xf32d, 3, mov dword [byte ebp - 8], eax ; VA=004C0332
c3_at 0xf330, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=004C0335
c3_at 0xf334, 2, je short 0x4c034a ; VA=004C0339
c3_at 0xf336, 3, mov eax, dword [byte ebp - 8] ; VA=004C033B
c3_at 0xf339, 5, call near 0x4c04c8 ; VA=004C033E
c3_at 0xf33e, 2, jmp short 0x4c034a ; VA=004C0343
c3_at 0xf340, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0345
c3_at 0xf342, 3, mov dword [byte ebp - 8], eax ; VA=004C0347
c3_at 0xf345, 3, mov eax, dword [byte ebp - 4] ; VA=004C034A
c3_at 0xf348, 5, call near 0x4c0464 ; VA=004C034D
c3_at 0xf34d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0352
c3_at 0xf34f, 1, push ebp ; VA=004C0354
c3_at 0xf350, 5, push strict dword 0x4c0449 ; VA=004C0355
c3_at 0xf355, 3, push dword fs:[eax] ; VA=004C035A
c3_at 0xf358, 3, mov dword fs:[eax], esp ; VA=004C035D
c3_at 0xf35b, 3, mov eax, dword [byte ebp - 4] ; VA=004C0360
c3_at 0xf35e, 5, call near 0x4c0564 ; VA=004C0363
c3_at 0xf363, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C0368
c3_at 0xf365, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=004C036A
c3_at 0xf367, 2, je short 0x4c03ac ; VA=004C036C
c3_at 0xf369, 3, mov eax, dword [byte ebp - 4] ; VA=004C036E
c3_at 0xf36c, 3, mov eax, dword [byte eax + 0x30] ; VA=004C0371
c3_at 0xf36f, 3, mov ebx, dword [byte eax + 8] ; VA=004C0374
c3_at 0xf372, 1, dec ebx ; VA=004C0377
c3_at 0xf373, 3, cmp ebx, strict byte 0 ; VA=004C0378
c3_at 0xf376, 2, jl short 0x4c03e1 ; VA=004C037B
c3_at 0xf378, 3, mov eax, dword [byte ebp - 4] ; VA=004C037D
c3_at 0xf37b, 3, mov eax, dword [byte eax + 0x30] ; VA=004C0380
c3_at 0xf37e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0383
c3_at 0xf380, 5, call near 0x424d50 ; VA=004C0385
c3_at 0xf385, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=004C038A
c3_at 0xf387, 3, mov eax, dword [byte esi + 0x30] ; VA=004C038C
c3_at 0xf38a, 5, call near 0x424ba4 ; VA=004C038F
c3_at 0xf38f, 3, mov eax, dword [byte ebp - 4] ; VA=004C0394
c3_at 0xf392, 3, mov eax, dword [byte eax + 0x30] ; VA=004C0397
c3_at 0xf395, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C039A
c3_at 0xf397, 5, call near 0x424d50 ; VA=004C039C
c3_at 0xf39c, 3, mov dword [byte eax + 4], esi ; VA=004C03A1
c3_at 0xf39f, 1, dec ebx ; VA=004C03A4
c3_at 0xf3a0, 3, cmp ebx, strict byte -1 ; VA=004C03A5
c3_at 0xf3a3, 2, jne short 0x4c037d ; VA=004C03A8
c3_at 0xf3a5, 2, jmp short 0x4c03e1 ; VA=004C03AA
c3_at 0xf3a7, 3, mov eax, dword [byte ebp - 4] ; VA=004C03AC
c3_at 0xf3aa, 3, mov eax, dword [byte eax + 0x30] ; VA=004C03AF
c3_at 0xf3ad, 3, mov ebx, dword [byte eax + 8] ; VA=004C03B2
c3_at 0xf3b0, 1, dec ebx ; VA=004C03B5
c3_at 0xf3b1, 3, cmp ebx, strict byte 0 ; VA=004C03B6
c3_at 0xf3b4, 2, jl short 0x4c03e1 ; VA=004C03B9
c3_at 0xf3b6, 3, mov eax, dword [byte ebp - 4] ; VA=004C03BB
c3_at 0xf3b9, 3, mov eax, dword [byte eax + 0x30] ; VA=004C03BE
c3_at 0xf3bc, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C03C1
c3_at 0xf3be, 5, call near 0x424d50 ; VA=004C03C3
c3_at 0xf3c3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C03C8
c3_at 0xf3c5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C03CA
c3_at 0xf3c7, 2, mov edx, dword [eax] ; VA=004C03CC
c3_at 0xf3c9, 3, call dword [byte edx + 8] ; VA=004C03CE
c3_at 0xf3cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C03D1
c3_at 0xf3ce, 3, mov dword [byte esi + 8], eax ; VA=004C03D3
c3_at 0xf3d1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C03D6
c3_at 0xf3d3, 3, mov dword [byte esi + 4], eax ; VA=004C03D8
c3_at 0xf3d6, 1, dec ebx ; VA=004C03DB
c3_at 0xf3d7, 3, cmp ebx, strict byte -1 ; VA=004C03DC
c3_at 0xf3da, 2, jne short 0x4c03bb ; VA=004C03DF
c3_at 0xf3dc, 3, mov eax, dword [byte ebp - 4] ; VA=004C03E1
c3_at 0xf3df, 3, mov eax, dword [byte eax + 0x30] ; VA=004C03E4
c3_at 0xf3e2, 2, mov edx, dword [eax] ; VA=004C03E7
c3_at 0xf3e4, 3, call dword [byte edx + 8] ; VA=004C03E9
c3_at 0xf3e7, 3, mov eax, dword [byte ebp - 4] ; VA=004C03EC
c3_at 0xf3ea, 3, mov eax, dword [byte eax + 0x28] ; VA=004C03EF
c3_at 0xf3ed, 3, mov edx, dword [byte ebp - 4] ; VA=004C03F2
c3_at 0xf3f0, 5, call near 0x4c1e34 ; VA=004C03F5
c3_at 0xf3f5, 3, mov eax, dword [byte ebp - 4] ; VA=004C03FA
c3_at 0xf3f8, 3, mov eax, dword [byte eax + 0x3c] ; VA=004C03FD
c3_at 0xf3fb, 3, mov edx, dword [byte ebp - 4] ; VA=004C0400
c3_at 0xf3fe, 5, call near 0x424eec ; VA=004C0403
c3_at 0xf403, 3, mov eax, dword [byte ebp - 4] ; VA=004C0408
c3_at 0xf406, 5, call near 0x4c0250 ; VA=004C040B
c3_at 0xf40b, 3, mov eax, dword [byte ebp - 4] ; VA=004C0410
c3_at 0xf40e, 3, mov eax, dword [byte eax + 0x3c] ; VA=004C0413
c3_at 0xf411, 2, mov edx, dword [eax] ; VA=004C0416
c3_at 0xf413, 3, call dword [byte edx + 8] ; VA=004C0418
c3_at 0xf416, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C041B
c3_at 0xf418, 3, mov eax, dword [byte ebp - 4] ; VA=004C041D
c3_at 0xf41b, 5, call near 0x4c00e4 ; VA=004C0420
c3_at 0xf420, 3, mov eax, dword [byte ebp - 4] ; VA=004C0425
c3_at 0xf423, 2, mov edx, dword [eax] ; VA=004C0428
c3_at 0xf425, 3, call dword [byte edx + 0x18] ; VA=004C042A
c3_at 0xf428, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C042D
c3_at 0xf42a, 1, pop edx ; VA=004C042F
c3_at 0xf42b, 1, pop ecx ; VA=004C0430
c3_at 0xf42c, 1, pop ecx ; VA=004C0431
c3_at 0xf42d, 3, mov dword fs:[eax], edx ; VA=004C0432
c3_at 0xf430, 5, push strict dword 0x4c0450 ; VA=004C0435
c3_at 0xf435, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=004C043A
c3_at 0xf439, 2, je short 0x4c0448 ; VA=004C043E
c3_at 0xf43b, 3, mov eax, dword [byte ebp - 8] ; VA=004C0440
c3_at 0xf43e, 5, call near 0x4c0464 ; VA=004C0443
c3_at 0xf443, 1, ret ; VA=004C0448
opaque 0xf444, 0xbf849, 0x1b
c3_at 0xf45f, 1, push ebp ; VA=004C0464
c3_at 0xf460, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0465
c3_at 0xf462, 1, push ecx ; VA=004C0467
c3_at 0xf463, 1, push ebx ; VA=004C0468
c3_at 0xf464, 1, push esi ; VA=004C0469
c3_at 0xf465, 1, push edi ; VA=004C046A
c3_at 0xf466, 3, mov dword [byte ebp - 4], eax ; VA=004C046B
c3_at 0xf469, 3, mov eax, dword [byte ebp - 4] ; VA=004C046E
c3_at 0xf46c, 2, mov edx, dword [eax] ; VA=004C0471
c3_at 0xf46e, 3, call dword [byte edx + 0x28] ; VA=004C0473
c3_at 0xf471, 2, c3rr 0x84, al, al ; test al, al ; VA=004C0476
c3_at 0xf473, 2, je short 0x4c04bb ; VA=004C0478
c3_at 0xf475, 3, mov eax, dword [byte ebp - 4] ; VA=004C047A
c3_at 0xf478, 4, cmp dword [byte eax + 0x2c], strict byte 0 ; VA=004C047D
c3_at 0xf47c, 2, jne short 0x4c04bb ; VA=004C0481
c3_at 0xf47e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0483
c3_at 0xf480, 1, push ebp ; VA=004C0485
c3_at 0xf481, 5, push strict dword 0x4c04a3 ; VA=004C0486
c3_at 0xf486, 3, push dword fs:[eax] ; VA=004C048B
c3_at 0xf489, 3, mov dword fs:[eax], esp ; VA=004C048E
c3_at 0xf48c, 3, mov eax, dword [byte ebp - 4] ; VA=004C0491
c3_at 0xf48f, 2, mov edx, dword [eax] ; VA=004C0494
c3_at 0xf491, 3, call dword [byte edx + 0x1c] ; VA=004C0496
c3_at 0xf494, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0499
c3_at 0xf496, 1, pop edx ; VA=004C049B
c3_at 0xf497, 1, pop ecx ; VA=004C049C
c3_at 0xf498, 1, pop ecx ; VA=004C049D
c3_at 0xf499, 3, mov dword fs:[eax], edx ; VA=004C049E
c3_at 0xf49c, 2, jmp short 0x4c04ad ; VA=004C04A1
opaque 0xf49e, 0xbf8a3, 0xa
c3_at 0xf4a8, 5, call near 0x407d4c ; VA=004C04AD
c3_at 0xf4ad, 3, mov edx, dword [byte ebp - 4] ; VA=004C04B2
c3_at 0xf4b0, 6, mov dword [dword eax + 0x10], edx ; VA=004C04B5
c3_at 0xf4b6, 3, mov eax, dword [byte ebp - 4] ; VA=004C04BB
c3_at 0xf4b9, 3, inc dword [byte eax + 0x2c] ; VA=004C04BE
c3_at 0xf4bc, 1, pop edi ; VA=004C04C1
c3_at 0xf4bd, 1, pop esi ; VA=004C04C2
c3_at 0xf4be, 1, pop ebx ; VA=004C04C3
c3_at 0xf4bf, 1, pop ecx ; VA=004C04C4
c3_at 0xf4c0, 1, pop ebp ; VA=004C04C5
c3_at 0xf4c1, 1, ret ; VA=004C04C6
opaque 0xf4c2, 0xbf8c7, 0x1
c3_at 0xf4c3, 1, push ebp ; VA=004C04C8
c3_at 0xf4c4, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C04C9
c3_at 0xf4c6, 2, push strict byte 0 ; VA=004C04CB
c3_at 0xf4c8, 1, push ebx ; VA=004C04CD
c3_at 0xf4c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C04CE
c3_at 0xf4cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C04D0
c3_at 0xf4cd, 1, push ebp ; VA=004C04D2
c3_at 0xf4ce, 5, push strict dword 0x4c0559 ; VA=004C04D3
c3_at 0xf4d3, 3, push dword fs:[eax] ; VA=004C04D8
c3_at 0xf4d6, 3, mov dword fs:[eax], esp ; VA=004C04DB
c3_at 0xf4d9, 5, call near 0x407d4c ; VA=004C04DE
c3_at 0xf4de, 6, cmp ebx, dword [dword eax + 0x10] ; VA=004C04E3
c3_at 0xf4e4, 2, jne short 0x4c0543 ; VA=004C04E9
c3_at 0xf4e6, 4, cmp dword [byte ebx + 0x2c], strict byte 0 ; VA=004C04EB
c3_at 0xf4ea, 2, jle short 0x4c0543 ; VA=004C04EF
c3_at 0xf4ec, 3, dec dword [byte ebx + 0x2c] ; VA=004C04F1
c3_at 0xf4ef, 4, cmp dword [byte ebx + 0x2c], strict byte 0 ; VA=004C04F4
c3_at 0xf4f3, 2, jne short 0x4c0543 ; VA=004C04F8
c3_at 0xf4f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C04FA
c3_at 0xf4f7, 2, mov edx, dword [eax] ; VA=004C04FC
c3_at 0xf4f9, 3, call dword [byte edx + 0x28] ; VA=004C04FE
c3_at 0xf4fc, 2, c3rr 0x84, al, al ; test al, al ; VA=004C0501
c3_at 0xf4fe, 2, jne short 0x4c0526 ; VA=004C0503
c3_at 0xf500, 3, lea edx, [byte ebp - 4] ; VA=004C0505
c3_at 0xf503, 5, mov eax, strict dword 0x4bfa14 ; VA=004C0508
c3_at 0xf508, 5, call near 0x407ae0 ; VA=004C050D
c3_at 0xf50d, 3, mov ecx, dword [byte ebp - 4] ; VA=004C0512
c3_at 0xf510, 2, mov dl, strict byte 1 ; VA=004C0515
c3_at 0xf512, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C0517
c3_at 0xf517, 5, call near 0x410dd4 ; VA=004C051C
c3_at 0xf51c, 5, call near 0x404d54 ; VA=004C0521
c3_at 0xf521, 7, cmp byte [dword 0x8f4d28], strict byte 0 ; VA=004C0526
c3_at 0xf528, 2, jne short 0x4c0536 ; VA=004C052D
c3_at 0xf52a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C052F
c3_at 0xf52c, 2, mov edx, dword [eax] ; VA=004C0531
c3_at 0xf52e, 3, call dword [byte edx + 0x20] ; VA=004C0533
c3_at 0xf531, 5, call near 0x407d4c ; VA=004C0536
c3_at 0xf536, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C053B
c3_at 0xf538, 6, mov dword [dword eax + 0x10], edx ; VA=004C053D
c3_at 0xf53e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0543
c3_at 0xf540, 1, pop edx ; VA=004C0545
c3_at 0xf541, 1, pop ecx ; VA=004C0546
c3_at 0xf542, 1, pop ecx ; VA=004C0547
c3_at 0xf543, 3, mov dword fs:[eax], edx ; VA=004C0548
c3_at 0xf546, 5, push strict dword 0x4c0560 ; VA=004C054B
c3_at 0xf54b, 3, lea eax, [byte ebp - 4] ; VA=004C0550
c3_at 0xf54e, 5, call near 0x405400 ; VA=004C0553
c3_at 0xf553, 1, ret ; VA=004C0558
c3_at 0xf554, 5, jmp near 0x404d1c ; VA=004C0559
c3_at 0xf559, 2, jmp short 0x4c0550 ; VA=004C055E
c3_at 0xf55b, 1, pop ebx ; VA=004C0560
c3_at 0xf55c, 1, pop ecx ; VA=004C0561
c3_at 0xf55d, 1, pop ebp ; VA=004C0562
c3_at 0xf55e, 1, ret ; VA=004C0563
c3_at 0xf55f, 1, push ebx ; VA=004C0564
c3_at 0xf560, 1, push esi ; VA=004C0565
c3_at 0xf561, 1, push edi ; VA=004C0566
c3_at 0xf562, 1, push ebp ; VA=004C0567
c3_at 0xf563, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0568
c3_at 0xf565, 2, c3rr 0x33, ebp, ebp ; xor ebp, ebp ; VA=004C056A
c3_at 0xf567, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C056C
c3_at 0xf56a, 3, mov edi, dword [byte eax + 8] ; VA=004C056F
c3_at 0xf56d, 1, dec edi ; VA=004C0572
c3_at 0xf56e, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=004C0573
c3_at 0xf570, 2, jl short 0x4c059a ; VA=004C0575
c3_at 0xf572, 1, inc edi ; VA=004C0577
c3_at 0xf573, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=004C0578
c3_at 0xf575, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C057A
c3_at 0xf577, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C057C
c3_at 0xf57a, 5, call near 0x424d50 ; VA=004C057F
c3_at 0xf57f, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=004C0584
c3_at 0xf581, 2, je short 0x4c0596 ; VA=004C0586
c3_at 0xf583, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C0588
c3_at 0xf585, 3, mov eax, dword [byte ebx + 0x3c] ; VA=004C058A
c3_at 0xf588, 5, call near 0x424d50 ; VA=004C058D
c3_at 0xf58d, 2, c3rr 0x8b, ebp, eax ; mov ebp, eax ; VA=004C0592
c3_at 0xf58f, 2, jmp short 0x4c059a ; VA=004C0594
c3_at 0xf591, 1, inc esi ; VA=004C0596
c3_at 0xf592, 1, dec edi ; VA=004C0597
c3_at 0xf593, 2, jne short 0x4c057a ; VA=004C0598
c3_at 0xf595, 2, c3rr 0x8b, eax, ebp ; mov eax, ebp ; VA=004C059A
c3_at 0xf597, 1, pop ebp ; VA=004C059C
c3_at 0xf598, 1, pop edi ; VA=004C059D
c3_at 0xf599, 1, pop esi ; VA=004C059E
c3_at 0xf59a, 1, pop ebx ; VA=004C059F
c3_at 0xf59b, 1, ret ; VA=004C05A0
    D7_linker_align 3
c3_at 0xf59f, 1, push ebx ; VA=004C05A4
c3_at 0xf5a0, 1, push esi ; VA=004C05A5
c3_at 0xf5a1, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=004C05A6
c3_at 0xf5a3, 2, je short 0x4c05b2 ; VA=004C05A8
c3_at 0xf5a5, 3, add esp, strict byte -0x10 ; VA=004C05AA
c3_at 0xf5a8, 5, call near 0x4048ec ; VA=004C05AD
c3_at 0xf5ad, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004C05B2
c3_at 0xf5af, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C05B4
c3_at 0xf5b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C05B6
c3_at 0xf5b3, 3, mov dword [byte esi + 8], eax ; VA=004C05B8
c3_at 0xf5b6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C05BB
c3_at 0xf5b8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C05BD
c3_at 0xf5ba, 5, call near 0x404544 ; VA=004C05BF
c3_at 0xf5bf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C05C4
c3_at 0xf5c1, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004C05C6
c3_at 0xf5c3, 2, je short 0x4c05d9 ; VA=004C05C8
c3_at 0xf5c5, 5, call near 0x404944 ; VA=004C05CA
c3_at 0xf5ca, 7, pop dword fs:[dword 0] ; VA=004C05CF
c3_at 0xf5d1, 3, add esp, strict byte 0xc ; VA=004C05D6
c3_at 0xf5d4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C05D9
c3_at 0xf5d6, 1, pop esi ; VA=004C05DB
c3_at 0xf5d7, 1, pop ebx ; VA=004C05DC
c3_at 0xf5d8, 1, ret ; VA=004C05DD
    D7_linker_align 2
c3_at 0xf5db, 1, push ebp ; VA=004C05E0
c3_at 0xf5dc, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C05E1
c3_at 0xf5de, 1, push ecx ; VA=004C05E3
c3_at 0xf5df, 1, push ebx ; VA=004C05E4
c3_at 0xf5e0, 1, push esi ; VA=004C05E5
c3_at 0xf5e1, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=004C05E6
c3_at 0xf5e3, 2, je short 0x4c05f2 ; VA=004C05E8
c3_at 0xf5e5, 3, add esp, strict byte -0x10 ; VA=004C05EA
c3_at 0xf5e8, 5, call near 0x4048ec ; VA=004C05ED
c3_at 0xf5ed, 2, c3rr 0x8b, ebx, ecx ; mov ebx, ecx ; VA=004C05F2
c3_at 0xf5ef, 3, mov byte [byte ebp - 1], dl ; VA=004C05F4
c3_at 0xf5f2, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C05F7
c3_at 0xf5f4, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C05F9
c3_at 0xf5f6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C05FB
c3_at 0xf5f8, 2, mov ecx, dword [eax] ; VA=004C05FD
c3_at 0xf5fa, 3, call dword [byte ecx + 0xc] ; VA=004C05FF
c3_at 0xf5fd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0602
c3_at 0xf5ff, 5, call near 0x4c06c0 ; VA=004C0604
c3_at 0xf604, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004C0609
c3_at 0xf606, 2, je short 0x4c0629 ; VA=004C060B
c3_at 0xf608, 4, cmp dword [byte esi + 8], strict byte 0 ; VA=004C060D
c3_at 0xf60c, 2, jne short 0x4c0629 ; VA=004C0611
c3_at 0xf60e, 5, mov ecx, strict dword 0x4c0650 ; VA=004C0613
c3_at 0xf613, 2, mov dl, strict byte 1 ; VA=004C0618
c3_at 0xf615, 5, mov eax, dword [dword 0x4bf8c4] ; VA=004C061A
c3_at 0xf61a, 5, call near 0x410dd4 ; VA=004C061F
c3_at 0xf61f, 5, call near 0x404d54 ; VA=004C0624
c3_at 0xf624, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0629
c3_at 0xf626, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=004C062B
c3_at 0xf62a, 2, je short 0x4c0640 ; VA=004C062F
c3_at 0xf62c, 5, call near 0x404944 ; VA=004C0631
c3_at 0xf631, 7, pop dword fs:[dword 0] ; VA=004C0636
c3_at 0xf638, 3, add esp, strict byte 0xc ; VA=004C063D
c3_at 0xf63b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0640
c3_at 0xf63d, 1, pop esi ; VA=004C0642
c3_at 0xf63e, 1, pop ebx ; VA=004C0643
c3_at 0xf63f, 1, pop ecx ; VA=004C0644
c3_at 0xf640, 1, pop ebp ; VA=004C0645
c3_at 0xf641, 1, ret ; VA=004C0646
opaque 0xf642, 0xbfa47, 0x1
; Pascal string operand C3GLContext.TGLContextHandle.CreateAndAllocate[52], VA 004C0648..004C0667
    dd -1, 22
    db `Auto-allocation failed`
    db 0
opaque 0xf662, 0xbfa67, 0x2d
c3_at 0xf68f, 1, push ebx ; VA=004C0694
c3_at 0xf690, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0695
c3_at 0xf692, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0697
c3_at 0xf694, 2, mov edx, dword [eax] ; VA=004C0699
c3_at 0xf696, 3, call dword [byte edx + 4] ; VA=004C069B
c3_at 0xf699, 3, mov dword [byte ebx + 8], eax ; VA=004C069E
c3_at 0xf69c, 1, pop ebx ; VA=004C06A1
c3_at 0xf69d, 1, ret ; VA=004C06A2
    D7_linker_align 1
c3_at 0xf69f, 1, push ebx ; VA=004C06A4
c3_at 0xf6a0, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C06A5
c3_at 0xf6a2, 4, cmp dword [byte ebx + 8], strict byte 0 ; VA=004C06A7
c3_at 0xf6a6, 2, je short 0x4c06be ; VA=004C06AB
c3_at 0xf6a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C06AD
c3_at 0xf6aa, 2, mov edx, dword [eax] ; VA=004C06AF
c3_at 0xf6ac, 3, call dword [byte edx + 8] ; VA=004C06B1
c3_at 0xf6af, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C06B4
c3_at 0xf6b1, 3, mov dword [byte ebx + 8], eax ; VA=004C06B6
c3_at 0xf6b4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C06B9
c3_at 0xf6b6, 3, mov dword [byte ebx + 4], eax ; VA=004C06BB
c3_at 0xf6b9, 1, pop ebx ; VA=004C06BE
c3_at 0xf6ba, 1, ret ; VA=004C06BF
c3_at 0xf6bb, 1, push ebx ; VA=004C06C0
c3_at 0xf6bc, 1, push esi ; VA=004C06C1
c3_at 0xf6bd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C06C2
c3_at 0xf6bf, 4, cmp dword [byte ebx + 8], strict byte 0 ; VA=004C06C4
c3_at 0xf6c3, 2, jne short 0x4c070b ; VA=004C06C8
c3_at 0xf6c5, 5, call near 0x407d4c ; VA=004C06CA
c3_at 0xf6ca, 7, cmp dword [dword eax + 0x10], strict byte 0 ; VA=004C06CF
c3_at 0xf6d1, 2, je short 0x4c070b ; VA=004C06D6
c3_at 0xf6d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C06D8
c3_at 0xf6d5, 2, mov edx, dword [eax] ; VA=004C06DA
c3_at 0xf6d7, 3, call dword [byte edx + 4] ; VA=004C06DC
c3_at 0xf6da, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C06DF
c3_at 0xf6dc, 3, mov dword [byte ebx + 8], esi ; VA=004C06E1
c3_at 0xf6df, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=004C06E4
c3_at 0xf6e1, 2, je short 0x4c070b ; VA=004C06E6
c3_at 0xf6e3, 5, call near 0x407d4c ; VA=004C06E8
c3_at 0xf6e8, 6, mov eax, dword [dword eax + 0x10] ; VA=004C06ED
c3_at 0xf6ee, 3, mov dword [byte ebx + 4], eax ; VA=004C06F3
c3_at 0xf6f1, 5, call near 0x407d4c ; VA=004C06F6
c3_at 0xf6f6, 6, mov eax, dword [dword eax + 0x10] ; VA=004C06FB
c3_at 0xf6fc, 3, mov eax, dword [byte eax + 0x30] ; VA=004C0701
c3_at 0xf6ff, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C0704
c3_at 0xf701, 5, call near 0x424ba4 ; VA=004C0706
c3_at 0xf706, 1, pop esi ; VA=004C070B
c3_at 0xf707, 1, pop ebx ; VA=004C070C
c3_at 0xf708, 1, ret ; VA=004C070D
opaque 0xf709, 0xbfb0e, 0x2
c3_at 0xf70b, 1, push ebp ; VA=004C0710
c3_at 0xf70c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0711
c3_at 0xf70e, 3, add esp, strict byte -0xc ; VA=004C0713
c3_at 0xf711, 3, mov dword [byte ebp - 4], eax ; VA=004C0716
c3_at 0xf714, 3, mov eax, dword [byte ebp - 4] ; VA=004C0719
c3_at 0xf717, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=004C071C
c3_at 0xf71b, 6, je near 0x4c0800 ; VA=004C0720
c3_at 0xf721, 3, mov eax, dword [byte ebp - 4] ; VA=004C0726
c3_at 0xf724, 3, mov eax, dword [byte eax + 4] ; VA=004C0729
c3_at 0xf727, 3, mov eax, dword [byte eax + 0x30] ; VA=004C072C
c3_at 0xf72a, 3, mov edx, dword [byte ebp - 4] ; VA=004C072F
c3_at 0xf72d, 5, call near 0x424eec ; VA=004C0732
c3_at 0xf732, 5, call near 0x407d4c ; VA=004C0737
c3_at 0xf737, 6, mov eax, dword [dword eax + 0x10] ; VA=004C073C
c3_at 0xf73d, 3, mov edx, dword [byte ebp - 4] ; VA=004C0742
c3_at 0xf740, 3, cmp eax, dword [byte edx + 4] ; VA=004C0745
c3_at 0xf743, 2, je short 0x4c0775 ; VA=004C0748
c3_at 0xf745, 5, call near 0x407d4c ; VA=004C074A
c3_at 0xf74a, 7, cmp dword [dword eax + 0x10], strict byte 0 ; VA=004C074F
c3_at 0xf751, 2, je short 0x4c077f ; VA=004C0756
c3_at 0xf753, 5, call near 0x407d4c ; VA=004C0758
c3_at 0xf758, 6, mov eax, dword [dword eax + 0x10] ; VA=004C075D
c3_at 0xf75e, 3, mov eax, dword [byte eax + 0x3c] ; VA=004C0763
c3_at 0xf761, 3, mov edx, dword [byte ebp - 4] ; VA=004C0766
c3_at 0xf764, 3, mov edx, dword [byte edx + 4] ; VA=004C0769
c3_at 0xf767, 5, call near 0x424dac ; VA=004C076C
c3_at 0xf76c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C0771
c3_at 0xf76e, 2, jl short 0x4c077f ; VA=004C0773
c3_at 0xf770, 3, mov eax, dword [byte ebp - 4] ; VA=004C0775
c3_at 0xf773, 2, mov edx, dword [eax] ; VA=004C0778
c3_at 0xf775, 3, call dword [byte edx + 8] ; VA=004C077A
c3_at 0xf778, 2, jmp short 0x4c07f0 ; VA=004C077D
c3_at 0xf77a, 5, call near 0x407d4c ; VA=004C077F
c3_at 0xf77f, 6, mov eax, dword [dword eax + 0x10] ; VA=004C0784
c3_at 0xf785, 3, mov dword [byte ebp - 8], eax ; VA=004C078A
c3_at 0xf788, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=004C078D
c3_at 0xf78c, 2, je short 0x4c079b ; VA=004C0791
c3_at 0xf78e, 3, mov eax, dword [byte ebp - 8] ; VA=004C0793
c3_at 0xf791, 5, call near 0x4c04c8 ; VA=004C0796
c3_at 0xf796, 3, mov eax, dword [byte ebp - 4] ; VA=004C079B
c3_at 0xf799, 3, mov eax, dword [byte eax + 4] ; VA=004C079E
c3_at 0xf79c, 5, call near 0x4c0464 ; VA=004C07A1
c3_at 0xf7a1, 3, mov eax, dword [byte ebp - 4] ; VA=004C07A6
c3_at 0xf7a4, 3, mov eax, dword [byte eax + 4] ; VA=004C07A9
c3_at 0xf7a7, 3, mov dword [byte ebp - 0xc], eax ; VA=004C07AC
c3_at 0xf7aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C07AF
c3_at 0xf7ac, 1, push ebp ; VA=004C07B1
c3_at 0xf7ad, 5, push strict dword 0x4c07e9 ; VA=004C07B2
c3_at 0xf7b2, 3, push dword fs:[eax] ; VA=004C07B7
c3_at 0xf7b5, 3, mov dword fs:[eax], esp ; VA=004C07BA
c3_at 0xf7b8, 3, mov eax, dword [byte ebp - 4] ; VA=004C07BD
c3_at 0xf7bb, 2, mov edx, dword [eax] ; VA=004C07C0
c3_at 0xf7bd, 3, call dword [byte edx + 8] ; VA=004C07C2
c3_at 0xf7c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C07C5
c3_at 0xf7c2, 1, pop edx ; VA=004C07C7
c3_at 0xf7c3, 1, pop ecx ; VA=004C07C8
c3_at 0xf7c4, 1, pop ecx ; VA=004C07C9
c3_at 0xf7c5, 3, mov dword fs:[eax], edx ; VA=004C07CA
c3_at 0xf7c8, 5, push strict dword 0x4c07f0 ; VA=004C07CD
c3_at 0xf7cd, 3, mov eax, dword [byte ebp - 0xc] ; VA=004C07D2
c3_at 0xf7d0, 5, call near 0x4c04c8 ; VA=004C07D5
c3_at 0xf7d5, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=004C07DA
c3_at 0xf7d9, 2, je short 0x4c07e8 ; VA=004C07DE
c3_at 0xf7db, 3, mov eax, dword [byte ebp - 8] ; VA=004C07E0
c3_at 0xf7de, 5, call near 0x4c0464 ; VA=004C07E3
c3_at 0xf7e3, 1, ret ; VA=004C07E8
opaque 0xf7e4, 0xbfbe9, 0x7
c3_at 0xf7eb, 3, mov eax, dword [byte ebp - 4] ; VA=004C07F0
c3_at 0xf7ee, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C07F3
c3_at 0xf7f0, 3, mov dword [byte eax + 8], edx ; VA=004C07F5
c3_at 0xf7f3, 3, mov eax, dword [byte ebp - 4] ; VA=004C07F8
c3_at 0xf7f6, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C07FB
c3_at 0xf7f8, 3, mov dword [byte eax + 4], edx ; VA=004C07FD
c3_at 0xf7fb, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=004C0800
c3_at 0xf7fd, 1, pop ebp ; VA=004C0802
c3_at 0xf7fe, 1, ret ; VA=004C0803
c3_at 0xf7ff, 2, mov al, strict byte 1 ; VA=004C0804
c3_at 0xf801, 1, ret ; VA=004C0806
opaque 0xf802, 0xbfc07, 0x21
c3_at 0xf823, 1, push ebx ; VA=004C0828
c3_at 0xf824, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0829
c3_at 0xf826, 5, call near 0x4b03b8 ; VA=004C082B
c3_at 0xf82b, 5, cmp word [byte ebx + 0x1a], strict byte 0 ; VA=004C0830
c3_at 0xf830, 2, je short 0x4c0842 ; VA=004C0835
c3_at 0xf832, 3, lea ecx, [byte ebx + 8] ; VA=004C0837
c3_at 0xf835, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=004C083A
c3_at 0xf837, 3, mov eax, dword [byte ebx + 0x1c] ; VA=004C083C
c3_at 0xf83a, 3, call dword [byte ebx + 0x18] ; VA=004C083F
c3_at 0xf83d, 5, call near 0x4b0304 ; VA=004C0842
c3_at 0xf842, 1, pop ebx ; VA=004C0847
c3_at 0xf843, 1, ret ; VA=004C0848
    D7_linker_align 3
c3_at 0xf847, 2, push strict byte 1 ; VA=004C084C
c3_at 0xf849, 5, call near 0x4afd0c ; VA=004C084E
c3_at 0xf84e, 1, ret ; VA=004C0853
c3_at 0xf84f, 1, push ebx ; VA=004C0854
c3_at 0xf850, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0855
c3_at 0xf852, 5, call near 0x4b03b8 ; VA=004C0857
c3_at 0xf857, 2, push strict byte 1 ; VA=004C085C
c3_at 0xf859, 3, mov eax, dword [byte ebx + 8] ; VA=004C085E
c3_at 0xf85c, 1, push eax ; VA=004C0861
c3_at 0xf85d, 5, call near 0x4afcbc ; VA=004C0862
c3_at 0xf862, 5, call near 0x4b0304 ; VA=004C0867
c3_at 0xf867, 1, pop ebx ; VA=004C086C
c3_at 0xf868, 1, ret ; VA=004C086D
    D7_linker_align 2
c3_at 0xf86b, 1, push ecx ; VA=004C0870
c3_at 0xf86c, 1, push esp ; VA=004C0871
c3_at 0xf86d, 2, push strict byte 1 ; VA=004C0872
c3_at 0xf86f, 5, call near 0x4afba4 ; VA=004C0874
c3_at 0xf874, 3, mov eax, dword [esp] ; VA=004C0879
c3_at 0xf877, 1, pop edx ; VA=004C087C
c3_at 0xf878, 1, ret ; VA=004C087D
    D7_linker_align 2
c3_at 0xf87b, 1, push ebx ; VA=004C0880
c3_at 0xf87c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0881
c3_at 0xf87e, 5, call near 0x4afbb4 ; VA=004C0883
c3_at 0xf883, 3, lea eax, [byte ebx + 8] ; VA=004C0888
c3_at 0xf886, 1, push eax ; VA=004C088B
c3_at 0xf887, 2, push strict byte 1 ; VA=004C088C
c3_at 0xf889, 5, call near 0x4afb54 ; VA=004C088E
c3_at 0xf88e, 5, call near 0x4b0304 ; VA=004C0893
c3_at 0xf893, 1, pop ebx ; VA=004C0898
c3_at 0xf894, 1, ret ; VA=004C0899
opaque 0xf895, 0xbfc9a, 0x2
c3_at 0xf897, 1, push ecx ; VA=004C089C
c3_at 0xf898, 1, push esp ; VA=004C089D
c3_at 0xf899, 2, push strict byte 1 ; VA=004C089E
c3_at 0xf89b, 5, mov eax, dword [dword 0x8fbed8] ; VA=004C08A0
c3_at 0xf8a0, 2, mov eax, dword [eax] ; VA=004C08A5
c3_at 0xf8a2, 2, call eax ; VA=004C08A7
c3_at 0xf8a4, 3, mov eax, dword [esp] ; VA=004C08A9
c3_at 0xf8a7, 1, pop edx ; VA=004C08AC
c3_at 0xf8a8, 1, ret ; VA=004C08AD
opaque 0xf8a9, 0xbfcae, 0x2
c3_at 0xf8ab, 1, push ebx ; VA=004C08B0
c3_at 0xf8ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C08B1
c3_at 0xf8ae, 5, call near 0x4afbb4 ; VA=004C08B3
c3_at 0xf8b3, 3, lea eax, [byte ebx + 8] ; VA=004C08B8
c3_at 0xf8b6, 1, push eax ; VA=004C08BB
c3_at 0xf8b7, 2, push strict byte 1 ; VA=004C08BC
c3_at 0xf8b9, 5, mov eax, dword [dword 0x8fc21c] ; VA=004C08BE
c3_at 0xf8be, 2, mov eax, dword [eax] ; VA=004C08C3
c3_at 0xf8c0, 2, call eax ; VA=004C08C5
c3_at 0xf8c2, 5, call near 0x4b0304 ; VA=004C08C7
c3_at 0xf8c7, 1, pop ebx ; VA=004C08CC
c3_at 0xf8c8, 1, ret ; VA=004C08CD
opaque 0xf8c9, 0xbfcce, 0x2
c3_at 0xf8cb, 1, push ebx ; VA=004C08D0
c3_at 0xf8cc, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C08D1
c3_at 0xf8ce, 3, mov eax, dword [byte ebx + 8] ; VA=004C08D3
c3_at 0xf8d1, 1, push eax ; VA=004C08D6
c3_at 0xf8d2, 5, push strict dword 0x8914 ; VA=004C08D7
c3_at 0xf8d7, 5, mov eax, dword [dword 0x8fbe98] ; VA=004C08DC
c3_at 0xf8dc, 2, mov eax, dword [eax] ; VA=004C08E1
c3_at 0xf8de, 2, call eax ; VA=004C08E3
c3_at 0xf8e0, 4, mov byte [byte ebx + 0xc], strict byte 1 ; VA=004C08E5
c3_at 0xf8e4, 1, pop ebx ; VA=004C08E9
c3_at 0xf8e5, 1, ret ; VA=004C08EA
    D7_linker_align 1
c3_at 0xf8e7, 4, mov byte [byte eax + 0xc], strict byte 0 ; VA=004C08EC
c3_at 0xf8eb, 5, push strict dword 0x8914 ; VA=004C08F0
c3_at 0xf8f0, 5, mov eax, dword [dword 0x8fbbf8] ; VA=004C08F5
c3_at 0xf8f5, 2, mov eax, dword [eax] ; VA=004C08FA
c3_at 0xf8f7, 2, call eax ; VA=004C08FC
c3_at 0xf8f9, 1, ret ; VA=004C08FE
    D7_linker_align 1
c3_at 0xf8fb, 1, push ecx ; VA=004C0900
c3_at 0xf8fc, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C0901
c3_at 0xf8fe, 3, mov dword [esp], edx ; VA=004C0903
c3_at 0xf901, 1, push esp ; VA=004C0906
c3_at 0xf902, 5, push strict dword 0x8866 ; VA=004C0907
c3_at 0xf907, 3, mov eax, dword [byte eax + 8] ; VA=004C090C
c3_at 0xf90a, 1, push eax ; VA=004C090F
c3_at 0xf90b, 5, mov eax, dword [dword 0x8fc95c] ; VA=004C0910
c3_at 0xf910, 2, mov eax, dword [eax] ; VA=004C0915
c3_at 0xf912, 2, call eax ; VA=004C0917
c3_at 0xf914, 3, mov eax, dword [esp] ; VA=004C0919
c3_at 0xf917, 1, pop edx ; VA=004C091C
c3_at 0xf918, 1, ret ; VA=004C091D
    D7_linker_align 2
c3_at 0xf91b, 1, push ebx ; VA=004C0920
c3_at 0xf91c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0921
c3_at 0xf91e, 5, call near 0x4b03b8 ; VA=004C0923
c3_at 0xf923, 3, mov eax, dword [byte ebx + 8] ; VA=004C0928
c3_at 0xf926, 1, push eax ; VA=004C092B
c3_at 0xf927, 5, mov eax, dword [dword 0x8fc55c] ; VA=004C092C
c3_at 0xf92c, 2, mov eax, dword [eax] ; VA=004C0931
c3_at 0xf92e, 2, call eax ; VA=004C0933
c3_at 0xf930, 5, call near 0x4b0304 ; VA=004C0935
c3_at 0xf935, 1, pop ebx ; VA=004C093A
c3_at 0xf936, 1, ret ; VA=004C093B
c3_at 0xf937, 1, push ebx ; VA=004C093C
c3_at 0xf938, 1, push esi ; VA=004C093D
c3_at 0xf939, 1, push ecx ; VA=004C093E
c3_at 0xf93a, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C093F
c3_at 0xf93c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0941
c3_at 0xf93e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0943
c3_at 0xf940, 3, mov dword [esp], eax ; VA=004C0945
c3_at 0xf943, 1, push esp ; VA=004C0948
c3_at 0xf944, 5, push strict dword 0x8b84 ; VA=004C0949
c3_at 0xf949, 3, mov eax, dword [byte ebx + 8] ; VA=004C094E
c3_at 0xf94c, 1, push eax ; VA=004C0951
c3_at 0xf94d, 5, mov eax, dword [dword 0x8fcd64] ; VA=004C0952
c3_at 0xf952, 2, mov eax, dword [eax] ; VA=004C0957
c3_at 0xf954, 2, call eax ; VA=004C0959
c3_at 0xf956, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C095B
c3_at 0xf958, 3, mov edx, dword [esp] ; VA=004C095D
c3_at 0xf95b, 5, call near 0x405a4c ; VA=004C0960
c3_at 0xf960, 4, cmp dword [esp], strict byte 0 ; VA=004C0965
c3_at 0xf964, 2, jle short 0x4c0994 ; VA=004C0969
c3_at 0xf966, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C096B
c3_at 0xf968, 5, call near 0x405918 ; VA=004C096D
c3_at 0xf96d, 1, push eax ; VA=004C0972
c3_at 0xf96e, 4, lea eax, [byte esp + 4] ; VA=004C0973
c3_at 0xf972, 1, push eax ; VA=004C0977
c3_at 0xf973, 4, mov eax, dword [byte esp + 8] ; VA=004C0978
c3_at 0xf977, 1, push eax ; VA=004C097C
c3_at 0xf978, 3, mov eax, dword [byte ebx + 8] ; VA=004C097D
c3_at 0xf97b, 1, push eax ; VA=004C0980
c3_at 0xf97c, 5, mov eax, dword [dword 0x8fc2fc] ; VA=004C0981
c3_at 0xf981, 2, mov eax, dword [eax] ; VA=004C0986
c3_at 0xf983, 2, call eax ; VA=004C0988
c3_at 0xf985, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C098A
c3_at 0xf987, 3, mov edx, dword [esp] ; VA=004C098C
c3_at 0xf98a, 5, call near 0x405a4c ; VA=004C098F
c3_at 0xf98f, 1, pop edx ; VA=004C0994
c3_at 0xf990, 1, pop esi ; VA=004C0995
c3_at 0xf991, 1, pop ebx ; VA=004C0996
c3_at 0xf992, 1, ret ; VA=004C0997
c3_at 0xf993, 3, mov eax, dword [byte eax + 0xc] ; VA=004C0998
c3_at 0xf996, 1, push eax ; VA=004C099B
c3_at 0xf997, 5, mov eax, dword [dword 0x8fbbbc] ; VA=004C099C
c3_at 0xf99c, 2, mov eax, dword [eax] ; VA=004C09A1
c3_at 0xf99e, 2, call eax ; VA=004C09A3
c3_at 0xf9a0, 1, ret ; VA=004C09A5
    D7_linker_align 2
c3_at 0xf9a3, 1, push ebx ; VA=004C09A8
c3_at 0xf9a4, 1, push esi ; VA=004C09A9
c3_at 0xf9a5, 1, push ecx ; VA=004C09AA
c3_at 0xf9a6, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C09AB
c3_at 0xf9a8, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C09AD
c3_at 0xf9aa, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C09AF
c3_at 0xf9ac, 5, call near 0x4058c0 ; VA=004C09B1
c3_at 0xf9b1, 3, mov dword [esp], eax ; VA=004C09B6
c3_at 0xf9b4, 2, push strict byte 0 ; VA=004C09B9
c3_at 0xf9b6, 4, lea eax, [byte esp + 4] ; VA=004C09BB
c3_at 0xf9ba, 1, push eax ; VA=004C09BF
c3_at 0xf9bb, 2, push strict byte 1 ; VA=004C09C0
c3_at 0xf9bd, 3, mov eax, dword [byte ebx + 8] ; VA=004C09C2
c3_at 0xf9c0, 1, push eax ; VA=004C09C5
c3_at 0xf9c1, 5, mov eax, dword [dword 0x8fbd44] ; VA=004C09C6
c3_at 0xf9c6, 2, mov eax, dword [eax] ; VA=004C09CB
c3_at 0xf9c8, 2, call eax ; VA=004C09CD
c3_at 0xf9ca, 1, pop edx ; VA=004C09CF
c3_at 0xf9cb, 1, pop esi ; VA=004C09D0
c3_at 0xf9cc, 1, pop ebx ; VA=004C09D1
c3_at 0xf9cd, 1, ret ; VA=004C09D2
    D7_linker_align 1
c3_at 0xf9cf, 1, push ebx ; VA=004C09D4
c3_at 0xf9d0, 1, push ecx ; VA=004C09D5
c3_at 0xf9d1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C09D6
c3_at 0xf9d3, 3, mov eax, dword [byte ebx + 8] ; VA=004C09D8
c3_at 0xf9d6, 1, push eax ; VA=004C09DB
c3_at 0xf9d7, 5, mov eax, dword [dword 0x8fc04c] ; VA=004C09DC
c3_at 0xf9dc, 2, mov eax, dword [eax] ; VA=004C09E1
c3_at 0xf9de, 2, call eax ; VA=004C09E3
c3_at 0xf9e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C09E5
c3_at 0xf9e2, 3, mov dword [esp], eax ; VA=004C09E7
c3_at 0xf9e5, 1, push esp ; VA=004C09EA
c3_at 0xf9e6, 5, push strict dword 0x8b81 ; VA=004C09EB
c3_at 0xf9eb, 3, mov eax, dword [byte ebx + 8] ; VA=004C09F0
c3_at 0xf9ee, 1, push eax ; VA=004C09F3
c3_at 0xf9ef, 5, mov eax, dword [dword 0x8fcd64] ; VA=004C09F4
c3_at 0xf9f4, 2, mov eax, dword [eax] ; VA=004C09F9
c3_at 0xf9f6, 2, call eax ; VA=004C09FB
c3_at 0xf9f8, 4, cmp dword [esp], strict byte 0 ; VA=004C09FD
c3_at 0xf9fc, 3, setne al ; VA=004C0A01
c3_at 0xf9ff, 1, pop edx ; VA=004C0A04
c3_at 0xfa00, 1, pop ebx ; VA=004C0A05
c3_at 0xfa01, 1, ret ; VA=004C0A06
    D7_linker_align 1
c3_at 0xfa03, 1, push ebx ; VA=004C0A08
c3_at 0xfa04, 1, push esi ; VA=004C0A09
c3_at 0xfa05, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=004C0A0A
c3_at 0xfa07, 2, je short 0x4c0a16 ; VA=004C0A0C
c3_at 0xfa09, 3, add esp, strict byte -0x10 ; VA=004C0A0E
c3_at 0xfa0c, 5, call near 0x4048ec ; VA=004C0A11
c3_at 0xfa11, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004C0A16
c3_at 0xfa13, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C0A18
c3_at 0xfa15, 7, mov dword [byte esi + 0xc], strict dword 0x8b31 ; VA=004C0A1A
c3_at 0xfa1c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C0A21
c3_at 0xfa1e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A23
c3_at 0xfa20, 5, call near 0x4c05a4 ; VA=004C0A25
c3_at 0xfa25, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A2A
c3_at 0xfa27, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004C0A2C
c3_at 0xfa29, 2, je short 0x4c0a3f ; VA=004C0A2E
c3_at 0xfa2b, 5, call near 0x404944 ; VA=004C0A30
c3_at 0xfa30, 7, pop dword fs:[dword 0] ; VA=004C0A35
c3_at 0xfa37, 3, add esp, strict byte 0xc ; VA=004C0A3C
c3_at 0xfa3a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A3F
c3_at 0xfa3c, 1, pop esi ; VA=004C0A41
c3_at 0xfa3d, 1, pop ebx ; VA=004C0A42
c3_at 0xfa3e, 1, ret ; VA=004C0A43
c3_at 0xfa3f, 1, push ebx ; VA=004C0A44
c3_at 0xfa40, 1, push esi ; VA=004C0A45
c3_at 0xfa41, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=004C0A46
c3_at 0xfa43, 2, je short 0x4c0a52 ; VA=004C0A48
c3_at 0xfa45, 3, add esp, strict byte -0x10 ; VA=004C0A4A
c3_at 0xfa48, 5, call near 0x4048ec ; VA=004C0A4D
c3_at 0xfa4d, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=004C0A52
c3_at 0xfa4f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=004C0A54
c3_at 0xfa51, 7, mov dword [byte esi + 0xc], strict dword 0x8b30 ; VA=004C0A56
c3_at 0xfa58, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=004C0A5D
c3_at 0xfa5a, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A5F
c3_at 0xfa5c, 5, call near 0x4c05a4 ; VA=004C0A61
c3_at 0xfa61, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A66
c3_at 0xfa63, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=004C0A68
c3_at 0xfa65, 2, je short 0x4c0a7b ; VA=004C0A6A
c3_at 0xfa67, 5, call near 0x404944 ; VA=004C0A6C
c3_at 0xfa6c, 7, pop dword fs:[dword 0] ; VA=004C0A71
c3_at 0xfa73, 3, add esp, strict byte 0xc ; VA=004C0A78
c3_at 0xfa76, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0A7B
c3_at 0xfa78, 1, pop esi ; VA=004C0A7D
c3_at 0xfa79, 1, pop ebx ; VA=004C0A7E
c3_at 0xfa7a, 1, ret ; VA=004C0A7F
c3_at 0xfa7b, 5, mov eax, dword [dword 0x8fbfd4] ; VA=004C0A80
c3_at 0xfa80, 2, mov eax, dword [eax] ; VA=004C0A85
c3_at 0xfa82, 2, call eax ; VA=004C0A87
c3_at 0xfa84, 1, ret ; VA=004C0A89
opaque 0xfa85, 0xbfe8a, 0x212
c3_at 0xfc97, 1, push ebp ; VA=004C0C9C
c3_at 0xfc98, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0C9D
c3_at 0xfc9a, 6, add esp, strict dword 0xfffffee0 ; VA=004C0C9F
c3_at 0xfca0, 1, push ebx ; VA=004C0CA5
c3_at 0xfca1, 1, push esi ; VA=004C0CA6
c3_at 0xfca2, 1, push edi ; VA=004C0CA7
c3_at 0xfca3, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=004C0CA8
c3_at 0xfca5, 6, mov dword [dword ebp - 0x118], ebx ; VA=004C0CAA
c3_at 0xfcab, 6, mov dword [dword ebp - 0x11c], ebx ; VA=004C0CB0
c3_at 0xfcb1, 6, mov dword [dword ebp - 0x120], ebx ; VA=004C0CB6
c3_at 0xfcb7, 6, mov dword [dword ebp - 0x110], ebx ; VA=004C0CBC
c3_at 0xfcbd, 6, mov dword [dword ebp - 0x114], ebx ; VA=004C0CC2
c3_at 0xfcc3, 3, mov dword [byte ebp - 8], ebx ; VA=004C0CC8
c3_at 0xfcc6, 3, mov dword [byte ebp - 0xc], ebx ; VA=004C0CCB
c3_at 0xfcc9, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=004C0CCE
c3_at 0xfccb, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0CD0
c3_at 0xfccd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0CD2
c3_at 0xfccf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0CD4
c3_at 0xfcd1, 1, push ebp ; VA=004C0CD6
c3_at 0xfcd2, 5, push strict dword 0x4c0e57 ; VA=004C0CD7
c3_at 0xfcd7, 3, push dword fs:[eax] ; VA=004C0CDC
c3_at 0xfcda, 3, mov dword fs:[eax], esp ; VA=004C0CDF
c3_at 0xfcdd, 2, mov cl, strict byte 1 ; VA=004C0CE2
c3_at 0xfcdf, 2, mov dl, strict byte 1 ; VA=004C0CE4
c3_at 0xfce1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0CE6
c3_at 0xfce3, 5, call near 0x4c05e0 ; VA=004C0CE8
c3_at 0xfce8, 3, mov dword [byte ebp - 4], eax ; VA=004C0CED
c3_at 0xfceb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0CF0
c3_at 0xfced, 1, push ebp ; VA=004C0CF2
c3_at 0xfcee, 5, push strict dword 0x4c0e20 ; VA=004C0CF3
c3_at 0xfcf3, 3, push dword fs:[eax] ; VA=004C0CF8
c3_at 0xfcf6, 3, mov dword fs:[eax], esp ; VA=004C0CFB
c3_at 0xfcf9, 3, mov eax, dword [byte ebp - 4] ; VA=004C0CFE
c3_at 0xfcfc, 4, cmp dword [byte eax + 8], strict byte 0 ; VA=004C0D01
c3_at 0xfd00, 2, jne short 0x4c0d46 ; VA=004C0D05
c3_at 0xfd02, 6, lea edx, [dword ebp - 0x10c] ; VA=004C0D07
c3_at 0xfd08, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0D0D
c3_at 0xfd0a, 5, call near 0x4044c4 ; VA=004C0D0F
c3_at 0xfd0f, 6, lea edx, [dword ebp - 0x10c] ; VA=004C0D14
c3_at 0xfd15, 3, lea eax, [byte ebp - 0xc] ; VA=004C0D1A
c3_at 0xfd18, 5, call near 0x405664 ; VA=004C0D1D
c3_at 0xfd1d, 3, mov ecx, dword [byte ebp - 0xc] ; VA=004C0D22
c3_at 0xfd20, 3, lea eax, [byte ebp - 8] ; VA=004C0D25
c3_at 0xfd23, 5, mov edx, strict dword 0x4c0e70 ; VA=004C0D28
c3_at 0xfd28, 5, call near 0x40570c ; VA=004C0D2D
c3_at 0xfd2d, 3, mov ecx, dword [byte ebp - 8] ; VA=004C0D32
c3_at 0xfd30, 2, mov dl, strict byte 1 ; VA=004C0D35
c3_at 0xfd32, 5, mov eax, dword [dword 0x4bf91c] ; VA=004C0D37
c3_at 0xfd37, 5, call near 0x410dd4 ; VA=004C0D3C
c3_at 0xfd3c, 5, call near 0x404d54 ; VA=004C0D41
c3_at 0xfd41, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=004C0D46
c3_at 0xfd43, 3, mov eax, dword [byte ebp - 4] ; VA=004C0D48
c3_at 0xfd46, 5, call near 0x4c09a8 ; VA=004C0D4B
c3_at 0xfd4b, 3, mov eax, dword [byte ebp - 4] ; VA=004C0D50
c3_at 0xfd4e, 5, call near 0x4c09d4 ; VA=004C0D53
c3_at 0xfd53, 2, c3rr 0x84, al, al ; test al, al ; VA=004C0D58
c3_at 0xfd55, 2, je short 0x4c0d99 ; VA=004C0D5A
c3_at 0xfd57, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=004C0D5C
c3_at 0xfd5b, 6, je near 0x4c0e00 ; VA=004C0D60
c3_at 0xfd61, 6, lea edx, [dword ebp - 0x114] ; VA=004C0D66
c3_at 0xfd67, 3, mov eax, dword [byte ebp - 4] ; VA=004C0D6C
c3_at 0xfd6a, 5, call near 0x4c093c ; VA=004C0D6F
c3_at 0xfd6f, 6, mov eax, dword [dword ebp - 0x114] ; VA=004C0D74
c3_at 0xfd75, 6, lea edx, [dword ebp - 0x110] ; VA=004C0D7A
c3_at 0xfd7b, 5, call near 0x40bd3c ; VA=004C0D80
c3_at 0xfd80, 6, mov edx, dword [dword ebp - 0x110] ; VA=004C0D85
c3_at 0xfd86, 5, mov eax, strict dword 0x4c0e8c ; VA=004C0D8B
c3_at 0xfd8b, 5, call near 0x405a04 ; VA=004C0D90
c3_at 0xfd90, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=004C0D95
c3_at 0xfd92, 2, jle short 0x4c0e00 ; VA=004C0D97
c3_at 0xfd94, 6, lea edx, [dword ebp - 0x10c] ; VA=004C0D99
c3_at 0xfd9a, 3, mov eax, dword [byte ebp - 4] ; VA=004C0D9F
c3_at 0xfd9d, 2, mov eax, dword [eax] ; VA=004C0DA2
c3_at 0xfd9f, 5, call near 0x4044c4 ; VA=004C0DA4
c3_at 0xfda4, 6, lea edx, [dword ebp - 0x10c] ; VA=004C0DA9
c3_at 0xfdaa, 6, lea eax, [dword ebp - 0x11c] ; VA=004C0DAF
c3_at 0xfdb0, 5, call near 0x405664 ; VA=004C0DB5
c3_at 0xfdb5, 6, push dword [dword ebp - 0x11c] ; VA=004C0DBA
c3_at 0xfdbb, 5, push strict dword 0x4c0e9c ; VA=004C0DC0
c3_at 0xfdc0, 6, lea edx, [dword ebp - 0x120] ; VA=004C0DC5
c3_at 0xfdc6, 3, mov eax, dword [byte ebp - 4] ; VA=004C0DCB
c3_at 0xfdc9, 5, call near 0x4c093c ; VA=004C0DCE
c3_at 0xfdce, 6, push dword [dword ebp - 0x120] ; VA=004C0DD3
c3_at 0xfdd4, 6, lea eax, [dword ebp - 0x118] ; VA=004C0DD9
c3_at 0xfdda, 5, mov edx, strict dword 3 ; VA=004C0DDF
c3_at 0xfddf, 5, call near 0x405780 ; VA=004C0DE4
c3_at 0xfde4, 6, mov ecx, dword [dword ebp - 0x118] ; VA=004C0DE9
c3_at 0xfdea, 2, mov dl, strict byte 1 ; VA=004C0DEF
c3_at 0xfdec, 5, mov eax, dword [dword 0x4bf91c] ; VA=004C0DF1
c3_at 0xfdf1, 5, call near 0x410dd4 ; VA=004C0DF6
c3_at 0xfdf6, 5, call near 0x404d54 ; VA=004C0DFB
c3_at 0xfdfb, 3, mov edx, dword [byte ebp - 4] ; VA=004C0E00
c3_at 0xfdfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0E03
c3_at 0xfe00, 5, call near 0x4c0ea0 ; VA=004C0E05
c3_at 0xfe05, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0E0A
c3_at 0xfe07, 1, pop edx ; VA=004C0E0C
c3_at 0xfe08, 1, pop ecx ; VA=004C0E0D
c3_at 0xfe09, 1, pop ecx ; VA=004C0E0E
c3_at 0xfe0a, 3, mov dword fs:[eax], edx ; VA=004C0E0F
c3_at 0xfe0d, 5, push strict dword 0x4c0e27 ; VA=004C0E12
c3_at 0xfe12, 3, mov eax, dword [byte ebp - 4] ; VA=004C0E17
c3_at 0xfe15, 5, call near 0x404574 ; VA=004C0E1A
c3_at 0xfe1a, 1, ret ; VA=004C0E1F
opaque 0xfe1b, 0xc0220, 0x48
; Pascal string operand C3GLContext.TGLProgramHandle.AddShader[141], VA 004C0E68..004C0E83
    dd -1, 18
    db `Couldn't allocate `
    db 0
opaque 0xfe7e, 0xc0283, 0x1
; Pascal string operand C3GLContext.TGLProgramHandle.AddShader[240], VA 004C0E84..004C0E94
    dd -1, 7
    db `warning`
    db 0
; Pascal string operand C3GLContext.TGLProgramHandle.AddShader[293], VA 004C0E94..004C0E9F
    dd -1, 2
    db `: `
    db 0
opaque 0xfe9a, 0xc029f, 0x1
c3_at 0xfe9b, 3, mov edx, dword [byte edx + 8] ; VA=004C0EA0
c3_at 0xfe9e, 1, push edx ; VA=004C0EA3
c3_at 0xfe9f, 3, mov eax, dword [byte eax + 8] ; VA=004C0EA4
c3_at 0xfea2, 1, push eax ; VA=004C0EA7
c3_at 0xfea3, 5, mov eax, dword [dword 0x8fc58c] ; VA=004C0EA8
c3_at 0xfea8, 2, mov eax, dword [eax] ; VA=004C0EAD
c3_at 0xfeaa, 2, call eax ; VA=004C0EAF
c3_at 0xfeac, 1, ret ; VA=004C0EB1
    D7_linker_align 2
c3_at 0xfeaf, 1, push ebx ; VA=004C0EB4
c3_at 0xfeb0, 1, push ecx ; VA=004C0EB5
c3_at 0xfeb1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0EB6
c3_at 0xfeb3, 3, mov eax, dword [byte ebx + 8] ; VA=004C0EB8
c3_at 0xfeb6, 1, push eax ; VA=004C0EBB
c3_at 0xfeb7, 5, mov eax, dword [dword 0x8fcb04] ; VA=004C0EBC
c3_at 0xfebc, 2, mov eax, dword [eax] ; VA=004C0EC1
c3_at 0xfebe, 2, call eax ; VA=004C0EC3
c3_at 0xfec0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0EC5
c3_at 0xfec2, 3, mov dword [esp], eax ; VA=004C0EC7
c3_at 0xfec5, 1, push esp ; VA=004C0ECA
c3_at 0xfec6, 5, push strict dword 0x8b82 ; VA=004C0ECB
c3_at 0xfecb, 3, mov eax, dword [byte ebx + 8] ; VA=004C0ED0
c3_at 0xfece, 1, push eax ; VA=004C0ED3
c3_at 0xfecf, 5, mov eax, dword [dword 0x8fcd64] ; VA=004C0ED4
c3_at 0xfed4, 2, mov eax, dword [eax] ; VA=004C0ED9
c3_at 0xfed6, 2, call eax ; VA=004C0EDB
c3_at 0xfed8, 4, cmp dword [esp], strict byte 0 ; VA=004C0EDD
c3_at 0xfedc, 3, setne al ; VA=004C0EE1
c3_at 0xfedf, 1, pop edx ; VA=004C0EE4
c3_at 0xfee0, 1, pop ebx ; VA=004C0EE5
c3_at 0xfee1, 1, ret ; VA=004C0EE6
    D7_linker_align 1
c3_at 0xfee3, 1, push ebx ; VA=004C0EE8
c3_at 0xfee4, 1, push ecx ; VA=004C0EE9
c3_at 0xfee5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0EEA
c3_at 0xfee7, 3, mov eax, dword [byte ebx + 8] ; VA=004C0EEC
c3_at 0xfeea, 1, push eax ; VA=004C0EEF
c3_at 0xfeeb, 5, mov eax, dword [dword 0x8fc110] ; VA=004C0EF0
c3_at 0xfef0, 2, mov eax, dword [eax] ; VA=004C0EF5
c3_at 0xfef2, 2, call eax ; VA=004C0EF7
c3_at 0xfef4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=004C0EF9
c3_at 0xfef6, 3, mov dword [esp], eax ; VA=004C0EFB
c3_at 0xfef9, 1, push esp ; VA=004C0EFE
c3_at 0xfefa, 5, push strict dword 0x8b83 ; VA=004C0EFF
c3_at 0xfeff, 3, mov eax, dword [byte ebx + 8] ; VA=004C0F04
c3_at 0xff02, 1, push eax ; VA=004C0F07
c3_at 0xff03, 5, mov eax, dword [dword 0x8fcd64] ; VA=004C0F08
c3_at 0xff08, 2, mov eax, dword [eax] ; VA=004C0F0D
c3_at 0xff0a, 2, call eax ; VA=004C0F0F
c3_at 0xff0c, 4, cmp dword [esp], strict byte 0 ; VA=004C0F11
c3_at 0xff10, 3, setne al ; VA=004C0F15
c3_at 0xff13, 1, pop edx ; VA=004C0F18
c3_at 0xff14, 1, pop ebx ; VA=004C0F19
c3_at 0xff15, 1, ret ; VA=004C0F1A
    D7_linker_align 1
c3_at 0xff17, 1, push ebx ; VA=004C0F1C
c3_at 0xff18, 1, push esi ; VA=004C0F1D
c3_at 0xff19, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0F1E
c3_at 0xff1b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0F20
c3_at 0xff1d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0F22
c3_at 0xff1f, 5, call near 0x4058c0 ; VA=004C0F24
c3_at 0xff24, 1, push eax ; VA=004C0F29
c3_at 0xff25, 3, mov eax, dword [byte ebx + 8] ; VA=004C0F2A
c3_at 0xff28, 1, push eax ; VA=004C0F2D
c3_at 0xff29, 5, mov eax, dword [dword 0x8fbd40] ; VA=004C0F2E
c3_at 0xff2e, 2, mov eax, dword [eax] ; VA=004C0F33
c3_at 0xff30, 2, call eax ; VA=004C0F35
c3_at 0xff32, 1, pop esi ; VA=004C0F37
c3_at 0xff33, 1, pop ebx ; VA=004C0F38
c3_at 0xff34, 1, ret ; VA=004C0F39
    D7_linker_align 2
c3_at 0xff37, 1, push ebx ; VA=004C0F3C
c3_at 0xff38, 1, push esi ; VA=004C0F3D
c3_at 0xff39, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0F3E
c3_at 0xff3b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0F40
c3_at 0xff3d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=004C0F42
c3_at 0xff3f, 5, call near 0x4058c0 ; VA=004C0F44
c3_at 0xff44, 1, push eax ; VA=004C0F49
c3_at 0xff45, 3, mov eax, dword [byte ebx + 8] ; VA=004C0F4A
c3_at 0xff48, 1, push eax ; VA=004C0F4D
c3_at 0xff49, 5, mov eax, dword [dword 0x8fbb8c] ; VA=004C0F4E
c3_at 0xff4e, 2, mov eax, dword [eax] ; VA=004C0F53
c3_at 0xff50, 2, call eax ; VA=004C0F55
c3_at 0xff52, 1, pop esi ; VA=004C0F57
c3_at 0xff53, 1, pop ebx ; VA=004C0F58
c3_at 0xff54, 1, ret ; VA=004C0F59
    D7_linker_align 2
c3_at 0xff57, 3, mov eax, dword [byte eax + 8] ; VA=004C0F5C
c3_at 0xff5a, 1, push eax ; VA=004C0F5F
c3_at 0xff5b, 5, mov eax, dword [dword 0x8fc7ec] ; VA=004C0F60
c3_at 0xff60, 2, mov eax, dword [eax] ; VA=004C0F65
c3_at 0xff62, 2, call eax ; VA=004C0F67
c3_at 0xff64, 1, ret ; VA=004C0F69
    D7_linker_align 2
c3_at 0xff67, 2, push strict byte 0 ; VA=004C0F6C
c3_at 0xff69, 5, mov eax, dword [dword 0x8fc7ec] ; VA=004C0F6E
c3_at 0xff6e, 2, mov eax, dword [eax] ; VA=004C0F73
c3_at 0xff70, 2, call eax ; VA=004C0F75
c3_at 0xff72, 1, ret ; VA=004C0F77
c3_at 0xff73, 1, push ebp ; VA=004C0F78
c3_at 0xff74, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0F79
c3_at 0xff76, 3, mov eax, dword [byte ebp + 8] ; VA=004C0F7B
c3_at 0xff79, 1, push eax ; VA=004C0F7E
c3_at 0xff7a, 1, push ecx ; VA=004C0F7F
c3_at 0xff7b, 1, push edx ; VA=004C0F80
c3_at 0xff7c, 5, mov eax, dword [dword 0x8fcd6c] ; VA=004C0F81
c3_at 0xff81, 2, mov eax, dword [eax] ; VA=004C0F86
c3_at 0xff83, 2, call eax ; VA=004C0F88
c3_at 0xff85, 1, pop ebp ; VA=004C0F8A
c3_at 0xff86, 3, ret 4 ; VA=004C0F8B
    D7_linker_align 2
c3_at 0xff8b, 1, push ebp ; VA=004C0F90
c3_at 0xff8c, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=004C0F91
c3_at 0xff8e, 1, push ebx ; VA=004C0F93
c3_at 0xff8f, 1, push esi ; VA=004C0F94
c3_at 0xff90, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0F95
c3_at 0xff92, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0F97
c3_at 0xff94, 3, push dword [byte ebp + 8] ; VA=004C0F99
c3_at 0xff97, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C0F9C
c3_at 0xff99, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0F9E
c3_at 0xff9b, 5, call near 0x4c0f3c ; VA=004C0FA0
c3_at 0xffa0, 1, push eax ; VA=004C0FA5
c3_at 0xffa1, 5, mov eax, dword [dword 0x8fc724] ; VA=004C0FA6
c3_at 0xffa6, 2, mov eax, dword [eax] ; VA=004C0FAB
c3_at 0xffa8, 2, call eax ; VA=004C0FAD
c3_at 0xffaa, 1, pop esi ; VA=004C0FAF
c3_at 0xffab, 1, pop ebx ; VA=004C0FB0
c3_at 0xffac, 1, pop ebp ; VA=004C0FB1
c3_at 0xffad, 3, ret 4 ; VA=004C0FB2
    D7_linker_align 3
c3_at 0xffb3, 1, push ebx ; VA=004C0FB8
c3_at 0xffb4, 1, push esi ; VA=004C0FB9
c3_at 0xffb5, 1, push edi ; VA=004C0FBA
c3_at 0xffb6, 2, c3rr 0x8b, edi, ecx ; mov edi, ecx ; VA=004C0FBB
c3_at 0xffb8, 2, c3rr 0x8b, esi, edx ; mov esi, edx ; VA=004C0FBD
c3_at 0xffba, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0FBF
c3_at 0xffbc, 1, push edi ; VA=004C0FC1
c3_at 0xffbd, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=004C0FC2
c3_at 0xffbf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0FC4
c3_at 0xffc1, 5, call near 0x4c0f3c ; VA=004C0FC6
c3_at 0xffc6, 1, push eax ; VA=004C0FCB
c3_at 0xffc7, 5, mov eax, dword [dword 0x8fcb0c] ; VA=004C0FCC
c3_at 0xffcc, 2, mov eax, dword [eax] ; VA=004C0FD1
c3_at 0xffce, 2, call eax ; VA=004C0FD3
c3_at 0xffd0, 1, pop edi ; VA=004C0FD5
c3_at 0xffd1, 1, pop esi ; VA=004C0FD6
c3_at 0xffd2, 1, pop ebx ; VA=004C0FD7
c3_at 0xffd3, 1, ret ; VA=004C0FD8
    D7_linker_align 3
c3_at 0xffd7, 1, push ebx ; VA=004C0FDC
c3_at 0xffd8, 1, push esi ; VA=004C0FDD
c3_at 0xffd9, 1, push edi ; VA=004C0FDE
c3_at 0xffda, 2, c3rr 0x8b, esi, ecx ; mov esi, ecx ; VA=004C0FDF
c3_at 0xffdc, 2, c3rr 0x8b, edi, edx ; mov edi, edx ; VA=004C0FE1
c3_at 0xffde, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=004C0FE3
c3_at 0xffe0, 3, push dword [byte esi + 4] ; VA=004C0FE5
c3_at 0xffe3, 2, push dword [esi] ; VA=004C0FE8
c3_at 0xffe5, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=004C0FEA
c3_at 0xffe7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=004C0FEC
c3_at 0xffe9, 5, call near 0x4c0f3c ; VA=004C0FEE
c3_at 0xffee, 1, push eax ; VA=004C0FF3
c3_at 0xffef, 5, mov eax, dword [dword 0x8fc7f0] ; VA=004C0FF4
c3_at 0xfff4, 2, mov eax, dword [eax] ; VA=004C0FF9
c3_at 0xfff6, 2, call eax ; VA=004C0FFB
c3_at 0xfff8, 1, pop edi ; VA=004C0FFD
c3_at 0xfff9, 1, pop esi ; VA=004C0FFE
c3_at 0xfffa, 1, pop ebx ; VA=004C0FFF
c3_at 0xfffb, 1, ret ; VA=004C1000
    D7_linker_align 3
c3_at 0xffff, 1, push ebx ; VA=004C1004

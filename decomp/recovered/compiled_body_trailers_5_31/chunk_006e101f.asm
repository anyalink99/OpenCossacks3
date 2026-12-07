C3AlignZero30 equ 0x0
C3Slot28d_GB0042EB5C_TX_M_ac4eb203 equ 0x42eb5c
C3Hdr28_1518e70d2b53 equ 0x6eb610
C3Hdr28_abe23e8075ba equ 0x6eb5f0
C3AlignZero27 equ 0x0
C3Declared27_GB006EBCC8_TX_M_c1029005 equ 0x6ebcc8
C3Inherited27_GB008830EC_TXDebugLinesManager_sub_008830EC_6590ae72 equ 0x8830ec
C3Method_Classes_TComponent_WriteState_59e911e0 equ 0x42e828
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
D7_reflect_cell_String equ 0x401118
D7_reflect_TDebugPoint_2e_init_5b_0_5d__2e_field_2d_offset_6eb4d4 equ 44
D7_reflect_TDebugPoint_2e_init_5b_0_5d__2e_type_2d_cell_6eb4d4 equ D7_reflect_cell_String
D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_count_6eb4d4 equ 1
D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_6eb4d4 equ 14
D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_6eb4d4 equ 0
; Delphi class ABI and separately linked native/Pascal method addresses.
C3accepted_classes_2e_tpersistent_2e_assignto equ 0x42577c
C3v_TComponent_4233f4_slot0 equ C3accepted_classes_2e_tpersistent_2e_assignto
C3v_TOSWCadenceAbleComponent_8901c0_slot0 equ C3v_TComponent_4233f4_slot0
C3v_TXTracerFXManager_8816fc_slot0 equ C3v_TOSWCadenceAbleComponent_8901c0_slot0
C3v_TXDebugLinesManager_6eb5a4_slot0 equ C3v_TXTracerFXManager_8816fc_slot0
C3accepted_classes_2e_tcomponent_2e_defineproperties equ 0x42e738
C3v_TComponent_4233f4_slot1 equ C3accepted_classes_2e_tcomponent_2e_defineproperties
C3v_TOSWCadenceAbleComponent_8901c0_slot1 equ C3v_TComponent_4233f4_slot1
C3v_TXTracerFXManager_8816fc_slot1 equ C3v_TOSWCadenceAbleComponent_8901c0_slot1
C3v_TXDebugLinesManager_6eb5a4_slot1 equ C3v_TXTracerFXManager_8816fc_slot1
C3accepted_classes_2e_tcomponent_2e_queryinterface equ 0x42eb64
C3v_TComponent_4233f4_slot10 equ C3accepted_classes_2e_tcomponent_2e_queryinterface
C3v_TOSWCadenceAbleComponent_8901c0_slot10 equ C3v_TComponent_4233f4_slot10
C3v_TXTracerFXManager_8816fc_slot10 equ C3v_TOSWCadenceAbleComponent_8901c0_slot10
C3v_TXDebugLinesManager_6eb5a4_slot10 equ C3v_TXTracerFXManager_8816fc_slot10
C3native_XDScriptDebug_2e_TXDebugLinesManager_2e_Create equ 0x6ebbe0
C3v_TXDebugLinesManager_6eb5a4_slot11 equ C3native_XDScriptDebug_2e_TXDebugLinesManager_2e_Create
C3native_XTracerFX_2e_TXTracerFXManager_2e_Assign equ 0x882e1c
C3v_TXTracerFXManager_8816fc_slot2 equ C3native_XTracerFX_2e_TXTracerFXManager_2e_Assign
C3v_TXDebugLinesManager_6eb5a4_slot2 equ C3v_TXTracerFXManager_8816fc_slot2
C3accepted_classes_2e_tcomponent_2e_loaded equ 0x42e810
C3v_TComponent_4233f4_slot3 equ C3accepted_classes_2e_tcomponent_2e_loaded
C3v_TOSWCadenceAbleComponent_8901c0_slot3 equ C3v_TComponent_4233f4_slot3
C3v_TXTracerFXManager_8816fc_slot3 equ C3v_TOSWCadenceAbleComponent_8901c0_slot3
C3v_TXDebugLinesManager_6eb5a4_slot3 equ C3v_TXTracerFXManager_8816fc_slot3
C3native_OSWMisc_2e_TOSWCadenceAbleComponent_2e_Notification equ 0x890834
C3v_TOSWCadenceAbleComponent_8901c0_slot4 equ C3native_OSWMisc_2e_TOSWCadenceAbleComponent_2e_Notification
C3v_TXTracerFXManager_8816fc_slot4 equ C3v_TOSWCadenceAbleComponent_8901c0_slot4
C3v_TXDebugLinesManager_6eb5a4_slot4 equ C3v_TXTracerFXManager_8816fc_slot4
C3accepted_classes_2e_tcomponent_2e_readstate equ 0x42e820
C3v_TComponent_4233f4_slot5 equ C3accepted_classes_2e_tcomponent_2e_readstate
C3v_TOSWCadenceAbleComponent_8901c0_slot5 equ C3v_TComponent_4233f4_slot5
C3v_TXTracerFXManager_8816fc_slot5 equ C3v_TOSWCadenceAbleComponent_8901c0_slot5
C3v_TXDebugLinesManager_6eb5a4_slot5 equ C3v_TXTracerFXManager_8816fc_slot5
C3accepted_classes_2e_tcomponent_2e_setname equ 0x42e918
C3v_TComponent_4233f4_slot6 equ C3accepted_classes_2e_tcomponent_2e_setname
C3v_TOSWCadenceAbleComponent_8901c0_slot6 equ C3v_TComponent_4233f4_slot6
C3v_TXTracerFXManager_8816fc_slot6 equ C3v_TOSWCadenceAbleComponent_8901c0_slot6
C3v_TXDebugLinesManager_6eb5a4_slot6 equ C3v_TXTracerFXManager_8816fc_slot6
C3accepted_classes_2e_tcomponent_2e_validaterename equ 0x42e830
C3v_TComponent_4233f4_slot8 equ C3accepted_classes_2e_tcomponent_2e_validaterename
C3v_TOSWCadenceAbleComponent_8901c0_slot8 equ C3v_TComponent_4233f4_slot8
C3v_TXTracerFXManager_8816fc_slot8 equ C3v_TOSWCadenceAbleComponent_8901c0_slot8
C3v_TXDebugLinesManager_6eb5a4_slot8 equ C3v_TXTracerFXManager_8816fc_slot8
C3native_XDScriptDebug_2e_TXDebugLines_2e_Create equ 0x6ebc44
C3v_TXDebugLines_6eb540_slot1 equ C3native_XDScriptDebug_2e_TXDebugLines_2e_Create
; Delphi class ABI and separately linked native/Pascal method addresses.
C3_native_system_2e_TObject_2e_AfterConstruction equ 0x4047dc
C3_class_TObject_4011a0_vmtAfterConstruction equ C3_native_system_2e_TObject_2e_AfterConstruction
C3_class_TDebugPoint_6eb4d4_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
D7_no_table equ 0
C3_class_TDebugPoint_6eb4d4_vmtAutoTable equ D7_no_table
C3_native_system_2e_TCustomVariantType_2e_BeforeDestruction equ 0x4047e0
C3_class_TObject_4011a0_vmtBeforeDestruction equ C3_native_system_2e_TCustomVariantType_2e_BeforeDestruction
C3_class_TDebugPoint_6eb4d4_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_TDebugPoint_6eb4d4 equ 0x6eb4d4
D7_pointer_bytes equ 4
D7_init_header_bytes equ 10
D7_managed_field_bytes equ 8
C3_class_TDebugPoint_6eb4d4_vmtClassName equ C3_class_TDebugPoint_6eb4d4 + 0 * D7_pointer_bytes + D7_init_header_bytes + 1 * D7_managed_field_bytes
C3_native_system_2e_TObject_2e_DefaultHandler equ 0x4047d8
C3_class_TObject_4011a0_vmtDefaultHandler equ C3_native_system_2e_TObject_2e_DefaultHandler
C3_class_TDebugPoint_6eb4d4_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_native_system_2e_TObject_2e_Destroy equ 0x404564
C3_class_TObject_4011a0_vmtDestroy equ C3_native_system_2e_TObject_2e_Destroy
C3_class_TDebugPoint_6eb4d4_vmtDestroy equ C3_class_TObject_4011a0_vmtDestroy
C3_native_system_2e_TObject_2e_Dispatch equ 0x4047e4
C3_class_TObject_4011a0_vmtDispatch equ C3_native_system_2e_TObject_2e_Dispatch
C3_class_TDebugPoint_6eb4d4_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TDebugPoint_6eb4d4_vmtDynamicTable equ D7_no_table
C3_class_TDebugPoint_6eb4d4_vmtFieldTable equ D7_no_table
C3_native_system_2e_TObject_2e_FreeInstance equ 0x404528
C3_class_TObject_4011a0_vmtFreeInstance equ C3_native_system_2e_TObject_2e_FreeInstance
C3_class_TDebugPoint_6eb4d4_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TDebugPoint_6eb4d4_vmtInitTable equ C3_class_TDebugPoint_6eb4d4 + 0 * D7_pointer_bytes
C3_class_TDebugPoint_6eb4d4_vmtIntfTable equ D7_no_table
C3_class_TDebugPoint_6eb4d4_vmtMethodTable equ D7_no_table
C3_native_system_2e_TObject_2e_NewInstance equ 0x40450c
C3_class_TObject_4011a0_vmtNewInstance equ C3_native_system_2e_TObject_2e_NewInstance
C3_class_TDebugPoint_6eb4d4_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TObject_4011a0 equ 0x4011a0
D7_vmtSelfPtr equ -76
C3_class_TDebugPoint_6eb4d4_vmtParent equ C3_class_TObject_4011a0 + D7_vmtSelfPtr
C3_native_system_2e_TObject_2e_SafeCallException equ 0x4047d0
C3_class_TObject_4011a0_vmtSafeCallException equ C3_native_system_2e_TObject_2e_SafeCallException
C3_class_TDebugPoint_6eb4d4_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_TDebugPoint_6eb4d4_vmtSelfPtr equ C3_class_TDebugPoint_6eb4d4
C3_class_TDebugPoint_6eb4d4_vmtTypeInfo equ D7_no_table
C3_class_TPersistent_4224d0_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TComponent_4233f4_vmtAfterConstruction equ C3_class_TPersistent_4224d0_vmtAfterConstruction
C3_class_TOSWCadenceAbleComponent_8901c0_vmtAfterConstruction equ C3_class_TComponent_4233f4_vmtAfterConstruction
C3_class_TXTracerFXManager_8816fc_vmtAfterConstruction equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtAfterConstruction
C3_class_TXDebugLinesManager_6eb5a4_vmtAfterConstruction equ C3_class_TXTracerFXManager_8816fc_vmtAfterConstruction
C3_class_TXDebugLinesManager_6eb5a4_vmtAutoTable equ D7_no_table
C3_native_Classes_2e_TComponent_2e_BeforeDestruction equ 0x42e484
C3_class_TComponent_4233f4_vmtBeforeDestruction equ C3_native_Classes_2e_TComponent_2e_BeforeDestruction
C3_class_TOSWCadenceAbleComponent_8901c0_vmtBeforeDestruction equ C3_class_TComponent_4233f4_vmtBeforeDestruction
C3_class_TXTracerFXManager_8816fc_vmtBeforeDestruction equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtBeforeDestruction
C3_class_TXDebugLinesManager_6eb5a4_vmtBeforeDestruction equ C3_class_TXTracerFXManager_8816fc_vmtBeforeDestruction
C3_class_TPersistent_4224d0_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_class_TComponent_4233f4_vmtDefaultHandler equ C3_class_TPersistent_4224d0_vmtDefaultHandler
C3_class_TOSWCadenceAbleComponent_8901c0_vmtDefaultHandler equ C3_class_TComponent_4233f4_vmtDefaultHandler
C3_class_TXTracerFXManager_8816fc_vmtDefaultHandler equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtDefaultHandler
C3_class_TXDebugLinesManager_6eb5a4_vmtDefaultHandler equ C3_class_TXTracerFXManager_8816fc_vmtDefaultHandler
C3_native_XTracerFX_2e_TXTracerFXManager_2e_Destroy equ 0x882da4
C3_class_TXTracerFXManager_8816fc_vmtDestroy equ C3_native_XTracerFX_2e_TXTracerFXManager_2e_Destroy
C3_class_TXDebugLinesManager_6eb5a4_vmtDestroy equ C3_class_TXTracerFXManager_8816fc_vmtDestroy
C3_class_TPersistent_4224d0_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TComponent_4233f4_vmtDispatch equ C3_class_TPersistent_4224d0_vmtDispatch
C3_class_TOSWCadenceAbleComponent_8901c0_vmtDispatch equ C3_class_TComponent_4233f4_vmtDispatch
C3_class_TXTracerFXManager_8816fc_vmtDispatch equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtDispatch
C3_class_TXDebugLinesManager_6eb5a4_vmtDispatch equ C3_class_TXTracerFXManager_8816fc_vmtDispatch
C3_class_TXDebugLinesManager_6eb5a4_vmtDynamicTable equ D7_no_table
C3_class_TPersistent_4224d0_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TComponent_4233f4_vmtFreeInstance equ C3_class_TPersistent_4224d0_vmtFreeInstance
C3_class_TOSWCadenceAbleComponent_8901c0_vmtFreeInstance equ C3_class_TComponent_4233f4_vmtFreeInstance
C3_class_TXTracerFXManager_8816fc_vmtFreeInstance equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtFreeInstance
C3_class_TXDebugLinesManager_6eb5a4_vmtFreeInstance equ C3_class_TXTracerFXManager_8816fc_vmtFreeInstance
C3_class_TXDebugLinesManager_6eb5a4_vmtInitTable equ D7_no_table
C3_class_TXDebugLinesManager_6eb5a4_vmtIntfTable equ D7_no_table
C3_class_TXDebugLinesManager_6eb5a4_vmtMethodTable equ D7_no_table
C3_class_TPersistent_4224d0_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TComponent_4233f4_vmtNewInstance equ C3_class_TPersistent_4224d0_vmtNewInstance
C3_class_TOSWCadenceAbleComponent_8901c0_vmtNewInstance equ C3_class_TComponent_4233f4_vmtNewInstance
C3_class_TXTracerFXManager_8816fc_vmtNewInstance equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtNewInstance
C3_class_TXDebugLinesManager_6eb5a4_vmtNewInstance equ C3_class_TXTracerFXManager_8816fc_vmtNewInstance
C3_class_TXTracerFXManager_8816fc equ 0x8816fc
C3_class_TXDebugLinesManager_6eb5a4_vmtParent equ C3_class_TXTracerFXManager_8816fc + D7_vmtSelfPtr
C3_native_Classes_2e_TComponent_2e_SafeCallException equ 0x42eb44
C3_class_TComponent_4233f4_vmtSafeCallException equ C3_native_Classes_2e_TComponent_2e_SafeCallException
C3_class_TOSWCadenceAbleComponent_8901c0_vmtSafeCallException equ C3_class_TComponent_4233f4_vmtSafeCallException
C3_class_TXTracerFXManager_8816fc_vmtSafeCallException equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtSafeCallException
C3_class_TXDebugLinesManager_6eb5a4_vmtSafeCallException equ C3_class_TXTracerFXManager_8816fc_vmtSafeCallException
C3_class_TXDebugLinesManager_6eb5a4 equ 0x6eb5a4
C3_class_TXDebugLinesManager_6eb5a4_vmtSelfPtr equ C3_class_TXDebugLinesManager_6eb5a4
C3_class_TXTracerParticle_88162c_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TXDebugLines_6eb540_vmtAfterConstruction equ C3_class_TXTracerParticle_88162c_vmtAfterConstruction
C3_class_TXDebugLines_6eb540_vmtAutoTable equ D7_no_table
C3_class_TXTracerParticle_88162c_vmtBeforeDestruction equ C3_class_TObject_4011a0_vmtBeforeDestruction
C3_class_TXDebugLines_6eb540_vmtBeforeDestruction equ C3_class_TXTracerParticle_88162c_vmtBeforeDestruction
C3_class_TXDebugLines_6eb540 equ 0x6eb540
C3_class_TXDebugLines_6eb540_vmtClassName equ C3_class_TXDebugLines_6eb540 + 2 * D7_pointer_bytes
C3_class_TXTracerParticle_88162c_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_class_TXDebugLines_6eb540_vmtDefaultHandler equ C3_class_TXTracerParticle_88162c_vmtDefaultHandler
C3_native_XDScriptDebug_2e_TXDebugLines_2e_Destroy equ 0x6ebc98
C3_class_TXDebugLines_6eb540_vmtDestroy equ C3_native_XDScriptDebug_2e_TXDebugLines_2e_Destroy
C3_class_TXTracerParticle_88162c_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TXDebugLines_6eb540_vmtDispatch equ C3_class_TXTracerParticle_88162c_vmtDispatch
C3_class_TXDebugLines_6eb540_vmtDynamicTable equ D7_no_table
C3_class_TXDebugLines_6eb540_vmtFieldTable equ D7_no_table
C3_class_TXTracerParticle_88162c_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TXDebugLines_6eb540_vmtFreeInstance equ C3_class_TXTracerParticle_88162c_vmtFreeInstance
C3_class_TXDebugLines_6eb540_vmtInitTable equ D7_no_table
C3_class_TXDebugLines_6eb540_vmtIntfTable equ D7_no_table
C3_class_TXDebugLines_6eb540_vmtMethodTable equ D7_no_table
C3_class_TXTracerParticle_88162c_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TXDebugLines_6eb540_vmtNewInstance equ C3_class_TXTracerParticle_88162c_vmtNewInstance
C3_class_TXTracerParticle_88162c equ 0x88162c
C3_class_TXDebugLines_6eb540_vmtParent equ C3_class_TXTracerParticle_88162c + D7_vmtSelfPtr
C3_class_TXTracerParticle_88162c_vmtSafeCallException equ C3_class_TObject_4011a0_vmtSafeCallException
C3_class_TXDebugLines_6eb540_vmtSafeCallException equ C3_class_TXTracerParticle_88162c_vmtSafeCallException
C3_class_TXDebugLines_6eb540_vmtSelfPtr equ C3_class_TXDebugLines_6eb540
C3_class_TXDebugLines_6eb540_vmtTypeInfo equ D7_no_table
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x006e101f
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
c3_at 0x0, 5, mov ecx, strict dword 0x6e6d5c ; VA=006E101F
c3_at 0x5, 5, mov edx, strict dword 0x6e3af8 ; VA=006E1024
c3_at 0xa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1029
c3_at 0xc, 2, mov esi, dword [eax] ; VA=006E102B
c3_at 0xe, 3, call dword [byte esi + 0x30] ; VA=006E102D
c3_at 0x11, 5, mov ecx, strict dword 0x6e6d84 ; VA=006E1030
c3_at 0x16, 5, mov edx, strict dword 0x6e3b50 ; VA=006E1035
c3_at 0x1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E103A
c3_at 0x1d, 2, mov esi, dword [eax] ; VA=006E103C
c3_at 0x1f, 3, call dword [byte esi + 0x30] ; VA=006E103E
c3_at 0x22, 5, mov ecx, strict dword 0x6e6dbc ; VA=006E1041
c3_at 0x27, 5, mov edx, strict dword 0x6e3bb0 ; VA=006E1046
c3_at 0x2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E104B
c3_at 0x2e, 2, mov esi, dword [eax] ; VA=006E104D
c3_at 0x30, 3, call dword [byte esi + 0x30] ; VA=006E104F
c3_at 0x33, 5, mov ecx, strict dword 0x6e6df8 ; VA=006E1052
c3_at 0x38, 5, mov edx, strict dword 0x6e3c30 ; VA=006E1057
c3_at 0x3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E105C
c3_at 0x3f, 2, mov esi, dword [eax] ; VA=006E105E
c3_at 0x41, 3, call dword [byte esi + 0x30] ; VA=006E1060
c3_at 0x44, 5, mov ecx, strict dword 0x6e6e18 ; VA=006E1063
c3_at 0x49, 5, mov edx, strict dword 0x6e3c84 ; VA=006E1068
c3_at 0x4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E106D
c3_at 0x50, 2, mov esi, dword [eax] ; VA=006E106F
c3_at 0x52, 3, call dword [byte esi + 0x30] ; VA=006E1071
c3_at 0x55, 5, mov ecx, strict dword 0x6e6e38 ; VA=006E1074
c3_at 0x5a, 5, mov edx, strict dword 0x6e3cd8 ; VA=006E1079
c3_at 0x5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E107E
c3_at 0x61, 2, mov esi, dword [eax] ; VA=006E1080
c3_at 0x63, 3, call dword [byte esi + 0x30] ; VA=006E1082
c3_at 0x66, 5, mov ecx, strict dword 0x6e6e58 ; VA=006E1085
c3_at 0x6b, 5, mov edx, strict dword 0x6e3d2c ; VA=006E108A
c3_at 0x70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E108F
c3_at 0x72, 2, mov esi, dword [eax] ; VA=006E1091
c3_at 0x74, 3, call dword [byte esi + 0x30] ; VA=006E1093
c3_at 0x77, 5, mov ecx, strict dword 0x6e6e78 ; VA=006E1096
c3_at 0x7c, 5, mov edx, strict dword 0x6e3d88 ; VA=006E109B
c3_at 0x81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10A0
c3_at 0x83, 2, mov esi, dword [eax] ; VA=006E10A2
c3_at 0x85, 3, call dword [byte esi + 0x30] ; VA=006E10A4
c3_at 0x88, 5, mov ecx, strict dword 0x6e6e98 ; VA=006E10A7
c3_at 0x8d, 5, mov edx, strict dword 0x6e3de4 ; VA=006E10AC
c3_at 0x92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10B1
c3_at 0x94, 2, mov esi, dword [eax] ; VA=006E10B3
c3_at 0x96, 3, call dword [byte esi + 0x30] ; VA=006E10B5
c3_at 0x99, 5, mov ecx, strict dword 0x6e6ecc ; VA=006E10B8
c3_at 0x9e, 5, mov edx, strict dword 0x6e3e38 ; VA=006E10BD
c3_at 0xa3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10C2
c3_at 0xa5, 2, mov esi, dword [eax] ; VA=006E10C4
c3_at 0xa7, 3, call dword [byte esi + 0x30] ; VA=006E10C6
c3_at 0xaa, 5, mov ecx, strict dword 0x6e6ef4 ; VA=006E10C9
c3_at 0xaf, 5, mov edx, strict dword 0x6e3e94 ; VA=006E10CE
c3_at 0xb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10D3
c3_at 0xb6, 2, mov esi, dword [eax] ; VA=006E10D5
c3_at 0xb8, 3, call dword [byte esi + 0x30] ; VA=006E10D7
c3_at 0xbb, 5, mov ecx, strict dword 0x6e6f28 ; VA=006E10DA
c3_at 0xc0, 5, mov edx, strict dword 0x6e3ee8 ; VA=006E10DF
c3_at 0xc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10E4
c3_at 0xc7, 2, mov esi, dword [eax] ; VA=006E10E6
c3_at 0xc9, 3, call dword [byte esi + 0x30] ; VA=006E10E8
c3_at 0xcc, 5, mov ecx, strict dword 0x6e6f50 ; VA=006E10EB
c3_at 0xd1, 5, mov edx, strict dword 0x6e3f4c ; VA=006E10F0
c3_at 0xd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E10F5
c3_at 0xd8, 2, mov esi, dword [eax] ; VA=006E10F7
c3_at 0xda, 3, call dword [byte esi + 0x30] ; VA=006E10F9
c3_at 0xdd, 5, mov ecx, strict dword 0x6e6f84 ; VA=006E10FC
c3_at 0xe2, 5, mov edx, strict dword 0x6e3fa0 ; VA=006E1101
c3_at 0xe7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1106
c3_at 0xe9, 2, mov esi, dword [eax] ; VA=006E1108
c3_at 0xeb, 3, call dword [byte esi + 0x30] ; VA=006E110A
c3_at 0xee, 5, mov ecx, strict dword 0x6e6fb8 ; VA=006E110D
c3_at 0xf3, 5, mov edx, strict dword 0x6e3ff8 ; VA=006E1112
c3_at 0xf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1117
c3_at 0xfa, 2, mov esi, dword [eax] ; VA=006E1119
c3_at 0xfc, 3, call dword [byte esi + 0x30] ; VA=006E111B
c3_at 0xff, 5, mov ecx, strict dword 0x6e6fe0 ; VA=006E111E
c3_at 0x104, 5, mov edx, strict dword 0x6e4058 ; VA=006E1123
c3_at 0x109, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1128
c3_at 0x10b, 2, mov esi, dword [eax] ; VA=006E112A
c3_at 0x10d, 3, call dword [byte esi + 0x30] ; VA=006E112C
c3_at 0x110, 5, mov ecx, strict dword 0x6e7000 ; VA=006E112F
c3_at 0x115, 5, mov edx, strict dword 0x6e40b0 ; VA=006E1134
c3_at 0x11a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1139
c3_at 0x11c, 2, mov esi, dword [eax] ; VA=006E113B
c3_at 0x11e, 3, call dword [byte esi + 0x30] ; VA=006E113D
c3_at 0x121, 5, mov ecx, strict dword 0x6e7020 ; VA=006E1140
c3_at 0x126, 5, mov edx, strict dword 0x6e4114 ; VA=006E1145
c3_at 0x12b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E114A
c3_at 0x12d, 2, mov esi, dword [eax] ; VA=006E114C
c3_at 0x12f, 3, call dword [byte esi + 0x30] ; VA=006E114E
c3_at 0x132, 5, mov ecx, strict dword 0x6e7040 ; VA=006E1151
c3_at 0x137, 5, mov edx, strict dword 0x6e416c ; VA=006E1156
c3_at 0x13c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E115B
c3_at 0x13e, 2, mov esi, dword [eax] ; VA=006E115D
c3_at 0x140, 3, call dword [byte esi + 0x30] ; VA=006E115F
c3_at 0x143, 5, mov ecx, strict dword 0x6e7060 ; VA=006E1162
c3_at 0x148, 5, mov edx, strict dword 0x6e41d4 ; VA=006E1167
c3_at 0x14d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E116C
c3_at 0x14f, 2, mov esi, dword [eax] ; VA=006E116E
c3_at 0x151, 3, call dword [byte esi + 0x30] ; VA=006E1170
c3_at 0x154, 5, mov ecx, strict dword 0x6e7094 ; VA=006E1173
c3_at 0x159, 5, mov edx, strict dword 0x6e422c ; VA=006E1178
c3_at 0x15e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E117D
c3_at 0x160, 2, mov esi, dword [eax] ; VA=006E117F
c3_at 0x162, 3, call dword [byte esi + 0x30] ; VA=006E1181
c3_at 0x165, 5, mov ecx, strict dword 0x6e70bc ; VA=006E1184
c3_at 0x16a, 5, mov edx, strict dword 0x6e4298 ; VA=006E1189
c3_at 0x16f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E118E
c3_at 0x171, 2, mov esi, dword [eax] ; VA=006E1190
c3_at 0x173, 3, call dword [byte esi + 0x30] ; VA=006E1192
c3_at 0x176, 5, mov ecx, strict dword 0x6e70f0 ; VA=006E1195
c3_at 0x17b, 5, mov edx, strict dword 0x6e42ec ; VA=006E119A
c3_at 0x180, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E119F
c3_at 0x182, 2, mov esi, dword [eax] ; VA=006E11A1
c3_at 0x184, 3, call dword [byte esi + 0x30] ; VA=006E11A3
c3_at 0x187, 5, mov ecx, strict dword 0x6e7118 ; VA=006E11A6
c3_at 0x18c, 5, mov edx, strict dword 0x6e434c ; VA=006E11AB
c3_at 0x191, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E11B0
c3_at 0x193, 2, mov esi, dword [eax] ; VA=006E11B2
c3_at 0x195, 3, call dword [byte esi + 0x30] ; VA=006E11B4
c3_at 0x198, 5, mov ecx, strict dword 0x6e714c ; VA=006E11B7
c3_at 0x19d, 5, mov edx, strict dword 0x6e43a0 ; VA=006E11BC
c3_at 0x1a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E11C1
c3_at 0x1a4, 2, mov esi, dword [eax] ; VA=006E11C3
c3_at 0x1a6, 3, call dword [byte esi + 0x30] ; VA=006E11C5
c3_at 0x1a9, 5, mov ecx, strict dword 0x6e7174 ; VA=006E11C8
c3_at 0x1ae, 5, mov edx, strict dword 0x6e4404 ; VA=006E11CD
c3_at 0x1b3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E11D2
c3_at 0x1b5, 2, mov esi, dword [eax] ; VA=006E11D4
c3_at 0x1b7, 3, call dword [byte esi + 0x30] ; VA=006E11D6
c3_at 0x1ba, 5, mov ecx, strict dword 0x6e71a8 ; VA=006E11D9
c3_at 0x1bf, 5, mov edx, strict dword 0x6e445c ; VA=006E11DE
c3_at 0x1c4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E11E3
c3_at 0x1c6, 2, mov esi, dword [eax] ; VA=006E11E5
c3_at 0x1c8, 3, call dword [byte esi + 0x30] ; VA=006E11E7
c3_at 0x1cb, 5, mov ecx, strict dword 0x6e71d0 ; VA=006E11EA
c3_at 0x1d0, 5, mov edx, strict dword 0x6e44c4 ; VA=006E11EF
c3_at 0x1d5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E11F4
c3_at 0x1d7, 2, mov esi, dword [eax] ; VA=006E11F6
c3_at 0x1d9, 3, call dword [byte esi + 0x30] ; VA=006E11F8
c3_at 0x1dc, 5, mov ecx, strict dword 0x6e7204 ; VA=006E11FB
c3_at 0x1e1, 5, mov edx, strict dword 0x6e451c ; VA=006E1200
c3_at 0x1e6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1205
c3_at 0x1e8, 2, mov esi, dword [eax] ; VA=006E1207
c3_at 0x1ea, 3, call dword [byte esi + 0x30] ; VA=006E1209
c3_at 0x1ed, 5, mov ecx, strict dword 0x6e722c ; VA=006E120C
c3_at 0x1f2, 5, mov edx, strict dword 0x6e4584 ; VA=006E1211
c3_at 0x1f7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1216
c3_at 0x1f9, 2, mov esi, dword [eax] ; VA=006E1218
c3_at 0x1fb, 3, call dword [byte esi + 0x30] ; VA=006E121A
c3_at 0x1fe, 5, mov ecx, strict dword 0x6e7260 ; VA=006E121D
c3_at 0x203, 5, mov edx, strict dword 0x6e45dc ; VA=006E1222
c3_at 0x208, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1227
c3_at 0x20a, 2, mov esi, dword [eax] ; VA=006E1229
c3_at 0x20c, 3, call dword [byte esi + 0x30] ; VA=006E122B
c3_at 0x20f, 5, mov ecx, strict dword 0x6e7288 ; VA=006E122E
c3_at 0x214, 5, mov edx, strict dword 0x6e4644 ; VA=006E1233
c3_at 0x219, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1238
c3_at 0x21b, 2, mov esi, dword [eax] ; VA=006E123A
c3_at 0x21d, 3, call dword [byte esi + 0x30] ; VA=006E123C
c3_at 0x220, 5, mov ecx, strict dword 0x6e72a8 ; VA=006E123F
c3_at 0x225, 5, mov edx, strict dword 0x6e46a0 ; VA=006E1244
c3_at 0x22a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1249
c3_at 0x22c, 2, mov esi, dword [eax] ; VA=006E124B
c3_at 0x22e, 3, call dword [byte esi + 0x30] ; VA=006E124D
c3_at 0x231, 5, mov ecx, strict dword 0x6e72c8 ; VA=006E1250
c3_at 0x236, 5, mov edx, strict dword 0x6e470c ; VA=006E1255
c3_at 0x23b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E125A
c3_at 0x23d, 2, mov esi, dword [eax] ; VA=006E125C
c3_at 0x23f, 3, call dword [byte esi + 0x30] ; VA=006E125E
c3_at 0x242, 5, mov ecx, strict dword 0x6e72fc ; VA=006E1261
c3_at 0x247, 5, mov edx, strict dword 0x6e4764 ; VA=006E1266
c3_at 0x24c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E126B
c3_at 0x24e, 2, mov esi, dword [eax] ; VA=006E126D
c3_at 0x250, 3, call dword [byte esi + 0x30] ; VA=006E126F
c3_at 0x253, 5, mov ecx, strict dword 0x6e7324 ; VA=006E1272
c3_at 0x258, 5, mov edx, strict dword 0x6e47d0 ; VA=006E1277
c3_at 0x25d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E127C
c3_at 0x25f, 2, mov esi, dword [eax] ; VA=006E127E
c3_at 0x261, 3, call dword [byte esi + 0x30] ; VA=006E1280
c3_at 0x264, 5, mov ecx, strict dword 0x6e7350 ; VA=006E1283
c3_at 0x269, 5, mov edx, strict dword 0x6e4828 ; VA=006E1288
c3_at 0x26e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E128D
c3_at 0x270, 2, mov esi, dword [eax] ; VA=006E128F
c3_at 0x272, 3, call dword [byte esi + 0x30] ; VA=006E1291
c3_at 0x275, 5, mov ecx, strict dword 0x6e7370 ; VA=006E1294
c3_at 0x27a, 5, mov edx, strict dword 0x6e4890 ; VA=006E1299
c3_at 0x27f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E129E
c3_at 0x281, 2, mov esi, dword [eax] ; VA=006E12A0
c3_at 0x283, 3, call dword [byte esi + 0x30] ; VA=006E12A2
c3_at 0x286, 5, mov ecx, strict dword 0x6e73a4 ; VA=006E12A5
c3_at 0x28b, 5, mov edx, strict dword 0x6e48ec ; VA=006E12AA
c3_at 0x290, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E12AF
c3_at 0x292, 2, mov esi, dword [eax] ; VA=006E12B1
c3_at 0x294, 3, call dword [byte esi + 0x30] ; VA=006E12B3
c3_at 0x297, 5, mov ecx, strict dword 0x6e73cc ; VA=006E12B6
c3_at 0x29c, 5, mov edx, strict dword 0x6e495c ; VA=006E12BB
c3_at 0x2a1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E12C0
c3_at 0x2a3, 2, mov esi, dword [eax] ; VA=006E12C2
c3_at 0x2a5, 3, call dword [byte esi + 0x30] ; VA=006E12C4
c3_at 0x2a8, 5, mov ecx, strict dword 0x6e73ec ; VA=006E12C7
c3_at 0x2ad, 5, mov edx, strict dword 0x6e49b8 ; VA=006E12CC
c3_at 0x2b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E12D1
c3_at 0x2b4, 2, mov esi, dword [eax] ; VA=006E12D3
c3_at 0x2b6, 3, call dword [byte esi + 0x30] ; VA=006E12D5
c3_at 0x2b9, 5, mov ecx, strict dword 0x6e740c ; VA=006E12D8
c3_at 0x2be, 5, mov edx, strict dword 0x6e4a28 ; VA=006E12DD
c3_at 0x2c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E12E2
c3_at 0x2c5, 2, mov esi, dword [eax] ; VA=006E12E4
c3_at 0x2c7, 3, call dword [byte esi + 0x30] ; VA=006E12E6
c3_at 0x2ca, 5, mov ecx, strict dword 0x6e7440 ; VA=006E12E9
c3_at 0x2cf, 5, mov edx, strict dword 0x6e4a88 ; VA=006E12EE
c3_at 0x2d4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E12F3
c3_at 0x2d6, 2, mov esi, dword [eax] ; VA=006E12F5
c3_at 0x2d8, 3, call dword [byte esi + 0x30] ; VA=006E12F7
c3_at 0x2db, 5, mov ecx, strict dword 0x6e7468 ; VA=006E12FA
c3_at 0x2e0, 5, mov edx, strict dword 0x6e4b00 ; VA=006E12FF
c3_at 0x2e5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1304
c3_at 0x2e7, 2, mov esi, dword [eax] ; VA=006E1306
c3_at 0x2e9, 3, call dword [byte esi + 0x30] ; VA=006E1308
c3_at 0x2ec, 5, mov ecx, strict dword 0x6e749c ; VA=006E130B
c3_at 0x2f1, 5, mov edx, strict dword 0x6e4b60 ; VA=006E1310
c3_at 0x2f6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1315
c3_at 0x2f8, 2, mov esi, dword [eax] ; VA=006E1317
c3_at 0x2fa, 3, call dword [byte esi + 0x30] ; VA=006E1319
c3_at 0x2fd, 5, mov ecx, strict dword 0x6e74c4 ; VA=006E131C
c3_at 0x302, 5, mov edx, strict dword 0x6e4bd8 ; VA=006E1321
c3_at 0x307, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1326
c3_at 0x309, 2, mov esi, dword [eax] ; VA=006E1328
c3_at 0x30b, 3, call dword [byte esi + 0x30] ; VA=006E132A
c3_at 0x30e, 5, mov ecx, strict dword 0x6e74f8 ; VA=006E132D
c3_at 0x313, 5, mov edx, strict dword 0x6e4c34 ; VA=006E1332
c3_at 0x318, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1337
c3_at 0x31a, 2, mov esi, dword [eax] ; VA=006E1339
c3_at 0x31c, 3, call dword [byte esi + 0x30] ; VA=006E133B
c3_at 0x31f, 5, mov ecx, strict dword 0x6e7520 ; VA=006E133E
c3_at 0x324, 5, mov edx, strict dword 0x6e4ca8 ; VA=006E1343
c3_at 0x329, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1348
c3_at 0x32b, 2, mov esi, dword [eax] ; VA=006E134A
c3_at 0x32d, 3, call dword [byte esi + 0x30] ; VA=006E134C
c3_at 0x330, 5, mov ecx, strict dword 0x6e7540 ; VA=006E134F
c3_at 0x335, 5, mov edx, strict dword 0x6e4d08 ; VA=006E1354
c3_at 0x33a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1359
c3_at 0x33c, 2, mov esi, dword [eax] ; VA=006E135B
c3_at 0x33e, 3, call dword [byte esi + 0x30] ; VA=006E135D
c3_at 0x341, 5, mov ecx, strict dword 0x6e7560 ; VA=006E1360
c3_at 0x346, 5, mov edx, strict dword 0x6e4d7c ; VA=006E1365
c3_at 0x34b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E136A
c3_at 0x34d, 2, mov esi, dword [eax] ; VA=006E136C
c3_at 0x34f, 3, call dword [byte esi + 0x30] ; VA=006E136E
c3_at 0x352, 5, mov ecx, strict dword 0x6e7580 ; VA=006E1371
c3_at 0x357, 5, mov edx, strict dword 0x6e4ddc ; VA=006E1376
c3_at 0x35c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E137B
c3_at 0x35e, 2, mov esi, dword [eax] ; VA=006E137D
c3_at 0x360, 3, call dword [byte esi + 0x30] ; VA=006E137F
c3_at 0x363, 5, mov ecx, strict dword 0x6e75a0 ; VA=006E1382
c3_at 0x368, 5, mov edx, strict dword 0x6e4e54 ; VA=006E1387
c3_at 0x36d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E138C
c3_at 0x36f, 2, mov esi, dword [eax] ; VA=006E138E
c3_at 0x371, 3, call dword [byte esi + 0x30] ; VA=006E1390
c3_at 0x374, 5, mov ecx, strict dword 0x6e75c0 ; VA=006E1393
c3_at 0x379, 5, mov edx, strict dword 0x6e4eb8 ; VA=006E1398
c3_at 0x37e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E139D
c3_at 0x380, 2, mov esi, dword [eax] ; VA=006E139F
c3_at 0x382, 3, call dword [byte esi + 0x30] ; VA=006E13A1
c3_at 0x385, 5, mov ecx, strict dword 0x6e75e0 ; VA=006E13A4
c3_at 0x38a, 5, mov edx, strict dword 0x6e4f34 ; VA=006E13A9
c3_at 0x38f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E13AE
c3_at 0x391, 2, mov esi, dword [eax] ; VA=006E13B0
c3_at 0x393, 3, call dword [byte esi + 0x30] ; VA=006E13B2
c3_at 0x396, 5, mov ecx, strict dword 0x6e7614 ; VA=006E13B5
c3_at 0x39b, 5, mov edx, strict dword 0x6e4f94 ; VA=006E13BA
c3_at 0x3a0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E13BF
c3_at 0x3a2, 2, mov esi, dword [eax] ; VA=006E13C1
c3_at 0x3a4, 3, call dword [byte esi + 0x30] ; VA=006E13C3
c3_at 0x3a7, 5, mov ecx, strict dword 0x6e763c ; VA=006E13C6
c3_at 0x3ac, 5, mov edx, strict dword 0x6e500c ; VA=006E13CB
c3_at 0x3b1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E13D0
c3_at 0x3b3, 2, mov esi, dword [eax] ; VA=006E13D2
c3_at 0x3b5, 3, call dword [byte esi + 0x30] ; VA=006E13D4
c3_at 0x3b8, 5, mov ecx, strict dword 0x6e7670 ; VA=006E13D7
c3_at 0x3bd, 5, mov edx, strict dword 0x6e506c ; VA=006E13DC
c3_at 0x3c2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E13E1
c3_at 0x3c4, 2, mov esi, dword [eax] ; VA=006E13E3
c3_at 0x3c6, 3, call dword [byte esi + 0x30] ; VA=006E13E5
c3_at 0x3c9, 5, mov ecx, strict dword 0x6e7698 ; VA=006E13E8
c3_at 0x3ce, 5, mov edx, strict dword 0x6e50e8 ; VA=006E13ED
c3_at 0x3d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E13F2
c3_at 0x3d5, 2, mov esi, dword [eax] ; VA=006E13F4
c3_at 0x3d7, 3, call dword [byte esi + 0x30] ; VA=006E13F6
c3_at 0x3da, 5, mov ecx, strict dword 0x6e76cc ; VA=006E13F9
c3_at 0x3df, 5, mov edx, strict dword 0x6e5148 ; VA=006E13FE
c3_at 0x3e4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1403
c3_at 0x3e6, 2, mov esi, dword [eax] ; VA=006E1405
c3_at 0x3e8, 3, call dword [byte esi + 0x30] ; VA=006E1407
c3_at 0x3eb, 5, mov ecx, strict dword 0x6e76f4 ; VA=006E140A
c3_at 0x3f0, 5, mov edx, strict dword 0x6e51b0 ; VA=006E140F
c3_at 0x3f5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1414
c3_at 0x3f7, 2, mov esi, dword [eax] ; VA=006E1416
c3_at 0x3f9, 3, call dword [byte esi + 0x30] ; VA=006E1418
c3_at 0x3fc, 5, mov ecx, strict dword 0x6e7728 ; VA=006E141B
c3_at 0x401, 5, mov edx, strict dword 0x6e5210 ; VA=006E1420
c3_at 0x406, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1425
c3_at 0x408, 2, mov esi, dword [eax] ; VA=006E1427
c3_at 0x40a, 3, call dword [byte esi + 0x30] ; VA=006E1429
c3_at 0x40d, 5, mov ecx, strict dword 0x6e7750 ; VA=006E142C
c3_at 0x412, 5, mov edx, strict dword 0x6e527c ; VA=006E1431
c3_at 0x417, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1436
c3_at 0x419, 2, mov esi, dword [eax] ; VA=006E1438
c3_at 0x41b, 3, call dword [byte esi + 0x30] ; VA=006E143A
c3_at 0x41e, 5, mov ecx, strict dword 0x6e7784 ; VA=006E143D
c3_at 0x423, 5, mov edx, strict dword 0x6e52d8 ; VA=006E1442
c3_at 0x428, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1447
c3_at 0x42a, 2, mov esi, dword [eax] ; VA=006E1449
c3_at 0x42c, 3, call dword [byte esi + 0x30] ; VA=006E144B
c3_at 0x42f, 5, mov ecx, strict dword 0x6e77ac ; VA=006E144E
c3_at 0x434, 5, mov edx, strict dword 0x6e5340 ; VA=006E1453
c3_at 0x439, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1458
c3_at 0x43b, 2, mov esi, dword [eax] ; VA=006E145A
c3_at 0x43d, 3, call dword [byte esi + 0x30] ; VA=006E145C
c3_at 0x440, 5, mov ecx, strict dword 0x6e77cc ; VA=006E145F
c3_at 0x445, 5, mov edx, strict dword 0x6e53a4 ; VA=006E1464
c3_at 0x44a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1469
c3_at 0x44c, 2, mov esi, dword [eax] ; VA=006E146B
c3_at 0x44e, 3, call dword [byte esi + 0x30] ; VA=006E146D
c3_at 0x451, 5, mov ecx, strict dword 0x6e77e8 ; VA=006E1470
c3_at 0x456, 5, mov edx, strict dword 0x6e53f4 ; VA=006E1475
c3_at 0x45b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E147A
c3_at 0x45d, 2, mov esi, dword [eax] ; VA=006E147C
c3_at 0x45f, 3, call dword [byte esi + 0x30] ; VA=006E147E
c3_at 0x462, 5, mov ecx, strict dword 0x6e7804 ; VA=006E1481
c3_at 0x467, 5, mov edx, strict dword 0x6e5444 ; VA=006E1486
c3_at 0x46c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E148B
c3_at 0x46e, 2, mov esi, dword [eax] ; VA=006E148D
c3_at 0x470, 3, call dword [byte esi + 0x30] ; VA=006E148F
c3_at 0x473, 5, mov ecx, strict dword 0x6e7814 ; VA=006E1492
c3_at 0x478, 5, mov edx, strict dword 0x6e547c ; VA=006E1497
c3_at 0x47d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E149C
c3_at 0x47f, 2, mov esi, dword [eax] ; VA=006E149E
c3_at 0x481, 3, call dword [byte esi + 0x30] ; VA=006E14A0
c3_at 0x484, 5, mov ecx, strict dword 0x6e7830 ; VA=006E14A3
c3_at 0x489, 5, mov edx, strict dword 0x6e54c8 ; VA=006E14A8
c3_at 0x48e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E14AD
c3_at 0x490, 2, mov esi, dword [eax] ; VA=006E14AF
c3_at 0x492, 3, call dword [byte esi + 0x30] ; VA=006E14B1
c3_at 0x495, 5, mov ecx, strict dword 0x6e784c ; VA=006E14B4
c3_at 0x49a, 5, mov edx, strict dword 0x6e550c ; VA=006E14B9
c3_at 0x49f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E14BE
c3_at 0x4a1, 2, mov esi, dword [eax] ; VA=006E14C0
c3_at 0x4a3, 3, call dword [byte esi + 0x30] ; VA=006E14C2
c3_at 0x4a6, 5, mov ecx, strict dword 0x6e785c ; VA=006E14C5
c3_at 0x4ab, 5, mov edx, strict dword 0x6e5540 ; VA=006E14CA
c3_at 0x4b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E14CF
c3_at 0x4b2, 2, mov esi, dword [eax] ; VA=006E14D1
c3_at 0x4b4, 3, call dword [byte esi + 0x30] ; VA=006E14D3
c3_at 0x4b7, 5, mov ecx, strict dword 0x6e7878 ; VA=006E14D6
c3_at 0x4bc, 5, mov edx, strict dword 0x6e558c ; VA=006E14DB
c3_at 0x4c1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E14E0
c3_at 0x4c3, 2, mov esi, dword [eax] ; VA=006E14E2
c3_at 0x4c5, 3, call dword [byte esi + 0x30] ; VA=006E14E4
c3_at 0x4c8, 5, mov ecx, strict dword 0x6e7894 ; VA=006E14E7
c3_at 0x4cd, 5, mov edx, strict dword 0x6e55d8 ; VA=006E14EC
c3_at 0x4d2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E14F1
c3_at 0x4d4, 2, mov esi, dword [eax] ; VA=006E14F3
c3_at 0x4d6, 3, call dword [byte esi + 0x30] ; VA=006E14F5
c3_at 0x4d9, 5, mov ecx, strict dword 0x6e78a4 ; VA=006E14F8
c3_at 0x4de, 5, mov edx, strict dword 0x6e5608 ; VA=006E14FD
c3_at 0x4e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1502
c3_at 0x4e5, 2, mov esi, dword [eax] ; VA=006E1504
c3_at 0x4e7, 3, call dword [byte esi + 0x30] ; VA=006E1506
c3_at 0x4ea, 5, mov ecx, strict dword 0x6e78b4 ; VA=006E1509
c3_at 0x4ef, 5, mov edx, strict dword 0x6e5644 ; VA=006E150E
c3_at 0x4f4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1513
c3_at 0x4f6, 2, mov esi, dword [eax] ; VA=006E1515
c3_at 0x4f8, 3, call dword [byte esi + 0x30] ; VA=006E1517
c3_at 0x4fb, 5, mov ecx, strict dword 0x6e78d0 ; VA=006E151A
c3_at 0x500, 5, mov edx, strict dword 0x6e5680 ; VA=006E151F
c3_at 0x505, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1524
c3_at 0x507, 2, mov esi, dword [eax] ; VA=006E1526
c3_at 0x509, 3, call dword [byte esi + 0x30] ; VA=006E1528
c3_at 0x50c, 5, mov ecx, strict dword 0x6e78ec ; VA=006E152B
c3_at 0x511, 5, mov edx, strict dword 0x6e56c4 ; VA=006E1530
c3_at 0x516, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1535
c3_at 0x518, 2, mov esi, dword [eax] ; VA=006E1537
c3_at 0x51a, 3, call dword [byte esi + 0x30] ; VA=006E1539
c3_at 0x51d, 5, mov ecx, strict dword 0x6e7908 ; VA=006E153C
c3_at 0x522, 5, mov edx, strict dword 0x6e5700 ; VA=006E1541
c3_at 0x527, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1546
c3_at 0x529, 2, mov esi, dword [eax] ; VA=006E1548
c3_at 0x52b, 3, call dword [byte esi + 0x30] ; VA=006E154A
c3_at 0x52e, 5, mov ecx, strict dword 0x6e7924 ; VA=006E154D
c3_at 0x533, 5, mov edx, strict dword 0x6e5748 ; VA=006E1552
c3_at 0x538, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1557
c3_at 0x53a, 2, mov esi, dword [eax] ; VA=006E1559
c3_at 0x53c, 3, call dword [byte esi + 0x30] ; VA=006E155B
c3_at 0x53f, 5, mov ecx, strict dword 0x6e7940 ; VA=006E155E
c3_at 0x544, 5, mov edx, strict dword 0x6e5784 ; VA=006E1563
c3_at 0x549, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1568
c3_at 0x54b, 2, mov esi, dword [eax] ; VA=006E156A
c3_at 0x54d, 3, call dword [byte esi + 0x30] ; VA=006E156C
c3_at 0x550, 5, mov ecx, strict dword 0x6e795c ; VA=006E156F
c3_at 0x555, 5, mov edx, strict dword 0x6e57cc ; VA=006E1574
c3_at 0x55a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1579
c3_at 0x55c, 2, mov esi, dword [eax] ; VA=006E157B
c3_at 0x55e, 3, call dword [byte esi + 0x30] ; VA=006E157D
c3_at 0x561, 5, mov ecx, strict dword 0x6e796c ; VA=006E1580
c3_at 0x566, 5, mov edx, strict dword 0x6e580c ; VA=006E1585
c3_at 0x56b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E158A
c3_at 0x56d, 2, mov esi, dword [eax] ; VA=006E158C
c3_at 0x56f, 3, call dword [byte esi + 0x30] ; VA=006E158E
c3_at 0x572, 5, mov ecx, strict dword 0x6e7988 ; VA=006E1591
c3_at 0x577, 5, mov edx, strict dword 0x6e5848 ; VA=006E1596
c3_at 0x57c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E159B
c3_at 0x57e, 2, mov esi, dword [eax] ; VA=006E159D
c3_at 0x580, 3, call dword [byte esi + 0x30] ; VA=006E159F
c3_at 0x583, 5, mov ecx, strict dword 0x6e79a4 ; VA=006E15A2
c3_at 0x588, 5, mov edx, strict dword 0x6e5890 ; VA=006E15A7
c3_at 0x58d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E15AC
c3_at 0x58f, 2, mov esi, dword [eax] ; VA=006E15AE
c3_at 0x591, 3, call dword [byte esi + 0x30] ; VA=006E15B0
c3_at 0x594, 5, mov ecx, strict dword 0x6e79b4 ; VA=006E15B3
c3_at 0x599, 5, mov edx, strict dword 0x6e58d4 ; VA=006E15B8
c3_at 0x59e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E15BD
c3_at 0x5a0, 2, mov esi, dword [eax] ; VA=006E15BF
c3_at 0x5a2, 3, call dword [byte esi + 0x30] ; VA=006E15C1
c3_at 0x5a5, 5, mov ecx, strict dword 0x6e79cc ; VA=006E15C4
c3_at 0x5aa, 5, mov edx, strict dword 0x6e5920 ; VA=006E15C9
c3_at 0x5af, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E15CE
c3_at 0x5b1, 2, mov esi, dword [eax] ; VA=006E15D0
c3_at 0x5b3, 3, call dword [byte esi + 0x30] ; VA=006E15D2
c3_at 0x5b6, 5, mov ecx, strict dword 0x6e79ec ; VA=006E15D5
c3_at 0x5bb, 5, mov edx, strict dword 0x6e5960 ; VA=006E15DA
c3_at 0x5c0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E15DF
c3_at 0x5c2, 2, mov esi, dword [eax] ; VA=006E15E1
c3_at 0x5c4, 3, call dword [byte esi + 0x30] ; VA=006E15E3
c3_at 0x5c7, 5, mov ecx, strict dword 0x6e7a0c ; VA=006E15E6
c3_at 0x5cc, 5, mov edx, strict dword 0x6e59a8 ; VA=006E15EB
c3_at 0x5d1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E15F0
c3_at 0x5d3, 2, mov esi, dword [eax] ; VA=006E15F2
c3_at 0x5d5, 3, call dword [byte esi + 0x30] ; VA=006E15F4
c3_at 0x5d8, 5, mov ecx, strict dword 0x6e7a2c ; VA=006E15F7
c3_at 0x5dd, 5, mov edx, strict dword 0x6e59e8 ; VA=006E15FC
c3_at 0x5e2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1601
c3_at 0x5e4, 2, mov esi, dword [eax] ; VA=006E1603
c3_at 0x5e6, 3, call dword [byte esi + 0x30] ; VA=006E1605
c3_at 0x5e9, 5, mov ecx, strict dword 0x6e7a4c ; VA=006E1608
c3_at 0x5ee, 5, mov edx, strict dword 0x6e5a34 ; VA=006E160D
c3_at 0x5f3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1612
c3_at 0x5f5, 2, mov esi, dword [eax] ; VA=006E1614
c3_at 0x5f7, 3, call dword [byte esi + 0x30] ; VA=006E1616
c3_at 0x5fa, 5, mov ecx, strict dword 0x6e7a6c ; VA=006E1619
c3_at 0x5ff, 5, mov edx, strict dword 0x6e5a70 ; VA=006E161E
c3_at 0x604, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1623
c3_at 0x606, 2, mov esi, dword [eax] ; VA=006E1625
c3_at 0x608, 3, call dword [byte esi + 0x30] ; VA=006E1627
c3_at 0x60b, 5, mov ecx, strict dword 0x6e7a8c ; VA=006E162A
c3_at 0x610, 5, mov edx, strict dword 0x6e5ab8 ; VA=006E162F
c3_at 0x615, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1634
c3_at 0x617, 2, mov esi, dword [eax] ; VA=006E1636
c3_at 0x619, 3, call dword [byte esi + 0x30] ; VA=006E1638
c3_at 0x61c, 5, mov ecx, strict dword 0x6e7aac ; VA=006E163B
c3_at 0x621, 5, mov edx, strict dword 0x6e5afc ; VA=006E1640
c3_at 0x626, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1645
c3_at 0x628, 2, mov esi, dword [eax] ; VA=006E1647
c3_at 0x62a, 3, call dword [byte esi + 0x30] ; VA=006E1649
c3_at 0x62d, 5, mov ecx, strict dword 0x6e7acc ; VA=006E164C
c3_at 0x632, 5, mov edx, strict dword 0x6e5b48 ; VA=006E1651
c3_at 0x637, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1656
c3_at 0x639, 2, mov esi, dword [eax] ; VA=006E1658
c3_at 0x63b, 3, call dword [byte esi + 0x30] ; VA=006E165A
c3_at 0x63e, 5, mov ecx, strict dword 0x6e7aec ; VA=006E165D
c3_at 0x643, 5, mov edx, strict dword 0x6e5b88 ; VA=006E1662
c3_at 0x648, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1667
c3_at 0x64a, 2, mov esi, dword [eax] ; VA=006E1669
c3_at 0x64c, 3, call dword [byte esi + 0x30] ; VA=006E166B
c3_at 0x64f, 5, mov ecx, strict dword 0x6e7b0c ; VA=006E166E
c3_at 0x654, 5, mov edx, strict dword 0x6e5bd4 ; VA=006E1673
c3_at 0x659, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1678
c3_at 0x65b, 2, mov esi, dword [eax] ; VA=006E167A
c3_at 0x65d, 3, call dword [byte esi + 0x30] ; VA=006E167C
c3_at 0x660, 5, mov ecx, strict dword 0x6e7b2c ; VA=006E167F
c3_at 0x665, 5, mov edx, strict dword 0x6e5c18 ; VA=006E1684
c3_at 0x66a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E1689
c3_at 0x66c, 2, mov esi, dword [eax] ; VA=006E168B
c3_at 0x66e, 3, call dword [byte esi + 0x30] ; VA=006E168D
c3_at 0x671, 5, mov ecx, strict dword 0x6e7b4c ; VA=006E1690
c3_at 0x676, 5, mov edx, strict dword 0x6e5c64 ; VA=006E1695
c3_at 0x67b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E169A
c3_at 0x67d, 2, mov esi, dword [eax] ; VA=006E169C
c3_at 0x67f, 3, call dword [byte esi + 0x30] ; VA=006E169E
c3_at 0x682, 5, mov ecx, strict dword 0x6e7b88 ; VA=006E16A1
c3_at 0x687, 5, mov edx, strict dword 0x6e5c9c ; VA=006E16A6
c3_at 0x68c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E16AB
c3_at 0x68e, 2, mov esi, dword [eax] ; VA=006E16AD
c3_at 0x690, 3, call dword [byte esi + 0x30] ; VA=006E16AF
c3_at 0x693, 5, mov ecx, strict dword 0x6e7bc4 ; VA=006E16B2
c3_at 0x698, 5, mov edx, strict dword 0x6e5cd8 ; VA=006E16B7
c3_at 0x69d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E16BC
c3_at 0x69f, 2, mov esi, dword [eax] ; VA=006E16BE
c3_at 0x6a1, 3, call dword [byte esi + 0x30] ; VA=006E16C0
c3_at 0x6a4, 5, mov ecx, strict dword 0x6e7c00 ; VA=006E16C3
c3_at 0x6a9, 5, mov edx, strict dword 0x6e5d10 ; VA=006E16C8
c3_at 0x6ae, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E16CD
c3_at 0x6b0, 2, mov esi, dword [eax] ; VA=006E16CF
c3_at 0x6b2, 3, call dword [byte esi + 0x30] ; VA=006E16D1
c3_at 0x6b5, 5, mov ecx, strict dword 0x6e7c3c ; VA=006E16D4
c3_at 0x6ba, 5, mov edx, strict dword 0x6e5d4c ; VA=006E16D9
c3_at 0x6bf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E16DE
c3_at 0x6c1, 2, mov esi, dword [eax] ; VA=006E16E0
c3_at 0x6c3, 3, call dword [byte esi + 0x30] ; VA=006E16E2
c3_at 0x6c6, 5, mov ecx, strict dword 0x6e7c78 ; VA=006E16E5
c3_at 0x6cb, 5, mov edx, strict dword 0x6e5d88 ; VA=006E16EA
c3_at 0x6d0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E16EF
c3_at 0x6d2, 2, mov ebx, dword [eax] ; VA=006E16F1
c3_at 0x6d4, 3, call dword [byte ebx + 0x30] ; VA=006E16F3
c3_at 0x6d7, 2, mov al, strict byte 1 ; VA=006E16F6
c3_at 0x6d9, 1, pop esi ; VA=006E16F8
c3_at 0x6da, 1, pop ebx ; VA=006E16F9
c3_at 0x6db, 1, ret ; VA=006E16FA
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean) (script-declaration-storage-20261121
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[0], VA 006E16FC..006E1780
    dd -1, 123
    db `procedure QueryMachineSaveRuntimeToParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[1], VA 006E1780..006E1806
    dd -1, 125
    db `procedure QueryMachineLoadRuntimeFromParserFile(const filename : String; states, variables, queries, custom, quest : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineDestroy (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[2], VA 006E1808..006E182E
    dd -1, 29
    db `procedure QueryMachineDestroy`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSaveToParserFile(const filename : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[3], VA 006E1830..006E1878
    dd -1, 63
    db `procedure QueryMachineSaveToParserFile(const filename : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[4], VA 006E1878..006E18C2
    dd -1, 65
    db `procedure QueryMachineLoadFromParserFile(const filename : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineCustomSaveToParserFile(const filename : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[5], VA 006E18C4..006E1912
    dd -1, 69
    db `procedure QueryMachineCustomSaveToParserFile(const filename : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineCustomLoadFromParserFile(const filename : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[6], VA 006E1914..006E1964
    dd -1, 71
    db `procedure QueryMachineCustomLoadFromParserFile(const filename : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[7], VA 006E1964..006E199C
    dd -1, 47
    db ` function QueryMachineCustomQueryLast : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[8], VA 006E199C..006E19E6
    dd -1, 65
    db ` function QueryMachineCustomQueryGet(const id : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineCustomQueryDelete(const id : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[9], VA 006E19E8..006E1A2B
    dd -1, 58
    db `procedure QueryMachineCustomQueryDelete(const id : String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineCustomQueryDeleteLast (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[10], VA 006E1A2C..006E1A60
    dd -1, 43
    db `procedure QueryMachineCustomQueryDeleteLast`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[11], VA 006E1A60..006E1AAD
    dd -1, 68
    db ` function QueryMachineCustomQueryCreate(const id : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineCustomQueriesClear (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineCustomQueriesClear (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[12], VA 006E1AB0..006E1AE1
    dd -1, 40
    db `procedure QueryMachineCustomQueriesClear`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineCustomQueriesCount : Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineCustomQueriesCount : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[13], VA 006E1AE4..006E1B1F
    dd -1, 50
    db ` function QueryMachineCustomQueriesCount : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineGetStateMachineHandle : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[14], VA 006E1B20..006E1B5E
    dd -1, 53
    db ` function QueryMachineGetStateMachineHandle : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[15], VA 006E1B60..006E1BD7
    dd -1, 110
    db `procedure QueryMachineExecuteState(const state : String; const exechandle : Integer; const execevent : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineIsResultHandle(const handle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[16], VA 006E1BD8..006E1C27
    dd -1, 70
    db ` function QueryMachineIsResultHandle(const handle : Integer) : Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineIsQueryHandle(const handle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[17], VA 006E1C28..006E1C76
    dd -1, 69
    db ` function QueryMachineIsQueryHandle(const handle : Integer) : Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineIsExecutedEvent : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[18], VA 006E1C78..006E1CB0
    dd -1, 47
    db ` function QueryMachineIsExecutedEvent : Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[19], VA 006E1CB0..006E1CEA
    dd -1, 49
    db ` function QueryMachineGetExecutedHandle : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetExecutedEvent : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[20], VA 006E1CEC..006E1D24
    dd -1, 47
    db ` function QueryMachineGetExecutedEvent : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[21], VA 006E1D24..006E1D58
    dd -1, 43
    db ` function QueryMachineGetOnInitial : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[22], VA 006E1D58..006E1D97
    dd -1, 54
    db `procedure QueryMachineSetOnInitial(const val : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineGetOnAfterLoad : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[23], VA 006E1D98..006E1DCE
    dd -1, 45
    db ` function QueryMachineGetOnAfterLoad : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetOnAfterLoad(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[24], VA 006E1DD0..006E1E11
    dd -1, 56
    db `procedure QueryMachineSetOnAfterLoad(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetOnBeforeSave : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineGetOnBeforeSave : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[25], VA 006E1E14..006E1E4B
    dd -1, 46
    db ` function QueryMachineGetOnBeforeSave : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetOnBeforeSave(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[26], VA 006E1E4C..006E1E8E
    dd -1, 57
    db `procedure QueryMachineSetOnBeforeSave(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetCustomOnInitial : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[27], VA 006E1E90..006E1ECA
    dd -1, 49
    db ` function QueryMachineGetCustomOnInitial : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetCustomOnInitial(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[28], VA 006E1ECC..006E1F11
    dd -1, 60
    db `procedure QueryMachineSetCustomOnInitial(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetCustomOnAfterLoad : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineGetCustomOnAfterLoad : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[29], VA 006E1F14..006E1F50
    dd -1, 51
    db ` function QueryMachineGetCustomOnAfterLoad : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[30], VA 006E1F50..006E1F97
    dd -1, 62
    db `procedure QueryMachineSetCustomOnAfterLoad(const val : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineGetCustomOnBeforeSave : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[31], VA 006E1F98..006E1FD5
    dd -1, 52
    db ` function QueryMachineGetCustomOnBeforeSave : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetCustomOnBeforeSave(const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetCustomOnBeforeSave(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[32], VA 006E1FD8..006E2020
    dd -1, 63
    db `procedure QueryMachineSetCustomOnBeforeSave(const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[33], VA 006E2020..006E2059
    dd -1, 48
    db ` function QueryMachineGetQueriesHandle : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetCustomQueriesHandle : Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineGetCustomQueriesHandle : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[34], VA 006E205C..006E209B
    dd -1, 54
    db ` function QueryMachineGetCustomQueriesHandle : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[35], VA 006E209C..006E20EE
    dd -1, 73
    db ` function QueryMachineQueriesAdd(const querieshandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQueriesDelete(const querieshandle, index : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[36], VA 006E20F0..006E2142
    dd -1, 73
    db `procedure QueryMachineQueriesDelete(const querieshandle, index : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[37], VA 006E2144..006E21A0
    dd -1, 83
    db ` function QueryMachineQueriesInsert(const querieshandle, index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[38], VA 006E21A0..006E2202
    dd -1, 89
    db ` function QueryMachineQueriesRemove(const querieshandle, queryhandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueriesCount(const querieshandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[39], VA 006E2204..006E2258
    dd -1, 75
    db ` function QueryMachineQueriesCount(const querieshandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[40], VA 006E2258..006E22A2
    dd -1, 65
    db `procedure QueryMachineQueriesClear(const querieshandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[41], VA 006E22A4..006E230F
    dd -1, 98
    db ` function QueryMachineQueriesIndexOfByHandle(const querieshandle, queryhandle : Integer) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[42], VA 006E2310..006E237E
    dd -1, 101
    db ` function QueryMachineQueriesIndexOfByID(const querieshandle : Integer; const cid : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[43], VA 006E2380..006E23E0
    dd -1, 87
    db ` function QueryMachineQueriesGetByIndex(const querieshandle, index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[44], VA 006E23E0..006E244A
    dd -1, 97
    db ` function QueryMachineQueriesGetByID(const querieshandle : Integer; const cid : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[45], VA 006E244C..006E24BB
    dd -1, 102
    db ` function QueryMachineQueriesGetOrAddByID(const querieshandle : Integer; const cid : String) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[46], VA 006E24BC..006E2511
    dd -1, 76
    db ` function QueryMachineQueryGetQueries(const queryhandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[47], VA 006E2514..006E256E
    dd -1, 81
    db `procedure QueryMachineQueryAssign(const queryhandle, sourcequeryhandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[48], VA 006E2570..006E25ED
    dd -1, 116
    db `procedure QueryMachineQueryExecuteState(const queryhandle : Integer; const state : String; const execevent : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[49], VA 006E25F0..006E2640
    dd -1, 71
    db `procedure QueryMachineQueryDoCreateExecute(const queryhandle : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[50], VA 006E2640..006E2690
    dd -1, 71
    db `procedure QueryMachineQueryDoParserExecute(const queryhandle : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[51], VA 006E2690..006E26DF
    dd -1, 70
    db `procedure QueryMachineQueryDoCloseExecute(const queryhandle : Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[52], VA 006E26E0..006E2732
    dd -1, 73
    db `procedure QueryMachineQueryDoProgressExecute(const queryhandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[53], VA 006E2734..006E2789
    dd -1, 76
    db ` function QueryMachineQueryGetResults(const queryhandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetID(const queryhandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetID(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[54], VA 006E278C..006E27DB
    dd -1, 70
    db ` function QueryMachineQueryGetID(const queryhandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[55], VA 006E27DC..006E2836
    dd -1, 81
    db `procedure QueryMachineQuerySetID(const queryhandle : Integer; const cid : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetTable(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[56], VA 006E2838..006E288A
    dd -1, 73
    db ` function QueryMachineQueryGetTable(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[57], VA 006E288C..006E28EB
    dd -1, 86
    db `procedure QueryMachineQuerySetTable(const queryhandle : Integer; const table : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetKey(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[58], VA 006E28EC..006E293C
    dd -1, 71
    db ` function QueryMachineQueryGetKey(const queryhandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[59], VA 006E293C..006E2991
    dd -1, 76
    db ` function QueryMachineQueryGetKeyValue(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[60], VA 006E2994..006E29EF
    dd -1, 82
    db `procedure QueryMachineQuerySetKey(const queryhandle : Integer; const key : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[61], VA 006E29F0..006E2A44
    dd -1, 75
    db ` function QueryMachineQueryGetClear(const queryhandle : Integer) : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[62], VA 006E2A44..006E2AA4
    dd -1, 87
    db `procedure QueryMachineQuerySetClear(const queryhandle : Integer; const clear : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[63], VA 006E2AA4..006E2AFA
    dd -1, 77
    db ` function QueryMachineQueryGetHistory(const queryhandle : Integer) : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[64], VA 006E2AFC..006E2B60
    dd -1, 91
    db `procedure QueryMachineQuerySetHistory(const queryhandle : Integer; const history : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[65], VA 006E2B60..006E2BB1
    dd -1, 72
    db ` function QueryMachineQueryGetIcon(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[66], VA 006E2BB4..006E2C11
    dd -1, 84
    db `procedure QueryMachineQuerySetIcon(const queryhandle : Integer; const icon : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetStyle(const queryhandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetStyle(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[67], VA 006E2C14..006E2C66
    dd -1, 73
    db ` function QueryMachineQueryGetStyle(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[68], VA 006E2C68..006E2CC7
    dd -1, 86
    db `procedure QueryMachineQuerySetStyle(const queryhandle : Integer; const style : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetCaption(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[69], VA 006E2CC8..006E2D1C
    dd -1, 75
    db ` function QueryMachineQueryGetCaption(const queryhandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[70], VA 006E2D1C..006E2D75
    dd -1, 80
    db ` function QueryMachineQueryGetCaptionValue(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[71], VA 006E2D78..006E2DDB
    dd -1, 90
    db `procedure QueryMachineQuerySetCaption(const queryhandle : Integer; const caption : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[72], VA 006E2DDC..006E2E38
    dd -1, 83
    db ` function QueryMachineQueryGetBackgroundImage(const queryhandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[73], VA 006E2E38..006E2EAB
    dd -1, 106
    db `procedure QueryMachineQuerySetBackgroundImage(const queryhandle : Integer; const backgroundimage : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[74], VA 006E2EAC..006E2F02
    dd -1, 77
    db ` function QueryMachineQueryGetPriority(const queryhandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[75], VA 006E2F04..006E2F6A
    dd -1, 93
    db `procedure QueryMachineQuerySetPriority(const queryhandle : Integer; const priority : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[76], VA 006E2F6C..006E2FC1
    dd -1, 76
    db ` function QueryMachineQueryGetOnCreate(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[77], VA 006E2FC4..006E3029
    dd -1, 92
    db `procedure QueryMachineQuerySetOnCreate(const queryhandle : Integer; const oncreate : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[78], VA 006E302C..006E3081
    dd -1, 76
    db ` function QueryMachineQueryGetOnParser(const queryhandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[79], VA 006E3084..006E30E9
    dd -1, 92
    db `procedure QueryMachineQuerySetOnParser(const queryhandle : Integer; const onparser : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[80], VA 006E30EC..006E3140
    dd -1, 75
    db ` function QueryMachineQueryGetOnClose(const queryhandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[81], VA 006E3140..006E31A3
    dd -1, 90
    db `procedure QueryMachineQuerySetOnClose(const queryhandle : Integer; const onclose : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[82], VA 006E31A4..006E31FB
    dd -1, 78
    db ` function QueryMachineQueryGetOnProgress(const queryhandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[83], VA 006E31FC..006E3265
    dd -1, 96
    db `procedure QueryMachineQuerySetOnProgress(const queryhandle : Integer; const onprogress : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[84], VA 006E3268..006E32BC
    dd -1, 75
    db ` function QueryMachineQueryGetEnable(const queryhandle : Integer) : Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[85], VA 006E32BC..006E331E
    dd -1, 89
    db `procedure QueryMachineQuerySetEnable(const queryhandle : Integer; const enable : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[86], VA 006E3320..006E3375
    dd -1, 76
    db ` function QueryMachineQueryGetVisible(const queryhandle : Integer) : Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[87], VA 006E3378..006E33DC
    dd -1, 91
    db `procedure QueryMachineQuerySetVisible(const queryhandle : Integer; const visible : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[88], VA 006E33DC..006E3430
    dd -1, 75
    db ` function QueryMachineQueryGetUnique(const queryhandle : Integer) : Boolean`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[89], VA 006E3430..006E3492
    dd -1, 89
    db `procedure QueryMachineQuerySetUnique(const queryhandle : Integer; const unique : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[90], VA 006E3494..006E34EE
    dd -1, 81
    db ` function QueryMachineQueryGetUniqueEnable(const queryhandle : Integer) : Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[91], VA 006E34F0..006E355E
    dd -1, 101
    db `procedure QueryMachineQuerySetUniqueEnable(const queryhandle : Integer; const uniqueenable : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[92], VA 006E3560..006E35C0
    dd -1, 87
    db ` function QueryMachineQueryGetCustomParserHandle(const queryhandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[93], VA 006E35C0..006E3617
    dd -1, 78
    db ` function QueryMachineResultsGetQuery(const resultshandle : Integer) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[94], VA 006E3618..006E3678
    dd -1, 87
    db `procedure QueryMachineResultsAssign(const resultshandle, sourceresultshandle : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[95], VA 006E3678..006E36CA
    dd -1, 73
    db ` function QueryMachineResultsAdd(const resultshandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultsDelete(const resultshandle, index : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[96], VA 006E36CC..006E371E
    dd -1, 73
    db `procedure QueryMachineResultsDelete(const resultshandle, index : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[97], VA 006E3720..006E377C
    dd -1, 83
    db ` function QueryMachineResultsInsert(const resultshandle, index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[98], VA 006E377C..006E37DF
    dd -1, 90
    db ` function QueryMachineResultsRemove(const resultshandle, resulthandle : Integer) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultsCount(const resultshandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[99], VA 006E37E0..006E3834
    dd -1, 75
    db ` function QueryMachineResultsCount(const resultshandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[100], VA 006E3834..006E387E
    dd -1, 65
    db `procedure QueryMachineResultsClear(const resultshandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[101], VA 006E3880..006E38EC
    dd -1, 99
    db ` function QueryMachineResultsIndexOfByHandle(const resultshandle, resulthandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[102], VA 006E38EC..006E395A
    dd -1, 101
    db ` function QueryMachineResultsIndexOfByID(const resultshandle : Integer; const cid : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[103], VA 006E395C..006E39BC
    dd -1, 87
    db ` function QueryMachineResultsGetByIndex(const resultshandle, index : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[104], VA 006E39BC..006E3A26
    dd -1, 97
    db ` function QueryMachineResultsGetByID(const resultshandle : Integer; const cid : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[105], VA 006E3A28..006E3A97
    dd -1, 102
    db ` function QueryMachineResultsGetOrAddByID(const resultshandle : Integer; const cid : String) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetResults(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[106], VA 006E3A98..006E3AEF
    dd -1, 78
    db ` function QueryMachineResultGetResults(const resulthandle : Integer) : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[107], VA 006E3AF0..006E3B45
    dd -1, 76
    db ` function QueryMachineResultGetQuery(const resulthandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[108], VA 006E3B48..006E3BA5
    dd -1, 84
    db `procedure QueryMachineResultAssign(const resulthandle, sourceresulthandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[109], VA 006E3BA8..006E3C27
    dd -1, 118
    db `procedure QueryMachineResultExecuteState(const resulthandle : Integer; const state : String; const execevent : String)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoParserExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[110], VA 006E3C28..006E3C7A
    dd -1, 73
    db `procedure QueryMachineResultDoParserExecute(const resulthandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[111], VA 006E3C7C..006E3CCE
    dd -1, 73
    db `procedure QueryMachineResultDoCreateExecute(const resulthandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[112], VA 006E3CD0..006E3D22
    dd -1, 73
    db `procedure QueryMachineResultDoSelectExecute(const resulthandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[113], VA 006E3D24..006E3D7D
    dd -1, 80
    db `procedure QueryMachineResultDoTargetCollideExecute(const resulthandle : Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[114], VA 006E3D80..006E3DDB
    dd -1, 82
    db `procedure QueryMachineResultDoTargetUncollideExecute(const resulthandle : Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[115], VA 006E3DDC..006E3E2D
    dd -1, 72
    db ` function QueryMachineResultGetID(const resulthandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[116], VA 006E3E30..006E3E8C
    dd -1, 83
    db `procedure QueryMachineResultSetID(const resulthandle : Integer; const cid : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[117], VA 006E3E8C..006E3EE0
    dd -1, 75
    db ` function QueryMachineResultGetTable(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[118], VA 006E3EE0..006E3F41
    dd -1, 88
    db `procedure QueryMachineResultSetTable(const resulthandle : Integer; const table : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetKey(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetKey(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[119], VA 006E3F44..006E3F96
    dd -1, 73
    db ` function QueryMachineResultGetKey(const resulthandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[120], VA 006E3F98..006E3FEF
    dd -1, 78
    db ` function QueryMachineResultGetKeyValue(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[121], VA 006E3FF0..006E404D
    dd -1, 84
    db `procedure QueryMachineResultSetKey(const resulthandle : Integer; const key : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[122], VA 006E4050..006E40A6
    dd -1, 77
    db ` function QueryMachineResultGetEnable(const resulthandle : Integer) : Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[123], VA 006E40A8..006E410C
    dd -1, 91
    db `procedure QueryMachineResultSetEnable(const resulthandle : Integer; const enable : Boolean)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[124], VA 006E410C..006E4163
    dd -1, 78
    db ` function QueryMachineResultGetVisible(const resulthandle : Integer) : Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[125], VA 006E4164..006E41CA
    dd -1, 93
    db `procedure QueryMachineResultSetVisible(const resulthandle : Integer; const visible : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[126], VA 006E41CC..006E4224
    dd -1, 79
    db ` function QueryMachineResultGetNextQuery(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[127], VA 006E4224..006E428D
    dd -1, 96
    db `procedure QueryMachineResultSetNextQuery(const resulthandle : Integer; const nextQuery : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetIcon(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetIcon(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[128], VA 006E4290..006E42E3
    dd -1, 74
    db ` function QueryMachineResultGetIcon(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[129], VA 006E42E4..006E4343
    dd -1, 86
    db `procedure QueryMachineResultSetIcon(const resulthandle : Integer; const icon : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetStyle(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[130], VA 006E4344..006E4398
    dd -1, 75
    db ` function QueryMachineResultGetStyle(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[131], VA 006E4398..006E43F9
    dd -1, 88
    db `procedure QueryMachineResultSetStyle(const resulthandle : Integer; const style : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetOnParser(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetOnParser(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[132], VA 006E43FC..006E4453
    dd -1, 78
    db ` function QueryMachineResultGetOnParser(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[133], VA 006E4454..006E44BB
    dd -1, 94
    db `procedure QueryMachineResultSetOnParser(const resulthandle : Integer; const onparser : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[134], VA 006E44BC..006E4513
    dd -1, 78
    db ` function QueryMachineResultGetOnCreate(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[135], VA 006E4514..006E457B
    dd -1, 94
    db `procedure QueryMachineResultSetOnCreate(const resulthandle : Integer; const oncreate : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[136], VA 006E457C..006E45D3
    dd -1, 78
    db ` function QueryMachineResultGetOnSelect(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[137], VA 006E45D4..006E463B
    dd -1, 94
    db `procedure QueryMachineResultSetOnSelect(const resulthandle : Integer; const onselect : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[138], VA 006E463C..006E4696
    dd -1, 81
    db ` function QueryMachineResultGetTagInteger(const resulthandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[139], VA 006E4698..006E4704
    dd -1, 99
    db `procedure QueryMachineResultSetTagInteger(const resulthandle : Integer; const taginteger : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[140], VA 006E4704..006E475C
    dd -1, 79
    db ` function QueryMachineResultGetTagString(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[141], VA 006E475C..006E47C5
    dd -1, 96
    db `procedure QueryMachineResultSetTagString(const resulthandle : Integer; const tagstring : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[142], VA 006E47C8..006E481E
    dd -1, 77
    db ` function QueryMachineResultGetTagFloat(const resulthandle : Integer) : Float`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[143], VA 006E4820..006E4886
    dd -1, 93
    db `procedure QueryMachineResultSetTagFloat(const resulthandle : Integer; const tagfloat : Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[144], VA 006E4888..006E48E3
    dd -1, 82
    db ` function QueryMachineResultGetTargetObject(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[145], VA 006E48E4..006E4953
    dd -1, 102
    db `procedure QueryMachineResultSetTargetObject(const resulthandle : Integer; const targetobject : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[146], VA 006E4954..006E49B0
    dd -1, 83
    db ` function QueryMachineResultGetTargetUniqID(const resulthandle : Integer) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[147], VA 006E49B0..006E4A20
    dd -1, 103
    db `procedure QueryMachineResultSetTargetUniqID(const resulthandle : Integer; const targetuniqid : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[148], VA 006E4A20..006E4A7F
    dd -1, 86
    db ` function QueryMachineResultGetTargetPlayerName(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[149], VA 006E4A80..006E4AF7
    dd -1, 110
    db `procedure QueryMachineResultSetTargetPlayerName(const resulthandle : Integer; const targetplayername : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[150], VA 006E4AF8..006E4B57
    dd -1, 86
    db ` function QueryMachineResultGetTargetCustomName(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[151], VA 006E4B58..006E4BCF
    dd -1, 110
    db `procedure QueryMachineResultSetTargetCustomName(const resulthandle : Integer; const targetcustomname : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[152], VA 006E4BD0..006E4C2C
    dd -1, 83
    db ` function QueryMachineResultGetTargetQueryID(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[153], VA 006E4C2C..006E4C9D
    dd -1, 104
    db `procedure QueryMachineResultSetTargetQueryID(const resulthandle : Integer; const targetqueryid : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[154], VA 006E4CA0..006E4CFE
    dd -1, 85
    db ` function QueryMachineResultGetTargetMarkerID(const resulthandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[155], VA 006E4D00..006E4D74
    dd -1, 107
    db `procedure QueryMachineResultSetTargetMarkerID(const resulthandle : Integer; const targetmarkerid : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[156], VA 006E4D74..006E4DD3
    dd -1, 86
    db ` function QueryMachineResultGetTargetDoCollide(const resulthandle : Integer) : Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[157], VA 006E4DD4..006E4E4A
    dd -1, 109
    db `procedure QueryMachineResultSetTargetDoCollide(const resulthandle : Integer; const targetdocollide : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[158], VA 006E4E4C..006E4EAD
    dd -1, 88
    db ` function QueryMachineResultGetTargetDoUncollide(const resulthandle : Integer) : Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[159], VA 006E4EB0..006E4F2A
    dd -1, 113
    db `procedure QueryMachineResultSetTargetDoUncollide(const resulthandle : Integer; const targetdouncollide : Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[160], VA 006E4F2C..006E4F8A
    dd -1, 85
    db ` function QueryMachineResultGetTargetOnCollide(const resulthandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[161], VA 006E4F8C..006E5001
    dd -1, 108
    db `procedure QueryMachineResultSetTargetOnCollide(const resulthandle : Integer; const targetoncollide : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[162], VA 006E5004..006E5064
    dd -1, 87
    db ` function QueryMachineResultGetTargetOnUncollide(const resulthandle : Integer) : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[163], VA 006E5064..006E50DD
    dd -1, 112
    db `procedure QueryMachineResultSetTargetOnUncollide(const resulthandle : Integer; const targetonuncollide : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[164], VA 006E50E0..006E513D
    dd -1, 84
    db ` function QueryMachineResultGetDisableQueryID(const resulthandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[165], VA 006E5140..006E51A8
    dd -1, 95
    db `procedure QueryMachineResultSetDisableQueryID(const resulthandle : Integer; const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[166], VA 006E51A8..006E5206
    dd -1, 85
    db ` function QueryMachineResultGetDisableResultID(const resulthandle : Integer) : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[167], VA 006E5208..006E5271
    dd -1, 96
    db `procedure QueryMachineResultSetDisableResultID(const resulthandle : Integer; const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[168], VA 006E5274..006E52CF
    dd -1, 82
    db ` function QueryMachineResultGetNextResultID(const resulthandle : Integer) : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[169], VA 006E52D0..006E5336
    dd -1, 93
    db `procedure QueryMachineResultSetNextResultID(const resulthandle : Integer; const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[170], VA 006E5338..006E539A
    dd -1, 89
    db ` function QueryMachineResultGetCustomParserHandle(const resulthandle : Integer) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuestSaveToParserFile(const filename : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[171], VA 006E539C..006E53E9
    dd -1, 68
    db `procedure QueryMachineQuestSaveToParserFile(const filename : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuestLoadFromParserFile(const filename : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuestLoadFromParserFile(const filename : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[172], VA 006E53EC..006E543B
    dd -1, 70
    db `procedure QueryMachineQuestLoadFromParserFile(const filename : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQuestQueryLast : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[173], VA 006E543C..006E5473
    dd -1, 46
    db ` function QueryMachineQuestQueryLast : Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQuestQueryGet(const id : String) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[174], VA 006E5474..006E54BD
    dd -1, 64
    db ` function QueryMachineQuestQueryGet(const id : String) : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuestQueryDelete(const id : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineQuestQueryDelete(const id : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[175], VA 006E54C0..006E5502
    dd -1, 57
    db `procedure QueryMachineQuestQueryDelete(const id : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineQuestQueryDeleteLast (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[176], VA 006E5504..006E5537
    dd -1, 42
    db `procedure QueryMachineQuestQueryDeleteLast`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineQuestQueryCreate(const id : String) : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[177], VA 006E5538..006E5584
    dd -1, 67
    db ` function QueryMachineQuestQueryCreate(const id : String) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[178], VA 006E5584..006E55D0
    dd -1, 67
    db ` function QueryMachineQuestQueryAddNew(const id : String) : Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[179], VA 006E55D0..006E5600
    dd -1, 39
    db `procedure QueryMachineQuestQueriesClear`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[180], VA 006E5600..006E563A
    dd -1, 49
    db ` function QueryMachineQuestQueriesCount : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnInitial : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[181], VA 006E563C..006E5675
    dd -1, 48
    db ` function QueryMachineGetQuestOnInitial : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnInitial(const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnInitial(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[182], VA 006E5678..006E56BC
    dd -1, 59
    db `procedure QueryMachineSetQuestOnInitial(const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[183], VA 006E56BC..006E56F7
    dd -1, 50
    db ` function QueryMachineGetQuestOnAfterLoad : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnAfterLoad(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[184], VA 006E56F8..006E573E
    dd -1, 61
    db `procedure QueryMachineSetQuestOnAfterLoad(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnBeforeSave : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[185], VA 006E5740..006E577C
    dd -1, 51
    db ` function QueryMachineGetQuestOnBeforeSave : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[186], VA 006E577C..006E57C3
    dd -1, 62
    db `procedure QueryMachineSetQuestOnBeforeSave(const val : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineGetQuestQueriesHandle : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[187], VA 006E57C4..006E5802
    dd -1, 53
    db ` function QueryMachineGetQuestQueriesHandle : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnProgress : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[188], VA 006E5804..006E583E
    dd -1, 49
    db ` function QueryMachineGetQuestOnProgress : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnProgress(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[189], VA 006E5840..006E5885
    dd -1, 60
    db `procedure QueryMachineSetQuestOnProgress(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestProgressInterval : Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineGetQuestProgressInterval : Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[190], VA 006E5888..006E58C9
    dd -1, 56
    db ` function QueryMachineGetQuestProgressInterval : Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestProgressInterval(const val : Integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestProgressInterval(const val : Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[191], VA 006E58CC..006E5918
    dd -1, 67
    db `procedure QueryMachineSetQuestProgressInterval(const val : Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[192], VA 006E5918..006E5955
    dd -1, 52
    db ` function QueryMachineGetQuestOnAfterBattle : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnAfterBattle(const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnAfterBattle(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[193], VA 006E5958..006E59A0
    dd -1, 63
    db `procedure QueryMachineSetQuestOnAfterBattle(const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[194], VA 006E59A0..006E59DE
    dd -1, 53
    db ` function QueryMachineGetQuestOnBeforeBattle : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnBeforeBattle(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[195], VA 006E59E0..006E5A29
    dd -1, 64
    db `procedure QueryMachineSetQuestOnBeforeBattle(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnChangeArmy : String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnChangeArmy : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[196], VA 006E5A2C..006E5A68
    dd -1, 51
    db ` function QueryMachineGetQuestOnChangeArmy : String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[197], VA 006E5A68..006E5AAF
    dd -1, 62
    db `procedure QueryMachineSetQuestOnChangeArmy(const val : String)`
    db 0
    db C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnChangeInventory : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[198], VA 006E5AB0..006E5AF1
    dd -1, 56
    db ` function QueryMachineGetQuestOnChangeInventory : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnChangeInventory(const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnChangeInventory(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[199], VA 006E5AF4..006E5B40
    dd -1, 67
    db `procedure QueryMachineSetQuestOnChangeInventory(const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[200], VA 006E5B40..006E5B7F
    dd -1, 54
    db ` function QueryMachineGetQuestOnCollideObject : String`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnCollideObject(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[201], VA 006E5B80..006E5BCA
    dd -1, 65
    db `procedure QueryMachineSetQuestOnCollideObject(const val : String)`
    db 0
    dw C3AlignZero27 ; zero alignment before function QueryMachineGetQuestOnUncollideObject : String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[202], VA 006E5BCC..006E5C0D
    dd -1, 56
    db ` function QueryMachineGetQuestOnUncollideObject : String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnUncollideObject(const val : String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineSetQuestOnUncollideObject(const val : String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[203], VA 006E5C10..006E5C5C
    dd -1, 67
    db `procedure QueryMachineSetQuestOnUncollideObject(const val : String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[204], VA 006E5C5C..006E5C94
    dd -1, 47
    db `procedure QueryMachineExecuteQuestOnAfterBattle`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[205], VA 006E5C94..006E5CCD
    dd -1, 48
    db `procedure QueryMachineExecuteQuestOnBeforeBattle`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineExecuteQuestOnChangeArmy (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure QueryMachineExecuteQuestOnChangeArmy (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[206], VA 006E5CD0..006E5D07
    dd -1, 46
    db `procedure QueryMachineExecuteQuestOnChangeArmy`
    db 0
    db C3AlignZero27 ; zero alignment before procedure QueryMachineExecuteQuestOnChangeInventory (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[207], VA 006E5D08..006E5D44
    dd -1, 51
    db `procedure QueryMachineExecuteQuestOnChangeInventory`
    db 0
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[208], VA 006E5D44..006E5D7E
    dd -1, 49
    db `procedure QueryMachineExecuteQuestOnCollideObject`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure QueryMachineExecuteQuestOnUncollideObject (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterQueryMachine[209], VA 006E5D80..006E5DBC
    dd -1, 51
    db `procedure QueryMachineExecuteQuestOnUncollideObject`
    db 0
c3_at 0x4d9d, 1, push ebp ; VA=006E5DBC
c3_at 0x4d9e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5DBD
c3_at 0x4da0, 3, mov al, byte [byte ebp + 0x10] ; VA=006E5DBF
c3_at 0x4da3, 1, push eax ; VA=006E5DC2
c3_at 0x4da4, 3, mov al, byte [byte ebp + 0x14] ; VA=006E5DC3
c3_at 0x4da7, 1, push eax ; VA=006E5DC6
c3_at 0x4da8, 3, mov al, byte [byte ebp + 0x18] ; VA=006E5DC7
c3_at 0x4dab, 1, push eax ; VA=006E5DCA
c3_at 0x4dac, 3, mov al, byte [byte ebp + 0x1c] ; VA=006E5DCB
c3_at 0x4daf, 1, push eax ; VA=006E5DCE
c3_at 0x4db0, 5, call near 0x705944 ; VA=006E5DCF
c3_at 0x4db5, 5, call near 0x705e48 ; VA=006E5DD4
c3_at 0x4dba, 3, mov cl, byte [byte ebp + 0xc] ; VA=006E5DD9
c3_at 0x4dbd, 3, mov edx, dword [byte ebp + 8] ; VA=006E5DDC
c3_at 0x4dc0, 5, call near 0x5e40e8 ; VA=006E5DDF
c3_at 0x4dc5, 1, pop ebp ; VA=006E5DE4
c3_at 0x4dc6, 3, ret 0x18 ; VA=006E5DE5
c3_at 0x4dc9, 1, push ebp ; VA=006E5DE8
c3_at 0x4dca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5DE9
c3_at 0x4dcc, 3, mov al, byte [byte ebp + 0x10] ; VA=006E5DEB
c3_at 0x4dcf, 1, push eax ; VA=006E5DEE
c3_at 0x4dd0, 3, mov al, byte [byte ebp + 0x14] ; VA=006E5DEF
c3_at 0x4dd3, 1, push eax ; VA=006E5DF2
c3_at 0x4dd4, 3, mov al, byte [byte ebp + 0x18] ; VA=006E5DF3
c3_at 0x4dd7, 1, push eax ; VA=006E5DF6
c3_at 0x4dd8, 3, mov al, byte [byte ebp + 0x1c] ; VA=006E5DF7
c3_at 0x4ddb, 1, push eax ; VA=006E5DFA
c3_at 0x4ddc, 5, call near 0x705944 ; VA=006E5DFB
c3_at 0x4de1, 5, call near 0x705e48 ; VA=006E5E00
c3_at 0x4de6, 3, mov cl, byte [byte ebp + 0xc] ; VA=006E5E05
c3_at 0x4de9, 3, mov edx, dword [byte ebp + 8] ; VA=006E5E08
c3_at 0x4dec, 5, call near 0x5e4594 ; VA=006E5E0B
c3_at 0x4df1, 1, pop ebp ; VA=006E5E10
c3_at 0x4df2, 3, ret 0x18 ; VA=006E5E11
c3_at 0x4df5, 5, call near 0x705944 ; VA=006E5E14
c3_at 0x4dfa, 5, call near 0x705e8c ; VA=006E5E19
c3_at 0x4dff, 1, ret ; VA=006E5E1E
    D7_linker_align 1
c3_at 0x4e01, 1, push ebp ; VA=006E5E20
c3_at 0x4e02, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5E21
c3_at 0x4e04, 5, call near 0x705944 ; VA=006E5E23
c3_at 0x4e09, 5, call near 0x705e48 ; VA=006E5E28
c3_at 0x4e0e, 3, mov edx, dword [byte ebp + 8] ; VA=006E5E2D
c3_at 0x4e11, 5, call near 0x5e3518 ; VA=006E5E30
c3_at 0x4e16, 1, pop ebp ; VA=006E5E35
c3_at 0x4e17, 3, ret 4 ; VA=006E5E36
    D7_linker_align 3
c3_at 0x4e1d, 1, push ebp ; VA=006E5E3C
c3_at 0x4e1e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5E3D
c3_at 0x4e20, 5, call near 0x705944 ; VA=006E5E3F
c3_at 0x4e25, 5, call near 0x705e48 ; VA=006E5E44
c3_at 0x4e2a, 3, mov edx, dword [byte ebp + 8] ; VA=006E5E49
c3_at 0x4e2d, 5, call near 0x5e3574 ; VA=006E5E4C
c3_at 0x4e32, 1, pop ebp ; VA=006E5E51
c3_at 0x4e33, 3, ret 4 ; VA=006E5E52
    D7_linker_align 3
c3_at 0x4e39, 1, push ebp ; VA=006E5E58
c3_at 0x4e3a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5E59
c3_at 0x4e3c, 5, call near 0x705944 ; VA=006E5E5B
c3_at 0x4e41, 5, call near 0x705e48 ; VA=006E5E60
c3_at 0x4e46, 3, mov edx, dword [byte ebp + 8] ; VA=006E5E65
c3_at 0x4e49, 5, call near 0x5e36e4 ; VA=006E5E68
c3_at 0x4e4e, 1, pop ebp ; VA=006E5E6D
c3_at 0x4e4f, 3, ret 4 ; VA=006E5E6E
    D7_linker_align 3
c3_at 0x4e55, 1, push ebp ; VA=006E5E74
c3_at 0x4e56, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5E75
c3_at 0x4e58, 5, call near 0x705944 ; VA=006E5E77
c3_at 0x4e5d, 5, call near 0x705e48 ; VA=006E5E7C
c3_at 0x4e62, 3, mov edx, dword [byte ebp + 8] ; VA=006E5E81
c3_at 0x4e65, 5, call near 0x5e37f8 ; VA=006E5E84
c3_at 0x4e6a, 1, pop ebp ; VA=006E5E89
c3_at 0x4e6b, 3, ret 4 ; VA=006E5E8A
    D7_linker_align 3
c3_at 0x4e71, 5, call near 0x705944 ; VA=006E5E90
c3_at 0x4e76, 5, call near 0x705e48 ; VA=006E5E95
c3_at 0x4e7b, 5, call near 0x5e3620 ; VA=006E5E9A
c3_at 0x4e80, 1, ret ; VA=006E5E9F
c3_at 0x4e81, 1, push ebp ; VA=006E5EA0
c3_at 0x4e82, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5EA1
c3_at 0x4e84, 5, call near 0x705944 ; VA=006E5EA3
c3_at 0x4e89, 5, call near 0x705e48 ; VA=006E5EA8
c3_at 0x4e8e, 3, mov edx, dword [byte ebp + 8] ; VA=006E5EAD
c3_at 0x4e91, 5, call near 0x5e3640 ; VA=006E5EB0
c3_at 0x4e96, 1, pop ebp ; VA=006E5EB5
c3_at 0x4e97, 3, ret 4 ; VA=006E5EB6
    D7_linker_align 3
c3_at 0x4e9d, 1, push ebp ; VA=006E5EBC
c3_at 0x4e9e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5EBD
c3_at 0x4ea0, 5, call near 0x705944 ; VA=006E5EBF
c3_at 0x4ea5, 5, call near 0x705e48 ; VA=006E5EC4
c3_at 0x4eaa, 3, mov edx, dword [byte ebp + 8] ; VA=006E5EC9
c3_at 0x4ead, 5, call near 0x5e364c ; VA=006E5ECC
c3_at 0x4eb2, 1, pop ebp ; VA=006E5ED1
c3_at 0x4eb3, 3, ret 4 ; VA=006E5ED2
    D7_linker_align 3
c3_at 0x4eb9, 5, call near 0x705944 ; VA=006E5ED8
c3_at 0x4ebe, 5, call near 0x705e48 ; VA=006E5EDD
c3_at 0x4ec3, 5, call near 0x5e366c ; VA=006E5EE2
c3_at 0x4ec8, 1, ret ; VA=006E5EE7
c3_at 0x4ec9, 1, push ebp ; VA=006E5EE8
c3_at 0x4eca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5EE9
c3_at 0x4ecc, 5, call near 0x705944 ; VA=006E5EEB
c3_at 0x4ed1, 5, call near 0x705e48 ; VA=006E5EF0
c3_at 0x4ed6, 3, mov edx, dword [byte ebp + 8] ; VA=006E5EF5
c3_at 0x4ed9, 5, call near 0x5e3694 ; VA=006E5EF8
c3_at 0x4ede, 1, pop ebp ; VA=006E5EFD
c3_at 0x4edf, 3, ret 4 ; VA=006E5EFE
    D7_linker_align 3
c3_at 0x4ee5, 5, call near 0x705944 ; VA=006E5F04
c3_at 0x4eea, 5, call near 0x705e48 ; VA=006E5F09
c3_at 0x4eef, 5, call near 0x5e36cc ; VA=006E5F0E
c3_at 0x4ef4, 1, ret ; VA=006E5F13
c3_at 0x4ef5, 5, call near 0x705944 ; VA=006E5F14
c3_at 0x4efa, 5, call near 0x705e48 ; VA=006E5F19
c3_at 0x4eff, 5, call near 0x5e36d8 ; VA=006E5F1E
c3_at 0x4f04, 1, ret ; VA=006E5F23
c3_at 0x4f05, 5, call near 0x705944 ; VA=006E5F24
c3_at 0x4f0a, 5, call near 0x705e48 ; VA=006E5F29
c3_at 0x4f0f, 3, mov eax, dword [byte eax + 0x30] ; VA=006E5F2E
c3_at 0x4f12, 1, ret ; VA=006E5F31
opaque 0x4f13, 0x2e5332, 0x2
c3_at 0x4f15, 1, push ebp ; VA=006E5F34
c3_at 0x4f16, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5F35
c3_at 0x4f18, 1, push ebx ; VA=006E5F37
c3_at 0x4f19, 1, push esi ; VA=006E5F38
c3_at 0x4f1a, 1, push edi ; VA=006E5F39
c3_at 0x4f1b, 3, mov esi, dword [byte ebp + 0xc] ; VA=006E5F3A
c3_at 0x4f1e, 3, mov edi, dword [byte ebp + 8] ; VA=006E5F3D
c3_at 0x4f21, 2, push strict byte 0 ; VA=006E5F40
c3_at 0x4f23, 5, mov eax, dword [dword 0x8fcb94] ; VA=006E5F42
c3_at 0x4f28, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006E5F47
c3_at 0x4f2b, 5, mov edx, strict dword 7 ; VA=006E5F4A
c3_at 0x4f30, 5, call near 0x895358 ; VA=006E5F4F
c3_at 0x4f35, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E5F54
c3_at 0x4f37, 5, call near 0x705944 ; VA=006E5F56
c3_at 0x4f3c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006E5F5B
c3_at 0x4f3e, 5, call near 0x705fb8 ; VA=006E5F5D
c3_at 0x4f43, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E5F62
c3_at 0x4f45, 2, je short 0x6e5f7c ; VA=006E5F64
c3_at 0x4f47, 1, push ebx ; VA=006E5F66
c3_at 0x4f48, 5, call near 0x705944 ; VA=006E5F67
c3_at 0x4f4d, 5, call near 0x705e48 ; VA=006E5F6C
c3_at 0x4f52, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006E5F71
c3_at 0x4f54, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006E5F73
c3_at 0x4f56, 5, call near 0x5e2ae0 ; VA=006E5F75
c3_at 0x4f5b, 2, jmp short 0x6e5fb6 ; VA=006E5F7A
c3_at 0x4f5d, 5, call near 0x705944 ; VA=006E5F7C
c3_at 0x4f62, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006E5F81
c3_at 0x4f64, 5, call near 0x705f70 ; VA=006E5F83
c3_at 0x4f69, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E5F88
c3_at 0x4f6b, 2, je short 0x6e5fa2 ; VA=006E5F8A
c3_at 0x4f6d, 1, push ebx ; VA=006E5F8C
c3_at 0x4f6e, 5, call near 0x705944 ; VA=006E5F8D
c3_at 0x4f73, 5, call near 0x705e48 ; VA=006E5F92
c3_at 0x4f78, 2, c3rr 0x8b, ecx, esi ; mov ecx, esi ; VA=006E5F97
c3_at 0x4f7a, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006E5F99
c3_at 0x4f7c, 5, call near 0x5e2ae0 ; VA=006E5F9B
c3_at 0x4f81, 2, jmp short 0x6e5fb6 ; VA=006E5FA0
c3_at 0x4f83, 1, push ebx ; VA=006E5FA2
c3_at 0x4f84, 5, call near 0x705944 ; VA=006E5FA3
c3_at 0x4f89, 5, call near 0x705e48 ; VA=006E5FA8
c3_at 0x4f8e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E5FAD
c3_at 0x4f90, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006E5FAF
c3_at 0x4f92, 5, call near 0x5e2ae0 ; VA=006E5FB1
c3_at 0x4f97, 1, pop edi ; VA=006E5FB6
c3_at 0x4f98, 1, pop esi ; VA=006E5FB7
c3_at 0x4f99, 1, pop ebx ; VA=006E5FB8
c3_at 0x4f9a, 1, pop ebp ; VA=006E5FB9
c3_at 0x4f9b, 3, ret 0xc ; VA=006E5FBA
opaque 0x4f9e, 0x2e53bd, 0x3
c3_at 0x4fa1, 1, push ebp ; VA=006E5FC0
c3_at 0x4fa2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5FC1
c3_at 0x4fa4, 5, call near 0x705944 ; VA=006E5FC3
c3_at 0x4fa9, 3, mov edx, dword [byte ebp + 8] ; VA=006E5FC8
c3_at 0x4fac, 5, call near 0x705f70 ; VA=006E5FCB
c3_at 0x4fb1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E5FD0
c3_at 0x4fb3, 3, setne al ; VA=006E5FD2
c3_at 0x4fb6, 1, pop ebp ; VA=006E5FD5
c3_at 0x4fb7, 3, ret 4 ; VA=006E5FD6
    D7_linker_align 3
c3_at 0x4fbd, 1, push ebp ; VA=006E5FDC
c3_at 0x4fbe, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E5FDD
c3_at 0x4fc0, 5, call near 0x705944 ; VA=006E5FDF
c3_at 0x4fc5, 3, mov edx, dword [byte ebp + 8] ; VA=006E5FE4
c3_at 0x4fc8, 5, call near 0x705fb8 ; VA=006E5FE7
c3_at 0x4fcd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E5FEC
c3_at 0x4fcf, 3, setne al ; VA=006E5FEE
c3_at 0x4fd2, 1, pop ebp ; VA=006E5FF1
c3_at 0x4fd3, 3, ret 4 ; VA=006E5FF2
    D7_linker_align 3
c3_at 0x4fd9, 5, call near 0x705944 ; VA=006E5FF8
c3_at 0x4fde, 5, call near 0x705e48 ; VA=006E5FFD
c3_at 0x4fe3, 4, cmp dword [byte eax + 0x34], strict byte 0 ; VA=006E6002
c3_at 0x4fe7, 3, setne al ; VA=006E6006
c3_at 0x4fea, 1, ret ; VA=006E6009
    D7_linker_align 2
c3_at 0x4fed, 5, call near 0x705944 ; VA=006E600C
c3_at 0x4ff2, 5, call near 0x705e48 ; VA=006E6011
c3_at 0x4ff7, 3, mov eax, dword [byte eax + 0x34] ; VA=006E6016
c3_at 0x4ffa, 3, mov eax, dword [byte eax + 4] ; VA=006E6019
c3_at 0x4ffd, 1, ret ; VA=006E601C
opaque 0x4ffe, 0x2e541d, 0x3
c3_at 0x5001, 1, push ebp ; VA=006E6020
c3_at 0x5002, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6021
c3_at 0x5004, 5, call near 0x705944 ; VA=006E6023
c3_at 0x5009, 5, call near 0x705e48 ; VA=006E6028
c3_at 0x500e, 3, mov eax, dword [byte eax + 0x34] ; VA=006E602D
c3_at 0x5011, 4, movzx eax, byte [byte eax + 8] ; VA=006E6030
c3_at 0x5015, 6, mov edx, dword [dword 0x8fcb94] ; VA=006E6034
c3_at 0x501b, 3, mov edx, dword [edx + eax*4] ; VA=006E603A
c3_at 0x501e, 3, mov eax, dword [byte ebp + 8] ; VA=006E603D
c3_at 0x5021, 5, call near 0x405454 ; VA=006E6040
c3_at 0x5026, 1, pop ebp ; VA=006E6045
c3_at 0x5027, 3, ret 4 ; VA=006E6046
opaque 0x502a, 0x2e5449, 0x3
c3_at 0x502d, 1, push ebp ; VA=006E604C
c3_at 0x502e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E604D
c3_at 0x5030, 5, call near 0x705944 ; VA=006E604F
c3_at 0x5035, 5, call near 0x705e48 ; VA=006E6054
c3_at 0x503a, 3, mov edx, dword [byte eax + 0x40] ; VA=006E6059
c3_at 0x503d, 3, mov eax, dword [byte ebp + 8] ; VA=006E605C
c3_at 0x5040, 5, call near 0x405454 ; VA=006E605F
c3_at 0x5045, 1, pop ebp ; VA=006E6064
c3_at 0x5046, 3, ret 4 ; VA=006E6065
c3_at 0x5049, 1, push ebp ; VA=006E6068
c3_at 0x504a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6069
c3_at 0x504c, 5, call near 0x705944 ; VA=006E606B
c3_at 0x5051, 5, call near 0x705e48 ; VA=006E6070
c3_at 0x5056, 3, add eax, strict byte 0x40 ; VA=006E6075
c3_at 0x5059, 3, mov edx, dword [byte ebp + 8] ; VA=006E6078
c3_at 0x505c, 5, call near 0x405454 ; VA=006E607B
c3_at 0x5061, 1, pop ebp ; VA=006E6080
c3_at 0x5062, 3, ret 4 ; VA=006E6081
c3_at 0x5065, 1, push ebp ; VA=006E6084
c3_at 0x5066, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6085
c3_at 0x5068, 5, call near 0x705944 ; VA=006E6087
c3_at 0x506d, 5, call near 0x705e48 ; VA=006E608C
c3_at 0x5072, 3, mov edx, dword [byte eax + 0x44] ; VA=006E6091
c3_at 0x5075, 3, mov eax, dword [byte ebp + 8] ; VA=006E6094
c3_at 0x5078, 5, call near 0x405454 ; VA=006E6097
c3_at 0x507d, 1, pop ebp ; VA=006E609C
c3_at 0x507e, 3, ret 4 ; VA=006E609D
c3_at 0x5081, 1, push ebp ; VA=006E60A0
c3_at 0x5082, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E60A1
c3_at 0x5084, 5, call near 0x705944 ; VA=006E60A3
c3_at 0x5089, 5, call near 0x705e48 ; VA=006E60A8
c3_at 0x508e, 3, add eax, strict byte 0x44 ; VA=006E60AD
c3_at 0x5091, 3, mov edx, dword [byte ebp + 8] ; VA=006E60B0
c3_at 0x5094, 5, call near 0x405454 ; VA=006E60B3
c3_at 0x5099, 1, pop ebp ; VA=006E60B8
c3_at 0x509a, 3, ret 4 ; VA=006E60B9
c3_at 0x509d, 1, push ebp ; VA=006E60BC
c3_at 0x509e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E60BD
c3_at 0x50a0, 5, call near 0x705944 ; VA=006E60BF
c3_at 0x50a5, 5, call near 0x705e48 ; VA=006E60C4
c3_at 0x50aa, 3, mov edx, dword [byte eax + 0x48] ; VA=006E60C9
c3_at 0x50ad, 3, mov eax, dword [byte ebp + 8] ; VA=006E60CC
c3_at 0x50b0, 5, call near 0x405454 ; VA=006E60CF
c3_at 0x50b5, 1, pop ebp ; VA=006E60D4
c3_at 0x50b6, 3, ret 4 ; VA=006E60D5
c3_at 0x50b9, 1, push ebp ; VA=006E60D8
c3_at 0x50ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E60D9
c3_at 0x50bc, 5, call near 0x705944 ; VA=006E60DB
c3_at 0x50c1, 5, call near 0x705e48 ; VA=006E60E0
c3_at 0x50c6, 3, add eax, strict byte 0x48 ; VA=006E60E5
c3_at 0x50c9, 3, mov edx, dword [byte ebp + 8] ; VA=006E60E8
c3_at 0x50cc, 5, call near 0x405454 ; VA=006E60EB
c3_at 0x50d1, 1, pop ebp ; VA=006E60F0
c3_at 0x50d2, 3, ret 4 ; VA=006E60F1
c3_at 0x50d5, 1, push ebp ; VA=006E60F4
c3_at 0x50d6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E60F5
c3_at 0x50d8, 5, call near 0x705944 ; VA=006E60F7
c3_at 0x50dd, 5, call near 0x705e48 ; VA=006E60FC
c3_at 0x50e2, 3, mov edx, dword [byte eax + 0x58] ; VA=006E6101
c3_at 0x50e5, 3, mov eax, dword [byte ebp + 8] ; VA=006E6104
c3_at 0x50e8, 5, call near 0x405454 ; VA=006E6107
c3_at 0x50ed, 1, pop ebp ; VA=006E610C
c3_at 0x50ee, 3, ret 4 ; VA=006E610D
c3_at 0x50f1, 1, push ebp ; VA=006E6110
c3_at 0x50f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6111
c3_at 0x50f4, 5, call near 0x705944 ; VA=006E6113
c3_at 0x50f9, 5, call near 0x705e48 ; VA=006E6118
c3_at 0x50fe, 3, add eax, strict byte 0x58 ; VA=006E611D
c3_at 0x5101, 3, mov edx, dword [byte ebp + 8] ; VA=006E6120
c3_at 0x5104, 5, call near 0x405454 ; VA=006E6123
c3_at 0x5109, 1, pop ebp ; VA=006E6128
c3_at 0x510a, 3, ret 4 ; VA=006E6129
c3_at 0x510d, 1, push ebp ; VA=006E612C
c3_at 0x510e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E612D
c3_at 0x5110, 5, call near 0x705944 ; VA=006E612F
c3_at 0x5115, 5, call near 0x705e48 ; VA=006E6134
c3_at 0x511a, 3, mov edx, dword [byte eax + 0x5c] ; VA=006E6139
c3_at 0x511d, 3, mov eax, dword [byte ebp + 8] ; VA=006E613C
c3_at 0x5120, 5, call near 0x405454 ; VA=006E613F
c3_at 0x5125, 1, pop ebp ; VA=006E6144
c3_at 0x5126, 3, ret 4 ; VA=006E6145
c3_at 0x5129, 1, push ebp ; VA=006E6148
c3_at 0x512a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6149
c3_at 0x512c, 5, call near 0x705944 ; VA=006E614B
c3_at 0x5131, 5, call near 0x705e48 ; VA=006E6150
c3_at 0x5136, 3, add eax, strict byte 0x5c ; VA=006E6155
c3_at 0x5139, 3, mov edx, dword [byte ebp + 8] ; VA=006E6158
c3_at 0x513c, 5, call near 0x405454 ; VA=006E615B
c3_at 0x5141, 1, pop ebp ; VA=006E6160
c3_at 0x5142, 3, ret 4 ; VA=006E6161
c3_at 0x5145, 1, push ebp ; VA=006E6164
c3_at 0x5146, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6165
c3_at 0x5148, 5, call near 0x705944 ; VA=006E6167
c3_at 0x514d, 5, call near 0x705e48 ; VA=006E616C
c3_at 0x5152, 3, mov edx, dword [byte eax + 0x60] ; VA=006E6171
c3_at 0x5155, 3, mov eax, dword [byte ebp + 8] ; VA=006E6174
c3_at 0x5158, 5, call near 0x405454 ; VA=006E6177
c3_at 0x515d, 1, pop ebp ; VA=006E617C
c3_at 0x515e, 3, ret 4 ; VA=006E617D
c3_at 0x5161, 1, push ebp ; VA=006E6180
c3_at 0x5162, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6181
c3_at 0x5164, 5, call near 0x705944 ; VA=006E6183
c3_at 0x5169, 5, call near 0x705e48 ; VA=006E6188
c3_at 0x516e, 3, add eax, strict byte 0x60 ; VA=006E618D
c3_at 0x5171, 3, mov edx, dword [byte ebp + 8] ; VA=006E6190
c3_at 0x5174, 5, call near 0x405454 ; VA=006E6193
c3_at 0x5179, 1, pop ebp ; VA=006E6198
c3_at 0x517a, 3, ret 4 ; VA=006E6199
c3_at 0x517d, 5, call near 0x705944 ; VA=006E619C
c3_at 0x5182, 5, call near 0x705e48 ; VA=006E61A1
c3_at 0x5187, 3, mov eax, dword [byte eax + 0x4c] ; VA=006E61A6
c3_at 0x518a, 1, ret ; VA=006E61A9
    D7_linker_align 2
c3_at 0x518d, 5, call near 0x705944 ; VA=006E61AC
c3_at 0x5192, 5, call near 0x705e48 ; VA=006E61B1
c3_at 0x5197, 3, mov eax, dword [byte eax + 0x54] ; VA=006E61B6
c3_at 0x519a, 1, ret ; VA=006E61B9
opaque 0x519b, 0x2e55ba, 0x2
c3_at 0x519d, 1, push ebp ; VA=006E61BC
c3_at 0x519e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E61BD
c3_at 0x51a0, 1, push ebx ; VA=006E61BF
c3_at 0x51a1, 5, call near 0x705944 ; VA=006E61C0
c3_at 0x51a6, 3, mov edx, dword [byte ebp + 8] ; VA=006E61C5
c3_at 0x51a9, 5, call near 0x705f28 ; VA=006E61C8
c3_at 0x51ae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E61CD
c3_at 0x51b0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E61CF
c3_at 0x51b2, 2, je short 0x6e61dc ; VA=006E61D1
c3_at 0x51b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E61D3
c3_at 0x51b6, 5, call near 0x5e25bc ; VA=006E61D5
c3_at 0x51bb, 2, jmp short 0x6e61de ; VA=006E61DA
c3_at 0x51bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E61DC
c3_at 0x51bf, 1, pop ebx ; VA=006E61DE
c3_at 0x51c0, 1, pop ebp ; VA=006E61DF
c3_at 0x51c1, 3, ret 4 ; VA=006E61E0
opaque 0x51c4, 0x2e55e3, 0x1
c3_at 0x51c5, 1, push ebp ; VA=006E61E4
c3_at 0x51c6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E61E5
c3_at 0x51c8, 5, call near 0x705944 ; VA=006E61E7
c3_at 0x51cd, 3, mov edx, dword [byte ebp + 8] ; VA=006E61EC
c3_at 0x51d0, 5, call near 0x705f28 ; VA=006E61EF
c3_at 0x51d5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E61F4
c3_at 0x51d7, 2, je short 0x6e6200 ; VA=006E61F6
c3_at 0x51d9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E61F8
c3_at 0x51dc, 5, call near 0x5e263c ; VA=006E61FB
c3_at 0x51e1, 1, pop ebp ; VA=006E6200
c3_at 0x51e2, 3, ret 8 ; VA=006E6201
c3_at 0x51e5, 1, push ebp ; VA=006E6204
c3_at 0x51e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6205
c3_at 0x51e8, 1, push ebx ; VA=006E6207
c3_at 0x51e9, 5, call near 0x705944 ; VA=006E6208
c3_at 0x51ee, 3, mov edx, dword [byte ebp + 8] ; VA=006E620D
c3_at 0x51f1, 5, call near 0x705f28 ; VA=006E6210
c3_at 0x51f6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6215
c3_at 0x51f8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6217
c3_at 0x51fa, 2, je short 0x6e6227 ; VA=006E6219
c3_at 0x51fc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E621B
c3_at 0x51ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E621E
c3_at 0x5201, 5, call near 0x5e2654 ; VA=006E6220
c3_at 0x5206, 2, jmp short 0x6e6229 ; VA=006E6225
c3_at 0x5208, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6227
c3_at 0x520a, 1, pop ebx ; VA=006E6229
c3_at 0x520b, 1, pop ebp ; VA=006E622A
c3_at 0x520c, 3, ret 8 ; VA=006E622B
opaque 0x520f, 0x2e562e, 0x2
c3_at 0x5211, 1, push ebp ; VA=006E6230
c3_at 0x5212, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6231
c3_at 0x5214, 1, push ebx ; VA=006E6233
c3_at 0x5215, 5, call near 0x705944 ; VA=006E6234
c3_at 0x521a, 3, mov edx, dword [byte ebp + 8] ; VA=006E6239
c3_at 0x521d, 5, call near 0x705f28 ; VA=006E623C
c3_at 0x5222, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6241
c3_at 0x5224, 5, call near 0x705944 ; VA=006E6243
c3_at 0x5229, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6248
c3_at 0x522c, 5, call near 0x705fb8 ; VA=006E624B
c3_at 0x5231, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6250
c3_at 0x5233, 2, je short 0x6e6263 ; VA=006E6252
c3_at 0x5235, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6254
c3_at 0x5237, 2, je short 0x6e6263 ; VA=006E6256
c3_at 0x5239, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E6258
c3_at 0x523b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E625A
c3_at 0x523d, 5, call near 0x5e26dc ; VA=006E625C
c3_at 0x5242, 2, jmp short 0x6e6266 ; VA=006E6261
c3_at 0x5244, 3, or eax, strict byte 0xffffffff ; VA=006E6263
c3_at 0x5247, 1, pop ebx ; VA=006E6266
c3_at 0x5248, 1, pop ebp ; VA=006E6267
c3_at 0x5249, 3, ret 8 ; VA=006E6268
    D7_linker_align 1
c3_at 0x524d, 1, push ebp ; VA=006E626C
c3_at 0x524e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E626D
c3_at 0x5250, 5, call near 0x705944 ; VA=006E626F
c3_at 0x5255, 3, mov edx, dword [byte ebp + 8] ; VA=006E6274
c3_at 0x5258, 5, call near 0x705f28 ; VA=006E6277
c3_at 0x525d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E627C
c3_at 0x525f, 2, je short 0x6e6287 ; VA=006E627E
c3_at 0x5261, 5, call near 0x5e26e8 ; VA=006E6280
c3_at 0x5266, 2, jmp short 0x6e6289 ; VA=006E6285
c3_at 0x5268, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6287
c3_at 0x526a, 1, pop ebp ; VA=006E6289
c3_at 0x526b, 3, ret 4 ; VA=006E628A
    D7_linker_align 3
c3_at 0x5271, 1, push ebp ; VA=006E6290
c3_at 0x5272, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6291
c3_at 0x5274, 5, call near 0x705944 ; VA=006E6293
c3_at 0x5279, 3, mov edx, dword [byte ebp + 8] ; VA=006E6298
c3_at 0x527c, 5, call near 0x705f28 ; VA=006E629B
c3_at 0x5281, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E62A0
c3_at 0x5283, 2, je short 0x6e62a9 ; VA=006E62A2
c3_at 0x5285, 5, call near 0x5e26f0 ; VA=006E62A4
c3_at 0x528a, 1, pop ebp ; VA=006E62A9
c3_at 0x528b, 3, ret 4 ; VA=006E62AA
    D7_linker_align 3
c3_at 0x5291, 1, push ebp ; VA=006E62B0
c3_at 0x5292, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E62B1
c3_at 0x5294, 1, push ebx ; VA=006E62B3
c3_at 0x5295, 5, call near 0x705944 ; VA=006E62B4
c3_at 0x529a, 3, mov edx, dword [byte ebp + 8] ; VA=006E62B9
c3_at 0x529d, 5, call near 0x705f28 ; VA=006E62BC
c3_at 0x52a2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E62C1
c3_at 0x52a4, 5, call near 0x705944 ; VA=006E62C3
c3_at 0x52a9, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E62C8
c3_at 0x52ac, 5, call near 0x705fb8 ; VA=006E62CB
c3_at 0x52b1, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E62D0
c3_at 0x52b3, 2, je short 0x6e62e3 ; VA=006E62D2
c3_at 0x52b5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E62D4
c3_at 0x52b7, 2, je short 0x6e62e3 ; VA=006E62D6
c3_at 0x52b9, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E62D8
c3_at 0x52bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E62DA
c3_at 0x52bd, 5, call near 0x5e26fc ; VA=006E62DC
c3_at 0x52c2, 2, jmp short 0x6e62e6 ; VA=006E62E1
c3_at 0x52c4, 3, or eax, strict byte 0xffffffff ; VA=006E62E3
c3_at 0x52c7, 1, pop ebx ; VA=006E62E6
c3_at 0x52c8, 1, pop ebp ; VA=006E62E7
c3_at 0x52c9, 3, ret 8 ; VA=006E62E8
    D7_linker_align 1
c3_at 0x52cd, 1, push ebp ; VA=006E62EC
c3_at 0x52ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E62ED
c3_at 0x52d0, 5, call near 0x705944 ; VA=006E62EF
c3_at 0x52d5, 3, mov edx, dword [byte ebp + 8] ; VA=006E62F4
c3_at 0x52d8, 5, call near 0x705f28 ; VA=006E62F7
c3_at 0x52dd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E62FC
c3_at 0x52df, 2, je short 0x6e630a ; VA=006E62FE
c3_at 0x52e1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6300
c3_at 0x52e4, 5, call near 0x5e2708 ; VA=006E6303
c3_at 0x52e9, 2, jmp short 0x6e630d ; VA=006E6308
c3_at 0x52eb, 3, or eax, strict byte 0xffffffff ; VA=006E630A
c3_at 0x52ee, 1, pop ebp ; VA=006E630D
c3_at 0x52ef, 3, ret 8 ; VA=006E630E
opaque 0x52f2, 0x2e5711, 0x3
c3_at 0x52f5, 1, push ebp ; VA=006E6314
c3_at 0x52f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6315
c3_at 0x52f8, 1, push ebx ; VA=006E6317
c3_at 0x52f9, 5, call near 0x705944 ; VA=006E6318
c3_at 0x52fe, 3, mov edx, dword [byte ebp + 8] ; VA=006E631D
c3_at 0x5301, 5, call near 0x705f28 ; VA=006E6320
c3_at 0x5306, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6325
c3_at 0x5308, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6327
c3_at 0x530a, 2, je short 0x6e6337 ; VA=006E6329
c3_at 0x530c, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E632B
c3_at 0x530f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E632E
c3_at 0x5311, 5, call near 0x5e2750 ; VA=006E6330
c3_at 0x5316, 2, jmp short 0x6e6339 ; VA=006E6335
c3_at 0x5318, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6337
c3_at 0x531a, 1, pop ebx ; VA=006E6339
c3_at 0x531b, 1, pop ebp ; VA=006E633A
c3_at 0x531c, 3, ret 8 ; VA=006E633B
opaque 0x531f, 0x2e573e, 0x2
c3_at 0x5321, 1, push ebp ; VA=006E6340
c3_at 0x5322, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6341
c3_at 0x5324, 1, push ebx ; VA=006E6343
c3_at 0x5325, 5, call near 0x705944 ; VA=006E6344
c3_at 0x532a, 3, mov edx, dword [byte ebp + 8] ; VA=006E6349
c3_at 0x532d, 5, call near 0x705f28 ; VA=006E634C
c3_at 0x5332, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6351
c3_at 0x5334, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6353
c3_at 0x5336, 2, je short 0x6e6363 ; VA=006E6355
c3_at 0x5338, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6357
c3_at 0x533b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E635A
c3_at 0x533d, 5, call near 0x5e2774 ; VA=006E635C
c3_at 0x5342, 2, jmp short 0x6e6365 ; VA=006E6361
c3_at 0x5344, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6363
c3_at 0x5346, 1, pop ebx ; VA=006E6365
c3_at 0x5347, 1, pop ebp ; VA=006E6366
c3_at 0x5348, 3, ret 8 ; VA=006E6367
opaque 0x534b, 0x2e576a, 0x2
c3_at 0x534d, 1, push ebp ; VA=006E636C
c3_at 0x534e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E636D
c3_at 0x5350, 1, push ebx ; VA=006E636F
c3_at 0x5351, 5, call near 0x705944 ; VA=006E6370
c3_at 0x5356, 3, mov edx, dword [byte ebp + 8] ; VA=006E6375
c3_at 0x5359, 5, call near 0x705f28 ; VA=006E6378
c3_at 0x535e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E637D
c3_at 0x5360, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E637F
c3_at 0x5362, 2, je short 0x6e638f ; VA=006E6381
c3_at 0x5364, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6383
c3_at 0x5367, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6386
c3_at 0x5369, 5, call near 0x5e27c4 ; VA=006E6388
c3_at 0x536e, 2, jmp short 0x6e6391 ; VA=006E638D
c3_at 0x5370, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E638F
c3_at 0x5372, 1, pop ebx ; VA=006E6391
c3_at 0x5373, 1, pop ebp ; VA=006E6392
c3_at 0x5374, 3, ret 8 ; VA=006E6393
opaque 0x5377, 0x2e5796, 0x2
c3_at 0x5379, 1, push ebp ; VA=006E6398
c3_at 0x537a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6399
c3_at 0x537c, 5, call near 0x705944 ; VA=006E639B
c3_at 0x5381, 3, mov edx, dword [byte ebp + 8] ; VA=006E63A0
c3_at 0x5384, 5, call near 0x705fb8 ; VA=006E63A3
c3_at 0x5389, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E63A8
c3_at 0x538b, 2, je short 0x6e63b1 ; VA=006E63AA
c3_at 0x538d, 3, mov eax, dword [byte eax + 4] ; VA=006E63AC
c3_at 0x5390, 2, jmp short 0x6e63b3 ; VA=006E63AF
c3_at 0x5392, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E63B1
c3_at 0x5394, 1, pop ebp ; VA=006E63B3
c3_at 0x5395, 3, ret 4 ; VA=006E63B4
    D7_linker_align 1
c3_at 0x5399, 1, push ebp ; VA=006E63B8
c3_at 0x539a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E63B9
c3_at 0x539c, 1, push ebx ; VA=006E63BB
c3_at 0x539d, 5, call near 0x705944 ; VA=006E63BC
c3_at 0x53a2, 3, mov edx, dword [byte ebp + 8] ; VA=006E63C1
c3_at 0x53a5, 5, call near 0x705fb8 ; VA=006E63C4
c3_at 0x53aa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E63C9
c3_at 0x53ac, 5, call near 0x705944 ; VA=006E63CB
c3_at 0x53b1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E63D0
c3_at 0x53b4, 5, call near 0x705fb8 ; VA=006E63D3
c3_at 0x53b9, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E63D8
c3_at 0x53bb, 2, je short 0x6e63e9 ; VA=006E63DA
c3_at 0x53bd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E63DC
c3_at 0x53bf, 2, je short 0x6e63e9 ; VA=006E63DE
c3_at 0x53c1, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E63E0
c3_at 0x53c3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E63E2
c3_at 0x53c5, 5, call near 0x5e1ce0 ; VA=006E63E4
c3_at 0x53ca, 1, pop ebx ; VA=006E63E9
c3_at 0x53cb, 1, pop ebp ; VA=006E63EA
c3_at 0x53cc, 3, ret 8 ; VA=006E63EB
opaque 0x53cf, 0x2e57ee, 0x2
c3_at 0x53d1, 1, push ebp ; VA=006E63F0
c3_at 0x53d2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E63F1
c3_at 0x53d4, 1, push ebx ; VA=006E63F3
c3_at 0x53d5, 2, push strict byte 0 ; VA=006E63F4
c3_at 0x53d7, 5, mov eax, dword [dword 0x8fcb94] ; VA=006E63F6
c3_at 0x53dc, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006E63FB
c3_at 0x53df, 5, mov edx, strict dword 7 ; VA=006E63FE
c3_at 0x53e4, 5, call near 0x895358 ; VA=006E6403
c3_at 0x53e9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6408
c3_at 0x53eb, 5, call near 0x705944 ; VA=006E640A
c3_at 0x53f0, 3, mov edx, dword [byte ebp + 8] ; VA=006E640F
c3_at 0x53f3, 5, call near 0x705fb8 ; VA=006E6412
c3_at 0x53f8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6417
c3_at 0x53fa, 2, je short 0x6e6425 ; VA=006E6419
c3_at 0x53fc, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006E641B
c3_at 0x53fe, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E641D
c3_at 0x5401, 5, call near 0x5e2470 ; VA=006E6420
c3_at 0x5406, 1, pop ebx ; VA=006E6425
c3_at 0x5407, 1, pop ebp ; VA=006E6426
c3_at 0x5408, 3, ret 0xc ; VA=006E6427
opaque 0x540b, 0x2e582a, 0x2
c3_at 0x540d, 1, push ebp ; VA=006E642C
c3_at 0x540e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E642D
c3_at 0x5410, 5, call near 0x705944 ; VA=006E642F
c3_at 0x5415, 3, mov edx, dword [byte ebp + 8] ; VA=006E6434
c3_at 0x5418, 5, call near 0x705fb8 ; VA=006E6437
c3_at 0x541d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E643C
c3_at 0x541f, 2, je short 0x6e6445 ; VA=006E643E
c3_at 0x5421, 5, call near 0x5e2494 ; VA=006E6440
c3_at 0x5426, 1, pop ebp ; VA=006E6445
c3_at 0x5427, 3, ret 4 ; VA=006E6446
    D7_linker_align 3
c3_at 0x542d, 1, push ebp ; VA=006E644C
c3_at 0x542e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E644D
c3_at 0x5430, 5, call near 0x705944 ; VA=006E644F
c3_at 0x5435, 3, mov edx, dword [byte ebp + 8] ; VA=006E6454
c3_at 0x5438, 5, call near 0x705fb8 ; VA=006E6457
c3_at 0x543d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E645C
c3_at 0x543f, 2, je short 0x6e6465 ; VA=006E645E
c3_at 0x5441, 5, call near 0x5e24d4 ; VA=006E6460
c3_at 0x5446, 1, pop ebp ; VA=006E6465
c3_at 0x5447, 3, ret 4 ; VA=006E6466
    D7_linker_align 3
c3_at 0x544d, 1, push ebp ; VA=006E646C
c3_at 0x544e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E646D
c3_at 0x5450, 5, call near 0x705944 ; VA=006E646F
c3_at 0x5455, 3, mov edx, dword [byte ebp + 8] ; VA=006E6474
c3_at 0x5458, 5, call near 0x705fb8 ; VA=006E6477
c3_at 0x545d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E647C
c3_at 0x545f, 2, je short 0x6e6485 ; VA=006E647E
c3_at 0x5461, 5, call near 0x5e2514 ; VA=006E6480
c3_at 0x5466, 1, pop ebp ; VA=006E6485
c3_at 0x5467, 3, ret 4 ; VA=006E6486
    D7_linker_align 3
c3_at 0x546d, 1, push ebp ; VA=006E648C
c3_at 0x546e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E648D
c3_at 0x5470, 5, call near 0x705944 ; VA=006E648F
c3_at 0x5475, 3, mov edx, dword [byte ebp + 8] ; VA=006E6494
c3_at 0x5478, 5, call near 0x705fb8 ; VA=006E6497
c3_at 0x547d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E649C
c3_at 0x547f, 2, je short 0x6e64a5 ; VA=006E649E
c3_at 0x5481, 5, call near 0x5e252c ; VA=006E64A0
c3_at 0x5486, 1, pop ebp ; VA=006E64A5
c3_at 0x5487, 3, ret 4 ; VA=006E64A6
    D7_linker_align 3
c3_at 0x548d, 1, push ebp ; VA=006E64AC
c3_at 0x548e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E64AD
c3_at 0x5490, 5, call near 0x705944 ; VA=006E64AF
c3_at 0x5495, 3, mov edx, dword [byte ebp + 8] ; VA=006E64B4
c3_at 0x5498, 5, call near 0x705fb8 ; VA=006E64B7
c3_at 0x549d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E64BC
c3_at 0x549f, 2, je short 0x6e64c5 ; VA=006E64BE
c3_at 0x54a1, 3, mov eax, dword [byte eax + 8] ; VA=006E64C0
c3_at 0x54a4, 2, jmp short 0x6e64c7 ; VA=006E64C3
c3_at 0x54a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E64C5
c3_at 0x54a8, 1, pop ebp ; VA=006E64C7
c3_at 0x54a9, 3, ret 4 ; VA=006E64C8
    D7_linker_align 1
c3_at 0x54ad, 1, push ebp ; VA=006E64CC
c3_at 0x54ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E64CD
c3_at 0x54b0, 1, push ebx ; VA=006E64CF
c3_at 0x54b1, 1, push esi ; VA=006E64D0
c3_at 0x54b2, 3, mov esi, dword [byte ebp + 8] ; VA=006E64D1
c3_at 0x54b5, 5, call near 0x705944 ; VA=006E64D4
c3_at 0x54ba, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E64D9
c3_at 0x54bd, 5, call near 0x705fb8 ; VA=006E64DC
c3_at 0x54c2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E64E1
c3_at 0x54c4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E64E3
c3_at 0x54c6, 2, je short 0x6e64f3 ; VA=006E64E5
c3_at 0x54c8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E64E7
c3_at 0x54ca, 3, mov edx, dword [byte ebx + 0xc] ; VA=006E64E9
c3_at 0x54cd, 5, call near 0x405454 ; VA=006E64EC
c3_at 0x54d2, 2, jmp short 0x6e64fa ; VA=006E64F1
c3_at 0x54d4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E64F3
c3_at 0x54d6, 5, call near 0x405400 ; VA=006E64F5
c3_at 0x54db, 1, pop esi ; VA=006E64FA
c3_at 0x54dc, 1, pop ebx ; VA=006E64FB
c3_at 0x54dd, 1, pop ebp ; VA=006E64FC
c3_at 0x54de, 3, ret 8 ; VA=006E64FD
c3_at 0x54e1, 1, push ebp ; VA=006E6500
c3_at 0x54e2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6501
c3_at 0x54e4, 1, push ebx ; VA=006E6503
c3_at 0x54e5, 5, call near 0x705944 ; VA=006E6504
c3_at 0x54ea, 3, mov edx, dword [byte ebp + 8] ; VA=006E6509
c3_at 0x54ed, 5, call near 0x705fb8 ; VA=006E650C
c3_at 0x54f2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6511
c3_at 0x54f4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6513
c3_at 0x54f6, 2, je short 0x6e6522 ; VA=006E6515
c3_at 0x54f8, 3, lea eax, [byte ebx + 0xc] ; VA=006E6517
c3_at 0x54fb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E651A
c3_at 0x54fe, 5, call near 0x405454 ; VA=006E651D
c3_at 0x5503, 1, pop ebx ; VA=006E6522
c3_at 0x5504, 1, pop ebp ; VA=006E6523
c3_at 0x5505, 3, ret 8 ; VA=006E6524
    D7_linker_align 1
c3_at 0x5509, 1, push ebp ; VA=006E6528
c3_at 0x550a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6529
c3_at 0x550c, 1, push ebx ; VA=006E652B
c3_at 0x550d, 1, push esi ; VA=006E652C
c3_at 0x550e, 3, mov esi, dword [byte ebp + 8] ; VA=006E652D
c3_at 0x5511, 5, call near 0x705944 ; VA=006E6530
c3_at 0x5516, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6535
c3_at 0x5519, 5, call near 0x705fb8 ; VA=006E6538
c3_at 0x551e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E653D
c3_at 0x5520, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E653F
c3_at 0x5522, 2, je short 0x6e654f ; VA=006E6541
c3_at 0x5524, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6543
c3_at 0x5526, 3, mov edx, dword [byte ebx + 0x10] ; VA=006E6545
c3_at 0x5529, 5, call near 0x405454 ; VA=006E6548
c3_at 0x552e, 2, jmp short 0x6e6556 ; VA=006E654D
c3_at 0x5530, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E654F
c3_at 0x5532, 5, call near 0x405400 ; VA=006E6551
c3_at 0x5537, 1, pop esi ; VA=006E6556
c3_at 0x5538, 1, pop ebx ; VA=006E6557
c3_at 0x5539, 1, pop ebp ; VA=006E6558
c3_at 0x553a, 3, ret 8 ; VA=006E6559
c3_at 0x553d, 1, push ebp ; VA=006E655C
c3_at 0x553e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E655D
c3_at 0x5540, 1, push ebx ; VA=006E655F
c3_at 0x5541, 5, call near 0x705944 ; VA=006E6560
c3_at 0x5546, 3, mov edx, dword [byte ebp + 8] ; VA=006E6565
c3_at 0x5549, 5, call near 0x705fb8 ; VA=006E6568
c3_at 0x554e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E656D
c3_at 0x5550, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E656F
c3_at 0x5552, 2, je short 0x6e657e ; VA=006E6571
c3_at 0x5554, 3, lea eax, [byte ebx + 0x10] ; VA=006E6573
c3_at 0x5557, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6576
c3_at 0x555a, 5, call near 0x405454 ; VA=006E6579
c3_at 0x555f, 1, pop ebx ; VA=006E657E
c3_at 0x5560, 1, pop ebp ; VA=006E657F
c3_at 0x5561, 3, ret 8 ; VA=006E6580
    D7_linker_align 1
c3_at 0x5565, 1, push ebp ; VA=006E6584
c3_at 0x5566, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6585
c3_at 0x5568, 1, push ebx ; VA=006E6587
c3_at 0x5569, 1, push esi ; VA=006E6588
c3_at 0x556a, 3, mov esi, dword [byte ebp + 8] ; VA=006E6589
c3_at 0x556d, 5, call near 0x705944 ; VA=006E658C
c3_at 0x5572, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6591
c3_at 0x5575, 5, call near 0x705fb8 ; VA=006E6594
c3_at 0x557a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6599
c3_at 0x557c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E659B
c3_at 0x557e, 2, je short 0x6e65ab ; VA=006E659D
c3_at 0x5580, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E659F
c3_at 0x5582, 3, mov edx, dword [byte ebx + 0x14] ; VA=006E65A1
c3_at 0x5585, 5, call near 0x405454 ; VA=006E65A4
c3_at 0x558a, 2, jmp short 0x6e65b2 ; VA=006E65A9
c3_at 0x558c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E65AB
c3_at 0x558e, 5, call near 0x405400 ; VA=006E65AD
c3_at 0x5593, 1, pop esi ; VA=006E65B2
c3_at 0x5594, 1, pop ebx ; VA=006E65B3
c3_at 0x5595, 1, pop ebp ; VA=006E65B4
c3_at 0x5596, 3, ret 8 ; VA=006E65B5
c3_at 0x5599, 1, push ebp ; VA=006E65B8
c3_at 0x559a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E65B9
c3_at 0x559c, 1, push ebx ; VA=006E65BB
c3_at 0x559d, 1, push esi ; VA=006E65BC
c3_at 0x559e, 3, mov esi, dword [byte ebp + 8] ; VA=006E65BD
c3_at 0x55a1, 5, call near 0x705944 ; VA=006E65C0
c3_at 0x55a6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E65C5
c3_at 0x55a9, 5, call near 0x705fb8 ; VA=006E65C8
c3_at 0x55ae, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E65CD
c3_at 0x55b0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E65CF
c3_at 0x55b2, 2, je short 0x6e65de ; VA=006E65D1
c3_at 0x55b4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006E65D3
c3_at 0x55b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E65D5
c3_at 0x55b8, 5, call near 0x5e23f0 ; VA=006E65D7
c3_at 0x55bd, 2, jmp short 0x6e65e5 ; VA=006E65DC
c3_at 0x55bf, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E65DE
c3_at 0x55c1, 5, call near 0x405400 ; VA=006E65E0
c3_at 0x55c6, 1, pop esi ; VA=006E65E5
c3_at 0x55c7, 1, pop ebx ; VA=006E65E6
c3_at 0x55c8, 1, pop ebp ; VA=006E65E7
c3_at 0x55c9, 3, ret 8 ; VA=006E65E8
    D7_linker_align 1
c3_at 0x55cd, 1, push ebp ; VA=006E65EC
c3_at 0x55ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E65ED
c3_at 0x55d0, 1, push ebx ; VA=006E65EF
c3_at 0x55d1, 5, call near 0x705944 ; VA=006E65F0
c3_at 0x55d6, 3, mov edx, dword [byte ebp + 8] ; VA=006E65F5
c3_at 0x55d9, 5, call near 0x705fb8 ; VA=006E65F8
c3_at 0x55de, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E65FD
c3_at 0x55e0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E65FF
c3_at 0x55e2, 2, je short 0x6e660e ; VA=006E6601
c3_at 0x55e4, 3, lea eax, [byte ebx + 0x14] ; VA=006E6603
c3_at 0x55e7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6606
c3_at 0x55ea, 5, call near 0x405454 ; VA=006E6609
c3_at 0x55ef, 1, pop ebx ; VA=006E660E
c3_at 0x55f0, 1, pop ebp ; VA=006E660F
c3_at 0x55f1, 3, ret 8 ; VA=006E6610
    D7_linker_align 1
c3_at 0x55f5, 1, push ebp ; VA=006E6614
c3_at 0x55f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6615
c3_at 0x55f8, 5, call near 0x705944 ; VA=006E6617
c3_at 0x55fd, 3, mov edx, dword [byte ebp + 8] ; VA=006E661C
c3_at 0x5600, 5, call near 0x705fb8 ; VA=006E661F
c3_at 0x5605, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6624
c3_at 0x5607, 2, je short 0x6e662d ; VA=006E6626
c3_at 0x5609, 3, mov al, byte [byte eax + 0x18] ; VA=006E6628
c3_at 0x560c, 2, jmp short 0x6e662f ; VA=006E662B
c3_at 0x560e, 2, mov al, strict byte 1 ; VA=006E662D
c3_at 0x5610, 1, pop ebp ; VA=006E662F
c3_at 0x5611, 3, ret 4 ; VA=006E6630
    D7_linker_align 1
c3_at 0x5615, 1, push ebp ; VA=006E6634
c3_at 0x5616, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6635
c3_at 0x5618, 5, call near 0x705944 ; VA=006E6637
c3_at 0x561d, 3, mov edx, dword [byte ebp + 8] ; VA=006E663C
c3_at 0x5620, 5, call near 0x705fb8 ; VA=006E663F
c3_at 0x5625, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6644
c3_at 0x5627, 2, je short 0x6e664e ; VA=006E6646
c3_at 0x5629, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6648
c3_at 0x562c, 3, mov byte [byte eax + 0x18], dl ; VA=006E664B
c3_at 0x562f, 1, pop ebp ; VA=006E664E
c3_at 0x5630, 3, ret 8 ; VA=006E664F
    D7_linker_align 2
c3_at 0x5635, 1, push ebp ; VA=006E6654
c3_at 0x5636, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6655
c3_at 0x5638, 5, call near 0x705944 ; VA=006E6657
c3_at 0x563d, 3, mov edx, dword [byte ebp + 8] ; VA=006E665C
c3_at 0x5640, 5, call near 0x705fb8 ; VA=006E665F
c3_at 0x5645, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6664
c3_at 0x5647, 2, je short 0x6e666d ; VA=006E6666
c3_at 0x5649, 3, mov al, byte [byte eax + 0x19] ; VA=006E6668
c3_at 0x564c, 2, jmp short 0x6e666f ; VA=006E666B
c3_at 0x564e, 2, mov al, strict byte 1 ; VA=006E666D
c3_at 0x5650, 1, pop ebp ; VA=006E666F
c3_at 0x5651, 3, ret 4 ; VA=006E6670
    D7_linker_align 1
c3_at 0x5655, 1, push ebp ; VA=006E6674
c3_at 0x5656, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6675
c3_at 0x5658, 5, call near 0x705944 ; VA=006E6677
c3_at 0x565d, 3, mov edx, dword [byte ebp + 8] ; VA=006E667C
c3_at 0x5660, 5, call near 0x705fb8 ; VA=006E667F
c3_at 0x5665, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6684
c3_at 0x5667, 2, je short 0x6e668e ; VA=006E6686
c3_at 0x5669, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6688
c3_at 0x566c, 3, mov byte [byte eax + 0x19], dl ; VA=006E668B
c3_at 0x566f, 1, pop ebp ; VA=006E668E
c3_at 0x5670, 3, ret 8 ; VA=006E668F
    D7_linker_align 2
c3_at 0x5675, 1, push ebp ; VA=006E6694
c3_at 0x5676, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6695
c3_at 0x5678, 1, push ebx ; VA=006E6697
c3_at 0x5679, 1, push esi ; VA=006E6698
c3_at 0x567a, 3, mov esi, dword [byte ebp + 8] ; VA=006E6699
c3_at 0x567d, 5, call near 0x705944 ; VA=006E669C
c3_at 0x5682, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E66A1
c3_at 0x5685, 5, call near 0x705fb8 ; VA=006E66A4
c3_at 0x568a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E66A9
c3_at 0x568c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E66AB
c3_at 0x568e, 2, je short 0x6e66bb ; VA=006E66AD
c3_at 0x5690, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E66AF
c3_at 0x5692, 3, mov edx, dword [byte ebx + 0x1c] ; VA=006E66B1
c3_at 0x5695, 5, call near 0x405454 ; VA=006E66B4
c3_at 0x569a, 2, jmp short 0x6e66c2 ; VA=006E66B9
c3_at 0x569c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E66BB
c3_at 0x569e, 5, call near 0x405400 ; VA=006E66BD
c3_at 0x56a3, 1, pop esi ; VA=006E66C2
c3_at 0x56a4, 1, pop ebx ; VA=006E66C3
c3_at 0x56a5, 1, pop ebp ; VA=006E66C4
c3_at 0x56a6, 3, ret 8 ; VA=006E66C5
c3_at 0x56a9, 1, push ebp ; VA=006E66C8
c3_at 0x56aa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E66C9
c3_at 0x56ac, 1, push ebx ; VA=006E66CB
c3_at 0x56ad, 5, call near 0x705944 ; VA=006E66CC
c3_at 0x56b2, 3, mov edx, dword [byte ebp + 8] ; VA=006E66D1
c3_at 0x56b5, 5, call near 0x705fb8 ; VA=006E66D4
c3_at 0x56ba, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E66D9
c3_at 0x56bc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E66DB
c3_at 0x56be, 2, je short 0x6e66ea ; VA=006E66DD
c3_at 0x56c0, 3, lea eax, [byte ebx + 0x1c] ; VA=006E66DF
c3_at 0x56c3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E66E2
c3_at 0x56c6, 5, call near 0x405454 ; VA=006E66E5
c3_at 0x56cb, 1, pop ebx ; VA=006E66EA
c3_at 0x56cc, 1, pop ebp ; VA=006E66EB
c3_at 0x56cd, 3, ret 8 ; VA=006E66EC
    D7_linker_align 1
c3_at 0x56d1, 1, push ebp ; VA=006E66F0
c3_at 0x56d2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E66F1
c3_at 0x56d4, 1, push ebx ; VA=006E66F3
c3_at 0x56d5, 1, push esi ; VA=006E66F4
c3_at 0x56d6, 3, mov esi, dword [byte ebp + 8] ; VA=006E66F5
c3_at 0x56d9, 5, call near 0x705944 ; VA=006E66F8
c3_at 0x56de, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E66FD
c3_at 0x56e1, 5, call near 0x705fb8 ; VA=006E6700
c3_at 0x56e6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6705
c3_at 0x56e8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6707
c3_at 0x56ea, 2, je short 0x6e6717 ; VA=006E6709
c3_at 0x56ec, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E670B
c3_at 0x56ee, 3, mov edx, dword [byte ebx + 0x20] ; VA=006E670D
c3_at 0x56f1, 5, call near 0x405454 ; VA=006E6710
c3_at 0x56f6, 2, jmp short 0x6e671e ; VA=006E6715
c3_at 0x56f8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6717
c3_at 0x56fa, 5, call near 0x405400 ; VA=006E6719
c3_at 0x56ff, 1, pop esi ; VA=006E671E
c3_at 0x5700, 1, pop ebx ; VA=006E671F
c3_at 0x5701, 1, pop ebp ; VA=006E6720
c3_at 0x5702, 3, ret 8 ; VA=006E6721
c3_at 0x5705, 1, push ebp ; VA=006E6724
c3_at 0x5706, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6725
c3_at 0x5708, 1, push ebx ; VA=006E6727
c3_at 0x5709, 5, call near 0x705944 ; VA=006E6728
c3_at 0x570e, 3, mov edx, dword [byte ebp + 8] ; VA=006E672D
c3_at 0x5711, 5, call near 0x705fb8 ; VA=006E6730
c3_at 0x5716, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6735
c3_at 0x5718, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6737
c3_at 0x571a, 2, je short 0x6e6746 ; VA=006E6739
c3_at 0x571c, 3, lea eax, [byte ebx + 0x20] ; VA=006E673B
c3_at 0x571f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E673E
c3_at 0x5722, 5, call near 0x405454 ; VA=006E6741
c3_at 0x5727, 1, pop ebx ; VA=006E6746
c3_at 0x5728, 1, pop ebp ; VA=006E6747
c3_at 0x5729, 3, ret 8 ; VA=006E6748
    D7_linker_align 1
c3_at 0x572d, 1, push ebp ; VA=006E674C
c3_at 0x572e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E674D
c3_at 0x5730, 1, push ebx ; VA=006E674F
c3_at 0x5731, 1, push esi ; VA=006E6750
c3_at 0x5732, 3, mov esi, dword [byte ebp + 8] ; VA=006E6751
c3_at 0x5735, 5, call near 0x705944 ; VA=006E6754
c3_at 0x573a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6759
c3_at 0x573d, 5, call near 0x705fb8 ; VA=006E675C
c3_at 0x5742, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6761
c3_at 0x5744, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6763
c3_at 0x5746, 2, je short 0x6e6773 ; VA=006E6765
c3_at 0x5748, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6767
c3_at 0x574a, 3, mov edx, dword [byte ebx + 0x24] ; VA=006E6769
c3_at 0x574d, 5, call near 0x405454 ; VA=006E676C
c3_at 0x5752, 2, jmp short 0x6e677a ; VA=006E6771
c3_at 0x5754, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6773
c3_at 0x5756, 5, call near 0x405400 ; VA=006E6775
c3_at 0x575b, 1, pop esi ; VA=006E677A
c3_at 0x575c, 1, pop ebx ; VA=006E677B
c3_at 0x575d, 1, pop ebp ; VA=006E677C
c3_at 0x575e, 3, ret 8 ; VA=006E677D
c3_at 0x5761, 1, push ebp ; VA=006E6780
c3_at 0x5762, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6781
c3_at 0x5764, 1, push ebx ; VA=006E6783
c3_at 0x5765, 1, push esi ; VA=006E6784
c3_at 0x5766, 3, mov esi, dword [byte ebp + 8] ; VA=006E6785
c3_at 0x5769, 5, call near 0x705944 ; VA=006E6788
c3_at 0x576e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E678D
c3_at 0x5771, 5, call near 0x705fb8 ; VA=006E6790
c3_at 0x5776, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6795
c3_at 0x5778, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6797
c3_at 0x577a, 2, je short 0x6e67a6 ; VA=006E6799
c3_at 0x577c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006E679B
c3_at 0x577e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E679D
c3_at 0x5780, 5, call near 0x5e2430 ; VA=006E679F
c3_at 0x5785, 2, jmp short 0x6e67ad ; VA=006E67A4
c3_at 0x5787, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E67A6
c3_at 0x5789, 5, call near 0x405400 ; VA=006E67A8
c3_at 0x578e, 1, pop esi ; VA=006E67AD
c3_at 0x578f, 1, pop ebx ; VA=006E67AE
c3_at 0x5790, 1, pop ebp ; VA=006E67AF
c3_at 0x5791, 3, ret 8 ; VA=006E67B0
    D7_linker_align 1
c3_at 0x5795, 1, push ebp ; VA=006E67B4
c3_at 0x5796, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E67B5
c3_at 0x5798, 1, push ebx ; VA=006E67B7
c3_at 0x5799, 5, call near 0x705944 ; VA=006E67B8
c3_at 0x579e, 3, mov edx, dword [byte ebp + 8] ; VA=006E67BD
c3_at 0x57a1, 5, call near 0x705fb8 ; VA=006E67C0
c3_at 0x57a6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E67C5
c3_at 0x57a8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E67C7
c3_at 0x57aa, 2, je short 0x6e67d6 ; VA=006E67C9
c3_at 0x57ac, 3, lea eax, [byte ebx + 0x24] ; VA=006E67CB
c3_at 0x57af, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E67CE
c3_at 0x57b2, 5, call near 0x405454 ; VA=006E67D1
c3_at 0x57b7, 1, pop ebx ; VA=006E67D6
c3_at 0x57b8, 1, pop ebp ; VA=006E67D7
c3_at 0x57b9, 3, ret 8 ; VA=006E67D8
    D7_linker_align 1
c3_at 0x57bd, 1, push ebp ; VA=006E67DC
c3_at 0x57be, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E67DD
c3_at 0x57c0, 1, push ebx ; VA=006E67DF
c3_at 0x57c1, 1, push esi ; VA=006E67E0
c3_at 0x57c2, 3, mov esi, dword [byte ebp + 8] ; VA=006E67E1
c3_at 0x57c5, 5, call near 0x705944 ; VA=006E67E4
c3_at 0x57ca, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E67E9
c3_at 0x57cd, 5, call near 0x705fb8 ; VA=006E67EC
c3_at 0x57d2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E67F1
c3_at 0x57d4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E67F3
c3_at 0x57d6, 2, je short 0x6e6803 ; VA=006E67F5
c3_at 0x57d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E67F7
c3_at 0x57da, 3, mov edx, dword [byte ebx + 0x28] ; VA=006E67F9
c3_at 0x57dd, 5, call near 0x405454 ; VA=006E67FC
c3_at 0x57e2, 2, jmp short 0x6e680a ; VA=006E6801
c3_at 0x57e4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6803
c3_at 0x57e6, 5, call near 0x405400 ; VA=006E6805
c3_at 0x57eb, 1, pop esi ; VA=006E680A
c3_at 0x57ec, 1, pop ebx ; VA=006E680B
c3_at 0x57ed, 1, pop ebp ; VA=006E680C
c3_at 0x57ee, 3, ret 8 ; VA=006E680D
c3_at 0x57f1, 1, push ebp ; VA=006E6810
c3_at 0x57f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6811
c3_at 0x57f4, 1, push ebx ; VA=006E6813
c3_at 0x57f5, 5, call near 0x705944 ; VA=006E6814
c3_at 0x57fa, 3, mov edx, dword [byte ebp + 8] ; VA=006E6819
c3_at 0x57fd, 5, call near 0x705fb8 ; VA=006E681C
c3_at 0x5802, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6821
c3_at 0x5804, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6823
c3_at 0x5806, 2, je short 0x6e6832 ; VA=006E6825
c3_at 0x5808, 3, lea eax, [byte ebx + 0x28] ; VA=006E6827
c3_at 0x580b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E682A
c3_at 0x580e, 5, call near 0x405454 ; VA=006E682D
c3_at 0x5813, 1, pop ebx ; VA=006E6832
c3_at 0x5814, 1, pop ebp ; VA=006E6833
c3_at 0x5815, 3, ret 8 ; VA=006E6834
    D7_linker_align 1
c3_at 0x5819, 1, push ebp ; VA=006E6838
c3_at 0x581a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6839
c3_at 0x581c, 5, call near 0x705944 ; VA=006E683B
c3_at 0x5821, 3, mov edx, dword [byte ebp + 8] ; VA=006E6840
c3_at 0x5824, 5, call near 0x705fb8 ; VA=006E6843
c3_at 0x5829, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6848
c3_at 0x582b, 2, je short 0x6e6851 ; VA=006E684A
c3_at 0x582d, 3, mov eax, dword [byte eax + 0x2c] ; VA=006E684C
c3_at 0x5830, 2, jmp short 0x6e6853 ; VA=006E684F
c3_at 0x5832, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6851
c3_at 0x5834, 1, pop ebp ; VA=006E6853
c3_at 0x5835, 3, ret 4 ; VA=006E6854
    D7_linker_align 1
c3_at 0x5839, 1, push ebp ; VA=006E6858
c3_at 0x583a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6859
c3_at 0x583c, 5, call near 0x705944 ; VA=006E685B
c3_at 0x5841, 3, mov edx, dword [byte ebp + 8] ; VA=006E6860
c3_at 0x5844, 5, call near 0x705fb8 ; VA=006E6863
c3_at 0x5849, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6868
c3_at 0x584b, 2, je short 0x6e6872 ; VA=006E686A
c3_at 0x584d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E686C
c3_at 0x5850, 3, mov dword [byte eax + 0x2c], edx ; VA=006E686F
c3_at 0x5853, 1, pop ebp ; VA=006E6872
c3_at 0x5854, 3, ret 8 ; VA=006E6873
    D7_linker_align 2
c3_at 0x5859, 1, push ebp ; VA=006E6878
c3_at 0x585a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6879
c3_at 0x585c, 1, push ebx ; VA=006E687B
c3_at 0x585d, 1, push esi ; VA=006E687C
c3_at 0x585e, 3, mov esi, dword [byte ebp + 8] ; VA=006E687D
c3_at 0x5861, 5, call near 0x705944 ; VA=006E6880
c3_at 0x5866, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6885
c3_at 0x5869, 5, call near 0x705fb8 ; VA=006E6888
c3_at 0x586e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E688D
c3_at 0x5870, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E688F
c3_at 0x5872, 2, je short 0x6e689f ; VA=006E6891
c3_at 0x5874, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6893
c3_at 0x5876, 3, mov edx, dword [byte ebx + 0x30] ; VA=006E6895
c3_at 0x5879, 5, call near 0x405454 ; VA=006E6898
c3_at 0x587e, 2, jmp short 0x6e68a6 ; VA=006E689D
c3_at 0x5880, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E689F
c3_at 0x5882, 5, call near 0x405400 ; VA=006E68A1
c3_at 0x5887, 1, pop esi ; VA=006E68A6
c3_at 0x5888, 1, pop ebx ; VA=006E68A7
c3_at 0x5889, 1, pop ebp ; VA=006E68A8
c3_at 0x588a, 3, ret 8 ; VA=006E68A9
c3_at 0x588d, 1, push ebp ; VA=006E68AC
c3_at 0x588e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E68AD
c3_at 0x5890, 1, push ebx ; VA=006E68AF
c3_at 0x5891, 5, call near 0x705944 ; VA=006E68B0
c3_at 0x5896, 3, mov edx, dword [byte ebp + 8] ; VA=006E68B5
c3_at 0x5899, 5, call near 0x705fb8 ; VA=006E68B8
c3_at 0x589e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E68BD
c3_at 0x58a0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E68BF
c3_at 0x58a2, 2, je short 0x6e68ce ; VA=006E68C1
c3_at 0x58a4, 3, lea eax, [byte ebx + 0x30] ; VA=006E68C3
c3_at 0x58a7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E68C6
c3_at 0x58aa, 5, call near 0x405454 ; VA=006E68C9
c3_at 0x58af, 1, pop ebx ; VA=006E68CE
c3_at 0x58b0, 1, pop ebp ; VA=006E68CF
c3_at 0x58b1, 3, ret 8 ; VA=006E68D0
    D7_linker_align 1
c3_at 0x58b5, 1, push ebp ; VA=006E68D4
c3_at 0x58b6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E68D5
c3_at 0x58b8, 1, push ebx ; VA=006E68D7
c3_at 0x58b9, 1, push esi ; VA=006E68D8
c3_at 0x58ba, 3, mov esi, dword [byte ebp + 8] ; VA=006E68D9
c3_at 0x58bd, 5, call near 0x705944 ; VA=006E68DC
c3_at 0x58c2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E68E1
c3_at 0x58c5, 5, call near 0x705fb8 ; VA=006E68E4
c3_at 0x58ca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E68E9
c3_at 0x58cc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E68EB
c3_at 0x58ce, 2, je short 0x6e68fb ; VA=006E68ED
c3_at 0x58d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E68EF
c3_at 0x58d2, 3, mov edx, dword [byte ebx + 0x34] ; VA=006E68F1
c3_at 0x58d5, 5, call near 0x405454 ; VA=006E68F4
c3_at 0x58da, 2, jmp short 0x6e6902 ; VA=006E68F9
c3_at 0x58dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E68FB
c3_at 0x58de, 5, call near 0x405400 ; VA=006E68FD
c3_at 0x58e3, 1, pop esi ; VA=006E6902
c3_at 0x58e4, 1, pop ebx ; VA=006E6903
c3_at 0x58e5, 1, pop ebp ; VA=006E6904
c3_at 0x58e6, 3, ret 8 ; VA=006E6905
c3_at 0x58e9, 1, push ebp ; VA=006E6908
c3_at 0x58ea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6909
c3_at 0x58ec, 1, push ebx ; VA=006E690B
c3_at 0x58ed, 5, call near 0x705944 ; VA=006E690C
c3_at 0x58f2, 3, mov edx, dword [byte ebp + 8] ; VA=006E6911
c3_at 0x58f5, 5, call near 0x705fb8 ; VA=006E6914
c3_at 0x58fa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6919
c3_at 0x58fc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E691B
c3_at 0x58fe, 2, je short 0x6e692a ; VA=006E691D
c3_at 0x5900, 3, lea eax, [byte ebx + 0x34] ; VA=006E691F
c3_at 0x5903, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6922
c3_at 0x5906, 5, call near 0x405454 ; VA=006E6925
c3_at 0x590b, 1, pop ebx ; VA=006E692A
c3_at 0x590c, 1, pop ebp ; VA=006E692B
c3_at 0x590d, 3, ret 8 ; VA=006E692C
    D7_linker_align 1
c3_at 0x5911, 1, push ebp ; VA=006E6930
c3_at 0x5912, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6931
c3_at 0x5914, 1, push ebx ; VA=006E6933
c3_at 0x5915, 1, push esi ; VA=006E6934
c3_at 0x5916, 3, mov esi, dword [byte ebp + 8] ; VA=006E6935
c3_at 0x5919, 5, call near 0x705944 ; VA=006E6938
c3_at 0x591e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E693D
c3_at 0x5921, 5, call near 0x705fb8 ; VA=006E6940
c3_at 0x5926, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6945
c3_at 0x5928, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6947
c3_at 0x592a, 2, je short 0x6e6957 ; VA=006E6949
c3_at 0x592c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E694B
c3_at 0x592e, 3, mov edx, dword [byte ebx + 0x38] ; VA=006E694D
c3_at 0x5931, 5, call near 0x405454 ; VA=006E6950
c3_at 0x5936, 2, jmp short 0x6e695e ; VA=006E6955
c3_at 0x5938, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6957
c3_at 0x593a, 5, call near 0x405400 ; VA=006E6959
c3_at 0x593f, 1, pop esi ; VA=006E695E
c3_at 0x5940, 1, pop ebx ; VA=006E695F
c3_at 0x5941, 1, pop ebp ; VA=006E6960
c3_at 0x5942, 3, ret 8 ; VA=006E6961
c3_at 0x5945, 1, push ebp ; VA=006E6964
c3_at 0x5946, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6965
c3_at 0x5948, 1, push ebx ; VA=006E6967
c3_at 0x5949, 5, call near 0x705944 ; VA=006E6968
c3_at 0x594e, 3, mov edx, dword [byte ebp + 8] ; VA=006E696D
c3_at 0x5951, 5, call near 0x705fb8 ; VA=006E6970
c3_at 0x5956, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6975
c3_at 0x5958, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6977
c3_at 0x595a, 2, je short 0x6e6986 ; VA=006E6979
c3_at 0x595c, 3, lea eax, [byte ebx + 0x38] ; VA=006E697B
c3_at 0x595f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E697E
c3_at 0x5962, 5, call near 0x405454 ; VA=006E6981
c3_at 0x5967, 1, pop ebx ; VA=006E6986
c3_at 0x5968, 1, pop ebp ; VA=006E6987
c3_at 0x5969, 3, ret 8 ; VA=006E6988
    D7_linker_align 1
c3_at 0x596d, 1, push ebp ; VA=006E698C
c3_at 0x596e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E698D
c3_at 0x5970, 1, push ebx ; VA=006E698F
c3_at 0x5971, 1, push esi ; VA=006E6990
c3_at 0x5972, 3, mov esi, dword [byte ebp + 8] ; VA=006E6991
c3_at 0x5975, 5, call near 0x705944 ; VA=006E6994
c3_at 0x597a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6999
c3_at 0x597d, 5, call near 0x705fb8 ; VA=006E699C
c3_at 0x5982, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E69A1
c3_at 0x5984, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E69A3
c3_at 0x5986, 2, je short 0x6e69b3 ; VA=006E69A5
c3_at 0x5988, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E69A7
c3_at 0x598a, 3, mov edx, dword [byte ebx + 0x3c] ; VA=006E69A9
c3_at 0x598d, 5, call near 0x405454 ; VA=006E69AC
c3_at 0x5992, 2, jmp short 0x6e69ba ; VA=006E69B1
c3_at 0x5994, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E69B3
c3_at 0x5996, 5, call near 0x405400 ; VA=006E69B5
c3_at 0x599b, 1, pop esi ; VA=006E69BA
c3_at 0x599c, 1, pop ebx ; VA=006E69BB
c3_at 0x599d, 1, pop ebp ; VA=006E69BC
c3_at 0x599e, 3, ret 8 ; VA=006E69BD
c3_at 0x59a1, 1, push ebp ; VA=006E69C0
c3_at 0x59a2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E69C1
c3_at 0x59a4, 1, push ebx ; VA=006E69C3
c3_at 0x59a5, 5, call near 0x705944 ; VA=006E69C4
c3_at 0x59aa, 3, mov edx, dword [byte ebp + 8] ; VA=006E69C9
c3_at 0x59ad, 5, call near 0x705fb8 ; VA=006E69CC
c3_at 0x59b2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E69D1
c3_at 0x59b4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E69D3
c3_at 0x59b6, 2, je short 0x6e69e2 ; VA=006E69D5
c3_at 0x59b8, 3, lea eax, [byte ebx + 0x3c] ; VA=006E69D7
c3_at 0x59bb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E69DA
c3_at 0x59be, 5, call near 0x405454 ; VA=006E69DD
c3_at 0x59c3, 1, pop ebx ; VA=006E69E2
c3_at 0x59c4, 1, pop ebp ; VA=006E69E3
c3_at 0x59c5, 3, ret 8 ; VA=006E69E4
    D7_linker_align 1
c3_at 0x59c9, 1, push ebp ; VA=006E69E8
c3_at 0x59ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E69E9
c3_at 0x59cc, 5, call near 0x705944 ; VA=006E69EB
c3_at 0x59d1, 3, mov edx, dword [byte ebp + 8] ; VA=006E69F0
c3_at 0x59d4, 5, call near 0x705fb8 ; VA=006E69F3
c3_at 0x59d9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E69F8
c3_at 0x59db, 2, je short 0x6e6a01 ; VA=006E69FA
c3_at 0x59dd, 3, mov al, byte [byte eax + 0x40] ; VA=006E69FC
c3_at 0x59e0, 2, jmp short 0x6e6a03 ; VA=006E69FF
c3_at 0x59e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6A01
c3_at 0x59e4, 1, pop ebp ; VA=006E6A03
c3_at 0x59e5, 3, ret 4 ; VA=006E6A04
    D7_linker_align 1
c3_at 0x59e9, 1, push ebp ; VA=006E6A08
c3_at 0x59ea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6A09
c3_at 0x59ec, 5, call near 0x705944 ; VA=006E6A0B
c3_at 0x59f1, 3, mov edx, dword [byte ebp + 8] ; VA=006E6A10
c3_at 0x59f4, 5, call near 0x705fb8 ; VA=006E6A13
c3_at 0x59f9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6A18
c3_at 0x59fb, 2, je short 0x6e6a22 ; VA=006E6A1A
c3_at 0x59fd, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6A1C
c3_at 0x5a00, 3, mov byte [byte eax + 0x40], dl ; VA=006E6A1F
c3_at 0x5a03, 1, pop ebp ; VA=006E6A22
c3_at 0x5a04, 3, ret 8 ; VA=006E6A23
    D7_linker_align 2
c3_at 0x5a09, 1, push ebp ; VA=006E6A28
c3_at 0x5a0a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6A29
c3_at 0x5a0c, 5, call near 0x705944 ; VA=006E6A2B
c3_at 0x5a11, 3, mov edx, dword [byte ebp + 8] ; VA=006E6A30
c3_at 0x5a14, 5, call near 0x705fb8 ; VA=006E6A33
c3_at 0x5a19, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6A38
c3_at 0x5a1b, 2, je short 0x6e6a41 ; VA=006E6A3A
c3_at 0x5a1d, 3, mov al, byte [byte eax + 0x41] ; VA=006E6A3C
c3_at 0x5a20, 2, jmp short 0x6e6a43 ; VA=006E6A3F
c3_at 0x5a22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6A41
c3_at 0x5a24, 1, pop ebp ; VA=006E6A43
c3_at 0x5a25, 3, ret 4 ; VA=006E6A44
    D7_linker_align 1
c3_at 0x5a29, 1, push ebp ; VA=006E6A48
c3_at 0x5a2a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6A49
c3_at 0x5a2c, 5, call near 0x705944 ; VA=006E6A4B
c3_at 0x5a31, 3, mov edx, dword [byte ebp + 8] ; VA=006E6A50
c3_at 0x5a34, 5, call near 0x705fb8 ; VA=006E6A53
c3_at 0x5a39, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6A58
c3_at 0x5a3b, 2, je short 0x6e6a62 ; VA=006E6A5A
c3_at 0x5a3d, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6A5C
c3_at 0x5a40, 3, mov byte [byte eax + 0x41], dl ; VA=006E6A5F
c3_at 0x5a43, 1, pop ebp ; VA=006E6A62
c3_at 0x5a44, 3, ret 8 ; VA=006E6A63
    D7_linker_align 2
c3_at 0x5a49, 1, push ebp ; VA=006E6A68
c3_at 0x5a4a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6A69
c3_at 0x5a4c, 5, call near 0x705944 ; VA=006E6A6B
c3_at 0x5a51, 3, mov edx, dword [byte ebp + 8] ; VA=006E6A70
c3_at 0x5a54, 5, call near 0x705fb8 ; VA=006E6A73
c3_at 0x5a59, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6A78
c3_at 0x5a5b, 2, je short 0x6e6a81 ; VA=006E6A7A
c3_at 0x5a5d, 3, mov al, byte [byte eax + 0x42] ; VA=006E6A7C
c3_at 0x5a60, 2, jmp short 0x6e6a83 ; VA=006E6A7F
c3_at 0x5a62, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6A81
c3_at 0x5a64, 1, pop ebp ; VA=006E6A83
c3_at 0x5a65, 3, ret 4 ; VA=006E6A84
    D7_linker_align 1
c3_at 0x5a69, 1, push ebp ; VA=006E6A88
c3_at 0x5a6a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6A89
c3_at 0x5a6c, 5, call near 0x705944 ; VA=006E6A8B
c3_at 0x5a71, 3, mov edx, dword [byte ebp + 8] ; VA=006E6A90
c3_at 0x5a74, 5, call near 0x705fb8 ; VA=006E6A93
c3_at 0x5a79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6A98
c3_at 0x5a7b, 2, je short 0x6e6aa2 ; VA=006E6A9A
c3_at 0x5a7d, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6A9C
c3_at 0x5a80, 3, mov byte [byte eax + 0x42], dl ; VA=006E6A9F
c3_at 0x5a83, 1, pop ebp ; VA=006E6AA2
c3_at 0x5a84, 3, ret 8 ; VA=006E6AA3
    D7_linker_align 2
c3_at 0x5a89, 1, push ebp ; VA=006E6AA8
c3_at 0x5a8a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6AA9
c3_at 0x5a8c, 5, call near 0x705944 ; VA=006E6AAB
c3_at 0x5a91, 3, mov edx, dword [byte ebp + 8] ; VA=006E6AB0
c3_at 0x5a94, 5, call near 0x705fb8 ; VA=006E6AB3
c3_at 0x5a99, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6AB8
c3_at 0x5a9b, 2, je short 0x6e6ac1 ; VA=006E6ABA
c3_at 0x5a9d, 3, mov al, byte [byte eax + 0x43] ; VA=006E6ABC
c3_at 0x5aa0, 2, jmp short 0x6e6ac3 ; VA=006E6ABF
c3_at 0x5aa2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6AC1
c3_at 0x5aa4, 1, pop ebp ; VA=006E6AC3
c3_at 0x5aa5, 3, ret 4 ; VA=006E6AC4
    D7_linker_align 1
c3_at 0x5aa9, 1, push ebp ; VA=006E6AC8
c3_at 0x5aaa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6AC9
c3_at 0x5aac, 5, call near 0x705944 ; VA=006E6ACB
c3_at 0x5ab1, 3, mov edx, dword [byte ebp + 8] ; VA=006E6AD0
c3_at 0x5ab4, 5, call near 0x705fb8 ; VA=006E6AD3
c3_at 0x5ab9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6AD8
c3_at 0x5abb, 2, je short 0x6e6ae2 ; VA=006E6ADA
c3_at 0x5abd, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E6ADC
c3_at 0x5ac0, 3, mov byte [byte eax + 0x43], dl ; VA=006E6ADF
c3_at 0x5ac3, 1, pop ebp ; VA=006E6AE2
c3_at 0x5ac4, 3, ret 8 ; VA=006E6AE3
    D7_linker_align 2
c3_at 0x5ac9, 1, push ebp ; VA=006E6AE8
c3_at 0x5aca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6AE9
c3_at 0x5acc, 5, call near 0x705944 ; VA=006E6AEB
c3_at 0x5ad1, 3, mov edx, dword [byte ebp + 8] ; VA=006E6AF0
c3_at 0x5ad4, 5, call near 0x705fb8 ; VA=006E6AF3
c3_at 0x5ad9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6AF8
c3_at 0x5adb, 2, je short 0x6e6b01 ; VA=006E6AFA
c3_at 0x5add, 3, mov eax, dword [byte eax + 0x44] ; VA=006E6AFC
c3_at 0x5ae0, 2, jmp short 0x6e6b03 ; VA=006E6AFF
c3_at 0x5ae2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6B01
c3_at 0x5ae4, 1, pop ebp ; VA=006E6B03
c3_at 0x5ae5, 3, ret 4 ; VA=006E6B04
    D7_linker_align 1
c3_at 0x5ae9, 1, push ebp ; VA=006E6B08
c3_at 0x5aea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6B09
c3_at 0x5aec, 5, call near 0x705944 ; VA=006E6B0B
c3_at 0x5af1, 3, mov edx, dword [byte ebp + 8] ; VA=006E6B10
c3_at 0x5af4, 5, call near 0x705ee0 ; VA=006E6B13
c3_at 0x5af9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6B18
c3_at 0x5afb, 2, je short 0x6e6b21 ; VA=006E6B1A
c3_at 0x5afd, 3, mov eax, dword [byte eax + 8] ; VA=006E6B1C
c3_at 0x5b00, 2, jmp short 0x6e6b23 ; VA=006E6B1F
c3_at 0x5b02, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6B21
c3_at 0x5b04, 1, pop ebp ; VA=006E6B23
c3_at 0x5b05, 3, ret 4 ; VA=006E6B24
    D7_linker_align 1
c3_at 0x5b09, 1, push ebp ; VA=006E6B28
c3_at 0x5b0a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6B29
c3_at 0x5b0c, 1, push ebx ; VA=006E6B2B
c3_at 0x5b0d, 5, call near 0x705944 ; VA=006E6B2C
c3_at 0x5b12, 3, mov edx, dword [byte ebp + 8] ; VA=006E6B31
c3_at 0x5b15, 5, call near 0x705ee0 ; VA=006E6B34
c3_at 0x5b1a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6B39
c3_at 0x5b1c, 5, call near 0x705944 ; VA=006E6B3B
c3_at 0x5b21, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6B40
c3_at 0x5b24, 5, call near 0x705ee0 ; VA=006E6B43
c3_at 0x5b29, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6B48
c3_at 0x5b2b, 2, je short 0x6e6b59 ; VA=006E6B4A
c3_at 0x5b2d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6B4C
c3_at 0x5b2f, 2, je short 0x6e6b59 ; VA=006E6B4E
c3_at 0x5b31, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E6B50
c3_at 0x5b33, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6B52
c3_at 0x5b35, 5, call near 0x5e1808 ; VA=006E6B54
c3_at 0x5b3a, 1, pop ebx ; VA=006E6B59
c3_at 0x5b3b, 1, pop ebp ; VA=006E6B5A
c3_at 0x5b3c, 3, ret 8 ; VA=006E6B5B
opaque 0x5b3f, 0x2e5f5e, 0x2
c3_at 0x5b41, 1, push ebp ; VA=006E6B60
c3_at 0x5b42, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6B61
c3_at 0x5b44, 1, push ebx ; VA=006E6B63
c3_at 0x5b45, 5, call near 0x705944 ; VA=006E6B64
c3_at 0x5b4a, 3, mov edx, dword [byte ebp + 8] ; VA=006E6B69
c3_at 0x5b4d, 5, call near 0x705ee0 ; VA=006E6B6C
c3_at 0x5b52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6B71
c3_at 0x5b54, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6B73
c3_at 0x5b56, 2, je short 0x6e6b80 ; VA=006E6B75
c3_at 0x5b58, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6B77
c3_at 0x5b5a, 5, call near 0x5e184c ; VA=006E6B79
c3_at 0x5b5f, 2, jmp short 0x6e6b82 ; VA=006E6B7E
c3_at 0x5b61, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6B80
c3_at 0x5b63, 1, pop ebx ; VA=006E6B82
c3_at 0x5b64, 1, pop ebp ; VA=006E6B83
c3_at 0x5b65, 3, ret 4 ; VA=006E6B84
opaque 0x5b68, 0x2e5f87, 0x1
c3_at 0x5b69, 1, push ebp ; VA=006E6B88
c3_at 0x5b6a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6B89
c3_at 0x5b6c, 5, call near 0x705944 ; VA=006E6B8B
c3_at 0x5b71, 3, mov edx, dword [byte ebp + 8] ; VA=006E6B90
c3_at 0x5b74, 5, call near 0x705ee0 ; VA=006E6B93
c3_at 0x5b79, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6B98
c3_at 0x5b7b, 2, je short 0x6e6ba4 ; VA=006E6B9A
c3_at 0x5b7d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6B9C
c3_at 0x5b80, 5, call near 0x5e18e8 ; VA=006E6B9F
c3_at 0x5b85, 1, pop ebp ; VA=006E6BA4
c3_at 0x5b86, 3, ret 8 ; VA=006E6BA5
c3_at 0x5b89, 1, push ebp ; VA=006E6BA8
c3_at 0x5b8a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6BA9
c3_at 0x5b8c, 1, push ebx ; VA=006E6BAB
c3_at 0x5b8d, 5, call near 0x705944 ; VA=006E6BAC
c3_at 0x5b92, 3, mov edx, dword [byte ebp + 8] ; VA=006E6BB1
c3_at 0x5b95, 5, call near 0x705ee0 ; VA=006E6BB4
c3_at 0x5b9a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6BB9
c3_at 0x5b9c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6BBB
c3_at 0x5b9e, 2, je short 0x6e6bcb ; VA=006E6BBD
c3_at 0x5ba0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6BBF
c3_at 0x5ba3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6BC2
c3_at 0x5ba5, 5, call near 0x5e1900 ; VA=006E6BC4
c3_at 0x5baa, 2, jmp short 0x6e6bcd ; VA=006E6BC9
c3_at 0x5bac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6BCB
c3_at 0x5bae, 1, pop ebx ; VA=006E6BCD
c3_at 0x5baf, 1, pop ebp ; VA=006E6BCE
c3_at 0x5bb0, 3, ret 8 ; VA=006E6BCF
opaque 0x5bb3, 0x2e5fd2, 0x2
c3_at 0x5bb5, 1, push ebp ; VA=006E6BD4
c3_at 0x5bb6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6BD5
c3_at 0x5bb8, 1, push ebx ; VA=006E6BD7
c3_at 0x5bb9, 5, call near 0x705944 ; VA=006E6BD8
c3_at 0x5bbe, 3, mov edx, dword [byte ebp + 8] ; VA=006E6BDD
c3_at 0x5bc1, 5, call near 0x705ee0 ; VA=006E6BE0
c3_at 0x5bc6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6BE5
c3_at 0x5bc8, 5, call near 0x705944 ; VA=006E6BE7
c3_at 0x5bcd, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6BEC
c3_at 0x5bd0, 5, call near 0x705f70 ; VA=006E6BEF
c3_at 0x5bd5, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6BF4
c3_at 0x5bd7, 2, je short 0x6e6c07 ; VA=006E6BF6
c3_at 0x5bd9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6BF8
c3_at 0x5bdb, 2, je short 0x6e6c07 ; VA=006E6BFA
c3_at 0x5bdd, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E6BFC
c3_at 0x5bdf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6BFE
c3_at 0x5be1, 5, call near 0x5e19a4 ; VA=006E6C00
c3_at 0x5be6, 2, jmp short 0x6e6c0a ; VA=006E6C05
c3_at 0x5be8, 3, or eax, strict byte 0xffffffff ; VA=006E6C07
c3_at 0x5beb, 1, pop ebx ; VA=006E6C0A
c3_at 0x5bec, 1, pop ebp ; VA=006E6C0B
c3_at 0x5bed, 3, ret 8 ; VA=006E6C0C
    D7_linker_align 1
c3_at 0x5bf1, 1, push ebp ; VA=006E6C10
c3_at 0x5bf2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6C11
c3_at 0x5bf4, 5, call near 0x705944 ; VA=006E6C13
c3_at 0x5bf9, 3, mov edx, dword [byte ebp + 8] ; VA=006E6C18
c3_at 0x5bfc, 5, call near 0x705ee0 ; VA=006E6C1B
c3_at 0x5c01, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6C20
c3_at 0x5c03, 2, je short 0x6e6c2b ; VA=006E6C22
c3_at 0x5c05, 5, call near 0x5e19b0 ; VA=006E6C24
c3_at 0x5c0a, 2, jmp short 0x6e6c2d ; VA=006E6C29
c3_at 0x5c0c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6C2B
c3_at 0x5c0e, 1, pop ebp ; VA=006E6C2D
c3_at 0x5c0f, 3, ret 4 ; VA=006E6C2E
    D7_linker_align 3
c3_at 0x5c15, 1, push ebp ; VA=006E6C34
c3_at 0x5c16, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6C35
c3_at 0x5c18, 5, call near 0x705944 ; VA=006E6C37
c3_at 0x5c1d, 3, mov edx, dword [byte ebp + 8] ; VA=006E6C3C
c3_at 0x5c20, 5, call near 0x705ee0 ; VA=006E6C3F
c3_at 0x5c25, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6C44
c3_at 0x5c27, 2, je short 0x6e6c4d ; VA=006E6C46
c3_at 0x5c29, 5, call near 0x5e19b8 ; VA=006E6C48
c3_at 0x5c2e, 1, pop ebp ; VA=006E6C4D
c3_at 0x5c2f, 3, ret 4 ; VA=006E6C4E
    D7_linker_align 3
c3_at 0x5c35, 1, push ebp ; VA=006E6C54
c3_at 0x5c36, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6C55
c3_at 0x5c38, 1, push ebx ; VA=006E6C57
c3_at 0x5c39, 5, call near 0x705944 ; VA=006E6C58
c3_at 0x5c3e, 3, mov edx, dword [byte ebp + 8] ; VA=006E6C5D
c3_at 0x5c41, 5, call near 0x705ee0 ; VA=006E6C60
c3_at 0x5c46, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6C65
c3_at 0x5c48, 5, call near 0x705944 ; VA=006E6C67
c3_at 0x5c4d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6C6C
c3_at 0x5c50, 5, call near 0x705f70 ; VA=006E6C6F
c3_at 0x5c55, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6C74
c3_at 0x5c57, 2, je short 0x6e6c87 ; VA=006E6C76
c3_at 0x5c59, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6C78
c3_at 0x5c5b, 2, je short 0x6e6c87 ; VA=006E6C7A
c3_at 0x5c5d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E6C7C
c3_at 0x5c5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6C7E
c3_at 0x5c61, 5, call near 0x5e19c4 ; VA=006E6C80
c3_at 0x5c66, 2, jmp short 0x6e6c8a ; VA=006E6C85
c3_at 0x5c68, 3, or eax, strict byte 0xffffffff ; VA=006E6C87
c3_at 0x5c6b, 1, pop ebx ; VA=006E6C8A
c3_at 0x5c6c, 1, pop ebp ; VA=006E6C8B
c3_at 0x5c6d, 3, ret 8 ; VA=006E6C8C
    D7_linker_align 1
c3_at 0x5c71, 1, push ebp ; VA=006E6C90
c3_at 0x5c72, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6C91
c3_at 0x5c74, 5, call near 0x705944 ; VA=006E6C93
c3_at 0x5c79, 3, mov edx, dword [byte ebp + 8] ; VA=006E6C98
c3_at 0x5c7c, 5, call near 0x705ee0 ; VA=006E6C9B
c3_at 0x5c81, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6CA0
c3_at 0x5c83, 2, je short 0x6e6cae ; VA=006E6CA2
c3_at 0x5c85, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6CA4
c3_at 0x5c88, 5, call near 0x5e19d0 ; VA=006E6CA7
c3_at 0x5c8d, 2, jmp short 0x6e6cb1 ; VA=006E6CAC
c3_at 0x5c8f, 3, or eax, strict byte 0xffffffff ; VA=006E6CAE
c3_at 0x5c92, 1, pop ebp ; VA=006E6CB1
c3_at 0x5c93, 3, ret 8 ; VA=006E6CB2
opaque 0x5c96, 0x2e60b5, 0x3
c3_at 0x5c99, 1, push ebp ; VA=006E6CB8
c3_at 0x5c9a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6CB9
c3_at 0x5c9c, 1, push ebx ; VA=006E6CBB
c3_at 0x5c9d, 5, call near 0x705944 ; VA=006E6CBC
c3_at 0x5ca2, 3, mov edx, dword [byte ebp + 8] ; VA=006E6CC1
c3_at 0x5ca5, 5, call near 0x705ee0 ; VA=006E6CC4
c3_at 0x5caa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6CC9
c3_at 0x5cac, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6CCB
c3_at 0x5cae, 2, je short 0x6e6cdb ; VA=006E6CCD
c3_at 0x5cb0, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6CCF
c3_at 0x5cb3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6CD2
c3_at 0x5cb5, 5, call near 0x5e1a18 ; VA=006E6CD4
c3_at 0x5cba, 2, jmp short 0x6e6cdd ; VA=006E6CD9
c3_at 0x5cbc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6CDB
c3_at 0x5cbe, 1, pop ebx ; VA=006E6CDD
c3_at 0x5cbf, 1, pop ebp ; VA=006E6CDE
c3_at 0x5cc0, 3, ret 8 ; VA=006E6CDF
opaque 0x5cc3, 0x2e60e2, 0x2
c3_at 0x5cc5, 1, push ebp ; VA=006E6CE4
c3_at 0x5cc6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6CE5
c3_at 0x5cc8, 1, push ebx ; VA=006E6CE7
c3_at 0x5cc9, 5, call near 0x705944 ; VA=006E6CE8
c3_at 0x5cce, 3, mov edx, dword [byte ebp + 8] ; VA=006E6CED
c3_at 0x5cd1, 5, call near 0x705ee0 ; VA=006E6CF0
c3_at 0x5cd6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6CF5
c3_at 0x5cd8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6CF7
c3_at 0x5cda, 2, je short 0x6e6d07 ; VA=006E6CF9
c3_at 0x5cdc, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6CFB
c3_at 0x5cdf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6CFE
c3_at 0x5ce1, 5, call near 0x5e1a3c ; VA=006E6D00
c3_at 0x5ce6, 2, jmp short 0x6e6d09 ; VA=006E6D05
c3_at 0x5ce8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6D07
c3_at 0x5cea, 1, pop ebx ; VA=006E6D09
c3_at 0x5ceb, 1, pop ebp ; VA=006E6D0A
c3_at 0x5cec, 3, ret 8 ; VA=006E6D0B
opaque 0x5cef, 0x2e610e, 0x2
c3_at 0x5cf1, 1, push ebp ; VA=006E6D10
c3_at 0x5cf2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6D11
c3_at 0x5cf4, 1, push ebx ; VA=006E6D13
c3_at 0x5cf5, 5, call near 0x705944 ; VA=006E6D14
c3_at 0x5cfa, 3, mov edx, dword [byte ebp + 8] ; VA=006E6D19
c3_at 0x5cfd, 5, call near 0x705ee0 ; VA=006E6D1C
c3_at 0x5d02, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6D21
c3_at 0x5d04, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6D23
c3_at 0x5d06, 2, je short 0x6e6d33 ; VA=006E6D25
c3_at 0x5d08, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6D27
c3_at 0x5d0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6D2A
c3_at 0x5d0d, 5, call near 0x5e1a8c ; VA=006E6D2C
c3_at 0x5d12, 2, jmp short 0x6e6d35 ; VA=006E6D31
c3_at 0x5d14, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6D33
c3_at 0x5d16, 1, pop ebx ; VA=006E6D35
c3_at 0x5d17, 1, pop ebp ; VA=006E6D36
c3_at 0x5d18, 3, ret 8 ; VA=006E6D37
opaque 0x5d1b, 0x2e613a, 0x2
c3_at 0x5d1d, 1, push ebp ; VA=006E6D3C
c3_at 0x5d1e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6D3D
c3_at 0x5d20, 5, call near 0x705944 ; VA=006E6D3F
c3_at 0x5d25, 3, mov edx, dword [byte ebp + 8] ; VA=006E6D44
c3_at 0x5d28, 5, call near 0x705f70 ; VA=006E6D47
c3_at 0x5d2d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6D4C
c3_at 0x5d2f, 2, je short 0x6e6d55 ; VA=006E6D4E
c3_at 0x5d31, 3, mov eax, dword [byte eax + 4] ; VA=006E6D50
c3_at 0x5d34, 2, jmp short 0x6e6d57 ; VA=006E6D53
c3_at 0x5d36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6D55
c3_at 0x5d38, 1, pop ebp ; VA=006E6D57
c3_at 0x5d39, 3, ret 4 ; VA=006E6D58
opaque 0x5d3c, 0x2e615b, 0x1
c3_at 0x5d3d, 1, push ebp ; VA=006E6D5C
c3_at 0x5d3e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6D5D
c3_at 0x5d40, 1, push ebx ; VA=006E6D5F
c3_at 0x5d41, 5, call near 0x705944 ; VA=006E6D60
c3_at 0x5d46, 3, mov edx, dword [byte ebp + 8] ; VA=006E6D65
c3_at 0x5d49, 5, call near 0x705f70 ; VA=006E6D68
c3_at 0x5d4e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6D6D
c3_at 0x5d50, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6D6F
c3_at 0x5d52, 2, je short 0x6e6d7c ; VA=006E6D71
c3_at 0x5d54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6D73
c3_at 0x5d56, 5, call near 0x5e16a4 ; VA=006E6D75
c3_at 0x5d5b, 2, jmp short 0x6e6d7e ; VA=006E6D7A
c3_at 0x5d5d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6D7C
c3_at 0x5d5f, 1, pop ebx ; VA=006E6D7E
c3_at 0x5d60, 1, pop ebp ; VA=006E6D7F
c3_at 0x5d61, 3, ret 4 ; VA=006E6D80
opaque 0x5d64, 0x2e6183, 0x1
c3_at 0x5d65, 1, push ebp ; VA=006E6D84
c3_at 0x5d66, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6D85
c3_at 0x5d68, 1, push ebx ; VA=006E6D87
c3_at 0x5d69, 5, call near 0x705944 ; VA=006E6D88
c3_at 0x5d6e, 3, mov edx, dword [byte ebp + 8] ; VA=006E6D8D
c3_at 0x5d71, 5, call near 0x705f70 ; VA=006E6D90
c3_at 0x5d76, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6D95
c3_at 0x5d78, 5, call near 0x705944 ; VA=006E6D97
c3_at 0x5d7d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6D9C
c3_at 0x5d80, 5, call near 0x705f70 ; VA=006E6D9F
c3_at 0x5d85, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6DA4
c3_at 0x5d87, 2, je short 0x6e6db5 ; VA=006E6DA6
c3_at 0x5d89, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6DA8
c3_at 0x5d8b, 2, je short 0x6e6db5 ; VA=006E6DAA
c3_at 0x5d8d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006E6DAC
c3_at 0x5d8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6DAE
c3_at 0x5d91, 5, call near 0x5e0ba4 ; VA=006E6DB0
c3_at 0x5d96, 1, pop ebx ; VA=006E6DB5
c3_at 0x5d97, 1, pop ebp ; VA=006E6DB6
c3_at 0x5d98, 3, ret 8 ; VA=006E6DB7
opaque 0x5d9b, 0x2e61ba, 0x2
c3_at 0x5d9d, 1, push ebp ; VA=006E6DBC
c3_at 0x5d9e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6DBD
c3_at 0x5da0, 1, push ebx ; VA=006E6DBF
c3_at 0x5da1, 2, push strict byte 0 ; VA=006E6DC0
c3_at 0x5da3, 5, mov eax, dword [dword 0x8fcb94] ; VA=006E6DC2
c3_at 0x5da8, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006E6DC7
c3_at 0x5dab, 5, mov edx, strict dword 7 ; VA=006E6DCA
c3_at 0x5db0, 5, call near 0x895358 ; VA=006E6DCF
c3_at 0x5db5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6DD4
c3_at 0x5db7, 5, call near 0x705944 ; VA=006E6DD6
c3_at 0x5dbc, 3, mov edx, dword [byte ebp + 8] ; VA=006E6DDB
c3_at 0x5dbf, 5, call near 0x705f70 ; VA=006E6DDE
c3_at 0x5dc4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6DE3
c3_at 0x5dc6, 2, je short 0x6e6df1 ; VA=006E6DE5
c3_at 0x5dc8, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006E6DE7
c3_at 0x5dca, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6DE9
c3_at 0x5dcd, 5, call near 0x5e16f4 ; VA=006E6DEC
c3_at 0x5dd2, 1, pop ebx ; VA=006E6DF1
c3_at 0x5dd3, 1, pop ebp ; VA=006E6DF2
c3_at 0x5dd4, 3, ret 0xc ; VA=006E6DF3
opaque 0x5dd7, 0x2e61f6, 0x2
c3_at 0x5dd9, 1, push ebp ; VA=006E6DF8
c3_at 0x5dda, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6DF9
c3_at 0x5ddc, 5, call near 0x705944 ; VA=006E6DFB
c3_at 0x5de1, 3, mov edx, dword [byte ebp + 8] ; VA=006E6E00
c3_at 0x5de4, 5, call near 0x705f70 ; VA=006E6E03
c3_at 0x5de9, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6E08
c3_at 0x5deb, 2, je short 0x6e6e11 ; VA=006E6E0A
c3_at 0x5ded, 5, call near 0x5e1718 ; VA=006E6E0C
c3_at 0x5df2, 1, pop ebp ; VA=006E6E11
c3_at 0x5df3, 3, ret 4 ; VA=006E6E12
    D7_linker_align 3
c3_at 0x5df9, 1, push ebp ; VA=006E6E18
c3_at 0x5dfa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6E19
c3_at 0x5dfc, 5, call near 0x705944 ; VA=006E6E1B
c3_at 0x5e01, 3, mov edx, dword [byte ebp + 8] ; VA=006E6E20
c3_at 0x5e04, 5, call near 0x705f70 ; VA=006E6E23
c3_at 0x5e09, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6E28
c3_at 0x5e0b, 2, je short 0x6e6e31 ; VA=006E6E2A
c3_at 0x5e0d, 5, call near 0x5e1730 ; VA=006E6E2C
c3_at 0x5e12, 1, pop ebp ; VA=006E6E31
c3_at 0x5e13, 3, ret 4 ; VA=006E6E32
    D7_linker_align 3
c3_at 0x5e19, 1, push ebp ; VA=006E6E38
c3_at 0x5e1a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6E39
c3_at 0x5e1c, 5, call near 0x705944 ; VA=006E6E3B
c3_at 0x5e21, 3, mov edx, dword [byte ebp + 8] ; VA=006E6E40
c3_at 0x5e24, 5, call near 0x705f70 ; VA=006E6E43
c3_at 0x5e29, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6E48
c3_at 0x5e2b, 2, je short 0x6e6e51 ; VA=006E6E4A
c3_at 0x5e2d, 5, call near 0x5e1748 ; VA=006E6E4C
c3_at 0x5e32, 1, pop ebp ; VA=006E6E51
c3_at 0x5e33, 3, ret 4 ; VA=006E6E52
    D7_linker_align 3
c3_at 0x5e39, 1, push ebp ; VA=006E6E58
c3_at 0x5e3a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6E59
c3_at 0x5e3c, 5, call near 0x705944 ; VA=006E6E5B
c3_at 0x5e41, 3, mov edx, dword [byte ebp + 8] ; VA=006E6E60
c3_at 0x5e44, 5, call near 0x705f70 ; VA=006E6E63
c3_at 0x5e49, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6E68
c3_at 0x5e4b, 2, je short 0x6e6e71 ; VA=006E6E6A
c3_at 0x5e4d, 5, call near 0x5e1760 ; VA=006E6E6C
c3_at 0x5e52, 1, pop ebp ; VA=006E6E71
c3_at 0x5e53, 3, ret 4 ; VA=006E6E72
    D7_linker_align 3
c3_at 0x5e59, 1, push ebp ; VA=006E6E78
c3_at 0x5e5a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6E79
c3_at 0x5e5c, 5, call near 0x705944 ; VA=006E6E7B
c3_at 0x5e61, 3, mov edx, dword [byte ebp + 8] ; VA=006E6E80
c3_at 0x5e64, 5, call near 0x705f70 ; VA=006E6E83
c3_at 0x5e69, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6E88
c3_at 0x5e6b, 2, je short 0x6e6e91 ; VA=006E6E8A
c3_at 0x5e6d, 5, call near 0x5e1778 ; VA=006E6E8C
c3_at 0x5e72, 1, pop ebp ; VA=006E6E91
c3_at 0x5e73, 3, ret 4 ; VA=006E6E92
    D7_linker_align 3
c3_at 0x5e79, 1, push ebp ; VA=006E6E98
c3_at 0x5e7a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6E99
c3_at 0x5e7c, 1, push ebx ; VA=006E6E9B
c3_at 0x5e7d, 1, push esi ; VA=006E6E9C
c3_at 0x5e7e, 3, mov esi, dword [byte ebp + 8] ; VA=006E6E9D
c3_at 0x5e81, 5, call near 0x705944 ; VA=006E6EA0
c3_at 0x5e86, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6EA5
c3_at 0x5e89, 5, call near 0x705f70 ; VA=006E6EA8
c3_at 0x5e8e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6EAD
c3_at 0x5e90, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6EAF
c3_at 0x5e92, 2, je short 0x6e6ebf ; VA=006E6EB1
c3_at 0x5e94, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6EB3
c3_at 0x5e96, 3, mov edx, dword [byte ebx + 8] ; VA=006E6EB5
c3_at 0x5e99, 5, call near 0x405454 ; VA=006E6EB8
c3_at 0x5e9e, 2, jmp short 0x6e6ec6 ; VA=006E6EBD
c3_at 0x5ea0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6EBF
c3_at 0x5ea2, 5, call near 0x405400 ; VA=006E6EC1
c3_at 0x5ea7, 1, pop esi ; VA=006E6EC6
c3_at 0x5ea8, 1, pop ebx ; VA=006E6EC7
c3_at 0x5ea9, 1, pop ebp ; VA=006E6EC8
c3_at 0x5eaa, 3, ret 8 ; VA=006E6EC9
c3_at 0x5ead, 1, push ebp ; VA=006E6ECC
c3_at 0x5eae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6ECD
c3_at 0x5eb0, 1, push ebx ; VA=006E6ECF
c3_at 0x5eb1, 5, call near 0x705944 ; VA=006E6ED0
c3_at 0x5eb6, 3, mov edx, dword [byte ebp + 8] ; VA=006E6ED5
c3_at 0x5eb9, 5, call near 0x705f70 ; VA=006E6ED8
c3_at 0x5ebe, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6EDD
c3_at 0x5ec0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6EDF
c3_at 0x5ec2, 2, je short 0x6e6eee ; VA=006E6EE1
c3_at 0x5ec4, 3, lea eax, [byte ebx + 8] ; VA=006E6EE3
c3_at 0x5ec7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6EE6
c3_at 0x5eca, 5, call near 0x405454 ; VA=006E6EE9
c3_at 0x5ecf, 1, pop ebx ; VA=006E6EEE
c3_at 0x5ed0, 1, pop ebp ; VA=006E6EEF
c3_at 0x5ed1, 3, ret 8 ; VA=006E6EF0
    D7_linker_align 1
c3_at 0x5ed5, 1, push ebp ; VA=006E6EF4
c3_at 0x5ed6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6EF5
c3_at 0x5ed8, 1, push ebx ; VA=006E6EF7
c3_at 0x5ed9, 1, push esi ; VA=006E6EF8
c3_at 0x5eda, 3, mov esi, dword [byte ebp + 8] ; VA=006E6EF9
c3_at 0x5edd, 5, call near 0x705944 ; VA=006E6EFC
c3_at 0x5ee2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6F01
c3_at 0x5ee5, 5, call near 0x705f70 ; VA=006E6F04
c3_at 0x5eea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6F09
c3_at 0x5eec, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6F0B
c3_at 0x5eee, 2, je short 0x6e6f1b ; VA=006E6F0D
c3_at 0x5ef0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6F0F
c3_at 0x5ef2, 3, mov edx, dword [byte ebx + 0xc] ; VA=006E6F11
c3_at 0x5ef5, 5, call near 0x405454 ; VA=006E6F14
c3_at 0x5efa, 2, jmp short 0x6e6f22 ; VA=006E6F19
c3_at 0x5efc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6F1B
c3_at 0x5efe, 5, call near 0x405400 ; VA=006E6F1D
c3_at 0x5f03, 1, pop esi ; VA=006E6F22
c3_at 0x5f04, 1, pop ebx ; VA=006E6F23
c3_at 0x5f05, 1, pop ebp ; VA=006E6F24
c3_at 0x5f06, 3, ret 8 ; VA=006E6F25
c3_at 0x5f09, 1, push ebp ; VA=006E6F28
c3_at 0x5f0a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6F29
c3_at 0x5f0c, 1, push ebx ; VA=006E6F2B
c3_at 0x5f0d, 5, call near 0x705944 ; VA=006E6F2C
c3_at 0x5f12, 3, mov edx, dword [byte ebp + 8] ; VA=006E6F31
c3_at 0x5f15, 5, call near 0x705f70 ; VA=006E6F34
c3_at 0x5f1a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6F39
c3_at 0x5f1c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6F3B
c3_at 0x5f1e, 2, je short 0x6e6f4a ; VA=006E6F3D
c3_at 0x5f20, 3, lea eax, [byte ebx + 0xc] ; VA=006E6F3F
c3_at 0x5f23, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6F42
c3_at 0x5f26, 5, call near 0x405454 ; VA=006E6F45
c3_at 0x5f2b, 1, pop ebx ; VA=006E6F4A
c3_at 0x5f2c, 1, pop ebp ; VA=006E6F4B
c3_at 0x5f2d, 3, ret 8 ; VA=006E6F4C
    D7_linker_align 1
c3_at 0x5f31, 1, push ebp ; VA=006E6F50
c3_at 0x5f32, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6F51
c3_at 0x5f34, 1, push ebx ; VA=006E6F53
c3_at 0x5f35, 1, push esi ; VA=006E6F54
c3_at 0x5f36, 3, mov esi, dword [byte ebp + 8] ; VA=006E6F55
c3_at 0x5f39, 5, call near 0x705944 ; VA=006E6F58
c3_at 0x5f3e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6F5D
c3_at 0x5f41, 5, call near 0x705f70 ; VA=006E6F60
c3_at 0x5f46, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6F65
c3_at 0x5f48, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6F67
c3_at 0x5f4a, 2, je short 0x6e6f77 ; VA=006E6F69
c3_at 0x5f4c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6F6B
c3_at 0x5f4e, 3, mov edx, dword [byte ebx + 0x10] ; VA=006E6F6D
c3_at 0x5f51, 5, call near 0x405454 ; VA=006E6F70
c3_at 0x5f56, 2, jmp short 0x6e6f7e ; VA=006E6F75
c3_at 0x5f58, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6F77
c3_at 0x5f5a, 5, call near 0x405400 ; VA=006E6F79
c3_at 0x5f5f, 1, pop esi ; VA=006E6F7E
c3_at 0x5f60, 1, pop ebx ; VA=006E6F7F
c3_at 0x5f61, 1, pop ebp ; VA=006E6F80
c3_at 0x5f62, 3, ret 8 ; VA=006E6F81
c3_at 0x5f65, 1, push ebp ; VA=006E6F84
c3_at 0x5f66, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6F85
c3_at 0x5f68, 1, push ebx ; VA=006E6F87
c3_at 0x5f69, 1, push esi ; VA=006E6F88
c3_at 0x5f6a, 3, mov esi, dword [byte ebp + 8] ; VA=006E6F89
c3_at 0x5f6d, 5, call near 0x705944 ; VA=006E6F8C
c3_at 0x5f72, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6F91
c3_at 0x5f75, 5, call near 0x705f70 ; VA=006E6F94
c3_at 0x5f7a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6F99
c3_at 0x5f7c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6F9B
c3_at 0x5f7e, 2, je short 0x6e6faa ; VA=006E6F9D
c3_at 0x5f80, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006E6F9F
c3_at 0x5f82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E6FA1
c3_at 0x5f84, 5, call near 0x5e16b4 ; VA=006E6FA3
c3_at 0x5f89, 2, jmp short 0x6e6fb1 ; VA=006E6FA8
c3_at 0x5f8b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E6FAA
c3_at 0x5f8d, 5, call near 0x405400 ; VA=006E6FAC
c3_at 0x5f92, 1, pop esi ; VA=006E6FB1
c3_at 0x5f93, 1, pop ebx ; VA=006E6FB2
c3_at 0x5f94, 1, pop ebp ; VA=006E6FB3
c3_at 0x5f95, 3, ret 8 ; VA=006E6FB4
    D7_linker_align 1
c3_at 0x5f99, 1, push ebp ; VA=006E6FB8
c3_at 0x5f9a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6FB9
c3_at 0x5f9c, 1, push ebx ; VA=006E6FBB
c3_at 0x5f9d, 5, call near 0x705944 ; VA=006E6FBC
c3_at 0x5fa2, 3, mov edx, dword [byte ebp + 8] ; VA=006E6FC1
c3_at 0x5fa5, 5, call near 0x705f70 ; VA=006E6FC4
c3_at 0x5faa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E6FC9
c3_at 0x5fac, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E6FCB
c3_at 0x5fae, 2, je short 0x6e6fda ; VA=006E6FCD
c3_at 0x5fb0, 3, lea eax, [byte ebx + 0x10] ; VA=006E6FCF
c3_at 0x5fb3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E6FD2
c3_at 0x5fb6, 5, call near 0x405454 ; VA=006E6FD5
c3_at 0x5fbb, 1, pop ebx ; VA=006E6FDA
c3_at 0x5fbc, 1, pop ebp ; VA=006E6FDB
c3_at 0x5fbd, 3, ret 8 ; VA=006E6FDC
    D7_linker_align 1
c3_at 0x5fc1, 1, push ebp ; VA=006E6FE0
c3_at 0x5fc2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E6FE1
c3_at 0x5fc4, 5, call near 0x705944 ; VA=006E6FE3
c3_at 0x5fc9, 3, mov edx, dword [byte ebp + 8] ; VA=006E6FE8
c3_at 0x5fcc, 5, call near 0x705f70 ; VA=006E6FEB
c3_at 0x5fd1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E6FF0
c3_at 0x5fd3, 2, je short 0x6e6ff9 ; VA=006E6FF2
c3_at 0x5fd5, 3, mov al, byte [byte eax + 0x14] ; VA=006E6FF4
c3_at 0x5fd8, 2, jmp short 0x6e6ffb ; VA=006E6FF7
c3_at 0x5fda, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E6FF9
c3_at 0x5fdc, 1, pop ebp ; VA=006E6FFB
c3_at 0x5fdd, 3, ret 4 ; VA=006E6FFC
    D7_linker_align 1
c3_at 0x5fe1, 1, push ebp ; VA=006E7000
c3_at 0x5fe2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7001
c3_at 0x5fe4, 5, call near 0x705944 ; VA=006E7003
c3_at 0x5fe9, 3, mov edx, dword [byte ebp + 8] ; VA=006E7008
c3_at 0x5fec, 5, call near 0x705f70 ; VA=006E700B
c3_at 0x5ff1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7010
c3_at 0x5ff3, 2, je short 0x6e701a ; VA=006E7012
c3_at 0x5ff5, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E7014
c3_at 0x5ff8, 3, mov byte [byte eax + 0x14], dl ; VA=006E7017
c3_at 0x5ffb, 1, pop ebp ; VA=006E701A
c3_at 0x5ffc, 3, ret 8 ; VA=006E701B
    D7_linker_align 2
c3_at 0x6001, 1, push ebp ; VA=006E7020
c3_at 0x6002, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7021
c3_at 0x6004, 5, call near 0x705944 ; VA=006E7023
c3_at 0x6009, 3, mov edx, dword [byte ebp + 8] ; VA=006E7028
c3_at 0x600c, 5, call near 0x705f70 ; VA=006E702B
c3_at 0x6011, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7030
c3_at 0x6013, 2, je short 0x6e7039 ; VA=006E7032
c3_at 0x6015, 3, mov al, byte [byte eax + 0x15] ; VA=006E7034
c3_at 0x6018, 2, jmp short 0x6e703b ; VA=006E7037
c3_at 0x601a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E7039
c3_at 0x601c, 1, pop ebp ; VA=006E703B
c3_at 0x601d, 3, ret 4 ; VA=006E703C
    D7_linker_align 1
c3_at 0x6021, 1, push ebp ; VA=006E7040
c3_at 0x6022, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7041
c3_at 0x6024, 5, call near 0x705944 ; VA=006E7043
c3_at 0x6029, 3, mov edx, dword [byte ebp + 8] ; VA=006E7048
c3_at 0x602c, 5, call near 0x705f70 ; VA=006E704B
c3_at 0x6031, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7050
c3_at 0x6033, 2, je short 0x6e705a ; VA=006E7052
c3_at 0x6035, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E7054
c3_at 0x6038, 3, mov byte [byte eax + 0x15], dl ; VA=006E7057
c3_at 0x603b, 1, pop ebp ; VA=006E705A
c3_at 0x603c, 3, ret 8 ; VA=006E705B
    D7_linker_align 2
c3_at 0x6041, 1, push ebp ; VA=006E7060
c3_at 0x6042, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7061
c3_at 0x6044, 1, push ebx ; VA=006E7063
c3_at 0x6045, 1, push esi ; VA=006E7064
c3_at 0x6046, 3, mov esi, dword [byte ebp + 8] ; VA=006E7065
c3_at 0x6049, 5, call near 0x705944 ; VA=006E7068
c3_at 0x604e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E706D
c3_at 0x6051, 5, call near 0x705f70 ; VA=006E7070
c3_at 0x6056, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7075
c3_at 0x6058, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7077
c3_at 0x605a, 2, je short 0x6e7087 ; VA=006E7079
c3_at 0x605c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E707B
c3_at 0x605e, 3, mov edx, dword [byte ebx + 0x18] ; VA=006E707D
c3_at 0x6061, 5, call near 0x405454 ; VA=006E7080
c3_at 0x6066, 2, jmp short 0x6e708e ; VA=006E7085
c3_at 0x6068, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7087
c3_at 0x606a, 5, call near 0x405400 ; VA=006E7089
c3_at 0x606f, 1, pop esi ; VA=006E708E
c3_at 0x6070, 1, pop ebx ; VA=006E708F
c3_at 0x6071, 1, pop ebp ; VA=006E7090
c3_at 0x6072, 3, ret 8 ; VA=006E7091
c3_at 0x6075, 1, push ebp ; VA=006E7094
c3_at 0x6076, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7095
c3_at 0x6078, 1, push ebx ; VA=006E7097
c3_at 0x6079, 5, call near 0x705944 ; VA=006E7098
c3_at 0x607e, 3, mov edx, dword [byte ebp + 8] ; VA=006E709D
c3_at 0x6081, 5, call near 0x705f70 ; VA=006E70A0
c3_at 0x6086, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E70A5
c3_at 0x6088, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E70A7
c3_at 0x608a, 2, je short 0x6e70b6 ; VA=006E70A9
c3_at 0x608c, 3, lea eax, [byte ebx + 0x18] ; VA=006E70AB
c3_at 0x608f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E70AE
c3_at 0x6092, 5, call near 0x405454 ; VA=006E70B1
c3_at 0x6097, 1, pop ebx ; VA=006E70B6
c3_at 0x6098, 1, pop ebp ; VA=006E70B7
c3_at 0x6099, 3, ret 8 ; VA=006E70B8
    D7_linker_align 1
c3_at 0x609d, 1, push ebp ; VA=006E70BC
c3_at 0x609e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E70BD
c3_at 0x60a0, 1, push ebx ; VA=006E70BF
c3_at 0x60a1, 1, push esi ; VA=006E70C0
c3_at 0x60a2, 3, mov esi, dword [byte ebp + 8] ; VA=006E70C1
c3_at 0x60a5, 5, call near 0x705944 ; VA=006E70C4
c3_at 0x60aa, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E70C9
c3_at 0x60ad, 5, call near 0x705f70 ; VA=006E70CC
c3_at 0x60b2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E70D1
c3_at 0x60b4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E70D3
c3_at 0x60b6, 2, je short 0x6e70e3 ; VA=006E70D5
c3_at 0x60b8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E70D7
c3_at 0x60ba, 3, mov edx, dword [byte ebx + 0x1c] ; VA=006E70D9
c3_at 0x60bd, 5, call near 0x405454 ; VA=006E70DC
c3_at 0x60c2, 2, jmp short 0x6e70ea ; VA=006E70E1
c3_at 0x60c4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E70E3
c3_at 0x60c6, 5, call near 0x405400 ; VA=006E70E5
c3_at 0x60cb, 1, pop esi ; VA=006E70EA
c3_at 0x60cc, 1, pop ebx ; VA=006E70EB
c3_at 0x60cd, 1, pop ebp ; VA=006E70EC
c3_at 0x60ce, 3, ret 8 ; VA=006E70ED
c3_at 0x60d1, 1, push ebp ; VA=006E70F0
c3_at 0x60d2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E70F1
c3_at 0x60d4, 1, push ebx ; VA=006E70F3
c3_at 0x60d5, 5, call near 0x705944 ; VA=006E70F4
c3_at 0x60da, 3, mov edx, dword [byte ebp + 8] ; VA=006E70F9
c3_at 0x60dd, 5, call near 0x705f70 ; VA=006E70FC
c3_at 0x60e2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7101
c3_at 0x60e4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7103
c3_at 0x60e6, 2, je short 0x6e7112 ; VA=006E7105
c3_at 0x60e8, 3, lea eax, [byte ebx + 0x1c] ; VA=006E7107
c3_at 0x60eb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E710A
c3_at 0x60ee, 5, call near 0x405454 ; VA=006E710D
c3_at 0x60f3, 1, pop ebx ; VA=006E7112
c3_at 0x60f4, 1, pop ebp ; VA=006E7113
c3_at 0x60f5, 3, ret 8 ; VA=006E7114
    D7_linker_align 1
c3_at 0x60f9, 1, push ebp ; VA=006E7118
c3_at 0x60fa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7119
c3_at 0x60fc, 1, push ebx ; VA=006E711B
c3_at 0x60fd, 1, push esi ; VA=006E711C
c3_at 0x60fe, 3, mov esi, dword [byte ebp + 8] ; VA=006E711D
c3_at 0x6101, 5, call near 0x705944 ; VA=006E7120
c3_at 0x6106, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7125
c3_at 0x6109, 5, call near 0x705f70 ; VA=006E7128
c3_at 0x610e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E712D
c3_at 0x6110, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E712F
c3_at 0x6112, 2, je short 0x6e713f ; VA=006E7131
c3_at 0x6114, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7133
c3_at 0x6116, 3, mov edx, dword [byte ebx + 0x20] ; VA=006E7135
c3_at 0x6119, 5, call near 0x405454 ; VA=006E7138
c3_at 0x611e, 2, jmp short 0x6e7146 ; VA=006E713D
c3_at 0x6120, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E713F
c3_at 0x6122, 5, call near 0x405400 ; VA=006E7141
c3_at 0x6127, 1, pop esi ; VA=006E7146
c3_at 0x6128, 1, pop ebx ; VA=006E7147
c3_at 0x6129, 1, pop ebp ; VA=006E7148
c3_at 0x612a, 3, ret 8 ; VA=006E7149
c3_at 0x612d, 1, push ebp ; VA=006E714C
c3_at 0x612e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E714D
c3_at 0x6130, 1, push ebx ; VA=006E714F
c3_at 0x6131, 5, call near 0x705944 ; VA=006E7150
c3_at 0x6136, 3, mov edx, dword [byte ebp + 8] ; VA=006E7155
c3_at 0x6139, 5, call near 0x705f70 ; VA=006E7158
c3_at 0x613e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E715D
c3_at 0x6140, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E715F
c3_at 0x6142, 2, je short 0x6e716e ; VA=006E7161
c3_at 0x6144, 3, lea eax, [byte ebx + 0x20] ; VA=006E7163
c3_at 0x6147, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7166
c3_at 0x614a, 5, call near 0x405454 ; VA=006E7169
c3_at 0x614f, 1, pop ebx ; VA=006E716E
c3_at 0x6150, 1, pop ebp ; VA=006E716F
c3_at 0x6151, 3, ret 8 ; VA=006E7170
    D7_linker_align 1
c3_at 0x6155, 1, push ebp ; VA=006E7174
c3_at 0x6156, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7175
c3_at 0x6158, 1, push ebx ; VA=006E7177
c3_at 0x6159, 1, push esi ; VA=006E7178
c3_at 0x615a, 3, mov esi, dword [byte ebp + 8] ; VA=006E7179
c3_at 0x615d, 5, call near 0x705944 ; VA=006E717C
c3_at 0x6162, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7181
c3_at 0x6165, 5, call near 0x705f70 ; VA=006E7184
c3_at 0x616a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7189
c3_at 0x616c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E718B
c3_at 0x616e, 2, je short 0x6e719b ; VA=006E718D
c3_at 0x6170, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E718F
c3_at 0x6172, 3, mov edx, dword [byte ebx + 0x24] ; VA=006E7191
c3_at 0x6175, 5, call near 0x405454 ; VA=006E7194
c3_at 0x617a, 2, jmp short 0x6e71a2 ; VA=006E7199
c3_at 0x617c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E719B
c3_at 0x617e, 5, call near 0x405400 ; VA=006E719D
c3_at 0x6183, 1, pop esi ; VA=006E71A2
c3_at 0x6184, 1, pop ebx ; VA=006E71A3
c3_at 0x6185, 1, pop ebp ; VA=006E71A4
c3_at 0x6186, 3, ret 8 ; VA=006E71A5
c3_at 0x6189, 1, push ebp ; VA=006E71A8
c3_at 0x618a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E71A9
c3_at 0x618c, 1, push ebx ; VA=006E71AB
c3_at 0x618d, 5, call near 0x705944 ; VA=006E71AC
c3_at 0x6192, 3, mov edx, dword [byte ebp + 8] ; VA=006E71B1
c3_at 0x6195, 5, call near 0x705f70 ; VA=006E71B4
c3_at 0x619a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E71B9
c3_at 0x619c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E71BB
c3_at 0x619e, 2, je short 0x6e71ca ; VA=006E71BD
c3_at 0x61a0, 3, lea eax, [byte ebx + 0x24] ; VA=006E71BF
c3_at 0x61a3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E71C2
c3_at 0x61a6, 5, call near 0x405454 ; VA=006E71C5
c3_at 0x61ab, 1, pop ebx ; VA=006E71CA
c3_at 0x61ac, 1, pop ebp ; VA=006E71CB
c3_at 0x61ad, 3, ret 8 ; VA=006E71CC
    D7_linker_align 1
c3_at 0x61b1, 1, push ebp ; VA=006E71D0
c3_at 0x61b2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E71D1
c3_at 0x61b4, 1, push ebx ; VA=006E71D3
c3_at 0x61b5, 1, push esi ; VA=006E71D4
c3_at 0x61b6, 3, mov esi, dword [byte ebp + 8] ; VA=006E71D5
c3_at 0x61b9, 5, call near 0x705944 ; VA=006E71D8
c3_at 0x61be, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E71DD
c3_at 0x61c1, 5, call near 0x705f70 ; VA=006E71E0
c3_at 0x61c6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E71E5
c3_at 0x61c8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E71E7
c3_at 0x61ca, 2, je short 0x6e71f7 ; VA=006E71E9
c3_at 0x61cc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E71EB
c3_at 0x61ce, 3, mov edx, dword [byte ebx + 0x28] ; VA=006E71ED
c3_at 0x61d1, 5, call near 0x405454 ; VA=006E71F0
c3_at 0x61d6, 2, jmp short 0x6e71fe ; VA=006E71F5
c3_at 0x61d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E71F7
c3_at 0x61da, 5, call near 0x405400 ; VA=006E71F9
c3_at 0x61df, 1, pop esi ; VA=006E71FE
c3_at 0x61e0, 1, pop ebx ; VA=006E71FF
c3_at 0x61e1, 1, pop ebp ; VA=006E7200
c3_at 0x61e2, 3, ret 8 ; VA=006E7201
c3_at 0x61e5, 1, push ebp ; VA=006E7204
c3_at 0x61e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7205
c3_at 0x61e8, 1, push ebx ; VA=006E7207
c3_at 0x61e9, 5, call near 0x705944 ; VA=006E7208
c3_at 0x61ee, 3, mov edx, dword [byte ebp + 8] ; VA=006E720D
c3_at 0x61f1, 5, call near 0x705f70 ; VA=006E7210
c3_at 0x61f6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7215
c3_at 0x61f8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7217
c3_at 0x61fa, 2, je short 0x6e7226 ; VA=006E7219
c3_at 0x61fc, 3, lea eax, [byte ebx + 0x28] ; VA=006E721B
c3_at 0x61ff, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E721E
c3_at 0x6202, 5, call near 0x405454 ; VA=006E7221
c3_at 0x6207, 1, pop ebx ; VA=006E7226
c3_at 0x6208, 1, pop ebp ; VA=006E7227
c3_at 0x6209, 3, ret 8 ; VA=006E7228
    D7_linker_align 1
c3_at 0x620d, 1, push ebp ; VA=006E722C
c3_at 0x620e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E722D
c3_at 0x6210, 1, push ebx ; VA=006E722F
c3_at 0x6211, 1, push esi ; VA=006E7230
c3_at 0x6212, 3, mov esi, dword [byte ebp + 8] ; VA=006E7231
c3_at 0x6215, 5, call near 0x705944 ; VA=006E7234
c3_at 0x621a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7239
c3_at 0x621d, 5, call near 0x705f70 ; VA=006E723C
c3_at 0x6222, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7241
c3_at 0x6224, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7243
c3_at 0x6226, 2, je short 0x6e7253 ; VA=006E7245
c3_at 0x6228, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7247
c3_at 0x622a, 3, mov edx, dword [byte ebx + 0x2c] ; VA=006E7249
c3_at 0x622d, 5, call near 0x405454 ; VA=006E724C
c3_at 0x6232, 2, jmp short 0x6e725a ; VA=006E7251
c3_at 0x6234, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7253
c3_at 0x6236, 5, call near 0x405400 ; VA=006E7255
c3_at 0x623b, 1, pop esi ; VA=006E725A
c3_at 0x623c, 1, pop ebx ; VA=006E725B
c3_at 0x623d, 1, pop ebp ; VA=006E725C
c3_at 0x623e, 3, ret 8 ; VA=006E725D
c3_at 0x6241, 1, push ebp ; VA=006E7260
c3_at 0x6242, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7261
c3_at 0x6244, 1, push ebx ; VA=006E7263
c3_at 0x6245, 5, call near 0x705944 ; VA=006E7264
c3_at 0x624a, 3, mov edx, dword [byte ebp + 8] ; VA=006E7269
c3_at 0x624d, 5, call near 0x705f70 ; VA=006E726C
c3_at 0x6252, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7271
c3_at 0x6254, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7273
c3_at 0x6256, 2, je short 0x6e7282 ; VA=006E7275
c3_at 0x6258, 3, lea eax, [byte ebx + 0x2c] ; VA=006E7277
c3_at 0x625b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E727A
c3_at 0x625e, 5, call near 0x405454 ; VA=006E727D
c3_at 0x6263, 1, pop ebx ; VA=006E7282
c3_at 0x6264, 1, pop ebp ; VA=006E7283
c3_at 0x6265, 3, ret 8 ; VA=006E7284
    D7_linker_align 1
c3_at 0x6269, 1, push ebp ; VA=006E7288
c3_at 0x626a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7289
c3_at 0x626c, 5, call near 0x705944 ; VA=006E728B
c3_at 0x6271, 3, mov edx, dword [byte ebp + 8] ; VA=006E7290
c3_at 0x6274, 5, call near 0x705f70 ; VA=006E7293
c3_at 0x6279, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7298
c3_at 0x627b, 2, je short 0x6e72a1 ; VA=006E729A
c3_at 0x627d, 3, mov eax, dword [byte eax + 0x30] ; VA=006E729C
c3_at 0x6280, 2, jmp short 0x6e72a3 ; VA=006E729F
c3_at 0x6282, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E72A1
c3_at 0x6284, 1, pop ebp ; VA=006E72A3
c3_at 0x6285, 3, ret 4 ; VA=006E72A4
    D7_linker_align 1
c3_at 0x6289, 1, push ebp ; VA=006E72A8
c3_at 0x628a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E72A9
c3_at 0x628c, 5, call near 0x705944 ; VA=006E72AB
c3_at 0x6291, 3, mov edx, dword [byte ebp + 8] ; VA=006E72B0
c3_at 0x6294, 5, call near 0x705f70 ; VA=006E72B3
c3_at 0x6299, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E72B8
c3_at 0x629b, 2, je short 0x6e72c2 ; VA=006E72BA
c3_at 0x629d, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E72BC
c3_at 0x62a0, 3, mov dword [byte eax + 0x30], edx ; VA=006E72BF
c3_at 0x62a3, 1, pop ebp ; VA=006E72C2
c3_at 0x62a4, 3, ret 8 ; VA=006E72C3
    D7_linker_align 2
c3_at 0x62a9, 1, push ebp ; VA=006E72C8
c3_at 0x62aa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E72C9
c3_at 0x62ac, 1, push ebx ; VA=006E72CB
c3_at 0x62ad, 1, push esi ; VA=006E72CC
c3_at 0x62ae, 3, mov esi, dword [byte ebp + 8] ; VA=006E72CD
c3_at 0x62b1, 5, call near 0x705944 ; VA=006E72D0
c3_at 0x62b6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E72D5
c3_at 0x62b9, 5, call near 0x705f70 ; VA=006E72D8
c3_at 0x62be, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E72DD
c3_at 0x62c0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E72DF
c3_at 0x62c2, 2, je short 0x6e72ef ; VA=006E72E1
c3_at 0x62c4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E72E3
c3_at 0x62c6, 3, mov edx, dword [byte ebx + 0x34] ; VA=006E72E5
c3_at 0x62c9, 5, call near 0x405454 ; VA=006E72E8
c3_at 0x62ce, 2, jmp short 0x6e72f6 ; VA=006E72ED
c3_at 0x62d0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E72EF
c3_at 0x62d2, 5, call near 0x405400 ; VA=006E72F1
c3_at 0x62d7, 1, pop esi ; VA=006E72F6
c3_at 0x62d8, 1, pop ebx ; VA=006E72F7
c3_at 0x62d9, 1, pop ebp ; VA=006E72F8
c3_at 0x62da, 3, ret 8 ; VA=006E72F9
c3_at 0x62dd, 1, push ebp ; VA=006E72FC
c3_at 0x62de, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E72FD
c3_at 0x62e0, 1, push ebx ; VA=006E72FF
c3_at 0x62e1, 5, call near 0x705944 ; VA=006E7300
c3_at 0x62e6, 3, mov edx, dword [byte ebp + 8] ; VA=006E7305
c3_at 0x62e9, 5, call near 0x705f70 ; VA=006E7308
c3_at 0x62ee, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E730D
c3_at 0x62f0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E730F
c3_at 0x62f2, 2, je short 0x6e731e ; VA=006E7311
c3_at 0x62f4, 3, lea eax, [byte ebx + 0x34] ; VA=006E7313
c3_at 0x62f7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7316
c3_at 0x62fa, 5, call near 0x405454 ; VA=006E7319
c3_at 0x62ff, 1, pop ebx ; VA=006E731E
c3_at 0x6300, 1, pop ebp ; VA=006E731F
c3_at 0x6301, 3, ret 8 ; VA=006E7320
    D7_linker_align 1
c3_at 0x6305, 1, push ebp ; VA=006E7324
c3_at 0x6306, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7325
c3_at 0x6308, 1, push ecx ; VA=006E7327
c3_at 0x6309, 5, call near 0x705944 ; VA=006E7328
c3_at 0x630e, 3, mov edx, dword [byte ebp + 8] ; VA=006E732D
c3_at 0x6311, 5, call near 0x705f70 ; VA=006E7330
c3_at 0x6316, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7335
c3_at 0x6318, 2, je short 0x6e7341 ; VA=006E7337
c3_at 0x631a, 3, mov eax, dword [byte eax + 0x38] ; VA=006E7339
c3_at 0x631d, 3, mov dword [byte ebp - 4], eax ; VA=006E733C
c3_at 0x6320, 2, jmp short 0x6e7346 ; VA=006E733F
c3_at 0x6322, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E7341
c3_at 0x6324, 3, mov dword [byte ebp - 4], eax ; VA=006E7343
c3_at 0x6327, 3, fld dword [byte ebp - 4] ; VA=006E7346
c3_at 0x632a, 1, pop ecx ; VA=006E7349
c3_at 0x632b, 1, pop ebp ; VA=006E734A
c3_at 0x632c, 3, ret 4 ; VA=006E734B
    D7_linker_align 2
c3_at 0x6331, 1, push ebp ; VA=006E7350
c3_at 0x6332, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7351
c3_at 0x6334, 5, call near 0x705944 ; VA=006E7353
c3_at 0x6339, 3, mov edx, dword [byte ebp + 8] ; VA=006E7358
c3_at 0x633c, 5, call near 0x705f70 ; VA=006E735B
c3_at 0x6341, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7360
c3_at 0x6343, 2, je short 0x6e736a ; VA=006E7362
c3_at 0x6345, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7364
c3_at 0x6348, 3, mov dword [byte eax + 0x38], edx ; VA=006E7367
c3_at 0x634b, 1, pop ebp ; VA=006E736A
c3_at 0x634c, 3, ret 8 ; VA=006E736B
    D7_linker_align 2
c3_at 0x6351, 1, push ebp ; VA=006E7370
c3_at 0x6352, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7371
c3_at 0x6354, 1, push ebx ; VA=006E7373
c3_at 0x6355, 1, push esi ; VA=006E7374
c3_at 0x6356, 3, mov esi, dword [byte ebp + 8] ; VA=006E7375
c3_at 0x6359, 5, call near 0x705944 ; VA=006E7378
c3_at 0x635e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E737D
c3_at 0x6361, 5, call near 0x705f70 ; VA=006E7380
c3_at 0x6366, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7385
c3_at 0x6368, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7387
c3_at 0x636a, 2, je short 0x6e7397 ; VA=006E7389
c3_at 0x636c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E738B
c3_at 0x636e, 3, mov edx, dword [byte ebx + 0x3c] ; VA=006E738D
c3_at 0x6371, 5, call near 0x405454 ; VA=006E7390
c3_at 0x6376, 2, jmp short 0x6e739e ; VA=006E7395
c3_at 0x6378, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7397
c3_at 0x637a, 5, call near 0x405400 ; VA=006E7399
c3_at 0x637f, 1, pop esi ; VA=006E739E
c3_at 0x6380, 1, pop ebx ; VA=006E739F
c3_at 0x6381, 1, pop ebp ; VA=006E73A0
c3_at 0x6382, 3, ret 8 ; VA=006E73A1
c3_at 0x6385, 1, push ebp ; VA=006E73A4
c3_at 0x6386, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E73A5
c3_at 0x6388, 1, push ebx ; VA=006E73A7
c3_at 0x6389, 5, call near 0x705944 ; VA=006E73A8
c3_at 0x638e, 3, mov edx, dword [byte ebp + 8] ; VA=006E73AD
c3_at 0x6391, 5, call near 0x705f70 ; VA=006E73B0
c3_at 0x6396, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E73B5
c3_at 0x6398, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E73B7
c3_at 0x639a, 2, je short 0x6e73c6 ; VA=006E73B9
c3_at 0x639c, 3, lea eax, [byte ebx + 0x3c] ; VA=006E73BB
c3_at 0x639f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E73BE
c3_at 0x63a2, 5, call near 0x405454 ; VA=006E73C1
c3_at 0x63a7, 1, pop ebx ; VA=006E73C6
c3_at 0x63a8, 1, pop ebp ; VA=006E73C7
c3_at 0x63a9, 3, ret 8 ; VA=006E73C8
    D7_linker_align 1
c3_at 0x63ad, 1, push ebp ; VA=006E73CC
c3_at 0x63ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E73CD
c3_at 0x63b0, 5, call near 0x705944 ; VA=006E73CF
c3_at 0x63b5, 3, mov edx, dword [byte ebp + 8] ; VA=006E73D4
c3_at 0x63b8, 5, call near 0x705f70 ; VA=006E73D7
c3_at 0x63bd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E73DC
c3_at 0x63bf, 2, je short 0x6e73e5 ; VA=006E73DE
c3_at 0x63c1, 3, mov eax, dword [byte eax + 0x40] ; VA=006E73E0
c3_at 0x63c4, 2, jmp short 0x6e73e7 ; VA=006E73E3
c3_at 0x63c6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E73E5
c3_at 0x63c8, 1, pop ebp ; VA=006E73E7
c3_at 0x63c9, 3, ret 4 ; VA=006E73E8
    D7_linker_align 1
c3_at 0x63cd, 1, push ebp ; VA=006E73EC
c3_at 0x63ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E73ED
c3_at 0x63d0, 5, call near 0x705944 ; VA=006E73EF
c3_at 0x63d5, 3, mov edx, dword [byte ebp + 8] ; VA=006E73F4
c3_at 0x63d8, 5, call near 0x705f70 ; VA=006E73F7
c3_at 0x63dd, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E73FC
c3_at 0x63df, 2, je short 0x6e7406 ; VA=006E73FE
c3_at 0x63e1, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7400
c3_at 0x63e4, 3, mov dword [byte eax + 0x40], edx ; VA=006E7403
c3_at 0x63e7, 1, pop ebp ; VA=006E7406
c3_at 0x63e8, 3, ret 8 ; VA=006E7407
    D7_linker_align 2
c3_at 0x63ed, 1, push ebp ; VA=006E740C
c3_at 0x63ee, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E740D
c3_at 0x63f0, 1, push ebx ; VA=006E740F
c3_at 0x63f1, 1, push esi ; VA=006E7410
c3_at 0x63f2, 3, mov esi, dword [byte ebp + 8] ; VA=006E7411
c3_at 0x63f5, 5, call near 0x705944 ; VA=006E7414
c3_at 0x63fa, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7419
c3_at 0x63fd, 5, call near 0x705f70 ; VA=006E741C
c3_at 0x6402, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7421
c3_at 0x6404, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7423
c3_at 0x6406, 2, je short 0x6e7433 ; VA=006E7425
c3_at 0x6408, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7427
c3_at 0x640a, 3, mov edx, dword [byte ebx + 0x44] ; VA=006E7429
c3_at 0x640d, 5, call near 0x405454 ; VA=006E742C
c3_at 0x6412, 2, jmp short 0x6e743a ; VA=006E7431
c3_at 0x6414, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7433
c3_at 0x6416, 5, call near 0x405400 ; VA=006E7435
c3_at 0x641b, 1, pop esi ; VA=006E743A
c3_at 0x641c, 1, pop ebx ; VA=006E743B
c3_at 0x641d, 1, pop ebp ; VA=006E743C
c3_at 0x641e, 3, ret 8 ; VA=006E743D
c3_at 0x6421, 1, push ebp ; VA=006E7440
c3_at 0x6422, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7441
c3_at 0x6424, 1, push ebx ; VA=006E7443
c3_at 0x6425, 5, call near 0x705944 ; VA=006E7444
c3_at 0x642a, 3, mov edx, dword [byte ebp + 8] ; VA=006E7449
c3_at 0x642d, 5, call near 0x705f70 ; VA=006E744C
c3_at 0x6432, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7451
c3_at 0x6434, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7453
c3_at 0x6436, 2, je short 0x6e7462 ; VA=006E7455
c3_at 0x6438, 3, lea eax, [byte ebx + 0x44] ; VA=006E7457
c3_at 0x643b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E745A
c3_at 0x643e, 5, call near 0x405454 ; VA=006E745D
c3_at 0x6443, 1, pop ebx ; VA=006E7462
c3_at 0x6444, 1, pop ebp ; VA=006E7463
c3_at 0x6445, 3, ret 8 ; VA=006E7464
    D7_linker_align 1
c3_at 0x6449, 1, push ebp ; VA=006E7468
c3_at 0x644a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7469
c3_at 0x644c, 1, push ebx ; VA=006E746B
c3_at 0x644d, 1, push esi ; VA=006E746C
c3_at 0x644e, 3, mov esi, dword [byte ebp + 8] ; VA=006E746D
c3_at 0x6451, 5, call near 0x705944 ; VA=006E7470
c3_at 0x6456, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7475
c3_at 0x6459, 5, call near 0x705f70 ; VA=006E7478
c3_at 0x645e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E747D
c3_at 0x6460, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E747F
c3_at 0x6462, 2, je short 0x6e748f ; VA=006E7481
c3_at 0x6464, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7483
c3_at 0x6466, 3, mov edx, dword [byte ebx + 0x48] ; VA=006E7485
c3_at 0x6469, 5, call near 0x405454 ; VA=006E7488
c3_at 0x646e, 2, jmp short 0x6e7496 ; VA=006E748D
c3_at 0x6470, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E748F
c3_at 0x6472, 5, call near 0x405400 ; VA=006E7491
c3_at 0x6477, 1, pop esi ; VA=006E7496
c3_at 0x6478, 1, pop ebx ; VA=006E7497
c3_at 0x6479, 1, pop ebp ; VA=006E7498
c3_at 0x647a, 3, ret 8 ; VA=006E7499
c3_at 0x647d, 1, push ebp ; VA=006E749C
c3_at 0x647e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E749D
c3_at 0x6480, 1, push ebx ; VA=006E749F
c3_at 0x6481, 5, call near 0x705944 ; VA=006E74A0
c3_at 0x6486, 3, mov edx, dword [byte ebp + 8] ; VA=006E74A5
c3_at 0x6489, 5, call near 0x705f70 ; VA=006E74A8
c3_at 0x648e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E74AD
c3_at 0x6490, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E74AF
c3_at 0x6492, 2, je short 0x6e74be ; VA=006E74B1
c3_at 0x6494, 3, lea eax, [byte ebx + 0x48] ; VA=006E74B3
c3_at 0x6497, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E74B6
c3_at 0x649a, 5, call near 0x405454 ; VA=006E74B9
c3_at 0x649f, 1, pop ebx ; VA=006E74BE
c3_at 0x64a0, 1, pop ebp ; VA=006E74BF
c3_at 0x64a1, 3, ret 8 ; VA=006E74C0
    D7_linker_align 1
c3_at 0x64a5, 1, push ebp ; VA=006E74C4
c3_at 0x64a6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E74C5
c3_at 0x64a8, 1, push ebx ; VA=006E74C7
c3_at 0x64a9, 1, push esi ; VA=006E74C8
c3_at 0x64aa, 3, mov esi, dword [byte ebp + 8] ; VA=006E74C9
c3_at 0x64ad, 5, call near 0x705944 ; VA=006E74CC
c3_at 0x64b2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E74D1
c3_at 0x64b5, 5, call near 0x705f70 ; VA=006E74D4
c3_at 0x64ba, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E74D9
c3_at 0x64bc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E74DB
c3_at 0x64be, 2, je short 0x6e74eb ; VA=006E74DD
c3_at 0x64c0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E74DF
c3_at 0x64c2, 3, mov edx, dword [byte ebx + 0x4c] ; VA=006E74E1
c3_at 0x64c5, 5, call near 0x405454 ; VA=006E74E4
c3_at 0x64ca, 2, jmp short 0x6e74f2 ; VA=006E74E9
c3_at 0x64cc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E74EB
c3_at 0x64ce, 5, call near 0x405400 ; VA=006E74ED
c3_at 0x64d3, 1, pop esi ; VA=006E74F2
c3_at 0x64d4, 1, pop ebx ; VA=006E74F3
c3_at 0x64d5, 1, pop ebp ; VA=006E74F4
c3_at 0x64d6, 3, ret 8 ; VA=006E74F5
c3_at 0x64d9, 1, push ebp ; VA=006E74F8
c3_at 0x64da, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E74F9
c3_at 0x64dc, 1, push ebx ; VA=006E74FB
c3_at 0x64dd, 5, call near 0x705944 ; VA=006E74FC
c3_at 0x64e2, 3, mov edx, dword [byte ebp + 8] ; VA=006E7501
c3_at 0x64e5, 5, call near 0x705f70 ; VA=006E7504
c3_at 0x64ea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7509
c3_at 0x64ec, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E750B
c3_at 0x64ee, 2, je short 0x6e751a ; VA=006E750D
c3_at 0x64f0, 3, lea eax, [byte ebx + 0x4c] ; VA=006E750F
c3_at 0x64f3, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7512
c3_at 0x64f6, 5, call near 0x405454 ; VA=006E7515
c3_at 0x64fb, 1, pop ebx ; VA=006E751A
c3_at 0x64fc, 1, pop ebp ; VA=006E751B
c3_at 0x64fd, 3, ret 8 ; VA=006E751C
    D7_linker_align 1
c3_at 0x6501, 1, push ebp ; VA=006E7520
c3_at 0x6502, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7521
c3_at 0x6504, 5, call near 0x705944 ; VA=006E7523
c3_at 0x6509, 3, mov edx, dword [byte ebp + 8] ; VA=006E7528
c3_at 0x650c, 5, call near 0x705f70 ; VA=006E752B
c3_at 0x6511, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7530
c3_at 0x6513, 2, je short 0x6e7539 ; VA=006E7532
c3_at 0x6515, 3, mov eax, dword [byte eax + 0x50] ; VA=006E7534
c3_at 0x6518, 2, jmp short 0x6e753b ; VA=006E7537
c3_at 0x651a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E7539
c3_at 0x651c, 1, pop ebp ; VA=006E753B
c3_at 0x651d, 3, ret 4 ; VA=006E753C
    D7_linker_align 1
c3_at 0x6521, 1, push ebp ; VA=006E7540
c3_at 0x6522, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7541
c3_at 0x6524, 5, call near 0x705944 ; VA=006E7543
c3_at 0x6529, 3, mov edx, dword [byte ebp + 8] ; VA=006E7548
c3_at 0x652c, 5, call near 0x705f70 ; VA=006E754B
c3_at 0x6531, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7550
c3_at 0x6533, 2, je short 0x6e755a ; VA=006E7552
c3_at 0x6535, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7554
c3_at 0x6538, 3, mov dword [byte eax + 0x50], edx ; VA=006E7557
c3_at 0x653b, 1, pop ebp ; VA=006E755A
c3_at 0x653c, 3, ret 8 ; VA=006E755B
    D7_linker_align 2
c3_at 0x6541, 1, push ebp ; VA=006E7560
c3_at 0x6542, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7561
c3_at 0x6544, 5, call near 0x705944 ; VA=006E7563
c3_at 0x6549, 3, mov edx, dword [byte ebp + 8] ; VA=006E7568
c3_at 0x654c, 5, call near 0x705f70 ; VA=006E756B
c3_at 0x6551, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7570
c3_at 0x6553, 2, je short 0x6e7579 ; VA=006E7572
c3_at 0x6555, 3, mov al, byte [byte eax + 0x54] ; VA=006E7574
c3_at 0x6558, 2, jmp short 0x6e757b ; VA=006E7577
c3_at 0x655a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E7579
c3_at 0x655c, 1, pop ebp ; VA=006E757B
c3_at 0x655d, 3, ret 4 ; VA=006E757C
    D7_linker_align 1
c3_at 0x6561, 1, push ebp ; VA=006E7580
c3_at 0x6562, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7581
c3_at 0x6564, 5, call near 0x705944 ; VA=006E7583
c3_at 0x6569, 3, mov edx, dword [byte ebp + 8] ; VA=006E7588
c3_at 0x656c, 5, call near 0x705f70 ; VA=006E758B
c3_at 0x6571, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E7590
c3_at 0x6573, 2, je short 0x6e759a ; VA=006E7592
c3_at 0x6575, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E7594
c3_at 0x6578, 3, mov byte [byte eax + 0x54], dl ; VA=006E7597
c3_at 0x657b, 1, pop ebp ; VA=006E759A
c3_at 0x657c, 3, ret 8 ; VA=006E759B
    D7_linker_align 2
c3_at 0x6581, 1, push ebp ; VA=006E75A0
c3_at 0x6582, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E75A1
c3_at 0x6584, 5, call near 0x705944 ; VA=006E75A3
c3_at 0x6589, 3, mov edx, dword [byte ebp + 8] ; VA=006E75A8
c3_at 0x658c, 5, call near 0x705f70 ; VA=006E75AB
c3_at 0x6591, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E75B0
c3_at 0x6593, 2, je short 0x6e75b9 ; VA=006E75B2
c3_at 0x6595, 3, mov al, byte [byte eax + 0x55] ; VA=006E75B4
c3_at 0x6598, 2, jmp short 0x6e75bb ; VA=006E75B7
c3_at 0x659a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E75B9
c3_at 0x659c, 1, pop ebp ; VA=006E75BB
c3_at 0x659d, 3, ret 4 ; VA=006E75BC
    D7_linker_align 1
c3_at 0x65a1, 1, push ebp ; VA=006E75C0
c3_at 0x65a2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E75C1
c3_at 0x65a4, 5, call near 0x705944 ; VA=006E75C3
c3_at 0x65a9, 3, mov edx, dword [byte ebp + 8] ; VA=006E75C8
c3_at 0x65ac, 5, call near 0x705f70 ; VA=006E75CB
c3_at 0x65b1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E75D0
c3_at 0x65b3, 2, je short 0x6e75da ; VA=006E75D2
c3_at 0x65b5, 3, mov dl, byte [byte ebp + 0xc] ; VA=006E75D4
c3_at 0x65b8, 3, mov byte [byte eax + 0x55], dl ; VA=006E75D7
c3_at 0x65bb, 1, pop ebp ; VA=006E75DA
c3_at 0x65bc, 3, ret 8 ; VA=006E75DB
    D7_linker_align 2
c3_at 0x65c1, 1, push ebp ; VA=006E75E0
c3_at 0x65c2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E75E1
c3_at 0x65c4, 1, push ebx ; VA=006E75E3
c3_at 0x65c5, 1, push esi ; VA=006E75E4
c3_at 0x65c6, 3, mov esi, dword [byte ebp + 8] ; VA=006E75E5
c3_at 0x65c9, 5, call near 0x705944 ; VA=006E75E8
c3_at 0x65ce, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E75ED
c3_at 0x65d1, 5, call near 0x705f70 ; VA=006E75F0
c3_at 0x65d6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E75F5
c3_at 0x65d8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E75F7
c3_at 0x65da, 2, je short 0x6e7607 ; VA=006E75F9
c3_at 0x65dc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E75FB
c3_at 0x65de, 3, mov edx, dword [byte ebx + 0x58] ; VA=006E75FD
c3_at 0x65e1, 5, call near 0x405454 ; VA=006E7600
c3_at 0x65e6, 2, jmp short 0x6e760e ; VA=006E7605
c3_at 0x65e8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7607
c3_at 0x65ea, 5, call near 0x405400 ; VA=006E7609
c3_at 0x65ef, 1, pop esi ; VA=006E760E
c3_at 0x65f0, 1, pop ebx ; VA=006E760F
c3_at 0x65f1, 1, pop ebp ; VA=006E7610
c3_at 0x65f2, 3, ret 8 ; VA=006E7611
c3_at 0x65f5, 1, push ebp ; VA=006E7614
c3_at 0x65f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7615
c3_at 0x65f8, 1, push ebx ; VA=006E7617
c3_at 0x65f9, 5, call near 0x705944 ; VA=006E7618
c3_at 0x65fe, 3, mov edx, dword [byte ebp + 8] ; VA=006E761D
c3_at 0x6601, 5, call near 0x705f70 ; VA=006E7620
c3_at 0x6606, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7625
c3_at 0x6608, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7627
c3_at 0x660a, 2, je short 0x6e7636 ; VA=006E7629
c3_at 0x660c, 3, lea eax, [byte ebx + 0x58] ; VA=006E762B
c3_at 0x660f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E762E
c3_at 0x6612, 5, call near 0x405454 ; VA=006E7631
c3_at 0x6617, 1, pop ebx ; VA=006E7636
c3_at 0x6618, 1, pop ebp ; VA=006E7637
c3_at 0x6619, 3, ret 8 ; VA=006E7638
    D7_linker_align 1
c3_at 0x661d, 1, push ebp ; VA=006E763C
c3_at 0x661e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E763D
c3_at 0x6620, 1, push ebx ; VA=006E763F
c3_at 0x6621, 1, push esi ; VA=006E7640
c3_at 0x6622, 3, mov esi, dword [byte ebp + 8] ; VA=006E7641
c3_at 0x6625, 5, call near 0x705944 ; VA=006E7644
c3_at 0x662a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7649
c3_at 0x662d, 5, call near 0x705f70 ; VA=006E764C
c3_at 0x6632, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7651
c3_at 0x6634, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7653
c3_at 0x6636, 2, je short 0x6e7663 ; VA=006E7655
c3_at 0x6638, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7657
c3_at 0x663a, 3, mov edx, dword [byte ebx + 0x5c] ; VA=006E7659
c3_at 0x663d, 5, call near 0x405454 ; VA=006E765C
c3_at 0x6642, 2, jmp short 0x6e766a ; VA=006E7661
c3_at 0x6644, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7663
c3_at 0x6646, 5, call near 0x405400 ; VA=006E7665
c3_at 0x664b, 1, pop esi ; VA=006E766A
c3_at 0x664c, 1, pop ebx ; VA=006E766B
c3_at 0x664d, 1, pop ebp ; VA=006E766C
c3_at 0x664e, 3, ret 8 ; VA=006E766D
c3_at 0x6651, 1, push ebp ; VA=006E7670
c3_at 0x6652, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7671
c3_at 0x6654, 1, push ebx ; VA=006E7673
c3_at 0x6655, 5, call near 0x705944 ; VA=006E7674
c3_at 0x665a, 3, mov edx, dword [byte ebp + 8] ; VA=006E7679
c3_at 0x665d, 5, call near 0x705f70 ; VA=006E767C
c3_at 0x6662, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7681
c3_at 0x6664, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7683
c3_at 0x6666, 2, je short 0x6e7692 ; VA=006E7685
c3_at 0x6668, 3, lea eax, [byte ebx + 0x5c] ; VA=006E7687
c3_at 0x666b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E768A
c3_at 0x666e, 5, call near 0x405454 ; VA=006E768D
c3_at 0x6673, 1, pop ebx ; VA=006E7692
c3_at 0x6674, 1, pop ebp ; VA=006E7693
c3_at 0x6675, 3, ret 8 ; VA=006E7694
    D7_linker_align 1
c3_at 0x6679, 1, push ebp ; VA=006E7698
c3_at 0x667a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7699
c3_at 0x667c, 1, push ebx ; VA=006E769B
c3_at 0x667d, 1, push esi ; VA=006E769C
c3_at 0x667e, 3, mov esi, dword [byte ebp + 8] ; VA=006E769D
c3_at 0x6681, 5, call near 0x705944 ; VA=006E76A0
c3_at 0x6686, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E76A5
c3_at 0x6689, 5, call near 0x705f70 ; VA=006E76A8
c3_at 0x668e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E76AD
c3_at 0x6690, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E76AF
c3_at 0x6692, 2, je short 0x6e76bf ; VA=006E76B1
c3_at 0x6694, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E76B3
c3_at 0x6696, 3, mov edx, dword [byte ebx + 0x60] ; VA=006E76B5
c3_at 0x6699, 5, call near 0x405454 ; VA=006E76B8
c3_at 0x669e, 2, jmp short 0x6e76c6 ; VA=006E76BD
c3_at 0x66a0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E76BF
c3_at 0x66a2, 5, call near 0x405400 ; VA=006E76C1
c3_at 0x66a7, 1, pop esi ; VA=006E76C6
c3_at 0x66a8, 1, pop ebx ; VA=006E76C7
c3_at 0x66a9, 1, pop ebp ; VA=006E76C8
c3_at 0x66aa, 3, ret 8 ; VA=006E76C9
c3_at 0x66ad, 1, push ebp ; VA=006E76CC
c3_at 0x66ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E76CD
c3_at 0x66b0, 1, push ebx ; VA=006E76CF
c3_at 0x66b1, 5, call near 0x705944 ; VA=006E76D0
c3_at 0x66b6, 3, mov edx, dword [byte ebp + 8] ; VA=006E76D5
c3_at 0x66b9, 5, call near 0x705f70 ; VA=006E76D8
c3_at 0x66be, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E76DD
c3_at 0x66c0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E76DF
c3_at 0x66c2, 2, je short 0x6e76ee ; VA=006E76E1
c3_at 0x66c4, 3, lea eax, [byte ebx + 0x60] ; VA=006E76E3
c3_at 0x66c7, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E76E6
c3_at 0x66ca, 5, call near 0x405454 ; VA=006E76E9
c3_at 0x66cf, 1, pop ebx ; VA=006E76EE
c3_at 0x66d0, 1, pop ebp ; VA=006E76EF
c3_at 0x66d1, 3, ret 8 ; VA=006E76F0
    D7_linker_align 1
c3_at 0x66d5, 1, push ebp ; VA=006E76F4
c3_at 0x66d6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E76F5
c3_at 0x66d8, 1, push ebx ; VA=006E76F7
c3_at 0x66d9, 1, push esi ; VA=006E76F8
c3_at 0x66da, 3, mov esi, dword [byte ebp + 8] ; VA=006E76F9
c3_at 0x66dd, 5, call near 0x705944 ; VA=006E76FC
c3_at 0x66e2, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7701
c3_at 0x66e5, 5, call near 0x705f70 ; VA=006E7704
c3_at 0x66ea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7709
c3_at 0x66ec, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E770B
c3_at 0x66ee, 2, je short 0x6e771b ; VA=006E770D
c3_at 0x66f0, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E770F
c3_at 0x66f2, 3, mov edx, dword [byte ebx + 0x64] ; VA=006E7711
c3_at 0x66f5, 5, call near 0x405454 ; VA=006E7714
c3_at 0x66fa, 2, jmp short 0x6e7722 ; VA=006E7719
c3_at 0x66fc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E771B
c3_at 0x66fe, 5, call near 0x405400 ; VA=006E771D
c3_at 0x6703, 1, pop esi ; VA=006E7722
c3_at 0x6704, 1, pop ebx ; VA=006E7723
c3_at 0x6705, 1, pop ebp ; VA=006E7724
c3_at 0x6706, 3, ret 8 ; VA=006E7725
c3_at 0x6709, 1, push ebp ; VA=006E7728
c3_at 0x670a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7729
c3_at 0x670c, 1, push ebx ; VA=006E772B
c3_at 0x670d, 5, call near 0x705944 ; VA=006E772C
c3_at 0x6712, 3, mov edx, dword [byte ebp + 8] ; VA=006E7731
c3_at 0x6715, 5, call near 0x705f70 ; VA=006E7734
c3_at 0x671a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7739
c3_at 0x671c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E773B
c3_at 0x671e, 2, je short 0x6e774a ; VA=006E773D
c3_at 0x6720, 3, lea eax, [byte ebx + 0x64] ; VA=006E773F
c3_at 0x6723, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E7742
c3_at 0x6726, 5, call near 0x405454 ; VA=006E7745
c3_at 0x672b, 1, pop ebx ; VA=006E774A
c3_at 0x672c, 1, pop ebp ; VA=006E774B
c3_at 0x672d, 3, ret 8 ; VA=006E774C
    D7_linker_align 1
c3_at 0x6731, 1, push ebp ; VA=006E7750
c3_at 0x6732, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7751
c3_at 0x6734, 1, push ebx ; VA=006E7753
c3_at 0x6735, 1, push esi ; VA=006E7754
c3_at 0x6736, 3, mov esi, dword [byte ebp + 8] ; VA=006E7755
c3_at 0x6739, 5, call near 0x705944 ; VA=006E7758
c3_at 0x673e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E775D
c3_at 0x6741, 5, call near 0x705f70 ; VA=006E7760
c3_at 0x6746, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7765
c3_at 0x6748, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7767
c3_at 0x674a, 2, je short 0x6e7777 ; VA=006E7769
c3_at 0x674c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E776B
c3_at 0x674e, 3, mov edx, dword [byte ebx + 0x68] ; VA=006E776D
c3_at 0x6751, 5, call near 0x405454 ; VA=006E7770
c3_at 0x6756, 2, jmp short 0x6e777e ; VA=006E7775
c3_at 0x6758, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E7777
c3_at 0x675a, 5, call near 0x405400 ; VA=006E7779
c3_at 0x675f, 1, pop esi ; VA=006E777E
c3_at 0x6760, 1, pop ebx ; VA=006E777F
c3_at 0x6761, 1, pop ebp ; VA=006E7780
c3_at 0x6762, 3, ret 8 ; VA=006E7781
c3_at 0x6765, 1, push ebp ; VA=006E7784
c3_at 0x6766, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7785
c3_at 0x6768, 1, push ebx ; VA=006E7787
c3_at 0x6769, 5, call near 0x705944 ; VA=006E7788
c3_at 0x676e, 3, mov edx, dword [byte ebp + 8] ; VA=006E778D
c3_at 0x6771, 5, call near 0x705f70 ; VA=006E7790
c3_at 0x6776, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7795
c3_at 0x6778, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E7797
c3_at 0x677a, 2, je short 0x6e77a6 ; VA=006E7799
c3_at 0x677c, 3, lea eax, [byte ebx + 0x68] ; VA=006E779B
c3_at 0x677f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006E779E
c3_at 0x6782, 5, call near 0x405454 ; VA=006E77A1
c3_at 0x6787, 1, pop ebx ; VA=006E77A6
c3_at 0x6788, 1, pop ebp ; VA=006E77A7
c3_at 0x6789, 3, ret 8 ; VA=006E77A8
    D7_linker_align 1
c3_at 0x678d, 1, push ebp ; VA=006E77AC
c3_at 0x678e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E77AD
c3_at 0x6790, 5, call near 0x705944 ; VA=006E77AF
c3_at 0x6795, 3, mov edx, dword [byte ebp + 8] ; VA=006E77B4
c3_at 0x6798, 5, call near 0x705f70 ; VA=006E77B7
c3_at 0x679d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E77BC
c3_at 0x679f, 2, je short 0x6e77c5 ; VA=006E77BE
c3_at 0x67a1, 3, mov eax, dword [byte eax + 0x6c] ; VA=006E77C0
c3_at 0x67a4, 2, jmp short 0x6e77c7 ; VA=006E77C3
c3_at 0x67a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006E77C5
c3_at 0x67a8, 1, pop ebp ; VA=006E77C7
c3_at 0x67a9, 3, ret 4 ; VA=006E77C8
    D7_linker_align 1
c3_at 0x67ad, 1, push ebp ; VA=006E77CC
c3_at 0x67ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E77CD
c3_at 0x67b0, 5, call near 0x705944 ; VA=006E77CF
c3_at 0x67b5, 5, call near 0x705e48 ; VA=006E77D4
c3_at 0x67ba, 3, mov edx, dword [byte ebp + 8] ; VA=006E77D9
c3_at 0x67bd, 5, call near 0x5e3a6c ; VA=006E77DC
c3_at 0x67c2, 1, pop ebp ; VA=006E77E1
c3_at 0x67c3, 3, ret 4 ; VA=006E77E2
    D7_linker_align 3
c3_at 0x67c9, 1, push ebp ; VA=006E77E8
c3_at 0x67ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E77E9
c3_at 0x67cc, 5, call near 0x705944 ; VA=006E77EB
c3_at 0x67d1, 5, call near 0x705e48 ; VA=006E77F0
c3_at 0x67d6, 3, mov edx, dword [byte ebp + 8] ; VA=006E77F5
c3_at 0x67d9, 5, call near 0x5e3d34 ; VA=006E77F8
c3_at 0x67de, 1, pop ebp ; VA=006E77FD
c3_at 0x67df, 3, ret 4 ; VA=006E77FE
    D7_linker_align 3
c3_at 0x67e5, 5, call near 0x705944 ; VA=006E7804
c3_at 0x67ea, 5, call near 0x705e48 ; VA=006E7809
c3_at 0x67ef, 5, call near 0x5e3978 ; VA=006E780E
c3_at 0x67f4, 1, ret ; VA=006E7813
c3_at 0x67f5, 1, push ebp ; VA=006E7814
c3_at 0x67f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7815
c3_at 0x67f8, 5, call near 0x705944 ; VA=006E7817
c3_at 0x67fd, 5, call near 0x705e48 ; VA=006E781C
c3_at 0x6802, 3, mov edx, dword [byte ebp + 8] ; VA=006E7821
c3_at 0x6805, 5, call near 0x5e3998 ; VA=006E7824
c3_at 0x680a, 1, pop ebp ; VA=006E7829
c3_at 0x680b, 3, ret 4 ; VA=006E782A
    D7_linker_align 3
c3_at 0x6811, 1, push ebp ; VA=006E7830
c3_at 0x6812, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7831
c3_at 0x6814, 5, call near 0x705944 ; VA=006E7833
c3_at 0x6819, 5, call near 0x705e48 ; VA=006E7838
c3_at 0x681e, 3, mov edx, dword [byte ebp + 8] ; VA=006E783D
c3_at 0x6821, 5, call near 0x5e39a4 ; VA=006E7840
c3_at 0x6826, 1, pop ebp ; VA=006E7845
c3_at 0x6827, 3, ret 4 ; VA=006E7846
    D7_linker_align 3
c3_at 0x682d, 5, call near 0x705944 ; VA=006E784C
c3_at 0x6832, 5, call near 0x705e48 ; VA=006E7851
c3_at 0x6837, 5, call near 0x5e39c4 ; VA=006E7856
c3_at 0x683c, 1, ret ; VA=006E785B
c3_at 0x683d, 1, push ebp ; VA=006E785C
c3_at 0x683e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E785D
c3_at 0x6840, 5, call near 0x705944 ; VA=006E785F
c3_at 0x6845, 5, call near 0x705e48 ; VA=006E7864
c3_at 0x684a, 3, mov edx, dword [byte ebp + 8] ; VA=006E7869
c3_at 0x684d, 5, call near 0x5e39ec ; VA=006E786C
c3_at 0x6852, 1, pop ebp ; VA=006E7871
c3_at 0x6853, 3, ret 4 ; VA=006E7872
    D7_linker_align 3
c3_at 0x6859, 1, push ebp ; VA=006E7878
c3_at 0x685a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7879
c3_at 0x685c, 5, call near 0x705944 ; VA=006E787B
c3_at 0x6861, 5, call near 0x705e48 ; VA=006E7880
c3_at 0x6866, 3, mov edx, dword [byte ebp + 8] ; VA=006E7885
c3_at 0x6869, 5, call near 0x5e3a24 ; VA=006E7888
c3_at 0x686e, 1, pop ebp ; VA=006E788D
c3_at 0x686f, 3, ret 4 ; VA=006E788E
    D7_linker_align 3
c3_at 0x6875, 5, call near 0x705944 ; VA=006E7894
c3_at 0x687a, 5, call near 0x705e48 ; VA=006E7899
c3_at 0x687f, 5, call near 0x5e3a54 ; VA=006E789E
c3_at 0x6884, 1, ret ; VA=006E78A3
c3_at 0x6885, 5, call near 0x705944 ; VA=006E78A4
c3_at 0x688a, 5, call near 0x705e48 ; VA=006E78A9
c3_at 0x688f, 5, call near 0x5e3a60 ; VA=006E78AE
c3_at 0x6894, 1, ret ; VA=006E78B3
c3_at 0x6895, 1, push ebp ; VA=006E78B4
c3_at 0x6896, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E78B5
c3_at 0x6898, 5, call near 0x705944 ; VA=006E78B7
c3_at 0x689d, 5, call near 0x705e48 ; VA=006E78BC
c3_at 0x68a2, 3, mov edx, dword [byte eax + 0x68] ; VA=006E78C1
c3_at 0x68a5, 3, mov eax, dword [byte ebp + 8] ; VA=006E78C4
c3_at 0x68a8, 5, call near 0x405454 ; VA=006E78C7
c3_at 0x68ad, 1, pop ebp ; VA=006E78CC
c3_at 0x68ae, 3, ret 4 ; VA=006E78CD
c3_at 0x68b1, 1, push ebp ; VA=006E78D0
c3_at 0x68b2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E78D1
c3_at 0x68b4, 5, call near 0x705944 ; VA=006E78D3
c3_at 0x68b9, 5, call near 0x705e48 ; VA=006E78D8
c3_at 0x68be, 3, add eax, strict byte 0x68 ; VA=006E78DD
c3_at 0x68c1, 3, mov edx, dword [byte ebp + 8] ; VA=006E78E0
c3_at 0x68c4, 5, call near 0x405454 ; VA=006E78E3
c3_at 0x68c9, 1, pop ebp ; VA=006E78E8
c3_at 0x68ca, 3, ret 4 ; VA=006E78E9
c3_at 0x68cd, 1, push ebp ; VA=006E78EC
c3_at 0x68ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E78ED
c3_at 0x68d0, 5, call near 0x705944 ; VA=006E78EF
c3_at 0x68d5, 5, call near 0x705e48 ; VA=006E78F4
c3_at 0x68da, 3, mov edx, dword [byte eax + 0x6c] ; VA=006E78F9
c3_at 0x68dd, 3, mov eax, dword [byte ebp + 8] ; VA=006E78FC
c3_at 0x68e0, 5, call near 0x405454 ; VA=006E78FF
c3_at 0x68e5, 1, pop ebp ; VA=006E7904
c3_at 0x68e6, 3, ret 4 ; VA=006E7905
c3_at 0x68e9, 1, push ebp ; VA=006E7908
c3_at 0x68ea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7909
c3_at 0x68ec, 5, call near 0x705944 ; VA=006E790B
c3_at 0x68f1, 5, call near 0x705e48 ; VA=006E7910
c3_at 0x68f6, 3, add eax, strict byte 0x6c ; VA=006E7915
c3_at 0x68f9, 3, mov edx, dword [byte ebp + 8] ; VA=006E7918
c3_at 0x68fc, 5, call near 0x405454 ; VA=006E791B
c3_at 0x6901, 1, pop ebp ; VA=006E7920
c3_at 0x6902, 3, ret 4 ; VA=006E7921
c3_at 0x6905, 1, push ebp ; VA=006E7924
c3_at 0x6906, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7925
c3_at 0x6908, 5, call near 0x705944 ; VA=006E7927
c3_at 0x690d, 5, call near 0x705e48 ; VA=006E792C
c3_at 0x6912, 3, mov edx, dword [byte eax + 0x70] ; VA=006E7931
c3_at 0x6915, 3, mov eax, dword [byte ebp + 8] ; VA=006E7934
c3_at 0x6918, 5, call near 0x405454 ; VA=006E7937
c3_at 0x691d, 1, pop ebp ; VA=006E793C
c3_at 0x691e, 3, ret 4 ; VA=006E793D
c3_at 0x6921, 1, push ebp ; VA=006E7940
c3_at 0x6922, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7941
c3_at 0x6924, 5, call near 0x705944 ; VA=006E7943
c3_at 0x6929, 5, call near 0x705e48 ; VA=006E7948
c3_at 0x692e, 3, add eax, strict byte 0x70 ; VA=006E794D
c3_at 0x6931, 3, mov edx, dword [byte ebp + 8] ; VA=006E7950
c3_at 0x6934, 5, call near 0x405454 ; VA=006E7953
c3_at 0x6939, 1, pop ebp ; VA=006E7958
c3_at 0x693a, 3, ret 4 ; VA=006E7959
c3_at 0x693d, 5, call near 0x705944 ; VA=006E795C
c3_at 0x6942, 5, call near 0x705e48 ; VA=006E7961
c3_at 0x6947, 3, mov eax, dword [byte eax + 0x64] ; VA=006E7966
c3_at 0x694a, 1, ret ; VA=006E7969
    D7_linker_align 2
c3_at 0x694d, 1, push ebp ; VA=006E796C
c3_at 0x694e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E796D
c3_at 0x6950, 5, call near 0x705944 ; VA=006E796F
c3_at 0x6955, 5, call near 0x705e48 ; VA=006E7974
c3_at 0x695a, 3, mov edx, dword [byte eax + 0x74] ; VA=006E7979
c3_at 0x695d, 3, mov eax, dword [byte ebp + 8] ; VA=006E797C
c3_at 0x6960, 5, call near 0x405454 ; VA=006E797F
c3_at 0x6965, 1, pop ebp ; VA=006E7984
c3_at 0x6966, 3, ret 4 ; VA=006E7985
c3_at 0x6969, 1, push ebp ; VA=006E7988
c3_at 0x696a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7989
c3_at 0x696c, 5, call near 0x705944 ; VA=006E798B
c3_at 0x6971, 5, call near 0x705e48 ; VA=006E7990
c3_at 0x6976, 3, add eax, strict byte 0x74 ; VA=006E7995
c3_at 0x6979, 3, mov edx, dword [byte ebp + 8] ; VA=006E7998
c3_at 0x697c, 5, call near 0x405454 ; VA=006E799B
c3_at 0x6981, 1, pop ebp ; VA=006E79A0
c3_at 0x6982, 3, ret 4 ; VA=006E79A1
c3_at 0x6985, 5, call near 0x705944 ; VA=006E79A4
c3_at 0x698a, 5, call near 0x705e48 ; VA=006E79A9
c3_at 0x698f, 3, mov eax, dword [byte eax + 0x78] ; VA=006E79AE
c3_at 0x6992, 1, ret ; VA=006E79B1
    D7_linker_align 2
c3_at 0x6995, 1, push ebp ; VA=006E79B4
c3_at 0x6996, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E79B5
c3_at 0x6998, 5, call near 0x705944 ; VA=006E79B7
c3_at 0x699d, 5, call near 0x705e48 ; VA=006E79BC
c3_at 0x69a2, 3, mov edx, dword [byte ebp + 8] ; VA=006E79C1
c3_at 0x69a5, 3, mov dword [byte eax + 0x78], edx ; VA=006E79C4
c3_at 0x69a8, 1, pop ebp ; VA=006E79C7
c3_at 0x69a9, 3, ret 4 ; VA=006E79C8
    D7_linker_align 1
c3_at 0x69ad, 1, push ebp ; VA=006E79CC
c3_at 0x69ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E79CD
c3_at 0x69b0, 5, call near 0x705944 ; VA=006E79CF
c3_at 0x69b5, 5, call near 0x705e48 ; VA=006E79D4
c3_at 0x69ba, 6, mov edx, dword [dword eax + 0x88] ; VA=006E79D9
c3_at 0x69c0, 3, mov eax, dword [byte ebp + 8] ; VA=006E79DF
c3_at 0x69c3, 5, call near 0x405454 ; VA=006E79E2
c3_at 0x69c8, 1, pop ebp ; VA=006E79E7
c3_at 0x69c9, 3, ret 4 ; VA=006E79E8
    D7_linker_align 1
c3_at 0x69cd, 1, push ebp ; VA=006E79EC
c3_at 0x69ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E79ED
c3_at 0x69d0, 5, call near 0x705944 ; VA=006E79EF
c3_at 0x69d5, 5, call near 0x705e48 ; VA=006E79F4
c3_at 0x69da, 5, add eax, strict dword 0x88 ; VA=006E79F9
c3_at 0x69df, 3, mov edx, dword [byte ebp + 8] ; VA=006E79FE
c3_at 0x69e2, 5, call near 0x405454 ; VA=006E7A01
c3_at 0x69e7, 1, pop ebp ; VA=006E7A06
c3_at 0x69e8, 3, ret 4 ; VA=006E7A07
    D7_linker_align 2
c3_at 0x69ed, 1, push ebp ; VA=006E7A0C
c3_at 0x69ee, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7A0D
c3_at 0x69f0, 5, call near 0x705944 ; VA=006E7A0F
c3_at 0x69f5, 5, call near 0x705e48 ; VA=006E7A14
c3_at 0x69fa, 6, mov edx, dword [dword eax + 0x8c] ; VA=006E7A19
c3_at 0x6a00, 3, mov eax, dword [byte ebp + 8] ; VA=006E7A1F
c3_at 0x6a03, 5, call near 0x405454 ; VA=006E7A22
c3_at 0x6a08, 1, pop ebp ; VA=006E7A27
c3_at 0x6a09, 3, ret 4 ; VA=006E7A28
    D7_linker_align 1
c3_at 0x6a0d, 1, push ebp ; VA=006E7A2C
c3_at 0x6a0e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7A2D
c3_at 0x6a10, 5, call near 0x705944 ; VA=006E7A2F
c3_at 0x6a15, 5, call near 0x705e48 ; VA=006E7A34
c3_at 0x6a1a, 5, add eax, strict dword 0x8c ; VA=006E7A39
c3_at 0x6a1f, 3, mov edx, dword [byte ebp + 8] ; VA=006E7A3E
c3_at 0x6a22, 5, call near 0x405454 ; VA=006E7A41
c3_at 0x6a27, 1, pop ebp ; VA=006E7A46
c3_at 0x6a28, 3, ret 4 ; VA=006E7A47
    D7_linker_align 2
c3_at 0x6a2d, 1, push ebp ; VA=006E7A4C
c3_at 0x6a2e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7A4D
c3_at 0x6a30, 5, call near 0x705944 ; VA=006E7A4F
c3_at 0x6a35, 5, call near 0x705e48 ; VA=006E7A54
c3_at 0x6a3a, 6, mov edx, dword [dword eax + 0x90] ; VA=006E7A59
c3_at 0x6a40, 3, mov eax, dword [byte ebp + 8] ; VA=006E7A5F
c3_at 0x6a43, 5, call near 0x405454 ; VA=006E7A62
c3_at 0x6a48, 1, pop ebp ; VA=006E7A67
c3_at 0x6a49, 3, ret 4 ; VA=006E7A68
    D7_linker_align 1
c3_at 0x6a4d, 1, push ebp ; VA=006E7A6C
c3_at 0x6a4e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7A6D
c3_at 0x6a50, 5, call near 0x705944 ; VA=006E7A6F
c3_at 0x6a55, 5, call near 0x705e48 ; VA=006E7A74
c3_at 0x6a5a, 5, add eax, strict dword 0x90 ; VA=006E7A79
c3_at 0x6a5f, 3, mov edx, dword [byte ebp + 8] ; VA=006E7A7E
c3_at 0x6a62, 5, call near 0x405454 ; VA=006E7A81
c3_at 0x6a67, 1, pop ebp ; VA=006E7A86
c3_at 0x6a68, 3, ret 4 ; VA=006E7A87
    D7_linker_align 2
c3_at 0x6a6d, 1, push ebp ; VA=006E7A8C
c3_at 0x6a6e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7A8D
c3_at 0x6a70, 5, call near 0x705944 ; VA=006E7A8F
c3_at 0x6a75, 5, call near 0x705e48 ; VA=006E7A94
c3_at 0x6a7a, 6, mov edx, dword [dword eax + 0x90] ; VA=006E7A99
c3_at 0x6a80, 3, mov eax, dword [byte ebp + 8] ; VA=006E7A9F
c3_at 0x6a83, 5, call near 0x405454 ; VA=006E7AA2
c3_at 0x6a88, 1, pop ebp ; VA=006E7AA7
c3_at 0x6a89, 3, ret 4 ; VA=006E7AA8
    D7_linker_align 1
c3_at 0x6a8d, 1, push ebp ; VA=006E7AAC
c3_at 0x6a8e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7AAD
c3_at 0x6a90, 5, call near 0x705944 ; VA=006E7AAF
c3_at 0x6a95, 5, call near 0x705e48 ; VA=006E7AB4
c3_at 0x6a9a, 5, add eax, strict dword 0x90 ; VA=006E7AB9
c3_at 0x6a9f, 3, mov edx, dword [byte ebp + 8] ; VA=006E7ABE
c3_at 0x6aa2, 5, call near 0x405454 ; VA=006E7AC1
c3_at 0x6aa7, 1, pop ebp ; VA=006E7AC6
c3_at 0x6aa8, 3, ret 4 ; VA=006E7AC7
    D7_linker_align 2
c3_at 0x6aad, 1, push ebp ; VA=006E7ACC
c3_at 0x6aae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7ACD
c3_at 0x6ab0, 5, call near 0x705944 ; VA=006E7ACF
c3_at 0x6ab5, 5, call near 0x705e48 ; VA=006E7AD4
c3_at 0x6aba, 6, mov edx, dword [dword eax + 0x98] ; VA=006E7AD9
c3_at 0x6ac0, 3, mov eax, dword [byte ebp + 8] ; VA=006E7ADF
c3_at 0x6ac3, 5, call near 0x405454 ; VA=006E7AE2
c3_at 0x6ac8, 1, pop ebp ; VA=006E7AE7
c3_at 0x6ac9, 3, ret 4 ; VA=006E7AE8
    D7_linker_align 1
c3_at 0x6acd, 1, push ebp ; VA=006E7AEC
c3_at 0x6ace, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7AED
c3_at 0x6ad0, 5, call near 0x705944 ; VA=006E7AEF
c3_at 0x6ad5, 5, call near 0x705e48 ; VA=006E7AF4
c3_at 0x6ada, 5, add eax, strict dword 0x98 ; VA=006E7AF9
c3_at 0x6adf, 3, mov edx, dword [byte ebp + 8] ; VA=006E7AFE
c3_at 0x6ae2, 5, call near 0x405454 ; VA=006E7B01
c3_at 0x6ae7, 1, pop ebp ; VA=006E7B06
c3_at 0x6ae8, 3, ret 4 ; VA=006E7B07
    D7_linker_align 2
c3_at 0x6aed, 1, push ebp ; VA=006E7B0C
c3_at 0x6aee, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7B0D
c3_at 0x6af0, 5, call near 0x705944 ; VA=006E7B0F
c3_at 0x6af5, 5, call near 0x705e48 ; VA=006E7B14
c3_at 0x6afa, 6, mov edx, dword [dword eax + 0x9c] ; VA=006E7B19
c3_at 0x6b00, 3, mov eax, dword [byte ebp + 8] ; VA=006E7B1F
c3_at 0x6b03, 5, call near 0x405454 ; VA=006E7B22
c3_at 0x6b08, 1, pop ebp ; VA=006E7B27
c3_at 0x6b09, 3, ret 4 ; VA=006E7B28
    D7_linker_align 1
c3_at 0x6b0d, 1, push ebp ; VA=006E7B2C
c3_at 0x6b0e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E7B2D
c3_at 0x6b10, 5, call near 0x705944 ; VA=006E7B2F
c3_at 0x6b15, 5, call near 0x705e48 ; VA=006E7B34
c3_at 0x6b1a, 5, add eax, strict dword 0x9c ; VA=006E7B39
c3_at 0x6b1f, 3, mov edx, dword [byte ebp + 8] ; VA=006E7B3E
c3_at 0x6b22, 5, call near 0x405454 ; VA=006E7B41
c3_at 0x6b27, 1, pop ebp ; VA=006E7B46
c3_at 0x6b28, 3, ret 4 ; VA=006E7B47
    D7_linker_align 2
c3_at 0x6b2d, 5, call near 0x705944 ; VA=006E7B4C
c3_at 0x6b32, 5, call near 0x705e48 ; VA=006E7B51
c3_at 0x6b37, 7, cmp dword [dword eax + 0x88], strict byte 0 ; VA=006E7B56
c3_at 0x6b3e, 2, je short 0x6e7b84 ; VA=006E7B5D
c3_at 0x6b40, 2, push strict byte 0 ; VA=006E7B5F
c3_at 0x6b42, 5, call near 0x705944 ; VA=006E7B61
c3_at 0x6b47, 5, call near 0x705e48 ; VA=006E7B66
c3_at 0x6b4c, 6, mov eax, dword [dword eax + 0x88] ; VA=006E7B6B
c3_at 0x6b52, 1, push eax ; VA=006E7B71
c3_at 0x6b53, 5, call near 0x705944 ; VA=006E7B72
c3_at 0x6b58, 5, call near 0x705e48 ; VA=006E7B77
c3_at 0x6b5d, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7B7C
c3_at 0x6b5f, 1, pop edx ; VA=006E7B7E
c3_at 0x6b60, 5, call near 0x5e2ae0 ; VA=006E7B7F
c3_at 0x6b65, 1, ret ; VA=006E7B84
    D7_linker_align 3
c3_at 0x6b69, 5, call near 0x705944 ; VA=006E7B88
c3_at 0x6b6e, 5, call near 0x705e48 ; VA=006E7B8D
c3_at 0x6b73, 7, cmp dword [dword eax + 0x8c], strict byte 0 ; VA=006E7B92
c3_at 0x6b7a, 2, je short 0x6e7bc0 ; VA=006E7B99
c3_at 0x6b7c, 2, push strict byte 0 ; VA=006E7B9B
c3_at 0x6b7e, 5, call near 0x705944 ; VA=006E7B9D
c3_at 0x6b83, 5, call near 0x705e48 ; VA=006E7BA2
c3_at 0x6b88, 6, mov eax, dword [dword eax + 0x8c] ; VA=006E7BA7
c3_at 0x6b8e, 1, push eax ; VA=006E7BAD
c3_at 0x6b8f, 5, call near 0x705944 ; VA=006E7BAE
c3_at 0x6b94, 5, call near 0x705e48 ; VA=006E7BB3
c3_at 0x6b99, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7BB8
c3_at 0x6b9b, 1, pop edx ; VA=006E7BBA
c3_at 0x6b9c, 5, call near 0x5e2ae0 ; VA=006E7BBB
c3_at 0x6ba1, 1, ret ; VA=006E7BC0
    D7_linker_align 3
c3_at 0x6ba5, 5, call near 0x705944 ; VA=006E7BC4
c3_at 0x6baa, 5, call near 0x705e48 ; VA=006E7BC9
c3_at 0x6baf, 7, cmp dword [dword eax + 0x90], strict byte 0 ; VA=006E7BCE
c3_at 0x6bb6, 2, je short 0x6e7bfc ; VA=006E7BD5
c3_at 0x6bb8, 2, push strict byte 0 ; VA=006E7BD7
c3_at 0x6bba, 5, call near 0x705944 ; VA=006E7BD9
c3_at 0x6bbf, 5, call near 0x705e48 ; VA=006E7BDE
c3_at 0x6bc4, 6, mov eax, dword [dword eax + 0x90] ; VA=006E7BE3
c3_at 0x6bca, 1, push eax ; VA=006E7BE9
c3_at 0x6bcb, 5, call near 0x705944 ; VA=006E7BEA
c3_at 0x6bd0, 5, call near 0x705e48 ; VA=006E7BEF
c3_at 0x6bd5, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7BF4
c3_at 0x6bd7, 1, pop edx ; VA=006E7BF6
c3_at 0x6bd8, 5, call near 0x5e2ae0 ; VA=006E7BF7
c3_at 0x6bdd, 1, ret ; VA=006E7BFC
    D7_linker_align 3
c3_at 0x6be1, 5, call near 0x705944 ; VA=006E7C00
c3_at 0x6be6, 5, call near 0x705e48 ; VA=006E7C05
c3_at 0x6beb, 7, cmp dword [dword eax + 0x94], strict byte 0 ; VA=006E7C0A
c3_at 0x6bf2, 2, je short 0x6e7c38 ; VA=006E7C11
c3_at 0x6bf4, 2, push strict byte 0 ; VA=006E7C13
c3_at 0x6bf6, 5, call near 0x705944 ; VA=006E7C15
c3_at 0x6bfb, 5, call near 0x705e48 ; VA=006E7C1A
c3_at 0x6c00, 6, mov eax, dword [dword eax + 0x94] ; VA=006E7C1F
c3_at 0x6c06, 1, push eax ; VA=006E7C25
c3_at 0x6c07, 5, call near 0x705944 ; VA=006E7C26
c3_at 0x6c0c, 5, call near 0x705e48 ; VA=006E7C2B
c3_at 0x6c11, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7C30
c3_at 0x6c13, 1, pop edx ; VA=006E7C32
c3_at 0x6c14, 5, call near 0x5e2ae0 ; VA=006E7C33
c3_at 0x6c19, 1, ret ; VA=006E7C38
    D7_linker_align 3
c3_at 0x6c1d, 5, call near 0x705944 ; VA=006E7C3C
c3_at 0x6c22, 5, call near 0x705e48 ; VA=006E7C41
c3_at 0x6c27, 7, cmp dword [dword eax + 0x98], strict byte 0 ; VA=006E7C46
c3_at 0x6c2e, 2, je short 0x6e7c74 ; VA=006E7C4D
c3_at 0x6c30, 2, push strict byte 5 ; VA=006E7C4F
c3_at 0x6c32, 5, call near 0x705944 ; VA=006E7C51
c3_at 0x6c37, 5, call near 0x705e48 ; VA=006E7C56
c3_at 0x6c3c, 6, mov eax, dword [dword eax + 0x98] ; VA=006E7C5B
c3_at 0x6c42, 1, push eax ; VA=006E7C61
c3_at 0x6c43, 5, call near 0x705944 ; VA=006E7C62
c3_at 0x6c48, 5, call near 0x705e48 ; VA=006E7C67
c3_at 0x6c4d, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7C6C
c3_at 0x6c4f, 1, pop edx ; VA=006E7C6E
c3_at 0x6c50, 5, call near 0x5e2ae0 ; VA=006E7C6F
c3_at 0x6c55, 1, ret ; VA=006E7C74
    D7_linker_align 3
c3_at 0x6c59, 5, call near 0x705944 ; VA=006E7C78
c3_at 0x6c5e, 5, call near 0x705e48 ; VA=006E7C7D
c3_at 0x6c63, 7, cmp dword [dword eax + 0x9c], strict byte 0 ; VA=006E7C82
c3_at 0x6c6a, 2, je short 0x6e7cb0 ; VA=006E7C89
c3_at 0x6c6c, 2, push strict byte 6 ; VA=006E7C8B
c3_at 0x6c6e, 5, call near 0x705944 ; VA=006E7C8D
c3_at 0x6c73, 5, call near 0x705e48 ; VA=006E7C92
c3_at 0x6c78, 6, mov eax, dword [dword eax + 0x9c] ; VA=006E7C97
c3_at 0x6c7e, 1, push eax ; VA=006E7C9D
c3_at 0x6c7f, 5, call near 0x705944 ; VA=006E7C9E
c3_at 0x6c84, 5, call near 0x705e48 ; VA=006E7CA3
c3_at 0x6c89, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006E7CA8
c3_at 0x6c8b, 1, pop edx ; VA=006E7CAA
c3_at 0x6c8c, 5, call near 0x5e2ae0 ; VA=006E7CAB
c3_at 0x6c91, 1, ret ; VA=006E7CB0
    D7_linker_align 3
opaque 0x6c95, 0x2e70b4, 0x2e
    D7_linker_align 2
opaque 0x6cc5, 0x2e70e4, 0x8
c3_at 0x6ccd, 1, push ebx ; VA=006E7CEC
c3_at 0x6cce, 1, push esi ; VA=006E7CED
c3_at 0x6ccf, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E7CEE
c3_at 0x6cd1, 5, mov ecx, strict dword 0x6e9c60 ; VA=006E7CF0
c3_at 0x6cd6, 5, mov edx, strict dword 0x6e82a4 ; VA=006E7CF5
c3_at 0x6cdb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7CFA
c3_at 0x6cdd, 2, mov esi, dword [eax] ; VA=006E7CFC
c3_at 0x6cdf, 3, call dword [byte esi + 0x30] ; VA=006E7CFE
c3_at 0x6ce2, 5, mov ecx, strict dword 0x6e9cac ; VA=006E7D01
c3_at 0x6ce7, 5, mov edx, strict dword 0x6e82e4 ; VA=006E7D06
c3_at 0x6cec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D0B
c3_at 0x6cee, 2, mov esi, dword [eax] ; VA=006E7D0D
c3_at 0x6cf0, 3, call dword [byte esi + 0x30] ; VA=006E7D0F
c3_at 0x6cf3, 5, mov ecx, strict dword 0x6e9cd0 ; VA=006E7D12
c3_at 0x6cf8, 5, mov edx, strict dword 0x6e8324 ; VA=006E7D17
c3_at 0x6cfd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D1C
c3_at 0x6cff, 2, mov esi, dword [eax] ; VA=006E7D1E
c3_at 0x6d01, 3, call dword [byte esi + 0x30] ; VA=006E7D20
c3_at 0x6d04, 5, mov ecx, strict dword 0x6e9d0c ; VA=006E7D23
c3_at 0x6d09, 5, mov edx, strict dword 0x6e8358 ; VA=006E7D28
c3_at 0x6d0e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D2D
c3_at 0x6d10, 2, mov esi, dword [eax] ; VA=006E7D2F
c3_at 0x6d12, 3, call dword [byte esi + 0x30] ; VA=006E7D31
c3_at 0x6d15, 5, mov ecx, strict dword 0x6e9d4c ; VA=006E7D34
c3_at 0x6d1a, 5, mov edx, strict dword 0x6e8398 ; VA=006E7D39
c3_at 0x6d1f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D3E
c3_at 0x6d21, 2, mov esi, dword [eax] ; VA=006E7D40
c3_at 0x6d23, 3, call dword [byte esi + 0x30] ; VA=006E7D42
c3_at 0x6d26, 5, mov ecx, strict dword 0x6e9d64 ; VA=006E7D45
c3_at 0x6d2b, 5, mov edx, strict dword 0x6e83b8 ; VA=006E7D4A
c3_at 0x6d30, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D4F
c3_at 0x6d32, 2, mov esi, dword [eax] ; VA=006E7D51
c3_at 0x6d34, 3, call dword [byte esi + 0x30] ; VA=006E7D53
c3_at 0x6d37, 5, mov ecx, strict dword 0x6e9d88 ; VA=006E7D56
c3_at 0x6d3c, 5, mov edx, strict dword 0x6e83e4 ; VA=006E7D5B
c3_at 0x6d41, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D60
c3_at 0x6d43, 2, mov esi, dword [eax] ; VA=006E7D62
c3_at 0x6d45, 3, call dword [byte esi + 0x30] ; VA=006E7D64
c3_at 0x6d48, 5, mov ecx, strict dword 0x6e9dac ; VA=006E7D67
c3_at 0x6d4d, 5, mov edx, strict dword 0x6e8410 ; VA=006E7D6C
c3_at 0x6d52, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D71
c3_at 0x6d54, 2, mov esi, dword [eax] ; VA=006E7D73
c3_at 0x6d56, 3, call dword [byte esi + 0x30] ; VA=006E7D75
c3_at 0x6d59, 5, mov ecx, strict dword 0x6e9dd0 ; VA=006E7D78
c3_at 0x6d5e, 5, mov edx, strict dword 0x6e8448 ; VA=006E7D7D
c3_at 0x6d63, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D82
c3_at 0x6d65, 2, mov esi, dword [eax] ; VA=006E7D84
c3_at 0x6d67, 3, call dword [byte esi + 0x30] ; VA=006E7D86
c3_at 0x6d6a, 5, mov ecx, strict dword 0x6e9df4 ; VA=006E7D89
c3_at 0x6d6f, 5, mov edx, strict dword 0x6e8484 ; VA=006E7D8E
c3_at 0x6d74, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7D93
c3_at 0x6d76, 2, mov esi, dword [eax] ; VA=006E7D95
c3_at 0x6d78, 3, call dword [byte esi + 0x30] ; VA=006E7D97
c3_at 0x6d7b, 5, mov ecx, strict dword 0x6e9e3c ; VA=006E7D9A
c3_at 0x6d80, 5, mov edx, strict dword 0x6e84d0 ; VA=006E7D9F
c3_at 0x6d85, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DA4
c3_at 0x6d87, 2, mov esi, dword [eax] ; VA=006E7DA6
c3_at 0x6d89, 3, call dword [byte esi + 0x30] ; VA=006E7DA8
c3_at 0x6d8c, 5, mov ecx, strict dword 0x6e9e80 ; VA=006E7DAB
c3_at 0x6d91, 5, mov edx, strict dword 0x6e8518 ; VA=006E7DB0
c3_at 0x6d96, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DB5
c3_at 0x6d98, 2, mov esi, dword [eax] ; VA=006E7DB7
c3_at 0x6d9a, 3, call dword [byte esi + 0x30] ; VA=006E7DB9
c3_at 0x6d9d, 5, mov ecx, strict dword 0x6e9ec4 ; VA=006E7DBC
c3_at 0x6da2, 5, mov edx, strict dword 0x6e8560 ; VA=006E7DC1
c3_at 0x6da7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DC6
c3_at 0x6da9, 2, mov esi, dword [eax] ; VA=006E7DC8
c3_at 0x6dab, 3, call dword [byte esi + 0x30] ; VA=006E7DCA
c3_at 0x6dae, 5, mov ecx, strict dword 0x6e9eec ; VA=006E7DCD
c3_at 0x6db3, 5, mov edx, strict dword 0x6e859c ; VA=006E7DD2
c3_at 0x6db8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DD7
c3_at 0x6dba, 2, mov esi, dword [eax] ; VA=006E7DD9
c3_at 0x6dbc, 3, call dword [byte esi + 0x30] ; VA=006E7DDB
c3_at 0x6dbf, 5, mov ecx, strict dword 0x6e9f38 ; VA=006E7DDE
c3_at 0x6dc4, 5, mov edx, strict dword 0x6e85e8 ; VA=006E7DE3
c3_at 0x6dc9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DE8
c3_at 0x6dcb, 2, mov esi, dword [eax] ; VA=006E7DEA
c3_at 0x6dcd, 3, call dword [byte esi + 0x30] ; VA=006E7DEC
c3_at 0x6dd0, 5, mov ecx, strict dword 0x6e9f8c ; VA=006E7DEF
c3_at 0x6dd5, 5, mov edx, strict dword 0x6e8630 ; VA=006E7DF4
c3_at 0x6dda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7DF9
c3_at 0x6ddc, 2, mov esi, dword [eax] ; VA=006E7DFB
c3_at 0x6dde, 3, call dword [byte esi + 0x30] ; VA=006E7DFD
c3_at 0x6de1, 5, mov ecx, strict dword 0x6e9fd4 ; VA=006E7E00
c3_at 0x6de6, 5, mov edx, strict dword 0x6e8678 ; VA=006E7E05
c3_at 0x6deb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E0A
c3_at 0x6ded, 2, mov esi, dword [eax] ; VA=006E7E0C
c3_at 0x6def, 3, call dword [byte esi + 0x30] ; VA=006E7E0E
c3_at 0x6df2, 5, mov ecx, strict dword 0x6e9fe8 ; VA=006E7E11
c3_at 0x6df7, 5, mov edx, strict dword 0x6e86a8 ; VA=006E7E16
c3_at 0x6dfc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E1B
c3_at 0x6dfe, 2, mov esi, dword [eax] ; VA=006E7E1D
c3_at 0x6e00, 3, call dword [byte esi + 0x30] ; VA=006E7E1F
c3_at 0x6e03, 5, mov ecx, strict dword 0x6ea014 ; VA=006E7E22
c3_at 0x6e08, 5, mov edx, strict dword 0x6e86e8 ; VA=006E7E27
c3_at 0x6e0d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E2C
c3_at 0x6e0f, 2, mov esi, dword [eax] ; VA=006E7E2E
c3_at 0x6e11, 3, call dword [byte esi + 0x30] ; VA=006E7E30
c3_at 0x6e14, 5, mov ecx, strict dword 0x6ea038 ; VA=006E7E33
c3_at 0x6e19, 5, mov edx, strict dword 0x6e8724 ; VA=006E7E38
c3_at 0x6e1e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E3D
c3_at 0x6e20, 2, mov esi, dword [eax] ; VA=006E7E3F
c3_at 0x6e22, 3, call dword [byte esi + 0x30] ; VA=006E7E41
c3_at 0x6e25, 5, mov ecx, strict dword 0x6ea05c ; VA=006E7E44
c3_at 0x6e2a, 5, mov edx, strict dword 0x6e8760 ; VA=006E7E49
c3_at 0x6e2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E4E
c3_at 0x6e31, 2, mov esi, dword [eax] ; VA=006E7E50
c3_at 0x6e33, 3, call dword [byte esi + 0x30] ; VA=006E7E52
c3_at 0x6e36, 5, mov ecx, strict dword 0x6ea080 ; VA=006E7E55
c3_at 0x6e3b, 5, mov edx, strict dword 0x6e87b4 ; VA=006E7E5A
c3_at 0x6e40, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E5F
c3_at 0x6e42, 2, mov esi, dword [eax] ; VA=006E7E61
c3_at 0x6e44, 3, call dword [byte esi + 0x30] ; VA=006E7E63
c3_at 0x6e47, 5, mov ecx, strict dword 0x6ea0a8 ; VA=006E7E66
c3_at 0x6e4c, 5, mov edx, strict dword 0x6e8808 ; VA=006E7E6B
c3_at 0x6e51, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E70
c3_at 0x6e53, 2, mov esi, dword [eax] ; VA=006E7E72
c3_at 0x6e55, 3, call dword [byte esi + 0x30] ; VA=006E7E74
c3_at 0x6e58, 5, mov ecx, strict dword 0x6ea0bc ; VA=006E7E77
c3_at 0x6e5d, 5, mov edx, strict dword 0x6e8850 ; VA=006E7E7C
c3_at 0x6e62, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E81
c3_at 0x6e64, 2, mov esi, dword [eax] ; VA=006E7E83
c3_at 0x6e66, 3, call dword [byte esi + 0x30] ; VA=006E7E85
c3_at 0x6e69, 5, mov ecx, strict dword 0x6ea0e8 ; VA=006E7E88
c3_at 0x6e6e, 5, mov edx, strict dword 0x6e8894 ; VA=006E7E8D
c3_at 0x6e73, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7E92
c3_at 0x6e75, 2, mov esi, dword [eax] ; VA=006E7E94
c3_at 0x6e77, 3, call dword [byte esi + 0x30] ; VA=006E7E96
c3_at 0x6e7a, 5, mov ecx, strict dword 0x6ea120 ; VA=006E7E99
c3_at 0x6e7f, 5, mov edx, strict dword 0x6e88dc ; VA=006E7E9E
c3_at 0x6e84, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7EA3
c3_at 0x6e86, 2, mov esi, dword [eax] ; VA=006E7EA5
c3_at 0x6e88, 3, call dword [byte esi + 0x30] ; VA=006E7EA7
c3_at 0x6e8b, 5, mov ecx, strict dword 0x6ea174 ; VA=006E7EAA
c3_at 0x6e90, 5, mov edx, strict dword 0x6e893c ; VA=006E7EAF
c3_at 0x6e95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7EB4
c3_at 0x6e97, 2, mov esi, dword [eax] ; VA=006E7EB6
c3_at 0x6e99, 3, call dword [byte esi + 0x30] ; VA=006E7EB8
c3_at 0x6e9c, 5, mov ecx, strict dword 0x6ea1fc ; VA=006E7EBB
c3_at 0x6ea1, 5, mov edx, strict dword 0x6e899c ; VA=006E7EC0
c3_at 0x6ea6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7EC5
c3_at 0x6ea8, 2, mov esi, dword [eax] ; VA=006E7EC7
c3_at 0x6eaa, 3, call dword [byte esi + 0x30] ; VA=006E7EC9
c3_at 0x6ead, 5, mov ecx, strict dword 0x6ea24c ; VA=006E7ECC
c3_at 0x6eb2, 5, mov edx, strict dword 0x6e89e4 ; VA=006E7ED1
c3_at 0x6eb7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7ED6
c3_at 0x6eb9, 2, mov esi, dword [eax] ; VA=006E7ED8
c3_at 0x6ebb, 3, call dword [byte esi + 0x30] ; VA=006E7EDA
c3_at 0x6ebe, 5, mov ecx, strict dword 0x6ea298 ; VA=006E7EDD
c3_at 0x6ec3, 5, mov edx, strict dword 0x6e8a28 ; VA=006E7EE2
c3_at 0x6ec8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7EE7
c3_at 0x6eca, 2, mov esi, dword [eax] ; VA=006E7EE9
c3_at 0x6ecc, 3, call dword [byte esi + 0x30] ; VA=006E7EEB
c3_at 0x6ecf, 5, mov ecx, strict dword 0x6ea2e8 ; VA=006E7EEE
c3_at 0x6ed4, 5, mov edx, strict dword 0x6e8a74 ; VA=006E7EF3
c3_at 0x6ed9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7EF8
c3_at 0x6edb, 2, mov esi, dword [eax] ; VA=006E7EFA
c3_at 0x6edd, 3, call dword [byte esi + 0x30] ; VA=006E7EFC
c3_at 0x6ee0, 5, mov ecx, strict dword 0x6ea334 ; VA=006E7EFF
c3_at 0x6ee5, 5, mov edx, strict dword 0x6e8abc ; VA=006E7F04
c3_at 0x6eea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F09
c3_at 0x6eec, 2, mov esi, dword [eax] ; VA=006E7F0B
c3_at 0x6eee, 3, call dword [byte esi + 0x30] ; VA=006E7F0D
c3_at 0x6ef1, 5, mov ecx, strict dword 0x6ea3bc ; VA=006E7F10
c3_at 0x6ef6, 5, mov edx, strict dword 0x6e8b04 ; VA=006E7F15
c3_at 0x6efb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F1A
c3_at 0x6efd, 2, mov esi, dword [eax] ; VA=006E7F1C
c3_at 0x6eff, 3, call dword [byte esi + 0x30] ; VA=006E7F1E
c3_at 0x6f02, 5, mov ecx, strict dword 0x6ea460 ; VA=006E7F21
c3_at 0x6f07, 5, mov edx, strict dword 0x6e8b4c ; VA=006E7F26
c3_at 0x6f0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F2B
c3_at 0x6f0e, 2, mov esi, dword [eax] ; VA=006E7F2D
c3_at 0x6f10, 3, call dword [byte esi + 0x30] ; VA=006E7F2F
c3_at 0x6f13, 5, mov ecx, strict dword 0x6ea4ec ; VA=006E7F32
c3_at 0x6f18, 5, mov edx, strict dword 0x6e8bb0 ; VA=006E7F37
c3_at 0x6f1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F3C
c3_at 0x6f1f, 2, mov esi, dword [eax] ; VA=006E7F3E
c3_at 0x6f21, 3, call dword [byte esi + 0x30] ; VA=006E7F40
c3_at 0x6f24, 5, mov ecx, strict dword 0x6ea590 ; VA=006E7F43
c3_at 0x6f29, 5, mov edx, strict dword 0x6e8c18 ; VA=006E7F48
c3_at 0x6f2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F4D
c3_at 0x6f30, 2, mov esi, dword [eax] ; VA=006E7F4F
c3_at 0x6f32, 3, call dword [byte esi + 0x30] ; VA=006E7F51
c3_at 0x6f35, 5, mov ecx, strict dword 0x6ea660 ; VA=006E7F54
c3_at 0x6f3a, 5, mov edx, strict dword 0x6e8c60 ; VA=006E7F59
c3_at 0x6f3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F5E
c3_at 0x6f41, 2, mov esi, dword [eax] ; VA=006E7F60
c3_at 0x6f43, 3, call dword [byte esi + 0x30] ; VA=006E7F62
c3_at 0x6f46, 5, mov ecx, strict dword 0x6ea688 ; VA=006E7F65
c3_at 0x6f4b, 5, mov edx, strict dword 0x6e8cb0 ; VA=006E7F6A
c3_at 0x6f50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F6F
c3_at 0x6f52, 2, mov esi, dword [eax] ; VA=006E7F71
c3_at 0x6f54, 3, call dword [byte esi + 0x30] ; VA=006E7F73
c3_at 0x6f57, 5, mov ecx, strict dword 0x6ea6c8 ; VA=006E7F76
c3_at 0x6f5c, 5, mov edx, strict dword 0x6e8d04 ; VA=006E7F7B
c3_at 0x6f61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F80
c3_at 0x6f63, 2, mov esi, dword [eax] ; VA=006E7F82
c3_at 0x6f65, 3, call dword [byte esi + 0x30] ; VA=006E7F84
c3_at 0x6f68, 5, mov ecx, strict dword 0x6ea6f0 ; VA=006E7F87
c3_at 0x6f6d, 5, mov edx, strict dword 0x6e8d58 ; VA=006E7F8C
c3_at 0x6f72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7F91
c3_at 0x6f74, 2, mov esi, dword [eax] ; VA=006E7F93
c3_at 0x6f76, 3, call dword [byte esi + 0x30] ; VA=006E7F95
c3_at 0x6f79, 5, mov ecx, strict dword 0x6ea718 ; VA=006E7F98
c3_at 0x6f7e, 5, mov edx, strict dword 0x6e8dac ; VA=006E7F9D
c3_at 0x6f83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FA2
c3_at 0x6f85, 2, mov esi, dword [eax] ; VA=006E7FA4
c3_at 0x6f87, 3, call dword [byte esi + 0x30] ; VA=006E7FA6
c3_at 0x6f8a, 5, mov ecx, strict dword 0x6ea740 ; VA=006E7FA9
c3_at 0x6f8f, 5, mov edx, strict dword 0x6e8e04 ; VA=006E7FAE
c3_at 0x6f94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FB3
c3_at 0x6f96, 2, mov esi, dword [eax] ; VA=006E7FB5
c3_at 0x6f98, 3, call dword [byte esi + 0x30] ; VA=006E7FB7
c3_at 0x6f9b, 5, mov ecx, strict dword 0x6ea788 ; VA=006E7FBA
c3_at 0x6fa0, 5, mov edx, strict dword 0x6e8e54 ; VA=006E7FBF
c3_at 0x6fa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FC4
c3_at 0x6fa7, 2, mov esi, dword [eax] ; VA=006E7FC6
c3_at 0x6fa9, 3, call dword [byte esi + 0x30] ; VA=006E7FC8
c3_at 0x6fac, 5, mov ecx, strict dword 0x6ea7e8 ; VA=006E7FCB
c3_at 0x6fb1, 5, mov edx, strict dword 0x6e8ea4 ; VA=006E7FD0
c3_at 0x6fb6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FD5
c3_at 0x6fb8, 2, mov esi, dword [eax] ; VA=006E7FD7
c3_at 0x6fba, 3, call dword [byte esi + 0x30] ; VA=006E7FD9
c3_at 0x6fbd, 5, mov ecx, strict dword 0x6ea82c ; VA=006E7FDC
c3_at 0x6fc2, 5, mov edx, strict dword 0x6e8ef8 ; VA=006E7FE1
c3_at 0x6fc7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FE6
c3_at 0x6fc9, 2, mov esi, dword [eax] ; VA=006E7FE8
c3_at 0x6fcb, 3, call dword [byte esi + 0x30] ; VA=006E7FEA
c3_at 0x6fce, 5, mov ecx, strict dword 0x6ea870 ; VA=006E7FED
c3_at 0x6fd3, 5, mov edx, strict dword 0x6e8f4c ; VA=006E7FF2
c3_at 0x6fd8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E7FF7
c3_at 0x6fda, 2, mov esi, dword [eax] ; VA=006E7FF9
c3_at 0x6fdc, 3, call dword [byte esi + 0x30] ; VA=006E7FFB
c3_at 0x6fdf, 5, mov ecx, strict dword 0x6ea8b4 ; VA=006E7FFE
c3_at 0x6fe4, 5, mov edx, strict dword 0x6e8fa0 ; VA=006E8003
c3_at 0x6fe9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8008
c3_at 0x6feb, 2, mov esi, dword [eax] ; VA=006E800A
c3_at 0x6fed, 3, call dword [byte esi + 0x30] ; VA=006E800C
c3_at 0x6ff0, 5, mov ecx, strict dword 0x6ea8e0 ; VA=006E800F
c3_at 0x6ff5, 5, mov edx, strict dword 0x6e900c ; VA=006E8014
c3_at 0x6ffa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8019
c3_at 0x6ffc, 2, mov esi, dword [eax] ; VA=006E801B
c3_at 0x6ffe, 3, call dword [byte esi + 0x30] ; VA=006E801D
c3_at 0x7001, 5, mov ecx, strict dword 0x6ea924 ; VA=006E8020
c3_at 0x7006, 5, mov edx, strict dword 0x6e9078 ; VA=006E8025
c3_at 0x700b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E802A
c3_at 0x700d, 2, mov esi, dword [eax] ; VA=006E802C
c3_at 0x700f, 3, call dword [byte esi + 0x30] ; VA=006E802E
c3_at 0x7012, 5, mov ecx, strict dword 0x6ea950 ; VA=006E8031
c3_at 0x7017, 5, mov edx, strict dword 0x6e90e8 ; VA=006E8036
c3_at 0x701c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E803B
c3_at 0x701e, 2, mov esi, dword [eax] ; VA=006E803D
c3_at 0x7020, 3, call dword [byte esi + 0x30] ; VA=006E803F
c3_at 0x7023, 5, mov ecx, strict dword 0x6ea97c ; VA=006E8042
c3_at 0x7028, 5, mov edx, strict dword 0x6e9158 ; VA=006E8047
c3_at 0x702d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E804C
c3_at 0x702f, 2, mov esi, dword [eax] ; VA=006E804E
c3_at 0x7031, 3, call dword [byte esi + 0x30] ; VA=006E8050
c3_at 0x7034, 5, mov ecx, strict dword 0x6ea9a8 ; VA=006E8053
c3_at 0x7039, 5, mov edx, strict dword 0x6e91c8 ; VA=006E8058
c3_at 0x703e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E805D
c3_at 0x7040, 2, mov esi, dword [eax] ; VA=006E805F
c3_at 0x7042, 3, call dword [byte esi + 0x30] ; VA=006E8061
c3_at 0x7045, 5, mov ecx, strict dword 0x6ea9e4 ; VA=006E8064
c3_at 0x704a, 5, mov edx, strict dword 0x6e920c ; VA=006E8069
c3_at 0x704f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E806E
c3_at 0x7051, 2, mov esi, dword [eax] ; VA=006E8070
c3_at 0x7053, 3, call dword [byte esi + 0x30] ; VA=006E8072
c3_at 0x7056, 5, mov ecx, strict dword 0x6eaa78 ; VA=006E8075
c3_at 0x705b, 5, mov edx, strict dword 0x6e9260 ; VA=006E807A
c3_at 0x7060, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E807F
c3_at 0x7062, 2, mov esi, dword [eax] ; VA=006E8081
c3_at 0x7064, 3, call dword [byte esi + 0x30] ; VA=006E8083
c3_at 0x7067, 5, mov ecx, strict dword 0x6eaaa0 ; VA=006E8086
c3_at 0x706c, 5, mov edx, strict dword 0x6e92a8 ; VA=006E808B
c3_at 0x7071, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8090
c3_at 0x7073, 2, mov esi, dword [eax] ; VA=006E8092
c3_at 0x7075, 3, call dword [byte esi + 0x30] ; VA=006E8094
c3_at 0x7078, 5, mov ecx, strict dword 0x6eaad4 ; VA=006E8097
c3_at 0x707d, 5, mov edx, strict dword 0x6e92f0 ; VA=006E809C
c3_at 0x7082, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80A1
c3_at 0x7084, 2, mov esi, dword [eax] ; VA=006E80A3
c3_at 0x7086, 3, call dword [byte esi + 0x30] ; VA=006E80A5
c3_at 0x7089, 5, mov ecx, strict dword 0x6eaafc ; VA=006E80A8
c3_at 0x708e, 5, mov edx, strict dword 0x6e9338 ; VA=006E80AD
c3_at 0x7093, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80B2
c3_at 0x7095, 2, mov esi, dword [eax] ; VA=006E80B4
c3_at 0x7097, 3, call dword [byte esi + 0x30] ; VA=006E80B6
c3_at 0x709a, 5, mov ecx, strict dword 0x6eab3c ; VA=006E80B9
c3_at 0x709f, 5, mov edx, strict dword 0x6e9394 ; VA=006E80BE
c3_at 0x70a4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80C3
c3_at 0x70a6, 2, mov esi, dword [eax] ; VA=006E80C5
c3_at 0x70a8, 3, call dword [byte esi + 0x30] ; VA=006E80C7
c3_at 0x70ab, 5, mov ecx, strict dword 0x6eabd4 ; VA=006E80CA
c3_at 0x70b0, 5, mov edx, strict dword 0x6e9400 ; VA=006E80CF
c3_at 0x70b5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80D4
c3_at 0x70b7, 2, mov esi, dword [eax] ; VA=006E80D6
c3_at 0x70b9, 3, call dword [byte esi + 0x30] ; VA=006E80D8
c3_at 0x70bc, 5, mov ecx, strict dword 0x6eac00 ; VA=006E80DB
c3_at 0x70c1, 5, mov edx, strict dword 0x6e9460 ; VA=006E80E0
c3_at 0x70c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80E5
c3_at 0x70c8, 2, mov esi, dword [eax] ; VA=006E80E7
c3_at 0x70ca, 3, call dword [byte esi + 0x30] ; VA=006E80E9
c3_at 0x70cd, 5, mov ecx, strict dword 0x6eac38 ; VA=006E80EC
c3_at 0x70d2, 5, mov edx, strict dword 0x6e94c0 ; VA=006E80F1
c3_at 0x70d7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E80F6
c3_at 0x70d9, 2, mov esi, dword [eax] ; VA=006E80F8
c3_at 0x70db, 3, call dword [byte esi + 0x30] ; VA=006E80FA
c3_at 0x70de, 5, mov ecx, strict dword 0x6eac64 ; VA=006E80FD
c3_at 0x70e3, 5, mov edx, strict dword 0x6e9524 ; VA=006E8102
c3_at 0x70e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8107
c3_at 0x70ea, 2, mov esi, dword [eax] ; VA=006E8109
c3_at 0x70ec, 3, call dword [byte esi + 0x30] ; VA=006E810B
c3_at 0x70ef, 5, mov ecx, strict dword 0x6eacc0 ; VA=006E810E
c3_at 0x70f4, 5, mov edx, strict dword 0x6e9564 ; VA=006E8113
c3_at 0x70f9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8118
c3_at 0x70fb, 2, mov esi, dword [eax] ; VA=006E811A
c3_at 0x70fd, 3, call dword [byte esi + 0x30] ; VA=006E811C
c3_at 0x7100, 5, mov ecx, strict dword 0x6ead70 ; VA=006E811F
c3_at 0x7105, 5, mov edx, strict dword 0x6e95b4 ; VA=006E8124
c3_at 0x710a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8129
c3_at 0x710c, 2, mov esi, dword [eax] ; VA=006E812B
c3_at 0x710e, 3, call dword [byte esi + 0x30] ; VA=006E812D
c3_at 0x7111, 5, mov ecx, strict dword 0x6eadb4 ; VA=006E8130
c3_at 0x7116, 5, mov edx, strict dword 0x6e95f8 ; VA=006E8135
c3_at 0x711b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E813A
c3_at 0x711d, 2, mov esi, dword [eax] ; VA=006E813C
c3_at 0x711f, 3, call dword [byte esi + 0x30] ; VA=006E813E
c3_at 0x7122, 5, mov ecx, strict dword 0x6eae04 ; VA=006E8141
c3_at 0x7127, 5, mov edx, strict dword 0x6e963c ; VA=006E8146
c3_at 0x712c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E814B
c3_at 0x712e, 2, mov esi, dword [eax] ; VA=006E814D
c3_at 0x7130, 3, call dword [byte esi + 0x30] ; VA=006E814F
c3_at 0x7133, 5, mov ecx, strict dword 0x6eae48 ; VA=006E8152
c3_at 0x7138, 5, mov edx, strict dword 0x6e9684 ; VA=006E8157
c3_at 0x713d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E815C
c3_at 0x713f, 2, mov esi, dword [eax] ; VA=006E815E
c3_at 0x7141, 3, call dword [byte esi + 0x30] ; VA=006E8160
c3_at 0x7144, 5, mov ecx, strict dword 0x6eaea4 ; VA=006E8163
c3_at 0x7149, 5, mov edx, strict dword 0x6e96d4 ; VA=006E8168
c3_at 0x714e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E816D
c3_at 0x7150, 2, mov esi, dword [eax] ; VA=006E816F
c3_at 0x7152, 3, call dword [byte esi + 0x30] ; VA=006E8171
c3_at 0x7155, 5, mov ecx, strict dword 0x6eaf50 ; VA=006E8174
c3_at 0x715a, 5, mov edx, strict dword 0x6e9734 ; VA=006E8179
c3_at 0x715f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E817E
c3_at 0x7161, 2, mov esi, dword [eax] ; VA=006E8180
c3_at 0x7163, 3, call dword [byte esi + 0x30] ; VA=006E8182
c3_at 0x7166, 5, mov ecx, strict dword 0x6eaf94 ; VA=006E8185
c3_at 0x716b, 5, mov edx, strict dword 0x6e9788 ; VA=006E818A
c3_at 0x7170, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E818F
c3_at 0x7172, 2, mov esi, dword [eax] ; VA=006E8191
c3_at 0x7174, 3, call dword [byte esi + 0x30] ; VA=006E8193
c3_at 0x7177, 5, mov ecx, strict dword 0x6eafe4 ; VA=006E8196
c3_at 0x717c, 5, mov edx, strict dword 0x6e97dc ; VA=006E819B
c3_at 0x7181, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81A0
c3_at 0x7183, 2, mov esi, dword [eax] ; VA=006E81A2
c3_at 0x7185, 3, call dword [byte esi + 0x30] ; VA=006E81A4
c3_at 0x7188, 5, mov ecx, strict dword 0x6eb028 ; VA=006E81A7
c3_at 0x718d, 5, mov edx, strict dword 0x6e9834 ; VA=006E81AC
c3_at 0x7192, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81B1
c3_at 0x7194, 2, mov esi, dword [eax] ; VA=006E81B3
c3_at 0x7196, 3, call dword [byte esi + 0x30] ; VA=006E81B5
c3_at 0x7199, 5, mov ecx, strict dword 0x6eb050 ; VA=006E81B8
c3_at 0x719e, 5, mov edx, strict dword 0x6e9878 ; VA=006E81BD
c3_at 0x71a3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81C2
c3_at 0x71a5, 2, mov esi, dword [eax] ; VA=006E81C4
c3_at 0x71a7, 3, call dword [byte esi + 0x30] ; VA=006E81C6
c3_at 0x71aa, 5, mov ecx, strict dword 0x6eb084 ; VA=006E81C9
c3_at 0x71af, 5, mov edx, strict dword 0x6e98bc ; VA=006E81CE
c3_at 0x71b4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81D3
c3_at 0x71b6, 2, mov esi, dword [eax] ; VA=006E81D5
c3_at 0x71b8, 3, call dword [byte esi + 0x30] ; VA=006E81D7
c3_at 0x71bb, 5, mov ecx, strict dword 0x6eb0d0 ; VA=006E81DA
c3_at 0x71c0, 5, mov edx, strict dword 0x6e9900 ; VA=006E81DF
c3_at 0x71c5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81E4
c3_at 0x71c7, 2, mov esi, dword [eax] ; VA=006E81E6
c3_at 0x71c9, 3, call dword [byte esi + 0x30] ; VA=006E81E8
c3_at 0x71cc, 5, mov ecx, strict dword 0x6eb104 ; VA=006E81EB
c3_at 0x71d1, 5, mov edx, strict dword 0x6e9940 ; VA=006E81F0
c3_at 0x71d6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E81F5
c3_at 0x71d8, 2, mov esi, dword [eax] ; VA=006E81F7
c3_at 0x71da, 3, call dword [byte esi + 0x30] ; VA=006E81F9
c3_at 0x71dd, 5, mov ecx, strict dword 0x6eb168 ; VA=006E81FC
c3_at 0x71e2, 5, mov edx, strict dword 0x6e9990 ; VA=006E8201
c3_at 0x71e7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8206
c3_at 0x71e9, 2, mov esi, dword [eax] ; VA=006E8208
c3_at 0x71eb, 3, call dword [byte esi + 0x30] ; VA=006E820A
c3_at 0x71ee, 5, mov ecx, strict dword 0x6eb19c ; VA=006E820D
c3_at 0x71f3, 5, mov edx, strict dword 0x6e99d4 ; VA=006E8212
c3_at 0x71f8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8217
c3_at 0x71fa, 2, mov esi, dword [eax] ; VA=006E8219
c3_at 0x71fc, 3, call dword [byte esi + 0x30] ; VA=006E821B
c3_at 0x71ff, 5, mov ecx, strict dword 0x6eb1a8 ; VA=006E821E
c3_at 0x7204, 5, mov edx, strict dword 0x6e9a0c ; VA=006E8223
c3_at 0x7209, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8228
c3_at 0x720b, 2, mov esi, dword [eax] ; VA=006E822A
c3_at 0x720d, 3, call dword [byte esi + 0x30] ; VA=006E822C
c3_at 0x7210, 5, mov ecx, strict dword 0x6eb204 ; VA=006E822F
c3_at 0x7215, 5, mov edx, strict dword 0x6e9a54 ; VA=006E8234
c3_at 0x721a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E8239
c3_at 0x721c, 2, mov esi, dword [eax] ; VA=006E823B
c3_at 0x721e, 3, call dword [byte esi + 0x30] ; VA=006E823D
c3_at 0x7221, 5, mov ecx, strict dword 0x6eb29c ; VA=006E8240
c3_at 0x7226, 5, mov edx, strict dword 0x6e9abc ; VA=006E8245
c3_at 0x722b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E824A
c3_at 0x722d, 2, mov esi, dword [eax] ; VA=006E824C
c3_at 0x722f, 3, call dword [byte esi + 0x30] ; VA=006E824E
c3_at 0x7232, 5, mov ecx, strict dword 0x6eb388 ; VA=006E8251
c3_at 0x7237, 5, mov edx, strict dword 0x6e9b28 ; VA=006E8256
c3_at 0x723c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E825B
c3_at 0x723e, 2, mov esi, dword [eax] ; VA=006E825D
c3_at 0x7240, 3, call dword [byte esi + 0x30] ; VA=006E825F
c3_at 0x7243, 5, mov ecx, strict dword 0x6eb3cc ; VA=006E8262
c3_at 0x7248, 5, mov edx, strict dword 0x6e9b84 ; VA=006E8267
c3_at 0x724d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E826C
c3_at 0x724f, 2, mov esi, dword [eax] ; VA=006E826E
c3_at 0x7251, 3, call dword [byte esi + 0x30] ; VA=006E8270
c3_at 0x7254, 5, mov ecx, strict dword 0x6eb400 ; VA=006E8273
c3_at 0x7259, 5, mov edx, strict dword 0x6e9bc4 ; VA=006E8278
c3_at 0x725e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E827D
c3_at 0x7260, 2, mov esi, dword [eax] ; VA=006E827F
c3_at 0x7262, 3, call dword [byte esi + 0x30] ; VA=006E8281
c3_at 0x7265, 5, mov ecx, strict dword 0x6eb424 ; VA=006E8284
c3_at 0x726a, 5, mov edx, strict dword 0x6e9c04 ; VA=006E8289
c3_at 0x726f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E828E
c3_at 0x7271, 2, mov ebx, dword [eax] ; VA=006E8290
c3_at 0x7273, 3, call dword [byte ebx + 0x30] ; VA=006E8292
c3_at 0x7276, 2, mov al, strict byte 1 ; VA=006E8295
c3_at 0x7278, 1, pop esi ; VA=006E8297
c3_at 0x7279, 1, pop ebx ; VA=006E8298
c3_at 0x727a, 1, ret ; VA=006E8299
    dw C3AlignZero27 ; zero alignment before function ParserCreate(const aparser: String):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[0], VA 006E829C..006E82DA
    dd -1, 53
    db ` function ParserCreate(const aparser: String):Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserClearByHandle(const aparser: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[1], VA 006E82DC..006E831A
    dd -1, 53
    db `procedure ParserClearByHandle(const aparser: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserFree(const aparser: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[2], VA 006E831C..006E8350
    dd -1, 43
    db `procedure ParserFree(const aparser: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[3], VA 006E8350..006E838D
    dd -1, 52
    db `procedure ParserFreeByHandle(const aparser: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserFreeAll (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ParserFreeAll (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[4], VA 006E8390..006E83B0
    dd -1, 23
    db `procedure ParserFreeAll`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[5], VA 006E83B0..006E83DB
    dd -1, 34
    db ` function ParserSelectMap: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSelectUser: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[6], VA 006E83DC..006E8408
    dd -1, 35
    db ` function ParserSelectUser: Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[7], VA 006E8408..006E843D
    dd -1, 44
    db ` function ParserSelectRecordManager: Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserSelectCurrentStateMachine: Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserSelectCurrentStateMachine: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[8], VA 006E8440..006E847B
    dd -1, 50
    db ` function ParserSelectCurrentStateMachine: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSelectGameObject(const gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[9], VA 006E847C..006E84C7
    dd -1, 66
    db ` function ParserSelectGameObject(const gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSelectGroup(const grhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[10], VA 006E84C8..006E850E
    dd -1, 61
    db ` function ParserSelectGroup(const grhandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserSelectPlayer(const plhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[11], VA 006E8510..006E8557
    dd -1, 62
    db ` function ParserSelectPlayer(const plhandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserCreateCurrentStateMachine: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[12], VA 006E8558..006E8593
    dd -1, 50
    db ` function ParserCreateCurrentStateMachine: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserCreateGameObject(const gohandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[13], VA 006E8594..006E85DF
    dd -1, 66
    db ` function ParserCreateGameObject(const gohandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserCreateGroup(const grhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[14], VA 006E85E0..006E8626
    dd -1, 61
    db ` function ParserCreateGroup(const grhandle: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserCreatePlayer(const plhandle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[15], VA 006E8628..006E866F
    dd -1, 62
    db ` function ParserCreatePlayer(const plhandle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ParserFreeCurrentStateMachine (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[16], VA 006E8670..006E86A0
    dd -1, 39
    db `procedure ParserFreeCurrentStateMachine`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[17], VA 006E86A0..006E86E0
    dd -1, 55
    db `procedure ParserFreeGameObject(const gohandle: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[18], VA 006E86E0..006E871B
    dd -1, 50
    db `procedure ParserFreeGroup(const grhandle: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ParserFreePlayer(const plhandle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[19], VA 006E871C..006E8758
    dd -1, 51
    db `procedure ParserFreePlayer(const plhandle: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[20], VA 006E8758..006E87AB
    dd -1, 74
    db ` function ParserSelectStateMachineByHandle(const handle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserCreateStateMachineByHandle(const handle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[21], VA 006E87AC..006E87FF
    dd -1, 74
    db ` function ParserCreateStateMachineByHandle(const handle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ParserFreeStateMachineByHandle(const handle: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[22], VA 006E8800..006E8848
    dd -1, 63
    db `procedure ParserFreeStateMachineByHandle(const handle: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[23], VA 006E8848..006E888B
    dd -1, 58
    db ` function ParserSelectByKey(const aparser: String):Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSelectByHandle(const aparser: Integer):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[24], VA 006E888C..006E88D3
    dd -1, 62
    db ` function ParserSelectByHandle(const aparser: Integer):Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[25], VA 006E88D4..006E8934
    dd -1, 87
    db ` function ParserSelectByHandleByKey(const aparser: Integer; const akey: String):Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[26], VA 006E8934..006E8992
    dd -1, 85
    db ` function ParserSelectByHandleByIndex(const aparser: Integer; index: Integer):Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserCopyFromByKey(const aparser: String):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[27], VA 006E8994..006E89D9
    dd -1, 60
    db ` function ParserCopyFromByKey(const aparser: String):Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserCopyToByKey(const aparser: String):Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserCopyToByKey(const aparser: String):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[28], VA 006E89DC..006E8A1F
    dd -1, 58
    db ` function ParserCopyToByKey(const aparser: String):Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserCopyFromByHandle(const aparser: Integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[29], VA 006E8A20..006E8A69
    dd -1, 64
    db ` function ParserCopyFromByHandle(const aparser: Integer):Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserCopyToByHandle(const aparser: Integer):Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserCopyToByHandle(const aparser: Integer):Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[30], VA 006E8A6C..006E8AB3
    dd -1, 62
    db ` function ParserCopyToByHandle(const aparser: Integer):Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSaveToFile(const afilename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[31], VA 006E8AB4..006E8AF9
    dd -1, 60
    db ` function ParserSaveToFile(const afilename: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserLoadFromFile(const afilename: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserLoadFromFile(const afilename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[32], VA 006E8AFC..006E8B43
    dd -1, 62
    db ` function ParserLoadFromFile(const afilename: String): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserSaveToFileByHandle(const parser: Integer; const filename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[33], VA 006E8B44..006E8BA7
    dd -1, 90
    db ` function ParserSaveToFileByHandle(const parser: Integer; const filename: String): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserLoadFromFileByHandle(const parser: Integer; const filename: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[34], VA 006E8BA8..006E8C0D
    dd -1, 92
    db ` function ParserLoadFromFileByHandle(const parser: Integer; const filename: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetFilesInRoot(const aroot: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetFilesInRoot(const aroot: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[35], VA 006E8C10..006E8C55
    dd -1, 60
    db ` function ParserGetFilesInRoot(const aroot: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetValueByKey(const akey: String; const avalue: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ParserSetValueByKey(const akey: String; const avalue: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[36], VA 006E8C58..006E8CA8
    dd -1, 71
    db `procedure ParserSetValueByKey(const akey: String; const avalue: String)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[37], VA 006E8CA8..006E8CFA
    dd -1, 73
    db `procedure ParserSetWideValueByKey(const akey: String; avaluearg: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[38], VA 006E8CFC..006E8D50
    dd -1, 75
    db `procedure ParserSetIntValueByKey(const akey: String; const avalue: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[39], VA 006E8D50..006E8DA4
    dd -1, 75
    db `procedure ParserSetFloatValueByKey(const akey: String; const avalue: Float)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[40], VA 006E8DA4..006E8DF9
    dd -1, 76
    db `procedure ParserSetBoolValueByKey(const akey: String; const avalue: Boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetValueByIndex(index: Integer; const avalue: String) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure ParserSetValueByIndex(index: Integer; const avalue: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[41], VA 006E8DFC..006E8E4A
    dd -1, 69
    db `procedure ParserSetValueByIndex(index: Integer; const avalue: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[42], VA 006E8E4C..006E8E9C
    dd -1, 71
    db `procedure ParserSetWideValueByIndex(index: Integer; avaluearg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[43], VA 006E8E9C..006E8EEE
    dd -1, 73
    db `procedure ParserSetIntValueByIndex(index: Integer; const avalue: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[44], VA 006E8EF0..006E8F42
    dd -1, 73
    db `procedure ParserSetFloatValueByIndex(index: Integer; const avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[45], VA 006E8F44..006E8F97
    dd -1, 74
    db `procedure ParserSetBoolValueByIndex(index: Integer; const avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[46], VA 006E8F98..006E9002
    dd -1, 97
    db `procedure ParserSetValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: String)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[47], VA 006E9004..006E9070
    dd -1, 99
    db `procedure ParserSetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[48], VA 006E9070..006E90DE
    dd -1, 101
    db `procedure ParserSetIntValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[49], VA 006E90E0..006E914E
    dd -1, 101
    db `procedure ParserSetFloatValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Float)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[50], VA 006E9150..006E91BF
    dd -1, 102
    db `procedure ParserSetBoolValueByKeyByHandle(aparser: Integer; const akey: String; const avalue: Boolean)`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetValueByKey(const akey: String): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[51], VA 006E91C0..006E9202
    dd -1, 57
    db ` function ParserGetValueByKey(const akey: String): String`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[52], VA 006E9204..006E9256
    dd -1, 73
    db `procedure ParserGetWideValueByKey(const akey: String; avaluearg: Integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetIntValueByKey(const akey: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[53], VA 006E9258..006E929E
    dd -1, 61
    db ` function ParserGetIntValueByKey(const akey: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetFloatValueByKey(const akey: String): Float (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[54], VA 006E92A0..006E92E6
    dd -1, 61
    db ` function ParserGetFloatValueByKey(const akey: String): Float`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetBoolValueByKey(const akey: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[55], VA 006E92E8..006E932F
    dd -1, 62
    db ` function ParserGetBoolValueByKey(const akey: String): Boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[56], VA 006E9330..006E938C
    dd -1, 83
    db ` function ParserGetValueByKeyByHandle(aparser: Integer; const akey: String): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[57], VA 006E938C..006E93F8
    dd -1, 99
    db `procedure ParserGetWideValueByKeyByHandle(aparser: Integer; const akey: String; avaluearg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[58], VA 006E93F8..006E9458
    dd -1, 87
    db ` function ParserGetIntValueByKeyByHandle(aparser: Integer; const akey: String): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[59], VA 006E9458..006E94B8
    dd -1, 87
    db ` function ParserGetFloatValueByKeyByHandle(aparser: Integer; const akey: String): Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[60], VA 006E94B8..006E9519
    dd -1, 88
    db ` function ParserGetBoolValueByKeyByHandle(aparser: Integer; const akey: String): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetValueByIndex(index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetValueByIndex(index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[61], VA 006E951C..006E955C
    dd -1, 55
    db ` function ParserGetValueByIndex(index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[62], VA 006E955C..006E95AC
    dd -1, 71
    db `procedure ParserGetWideValueByIndex(index: Integer; avaluearg: Integer)`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[63], VA 006E95AC..006E95F0
    dd -1, 59
    db ` function ParserGetIntValueByIndex(index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[64], VA 006E95F0..006E9634
    dd -1, 59
    db ` function ParserGetFloatValueByIndex(index: Integer): Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[65], VA 006E9634..006E9679
    dd -1, 60
    db ` function ParserGetBoolValueByIndex(index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetValueByIndexByHandle(parser, index: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetValueByIndexByHandle(parser, index: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[66], VA 006E967C..006E96CC
    dd -1, 71
    db ` function ParserGetValueByIndexByHandle(parser, index: Integer): String`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[67], VA 006E96CC..006E972B
    dd -1, 86
    db `procedure ParserGetWideValueByIndexByHandle(parser, index: Integer; ValueArg: Integer)`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[68], VA 006E972C..006E9780
    dd -1, 75
    db ` function ParserGetIntValueByIndexByHandle(parser, index: Integer): Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[69], VA 006E9780..006E97D4
    dd -1, 75
    db ` function ParserGetFloatValueByIndexByHandle(parser, index: Integer): Float`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[70], VA 006E97D4..006E9829
    dd -1, 76
    db ` function ParserGetBoolValueByIndexByHandle(parser, index: Integer): Boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetCountByHandle(handle: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetCountByHandle(handle: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[71], VA 006E982C..006E986F
    dd -1, 58
    db ` function ParserGetCountByHandle(handle: Integer): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetCountByKey(const akey: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[72], VA 006E9870..006E98B3
    dd -1, 58
    db ` function ParserGetCountByKey(const akey: String): Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetCountByIndex(index: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[73], VA 006E98B4..006E98F5
    dd -1, 56
    db ` function ParserGetCountByIndex(index: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetKeyName(aparser: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetKeyName(aparser: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[74], VA 006E98F8..006E9935
    dd -1, 52
    db ` function ParserGetKeyName(aparser: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[75], VA 006E9938..006E9987
    dd -1, 70
    db ` function ParserGetKeyIndex(aparser: Integer; aIndex: Integer): String`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetFullKeyName(aparser: Integer): String (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[76], VA 006E9988..006E99C9
    dd -1, 56
    db ` function ParserGetFullKeyName(aparser: Integer): String`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetActiveParserHandle: Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetActiveParserHandle: Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[77], VA 006E99CC..006E9A03
    dd -1, 46
    db ` function ParserGetActiveParserHandle: Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserGetMaxIntNameOfKey(aparser: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[78], VA 006E9A04..006E9A4A
    dd -1, 61
    db ` function ParserGetMaxIntNameOfKey(aparser: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue: String):Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[79], VA 006E9A4C..006E9AB4
    dd -1, 95
    db ` function ParserFindChildIndexByEqualChildKey(const akey: String; const avalue: String):Integer`
    db 0
; Script API declaration C3ScriptRuntime.RegisterParsers[80], VA 006E9AB4..006E9B1F
    dd -1, 98
    db ` function ParserFindChildIndexByNotEqualChildKey(const akey: String; const avalue: String):Integer`
    db 0
    db C3AlignZero27 ; zero alignment before function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[81], VA 006E9B20..006E9B79
    dd -1, 80
    db ` function ParserAddChildByIndex(aparser: Integer; const achild: String): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetIndexOf(aparser: Integer): Integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserGetIndexOf(aparser: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[82], VA 006E9B7C..006E9BBA
    dd -1, 53
    db ` function ParserGetIndexOf(aparser: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserGetParent(aparser: Integer): Integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[83], VA 006E9BBC..006E9BF9
    dd -1, 52
    db ` function ParserGetParent(aparser: Integer): Integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptRuntime.RegisterParsers[84], VA 006E9BFC..006E9C5D
    dd -1, 88
    db `function ParserIsValueExistsByKeyByHandle(aparser: Integer; const akey: String): Boolean`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006E7CEC before sub_006E9C60
c3_at 0x8c41, 1, push ebp ; VA=006E9C60
c3_at 0x8c42, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9C61
c3_at 0x8c44, 1, push ebx ; VA=006E9C63
c3_at 0x8c45, 3, mov ebx, dword [byte ebp + 8] ; VA=006E9C64
c3_at 0x8c48, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9C67
c3_at 0x8c4a, 2, je short 0x6e9c93 ; VA=006E9C69
c3_at 0x8c4c, 5, call near 0x705944 ; VA=006E9C6B
c3_at 0x8c51, 3, mov eax, dword [byte eax + 0x70] ; VA=006E9C70
c3_at 0x8c54, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006E9C73
c3_at 0x8c56, 5, call near 0x895430 ; VA=006E9C75
c3_at 0x8c5b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9C7A
c3_at 0x8c5d, 5, call near 0x705944 ; VA=006E9C7C
c3_at 0x8c62, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9C81
c3_at 0x8c65, 5, call near 0x705944 ; VA=006E9C84
c3_at 0x8c6a, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9C89
c3_at 0x8c6d, 5, call near 0x895878 ; VA=006E9C8C
c3_at 0x8c72, 2, jmp short 0x6e9c9d ; VA=006E9C91
c3_at 0x8c74, 5, call near 0x705944 ; VA=006E9C93
c3_at 0x8c79, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9C98
c3_at 0x8c7b, 3, mov dword [byte eax + 0x74], edx ; VA=006E9C9A
c3_at 0x8c7e, 5, call near 0x705944 ; VA=006E9C9D
c3_at 0x8c83, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9CA2
c3_at 0x8c86, 1, pop ebx ; VA=006E9CA5
c3_at 0x8c87, 1, pop ebp ; VA=006E9CA6
c3_at 0x8c88, 3, ret 4 ; VA=006E9CA7
opaque 0x8c8b, 0x2e90aa, 0x2
c3_at 0x8c8d, 1, push ebp ; VA=006E9CAC
c3_at 0x8c8e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9CAD
c3_at 0x8c90, 1, push ebx ; VA=006E9CAF
c3_at 0x8c91, 3, mov ebx, dword [byte ebp + 8] ; VA=006E9CB0
c3_at 0x8c94, 5, call near 0x705944 ; VA=006E9CB3
c3_at 0x8c99, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006E9CB8
c3_at 0x8c9b, 5, call near 0x70643c ; VA=006E9CBA
c3_at 0x8ca0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E9CBF
c3_at 0x8ca2, 2, je short 0x6e9cca ; VA=006E9CC1
c3_at 0x8ca4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E9CC3
c3_at 0x8ca6, 5, call near 0x895878 ; VA=006E9CC5
c3_at 0x8cab, 1, pop ebx ; VA=006E9CCA
c3_at 0x8cac, 1, pop ebp ; VA=006E9CCB
c3_at 0x8cad, 3, ret 4 ; VA=006E9CCC
opaque 0x8cb0, 0x2e90cf, 0x1
c3_at 0x8cb1, 1, push ebp ; VA=006E9CD0
c3_at 0x8cb2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9CD1
c3_at 0x8cb4, 1, push ebx ; VA=006E9CD3
c3_at 0x8cb5, 5, call near 0x705944 ; VA=006E9CD4
c3_at 0x8cba, 3, mov eax, dword [byte eax + 0x70] ; VA=006E9CD9
c3_at 0x8cbd, 3, mov edx, dword [byte ebp + 8] ; VA=006E9CDC
c3_at 0x8cc0, 5, call near 0x8959f8 ; VA=006E9CDF
c3_at 0x8cc5, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9CE4
c3_at 0x8cc7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9CE6
c3_at 0x8cc9, 2, je short 0x6e9d05 ; VA=006E9CE8
c3_at 0x8ccb, 5, call near 0x705944 ; VA=006E9CEA
c3_at 0x8cd0, 3, cmp ebx, dword [byte eax + 0x74] ; VA=006E9CEF
c3_at 0x8cd3, 2, jne short 0x6e9cfe ; VA=006E9CF2
c3_at 0x8cd5, 5, call near 0x705944 ; VA=006E9CF4
c3_at 0x8cda, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9CF9
c3_at 0x8cdc, 3, mov dword [byte eax + 0x74], edx ; VA=006E9CFB
c3_at 0x8cdf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E9CFE
c3_at 0x8ce1, 5, call near 0x404574 ; VA=006E9D00
c3_at 0x8ce6, 1, pop ebx ; VA=006E9D05
c3_at 0x8ce7, 1, pop ebp ; VA=006E9D06
c3_at 0x8ce8, 3, ret 4 ; VA=006E9D07
opaque 0x8ceb, 0x2e910a, 0x2
c3_at 0x8ced, 1, push ebp ; VA=006E9D0C
c3_at 0x8cee, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9D0D
c3_at 0x8cf0, 1, push ebx ; VA=006E9D0F
c3_at 0x8cf1, 1, push esi ; VA=006E9D10
c3_at 0x8cf2, 3, mov ebx, dword [byte ebp + 8] ; VA=006E9D11
c3_at 0x8cf5, 5, call near 0x705944 ; VA=006E9D14
c3_at 0x8cfa, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006E9D19
c3_at 0x8cfc, 5, call near 0x70643c ; VA=006E9D1B
c3_at 0x8d01, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006E9D20
c3_at 0x8d03, 2, je short 0x6e9d43 ; VA=006E9D22
c3_at 0x8d05, 5, call near 0x705944 ; VA=006E9D24
c3_at 0x8d0a, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9D29
c3_at 0x8d0d, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006E9D2C
c3_at 0x8d0f, 2, c3rr 0x3b, eax, esi ; cmp eax, esi ; VA=006E9D2E
c3_at 0x8d11, 2, jne short 0x6e9d3c ; VA=006E9D30
c3_at 0x8d13, 5, call near 0x705944 ; VA=006E9D32
c3_at 0x8d18, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9D37
c3_at 0x8d1a, 3, mov dword [byte eax + 0x74], edx ; VA=006E9D39
c3_at 0x8d1d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006E9D3C
c3_at 0x8d1f, 5, call near 0x404574 ; VA=006E9D3E
c3_at 0x8d24, 1, pop esi ; VA=006E9D43
c3_at 0x8d25, 1, pop ebx ; VA=006E9D44
c3_at 0x8d26, 1, pop ebp ; VA=006E9D45
c3_at 0x8d27, 3, ret 4 ; VA=006E9D46
opaque 0x8d2a, 0x2e9149, 0x3
c3_at 0x8d2d, 5, call near 0x705944 ; VA=006E9D4C
c3_at 0x8d32, 3, mov eax, dword [byte eax + 0x70] ; VA=006E9D51
c3_at 0x8d35, 5, call near 0x895878 ; VA=006E9D54
c3_at 0x8d3a, 5, call near 0x705944 ; VA=006E9D59
c3_at 0x8d3f, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9D5E
c3_at 0x8d41, 3, mov dword [byte eax + 0x74], edx ; VA=006E9D60
c3_at 0x8d44, 1, ret ; VA=006E9D63
c3_at 0x8d45, 1, push ebx ; VA=006E9D64
c3_at 0x8d46, 5, call near 0x705944 ; VA=006E9D65
c3_at 0x8d4b, 3, mov eax, dword [byte eax + 0x4c] ; VA=006E9D6A
c3_at 0x8d4e, 3, mov eax, dword [byte eax + 0x5c] ; VA=006E9D6D
c3_at 0x8d51, 6, mov ebx, dword [dword eax + 0x88] ; VA=006E9D70
c3_at 0x8d57, 5, call near 0x705944 ; VA=006E9D76
c3_at 0x8d5c, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9D7B
c3_at 0x8d5f, 5, call near 0x705944 ; VA=006E9D7E
c3_at 0x8d64, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9D83
c3_at 0x8d67, 1, pop ebx ; VA=006E9D86
c3_at 0x8d68, 1, ret ; VA=006E9D87
c3_at 0x8d69, 1, push ebx ; VA=006E9D88
c3_at 0x8d6a, 5, call near 0x705944 ; VA=006E9D89
c3_at 0x8d6f, 3, mov eax, dword [byte eax + 0x4c] ; VA=006E9D8E
c3_at 0x8d72, 6, mov eax, dword [dword eax + 0x190] ; VA=006E9D91
c3_at 0x8d78, 3, mov ebx, dword [byte eax + 0x20] ; VA=006E9D97
c3_at 0x8d7b, 5, call near 0x705944 ; VA=006E9D9A
c3_at 0x8d80, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9D9F
c3_at 0x8d83, 5, call near 0x705944 ; VA=006E9DA2
c3_at 0x8d88, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9DA7
c3_at 0x8d8b, 1, pop ebx ; VA=006E9DAA
c3_at 0x8d8c, 1, ret ; VA=006E9DAB
c3_at 0x8d8d, 1, push ebx ; VA=006E9DAC
c3_at 0x8d8e, 5, call near 0x705944 ; VA=006E9DAD
c3_at 0x8d93, 3, mov eax, dword [byte eax + 0x4c] ; VA=006E9DB2
c3_at 0x8d96, 3, mov eax, dword [byte eax + 0x6c] ; VA=006E9DB5
c3_at 0x8d99, 6, mov ebx, dword [dword eax + 0x134] ; VA=006E9DB8
c3_at 0x8d9f, 5, call near 0x705944 ; VA=006E9DBE
c3_at 0x8da4, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9DC3
c3_at 0x8da7, 5, call near 0x705944 ; VA=006E9DC6
c3_at 0x8dac, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9DCB
c3_at 0x8daf, 1, pop ebx ; VA=006E9DCE
c3_at 0x8db0, 1, ret ; VA=006E9DCF
c3_at 0x8db1, 1, push ebx ; VA=006E9DD0
c3_at 0x8db2, 5, call near 0x705944 ; VA=006E9DD1
c3_at 0x8db7, 3, mov eax, dword [byte eax + 0x50] ; VA=006E9DD6
c3_at 0x8dba, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9DD9
c3_at 0x8dbd, 3, mov ebx, dword [byte eax + 8] ; VA=006E9DDC
c3_at 0x8dc0, 5, call near 0x705944 ; VA=006E9DDF
c3_at 0x8dc5, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9DE4
c3_at 0x8dc8, 5, call near 0x705944 ; VA=006E9DE7
c3_at 0x8dcd, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9DEC
c3_at 0x8dd0, 1, pop ebx ; VA=006E9DEF
c3_at 0x8dd1, 1, ret ; VA=006E9DF0
    D7_linker_align 3
c3_at 0x8dd5, 1, push ebp ; VA=006E9DF4
c3_at 0x8dd6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9DF5
c3_at 0x8dd8, 1, push ebx ; VA=006E9DF7
c3_at 0x8dd9, 5, call near 0x705944 ; VA=006E9DF8
c3_at 0x8dde, 3, mov edx, dword [byte ebp + 8] ; VA=006E9DFD
c3_at 0x8de1, 5, call near 0x706090 ; VA=006E9E00
c3_at 0x8de6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9E05
c3_at 0x8de8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9E07
c3_at 0x8dea, 2, je short 0x6e9e22 ; VA=006E9E09
c3_at 0x8dec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E9E0B
c3_at 0x8dee, 5, call near 0x7c32ec ; VA=006E9E0D
c3_at 0x8df3, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9E12
c3_at 0x8df6, 3, mov ebx, dword [byte eax + 8] ; VA=006E9E15
c3_at 0x8df9, 5, call near 0x705944 ; VA=006E9E18
c3_at 0x8dfe, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9E1D
c3_at 0x8e01, 2, jmp short 0x6e9e2c ; VA=006E9E20
c3_at 0x8e03, 5, call near 0x705944 ; VA=006E9E22
c3_at 0x8e08, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9E27
c3_at 0x8e0a, 3, mov dword [byte eax + 0x74], edx ; VA=006E9E29
c3_at 0x8e0d, 5, call near 0x705944 ; VA=006E9E2C
c3_at 0x8e12, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9E31
c3_at 0x8e15, 1, pop ebx ; VA=006E9E34
c3_at 0x8e16, 1, pop ebp ; VA=006E9E35
c3_at 0x8e17, 3, ret 4 ; VA=006E9E36
    D7_linker_align 3
c3_at 0x8e1d, 1, push ebp ; VA=006E9E3C
c3_at 0x8e1e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9E3D
c3_at 0x8e20, 1, push ebx ; VA=006E9E3F
c3_at 0x8e21, 5, call near 0x705944 ; VA=006E9E40
c3_at 0x8e26, 3, mov edx, dword [byte ebp + 8] ; VA=006E9E45
c3_at 0x8e29, 5, call near 0x7060d8 ; VA=006E9E48
c3_at 0x8e2e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9E4D
c3_at 0x8e30, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9E4F
c3_at 0x8e32, 2, je short 0x6e9e66 ; VA=006E9E51
c3_at 0x8e34, 5, call near 0x705944 ; VA=006E9E53
c3_at 0x8e39, 3, mov edx, dword [byte ebx + 0x18] ; VA=006E9E58
c3_at 0x8e3c, 3, mov edx, dword [byte edx + 0x18] ; VA=006E9E5B
c3_at 0x8e3f, 3, mov edx, dword [byte edx + 8] ; VA=006E9E5E
c3_at 0x8e42, 3, mov dword [byte eax + 0x74], edx ; VA=006E9E61
c3_at 0x8e45, 2, jmp short 0x6e9e70 ; VA=006E9E64
c3_at 0x8e47, 5, call near 0x705944 ; VA=006E9E66
c3_at 0x8e4c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9E6B
c3_at 0x8e4e, 3, mov dword [byte eax + 0x74], edx ; VA=006E9E6D
c3_at 0x8e51, 5, call near 0x705944 ; VA=006E9E70
c3_at 0x8e56, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9E75
c3_at 0x8e59, 1, pop ebx ; VA=006E9E78
c3_at 0x8e5a, 1, pop ebp ; VA=006E9E79
c3_at 0x8e5b, 3, ret 4 ; VA=006E9E7A
    D7_linker_align 3
c3_at 0x8e61, 1, push ebp ; VA=006E9E80
c3_at 0x8e62, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9E81
c3_at 0x8e64, 1, push ebx ; VA=006E9E83
c3_at 0x8e65, 5, call near 0x705944 ; VA=006E9E84
c3_at 0x8e6a, 3, mov edx, dword [byte ebp + 8] ; VA=006E9E89
c3_at 0x8e6d, 5, call near 0x706180 ; VA=006E9E8C
c3_at 0x8e72, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9E91
c3_at 0x8e74, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9E93
c3_at 0x8e76, 2, je short 0x6e9eaa ; VA=006E9E95
c3_at 0x8e78, 5, call near 0x705944 ; VA=006E9E97
c3_at 0x8e7d, 3, mov edx, dword [byte ebx + 0x24] ; VA=006E9E9C
c3_at 0x8e80, 3, mov edx, dword [byte edx + 0x18] ; VA=006E9E9F
c3_at 0x8e83, 3, mov edx, dword [byte edx + 8] ; VA=006E9EA2
c3_at 0x8e86, 3, mov dword [byte eax + 0x74], edx ; VA=006E9EA5
c3_at 0x8e89, 2, jmp short 0x6e9eb4 ; VA=006E9EA8
c3_at 0x8e8b, 5, call near 0x705944 ; VA=006E9EAA
c3_at 0x8e90, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9EAF
c3_at 0x8e92, 3, mov dword [byte eax + 0x74], edx ; VA=006E9EB1
c3_at 0x8e95, 5, call near 0x705944 ; VA=006E9EB4
c3_at 0x8e9a, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9EB9
c3_at 0x8e9d, 1, pop ebx ; VA=006E9EBC
c3_at 0x8e9e, 1, pop ebp ; VA=006E9EBD
c3_at 0x8e9f, 3, ret 4 ; VA=006E9EBE
    D7_linker_align 3
c3_at 0x8ea5, 1, push ebx ; VA=006E9EC4
c3_at 0x8ea6, 5, call near 0x705944 ; VA=006E9EC5
c3_at 0x8eab, 3, mov eax, dword [byte eax + 0x50] ; VA=006E9ECA
c3_at 0x8eae, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9ECD
c3_at 0x8eb1, 5, call near 0x866120 ; VA=006E9ED0
c3_at 0x8eb6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9ED5
c3_at 0x8eb8, 5, call near 0x705944 ; VA=006E9ED7
c3_at 0x8ebd, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9EDC
c3_at 0x8ec0, 5, call near 0x705944 ; VA=006E9EDF
c3_at 0x8ec5, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9EE4
c3_at 0x8ec8, 1, pop ebx ; VA=006E9EE7
c3_at 0x8ec9, 1, ret ; VA=006E9EE8
    D7_linker_align 3
c3_at 0x8ecd, 1, push ebp ; VA=006E9EEC
c3_at 0x8ece, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9EED
c3_at 0x8ed0, 1, push ebx ; VA=006E9EEF
c3_at 0x8ed1, 5, call near 0x705944 ; VA=006E9EF0
c3_at 0x8ed6, 3, mov edx, dword [byte ebp + 8] ; VA=006E9EF5
c3_at 0x8ed9, 5, call near 0x706090 ; VA=006E9EF8
c3_at 0x8ede, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9EFD
c3_at 0x8ee0, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9EFF
c3_at 0x8ee2, 2, je short 0x6e9f1e ; VA=006E9F01
c3_at 0x8ee4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E9F03
c3_at 0x8ee6, 5, call near 0x7c32ec ; VA=006E9F05
c3_at 0x8eeb, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9F0A
c3_at 0x8eee, 5, call near 0x866120 ; VA=006E9F0D
c3_at 0x8ef3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9F12
c3_at 0x8ef5, 5, call near 0x705944 ; VA=006E9F14
c3_at 0x8efa, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9F19
c3_at 0x8efd, 2, jmp short 0x6e9f28 ; VA=006E9F1C
c3_at 0x8eff, 5, call near 0x705944 ; VA=006E9F1E
c3_at 0x8f04, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9F23
c3_at 0x8f06, 3, mov dword [byte eax + 0x74], edx ; VA=006E9F25
c3_at 0x8f09, 5, call near 0x705944 ; VA=006E9F28
c3_at 0x8f0e, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9F2D
c3_at 0x8f11, 1, pop ebx ; VA=006E9F30
c3_at 0x8f12, 1, pop ebp ; VA=006E9F31
c3_at 0x8f13, 3, ret 4 ; VA=006E9F32
    D7_linker_align 3
c3_at 0x8f19, 1, push ebp ; VA=006E9F38
c3_at 0x8f1a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9F39
c3_at 0x8f1c, 1, push ebx ; VA=006E9F3B
c3_at 0x8f1d, 5, call near 0x705944 ; VA=006E9F3C
c3_at 0x8f22, 3, mov edx, dword [byte ebp + 8] ; VA=006E9F41
c3_at 0x8f25, 5, call near 0x7060d8 ; VA=006E9F44
c3_at 0x8f2a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9F49
c3_at 0x8f2c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9F4B
c3_at 0x8f2e, 2, je short 0x6e9f73 ; VA=006E9F4D
c3_at 0x8f30, 3, mov eax, dword [byte ebx + 0x18] ; VA=006E9F4F
c3_at 0x8f33, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9F52
c3_at 0x8f36, 5, call near 0x866120 ; VA=006E9F55
c3_at 0x8f3b, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9F5A
c3_at 0x8f3d, 5, call near 0x705944 ; VA=006E9F5C
c3_at 0x8f42, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9F61
c3_at 0x8f45, 5, call near 0x705944 ; VA=006E9F64
c3_at 0x8f4a, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9F69
c3_at 0x8f4d, 5, call near 0x895878 ; VA=006E9F6C
c3_at 0x8f52, 2, jmp short 0x6e9f7d ; VA=006E9F71
c3_at 0x8f54, 5, call near 0x705944 ; VA=006E9F73
c3_at 0x8f59, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9F78
c3_at 0x8f5b, 3, mov dword [byte eax + 0x74], edx ; VA=006E9F7A
c3_at 0x8f5e, 5, call near 0x705944 ; VA=006E9F7D
c3_at 0x8f63, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9F82
c3_at 0x8f66, 1, pop ebx ; VA=006E9F85
c3_at 0x8f67, 1, pop ebp ; VA=006E9F86
c3_at 0x8f68, 3, ret 4 ; VA=006E9F87
    D7_linker_align 2
c3_at 0x8f6d, 1, push ebp ; VA=006E9F8C
c3_at 0x8f6e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9F8D
c3_at 0x8f70, 1, push ebx ; VA=006E9F8F
c3_at 0x8f71, 5, call near 0x705944 ; VA=006E9F90
c3_at 0x8f76, 3, mov edx, dword [byte ebp + 8] ; VA=006E9F95
c3_at 0x8f79, 5, call near 0x706180 ; VA=006E9F98
c3_at 0x8f7e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9F9D
c3_at 0x8f80, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9F9F
c3_at 0x8f82, 2, je short 0x6e9fba ; VA=006E9FA1
c3_at 0x8f84, 3, mov eax, dword [byte ebx + 0x24] ; VA=006E9FA3
c3_at 0x8f87, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9FA6
c3_at 0x8f8a, 5, call near 0x866120 ; VA=006E9FA9
c3_at 0x8f8f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9FAE
c3_at 0x8f91, 5, call near 0x705944 ; VA=006E9FB0
c3_at 0x8f96, 3, mov dword [byte eax + 0x74], ebx ; VA=006E9FB5
c3_at 0x8f99, 2, jmp short 0x6e9fc4 ; VA=006E9FB8
c3_at 0x8f9b, 5, call near 0x705944 ; VA=006E9FBA
c3_at 0x8fa0, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006E9FBF
c3_at 0x8fa2, 3, mov dword [byte eax + 0x74], edx ; VA=006E9FC1
c3_at 0x8fa5, 5, call near 0x705944 ; VA=006E9FC4
c3_at 0x8faa, 3, mov eax, dword [byte eax + 0x74] ; VA=006E9FC9
c3_at 0x8fad, 1, pop ebx ; VA=006E9FCC
c3_at 0x8fae, 1, pop ebp ; VA=006E9FCD
c3_at 0x8faf, 3, ret 4 ; VA=006E9FCE
    D7_linker_align 3
c3_at 0x8fb5, 5, call near 0x705944 ; VA=006E9FD4
c3_at 0x8fba, 3, mov eax, dword [byte eax + 0x50] ; VA=006E9FD9
c3_at 0x8fbd, 3, mov eax, dword [byte eax + 0x18] ; VA=006E9FDC
c3_at 0x8fc0, 5, call near 0x866140 ; VA=006E9FDF
c3_at 0x8fc5, 1, ret ; VA=006E9FE4
    D7_linker_align 3
c3_at 0x8fc9, 1, push ebp ; VA=006E9FE8
c3_at 0x8fca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006E9FE9
c3_at 0x8fcc, 1, push ebx ; VA=006E9FEB
c3_at 0x8fcd, 5, call near 0x705944 ; VA=006E9FEC
c3_at 0x8fd2, 3, mov edx, dword [byte ebp + 8] ; VA=006E9FF1
c3_at 0x8fd5, 5, call near 0x706090 ; VA=006E9FF4
c3_at 0x8fda, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006E9FF9
c3_at 0x8fdc, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006E9FFB
c3_at 0x8fde, 2, je short 0x6ea00e ; VA=006E9FFD
c3_at 0x8fe0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006E9FFF
c3_at 0x8fe2, 5, call near 0x7c32ec ; VA=006EA001
c3_at 0x8fe7, 3, mov eax, dword [byte eax + 0x18] ; VA=006EA006
c3_at 0x8fea, 5, call near 0x866140 ; VA=006EA009
c3_at 0x8fef, 1, pop ebx ; VA=006EA00E
c3_at 0x8ff0, 1, pop ebp ; VA=006EA00F
c3_at 0x8ff1, 3, ret 4 ; VA=006EA010
    D7_linker_align 1
c3_at 0x8ff5, 1, push ebp ; VA=006EA014
c3_at 0x8ff6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA015
c3_at 0x8ff8, 5, call near 0x705944 ; VA=006EA017
c3_at 0x8ffd, 3, mov edx, dword [byte ebp + 8] ; VA=006EA01C
c3_at 0x9000, 5, call near 0x7060d8 ; VA=006EA01F
c3_at 0x9005, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA024
c3_at 0x9007, 2, je short 0x6ea033 ; VA=006EA026
c3_at 0x9009, 3, mov eax, dword [byte eax + 0x18] ; VA=006EA028
c3_at 0x900c, 3, mov eax, dword [byte eax + 0x18] ; VA=006EA02B
c3_at 0x900f, 5, call near 0x866140 ; VA=006EA02E
c3_at 0x9014, 1, pop ebp ; VA=006EA033
c3_at 0x9015, 3, ret 4 ; VA=006EA034
    D7_linker_align 1
c3_at 0x9019, 1, push ebp ; VA=006EA038
c3_at 0x901a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA039
c3_at 0x901c, 5, call near 0x705944 ; VA=006EA03B
c3_at 0x9021, 3, mov edx, dword [byte ebp + 8] ; VA=006EA040
c3_at 0x9024, 5, call near 0x706180 ; VA=006EA043
c3_at 0x9029, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA048
c3_at 0x902b, 2, je short 0x6ea057 ; VA=006EA04A
c3_at 0x902d, 3, mov eax, dword [byte eax + 0x24] ; VA=006EA04C
c3_at 0x9030, 3, mov eax, dword [byte eax + 0x18] ; VA=006EA04F
c3_at 0x9033, 5, call near 0x866140 ; VA=006EA052
c3_at 0x9038, 1, pop ebp ; VA=006EA057
c3_at 0x9039, 3, ret 4 ; VA=006EA058
    D7_linker_align 1
c3_at 0x903d, 1, push ebp ; VA=006EA05C
c3_at 0x903e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA05D
c3_at 0x9040, 1, push ebx ; VA=006EA05F
c3_at 0x9041, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA060
c3_at 0x9044, 5, call near 0x705944 ; VA=006EA063
c3_at 0x9049, 3, mov edx, dword [byte ebx + 0x18] ; VA=006EA068
c3_at 0x904c, 3, mov edx, dword [byte edx + 8] ; VA=006EA06B
c3_at 0x904f, 3, mov dword [byte eax + 0x74], edx ; VA=006EA06E
c3_at 0x9052, 5, call near 0x705944 ; VA=006EA071
c3_at 0x9057, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA076
c3_at 0x905a, 1, pop ebx ; VA=006EA079
c3_at 0x905b, 1, pop ebp ; VA=006EA07A
c3_at 0x905c, 3, ret 4 ; VA=006EA07B
    D7_linker_align 2
c3_at 0x9061, 1, push ebp ; VA=006EA080
c3_at 0x9062, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA081
c3_at 0x9064, 1, push ebx ; VA=006EA083
c3_at 0x9065, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA084
c3_at 0x9068, 3, mov eax, dword [byte ebx + 0x18] ; VA=006EA087
c3_at 0x906b, 5, call near 0x866120 ; VA=006EA08A
c3_at 0x9070, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA08F
c3_at 0x9072, 5, call near 0x705944 ; VA=006EA091
c3_at 0x9077, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA096
c3_at 0x907a, 5, call near 0x705944 ; VA=006EA099
c3_at 0x907f, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA09E
c3_at 0x9082, 1, pop ebx ; VA=006EA0A1
c3_at 0x9083, 1, pop ebp ; VA=006EA0A2
c3_at 0x9084, 3, ret 4 ; VA=006EA0A3
    D7_linker_align 2
c3_at 0x9089, 1, push ebp ; VA=006EA0A8
c3_at 0x908a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA0A9
c3_at 0x908c, 3, mov eax, dword [byte ebp + 8] ; VA=006EA0AB
c3_at 0x908f, 3, mov eax, dword [byte eax + 0x18] ; VA=006EA0AE
c3_at 0x9092, 5, call near 0x866140 ; VA=006EA0B1
c3_at 0x9097, 1, pop ebp ; VA=006EA0B6
c3_at 0x9098, 3, ret 4 ; VA=006EA0B7
    D7_linker_align 2
c3_at 0x909d, 1, push ebp ; VA=006EA0BC
c3_at 0x909e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA0BD
c3_at 0x90a0, 1, push ebx ; VA=006EA0BF
c3_at 0x90a1, 5, call near 0x705944 ; VA=006EA0C0
c3_at 0x90a6, 3, mov eax, dword [byte eax + 0x70] ; VA=006EA0C5
c3_at 0x90a9, 3, mov edx, dword [byte ebp + 8] ; VA=006EA0C8
c3_at 0x90ac, 5, call near 0x8959f8 ; VA=006EA0CB
c3_at 0x90b1, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA0D0
c3_at 0x90b3, 5, call near 0x705944 ; VA=006EA0D2
c3_at 0x90b8, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA0D7
c3_at 0x90bb, 5, call near 0x705944 ; VA=006EA0DA
c3_at 0x90c0, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA0DF
c3_at 0x90c3, 1, pop ebx ; VA=006EA0E2
c3_at 0x90c4, 1, pop ebp ; VA=006EA0E3
c3_at 0x90c5, 3, ret 4 ; VA=006EA0E4
    D7_linker_align 1
c3_at 0x90c9, 1, push ebp ; VA=006EA0E8
c3_at 0x90ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA0E9
c3_at 0x90cc, 1, push ebx ; VA=006EA0EB
c3_at 0x90cd, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA0EC
c3_at 0x90d0, 5, call near 0x705944 ; VA=006EA0EF
c3_at 0x90d5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA0F4
c3_at 0x90d7, 5, call near 0x70643c ; VA=006EA0F6
c3_at 0x90dc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA0FB
c3_at 0x90de, 2, je short 0x6ea109 ; VA=006EA0FD
c3_at 0x90e0, 5, call near 0x705944 ; VA=006EA0FF
c3_at 0x90e5, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA104
c3_at 0x90e8, 2, jmp short 0x6ea113 ; VA=006EA107
c3_at 0x90ea, 5, call near 0x705944 ; VA=006EA109
c3_at 0x90ef, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA10E
c3_at 0x90f1, 3, mov dword [byte eax + 0x74], edx ; VA=006EA110
c3_at 0x90f4, 5, call near 0x705944 ; VA=006EA113
c3_at 0x90f9, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA118
c3_at 0x90fc, 1, pop ebx ; VA=006EA11B
c3_at 0x90fd, 1, pop ebp ; VA=006EA11C
c3_at 0x90fe, 3, ret 4 ; VA=006EA11D
c3_at 0x9101, 1, push ebp ; VA=006EA120
c3_at 0x9102, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA121
c3_at 0x9104, 1, push ebx ; VA=006EA123
c3_at 0x9105, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA124
c3_at 0x9108, 5, call near 0x705944 ; VA=006EA127
c3_at 0x910d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA12C
c3_at 0x910f, 5, call near 0x70643c ; VA=006EA12E
c3_at 0x9114, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA133
c3_at 0x9116, 2, je short 0x6ea15b ; VA=006EA135
c3_at 0x9118, 5, call near 0x705944 ; VA=006EA137
c3_at 0x911d, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA13C
c3_at 0x9120, 5, call near 0x705944 ; VA=006EA13F
c3_at 0x9125, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA144
c3_at 0x9128, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA147
c3_at 0x912b, 5, call near 0x8959f8 ; VA=006EA14A
c3_at 0x9130, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA14F
c3_at 0x9132, 5, call near 0x705944 ; VA=006EA151
c3_at 0x9137, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA156
c3_at 0x913a, 2, jmp short 0x6ea165 ; VA=006EA159
c3_at 0x913c, 5, call near 0x705944 ; VA=006EA15B
c3_at 0x9141, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA160
c3_at 0x9143, 3, mov dword [byte eax + 0x74], edx ; VA=006EA162
c3_at 0x9146, 5, call near 0x705944 ; VA=006EA165
c3_at 0x914b, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA16A
c3_at 0x914e, 1, pop ebx ; VA=006EA16D
c3_at 0x914f, 1, pop ebp ; VA=006EA16E
c3_at 0x9150, 3, ret 8 ; VA=006EA16F
    D7_linker_align 2
c3_at 0x9155, 1, push ebp ; VA=006EA174
c3_at 0x9156, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA175
c3_at 0x9158, 1, push ebx ; VA=006EA177
c3_at 0x9159, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA178
c3_at 0x915c, 5, call near 0x705944 ; VA=006EA17B
c3_at 0x9161, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA180
c3_at 0x9163, 5, call near 0x70643c ; VA=006EA182
c3_at 0x9168, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA187
c3_at 0x916a, 2, je short 0x6ea1e3 ; VA=006EA189
c3_at 0x916c, 5, call near 0x705944 ; VA=006EA18B
c3_at 0x9171, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA190
c3_at 0x9174, 5, call near 0x705944 ; VA=006EA193
c3_at 0x9179, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA198
c3_at 0x917c, 5, call near 0x8959b0 ; VA=006EA19B
c3_at 0x9181, 1, cdq ; VA=006EA1A0
c3_at 0x9182, 1, push edx ; VA=006EA1A1
c3_at 0x9183, 1, push eax ; VA=006EA1A2
c3_at 0x9184, 3, mov eax, dword [byte ebp + 0xc] ; VA=006EA1A3
c3_at 0x9187, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA1A6
c3_at 0x9189, 4, cmp edx, dword [byte esp + 4] ; VA=006EA1A8
c3_at 0x918d, 2, jne short 0x6ea1b7 ; VA=006EA1AC
c3_at 0x918f, 3, cmp eax, dword [esp] ; VA=006EA1AE
c3_at 0x9192, 1, pop edx ; VA=006EA1B1
c3_at 0x9193, 1, pop eax ; VA=006EA1B2
c3_at 0x9194, 2, jae short 0x6ea1d7 ; VA=006EA1B3
c3_at 0x9196, 2, jmp short 0x6ea1bb ; VA=006EA1B5
c3_at 0x9198, 1, pop edx ; VA=006EA1B7
c3_at 0x9199, 1, pop eax ; VA=006EA1B8
c3_at 0x919a, 2, jge short 0x6ea1d7 ; VA=006EA1B9
c3_at 0x919c, 5, call near 0x705944 ; VA=006EA1BB
c3_at 0x91a1, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA1C0
c3_at 0x91a4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA1C3
c3_at 0x91a7, 5, call near 0x895d5c ; VA=006EA1C6
c3_at 0x91ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA1CB
c3_at 0x91ae, 5, call near 0x705944 ; VA=006EA1CD
c3_at 0x91b3, 3, mov dword [byte eax + 0x74], ebx ; VA=006EA1D2
c3_at 0x91b6, 2, jmp short 0x6ea1ed ; VA=006EA1D5
c3_at 0x91b8, 5, call near 0x705944 ; VA=006EA1D7
c3_at 0x91bd, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA1DC
c3_at 0x91bf, 3, mov dword [byte eax + 0x74], edx ; VA=006EA1DE
c3_at 0x91c2, 2, jmp short 0x6ea1ed ; VA=006EA1E1
c3_at 0x91c4, 5, call near 0x705944 ; VA=006EA1E3
c3_at 0x91c9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA1E8
c3_at 0x91cb, 3, mov dword [byte eax + 0x74], edx ; VA=006EA1EA
c3_at 0x91ce, 5, call near 0x705944 ; VA=006EA1ED
c3_at 0x91d3, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA1F2
c3_at 0x91d6, 1, pop ebx ; VA=006EA1F5
c3_at 0x91d7, 1, pop ebp ; VA=006EA1F6
c3_at 0x91d8, 3, ret 8 ; VA=006EA1F7
    D7_linker_align 2
c3_at 0x91dd, 1, push ebp ; VA=006EA1FC
c3_at 0x91de, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA1FD
c3_at 0x91e0, 1, push ebx ; VA=006EA1FF
c3_at 0x91e1, 1, push esi ; VA=006EA200
c3_at 0x91e2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA201
c3_at 0x91e4, 5, call near 0x705944 ; VA=006EA203
c3_at 0x91e9, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA208
c3_at 0x91ed, 2, je short 0x6ea244 ; VA=006EA20C
c3_at 0x91ef, 5, call near 0x705944 ; VA=006EA20E
c3_at 0x91f4, 3, mov eax, dword [byte eax + 0x70] ; VA=006EA213
c3_at 0x91f7, 3, mov edx, dword [byte ebp + 8] ; VA=006EA216
c3_at 0x91fa, 5, call near 0x8959f8 ; VA=006EA219
c3_at 0x91ff, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EA21E
c3_at 0x9201, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EA220
c3_at 0x9203, 2, je short 0x6ea244 ; VA=006EA222
c3_at 0x9205, 5, call near 0x705944 ; VA=006EA224
c3_at 0x920a, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA229
c3_at 0x920d, 5, call near 0x895878 ; VA=006EA22C
c3_at 0x9212, 5, call near 0x705944 ; VA=006EA231
c3_at 0x9217, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA236
c3_at 0x921a, 2, mov cl, strict byte 1 ; VA=006EA239
c3_at 0x921c, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EA23B
c3_at 0x921e, 5, call near 0x898270 ; VA=006EA23D
c3_at 0x9223, 2, mov bl, strict byte 1 ; VA=006EA242
c3_at 0x9225, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA244
c3_at 0x9227, 1, pop esi ; VA=006EA246
c3_at 0x9228, 1, pop ebx ; VA=006EA247
c3_at 0x9229, 1, pop ebp ; VA=006EA248
c3_at 0x922a, 3, ret 4 ; VA=006EA249
c3_at 0x922d, 1, push ebp ; VA=006EA24C
c3_at 0x922e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA24D
c3_at 0x9230, 1, push ebx ; VA=006EA24F
c3_at 0x9231, 1, push esi ; VA=006EA250
c3_at 0x9232, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA251
c3_at 0x9234, 5, call near 0x705944 ; VA=006EA253
c3_at 0x9239, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA258
c3_at 0x923d, 2, je short 0x6ea28e ; VA=006EA25C
c3_at 0x923f, 5, call near 0x705944 ; VA=006EA25E
c3_at 0x9244, 3, mov eax, dword [byte eax + 0x70] ; VA=006EA263
c3_at 0x9247, 3, mov edx, dword [byte ebp + 8] ; VA=006EA266
c3_at 0x924a, 5, call near 0x8959f8 ; VA=006EA269
c3_at 0x924f, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EA26E
c3_at 0x9251, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EA270
c3_at 0x9253, 2, je short 0x6ea28e ; VA=006EA272
c3_at 0x9255, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA274
c3_at 0x9257, 5, call near 0x895878 ; VA=006EA276
c3_at 0x925c, 5, call near 0x705944 ; VA=006EA27B
c3_at 0x9261, 3, mov edx, dword [byte eax + 0x74] ; VA=006EA280
c3_at 0x9264, 2, mov cl, strict byte 1 ; VA=006EA283
c3_at 0x9266, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA285
c3_at 0x9268, 5, call near 0x898270 ; VA=006EA287
c3_at 0x926d, 2, mov bl, strict byte 1 ; VA=006EA28C
c3_at 0x926f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA28E
c3_at 0x9271, 1, pop esi ; VA=006EA290
c3_at 0x9272, 1, pop ebx ; VA=006EA291
c3_at 0x9273, 1, pop ebp ; VA=006EA292
c3_at 0x9274, 3, ret 4 ; VA=006EA293
    D7_linker_align 2
c3_at 0x9279, 1, push ebp ; VA=006EA298
c3_at 0x927a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA299
c3_at 0x927c, 1, push ebx ; VA=006EA29B
c3_at 0x927d, 1, push esi ; VA=006EA29C
c3_at 0x927e, 3, mov esi, dword [byte ebp + 8] ; VA=006EA29D
c3_at 0x9281, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA2A0
c3_at 0x9283, 5, call near 0x705944 ; VA=006EA2A2
c3_at 0x9288, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA2A7
c3_at 0x928c, 2, je short 0x6ea2dd ; VA=006EA2AB
c3_at 0x928e, 5, call near 0x705944 ; VA=006EA2AD
c3_at 0x9293, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EA2B2
c3_at 0x9295, 5, call near 0x70643c ; VA=006EA2B4
c3_at 0x929a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA2B9
c3_at 0x929c, 2, je short 0x6ea2dd ; VA=006EA2BB
c3_at 0x929e, 5, call near 0x705944 ; VA=006EA2BD
c3_at 0x92a3, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA2C2
c3_at 0x92a6, 5, call near 0x895878 ; VA=006EA2C5
c3_at 0x92ab, 5, call near 0x705944 ; VA=006EA2CA
c3_at 0x92b0, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA2CF
c3_at 0x92b3, 2, mov cl, strict byte 1 ; VA=006EA2D2
c3_at 0x92b5, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EA2D4
c3_at 0x92b7, 5, call near 0x898270 ; VA=006EA2D6
c3_at 0x92bc, 2, mov bl, strict byte 1 ; VA=006EA2DB
c3_at 0x92be, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA2DD
c3_at 0x92c0, 1, pop esi ; VA=006EA2DF
c3_at 0x92c1, 1, pop ebx ; VA=006EA2E0
c3_at 0x92c2, 1, pop ebp ; VA=006EA2E1
c3_at 0x92c3, 3, ret 4 ; VA=006EA2E2
    D7_linker_align 3
c3_at 0x92c9, 1, push ebp ; VA=006EA2E8
c3_at 0x92ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA2E9
c3_at 0x92cc, 1, push ebx ; VA=006EA2EB
c3_at 0x92cd, 1, push esi ; VA=006EA2EC
c3_at 0x92ce, 3, mov esi, dword [byte ebp + 8] ; VA=006EA2ED
c3_at 0x92d1, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA2F0
c3_at 0x92d3, 5, call near 0x705944 ; VA=006EA2F2
c3_at 0x92d8, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA2F7
c3_at 0x92dc, 2, je short 0x6ea329 ; VA=006EA2FB
c3_at 0x92de, 5, call near 0x705944 ; VA=006EA2FD
c3_at 0x92e3, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EA302
c3_at 0x92e5, 5, call near 0x70643c ; VA=006EA304
c3_at 0x92ea, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA309
c3_at 0x92ec, 2, je short 0x6ea329 ; VA=006EA30B
c3_at 0x92ee, 2, c3rr 0x8b, ebx, esi ; mov ebx, esi ; VA=006EA30D
c3_at 0x92f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA30F
c3_at 0x92f2, 5, call near 0x895878 ; VA=006EA311
c3_at 0x92f7, 5, call near 0x705944 ; VA=006EA316
c3_at 0x92fc, 3, mov edx, dword [byte eax + 0x74] ; VA=006EA31B
c3_at 0x92ff, 2, mov cl, strict byte 1 ; VA=006EA31E
c3_at 0x9301, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA320
c3_at 0x9303, 5, call near 0x898270 ; VA=006EA322
c3_at 0x9308, 2, mov bl, strict byte 1 ; VA=006EA327
c3_at 0x930a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA329
c3_at 0x930c, 1, pop esi ; VA=006EA32B
c3_at 0x930d, 1, pop ebx ; VA=006EA32C
c3_at 0x930e, 1, pop ebp ; VA=006EA32D
c3_at 0x930f, 3, ret 4 ; VA=006EA32E
opaque 0x9312, 0x2e9731, 0x3
c3_at 0x9315, 1, push ebp ; VA=006EA334
c3_at 0x9316, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA335
c3_at 0x9318, 3, add esp, strict byte -8 ; VA=006EA337
c3_at 0x931b, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006EA33A
c3_at 0x931f, 5, call near 0x705944 ; VA=006EA33E
c3_at 0x9324, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA343
c3_at 0x9328, 2, je short 0x6ea3b3 ; VA=006EA347
c3_at 0x932a, 2, mov dl, strict byte 1 ; VA=006EA349
c3_at 0x932c, 5, mov eax, dword [dword 0x894e68] ; VA=006EA34B
c3_at 0x9331, 5, call near 0x8986c0 ; VA=006EA350
c3_at 0x9336, 3, mov dword [byte ebp - 8], eax ; VA=006EA355
c3_at 0x9339, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA358
c3_at 0x933b, 1, push ebp ; VA=006EA35A
c3_at 0x933c, 5, push strict dword 0x6ea3ac ; VA=006EA35B
c3_at 0x9341, 3, push dword fs:[eax] ; VA=006EA360
c3_at 0x9344, 3, mov dword fs:[eax], esp ; VA=006EA363
c3_at 0x9347, 2, push strict byte 0 ; VA=006EA366
c3_at 0x9349, 2, push strict byte 0 ; VA=006EA368
c3_at 0x934b, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EA36A
c3_at 0x934d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA36C
c3_at 0x934f, 3, mov eax, dword [byte ebp - 8] ; VA=006EA36E
c3_at 0x9352, 5, call near 0x899dbc ; VA=006EA371
c3_at 0x9357, 1, push eax ; VA=006EA376
c3_at 0x9358, 5, call near 0x705944 ; VA=006EA377
c3_at 0x935d, 3, mov edx, dword [byte eax + 0x74] ; VA=006EA37C
c3_at 0x9360, 2, mov cl, strict byte 1 ; VA=006EA37F
c3_at 0x9362, 1, pop eax ; VA=006EA381
c3_at 0x9363, 5, call near 0x898270 ; VA=006EA382
c3_at 0x9368, 3, mov edx, dword [byte ebp + 8] ; VA=006EA387
c3_at 0x936b, 3, mov eax, dword [byte ebp - 8] ; VA=006EA38A
c3_at 0x936e, 5, call near 0x89940c ; VA=006EA38D
c3_at 0x9373, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006EA392
c3_at 0x9377, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA396
c3_at 0x9379, 1, pop edx ; VA=006EA398
c3_at 0x937a, 1, pop ecx ; VA=006EA399
c3_at 0x937b, 1, pop ecx ; VA=006EA39A
c3_at 0x937c, 3, mov dword fs:[eax], edx ; VA=006EA39B
c3_at 0x937f, 5, push strict dword 0x6ea3b3 ; VA=006EA39E
c3_at 0x9384, 3, mov eax, dword [byte ebp - 8] ; VA=006EA3A3
c3_at 0x9387, 5, call near 0x404574 ; VA=006EA3A6
c3_at 0x938c, 1, ret ; VA=006EA3AB
opaque 0x938d, 0x2e97ac, 0x7
c3_at 0x9394, 3, mov al, byte [byte ebp - 1] ; VA=006EA3B3
c3_at 0x9397, 1, pop ecx ; VA=006EA3B6
c3_at 0x9398, 1, pop ecx ; VA=006EA3B7
c3_at 0x9399, 1, pop ebp ; VA=006EA3B8
c3_at 0x939a, 3, ret 4 ; VA=006EA3B9
c3_at 0x939d, 1, push ebp ; VA=006EA3BC
c3_at 0x939e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA3BD
c3_at 0x93a0, 3, add esp, strict byte -8 ; VA=006EA3BF
c3_at 0x93a3, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006EA3C2
c3_at 0x93a7, 5, call near 0x705944 ; VA=006EA3C6
c3_at 0x93ac, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA3CB
c3_at 0x93b0, 6, je near 0x6ea456 ; VA=006EA3CF
c3_at 0x93b6, 2, mov dl, strict byte 1 ; VA=006EA3D5
c3_at 0x93b8, 5, mov eax, dword [dword 0x894e68] ; VA=006EA3D7
c3_at 0x93bd, 5, call near 0x8986c0 ; VA=006EA3DC
c3_at 0x93c2, 3, mov dword [byte ebp - 8], eax ; VA=006EA3E1
c3_at 0x93c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA3E4
c3_at 0x93c7, 1, push ebp ; VA=006EA3E6
c3_at 0x93c8, 5, push strict dword 0x6ea44f ; VA=006EA3E7
c3_at 0x93cd, 3, push dword fs:[eax] ; VA=006EA3EC
c3_at 0x93d0, 3, mov dword fs:[eax], esp ; VA=006EA3EF
c3_at 0x93d3, 5, call near 0x705944 ; VA=006EA3F2
c3_at 0x93d8, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA3F7
c3_at 0x93db, 5, call near 0x895878 ; VA=006EA3FA
c3_at 0x93e0, 3, mov edx, dword [byte ebp + 8] ; VA=006EA3FF
c3_at 0x93e3, 3, mov eax, dword [byte ebp - 8] ; VA=006EA402
c3_at 0x93e6, 5, call near 0x8990cc ; VA=006EA405
c3_at 0x93eb, 2, c3rr 0x84, al, al ; test al, al ; VA=006EA40A
c3_at 0x93ed, 2, je short 0x6ea439 ; VA=006EA40C
c3_at 0x93ef, 3, mov eax, dword [byte ebp - 8] ; VA=006EA40E
c3_at 0x93f2, 5, call near 0x89909c ; VA=006EA411
c3_at 0x93f7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA416
c3_at 0x93f9, 2, jle short 0x6ea435 ; VA=006EA418
c3_at 0x93fb, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA41A
c3_at 0x93fd, 3, mov eax, dword [byte ebp - 8] ; VA=006EA41C
c3_at 0x9400, 5, call near 0x8990a4 ; VA=006EA41F
c3_at 0x9405, 1, push eax ; VA=006EA424
c3_at 0x9406, 5, call near 0x705944 ; VA=006EA425
c3_at 0x940b, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA42A
c3_at 0x940e, 2, mov cl, strict byte 1 ; VA=006EA42D
c3_at 0x9410, 1, pop edx ; VA=006EA42F
c3_at 0x9411, 5, call near 0x898270 ; VA=006EA430
c3_at 0x9416, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006EA435
c3_at 0x941a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA439
c3_at 0x941c, 1, pop edx ; VA=006EA43B
c3_at 0x941d, 1, pop ecx ; VA=006EA43C
c3_at 0x941e, 1, pop ecx ; VA=006EA43D
c3_at 0x941f, 3, mov dword fs:[eax], edx ; VA=006EA43E
c3_at 0x9422, 5, push strict dword 0x6ea456 ; VA=006EA441
c3_at 0x9427, 3, mov eax, dword [byte ebp - 8] ; VA=006EA446
c3_at 0x942a, 5, call near 0x404574 ; VA=006EA449
c3_at 0x942f, 1, ret ; VA=006EA44E
opaque 0x9430, 0x2e984f, 0x7
c3_at 0x9437, 3, mov al, byte [byte ebp - 1] ; VA=006EA456
c3_at 0x943a, 1, pop ecx ; VA=006EA459
c3_at 0x943b, 1, pop ecx ; VA=006EA45A
c3_at 0x943c, 1, pop ebp ; VA=006EA45B
c3_at 0x943d, 3, ret 4 ; VA=006EA45C
opaque 0x9440, 0x2e985f, 0x1
c3_at 0x9441, 1, push ebp ; VA=006EA460
c3_at 0x9442, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA461
c3_at 0x9444, 3, add esp, strict byte -8 ; VA=006EA463
c3_at 0x9447, 1, push ebx ; VA=006EA466
c3_at 0x9448, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA467
c3_at 0x944b, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006EA46A
c3_at 0x944f, 5, call near 0x705944 ; VA=006EA46E
c3_at 0x9454, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA473
c3_at 0x9456, 5, call near 0x70643c ; VA=006EA475
c3_at 0x945b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA47A
c3_at 0x945d, 2, je short 0x6ea4e0 ; VA=006EA47C
c3_at 0x945f, 2, mov dl, strict byte 1 ; VA=006EA47E
c3_at 0x9461, 5, mov eax, dword [dword 0x894e68] ; VA=006EA480
c3_at 0x9466, 5, call near 0x8986c0 ; VA=006EA485
c3_at 0x946b, 3, mov dword [byte ebp - 8], eax ; VA=006EA48A
c3_at 0x946e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA48D
c3_at 0x9470, 1, push ebp ; VA=006EA48F
c3_at 0x9471, 5, push strict dword 0x6ea4d9 ; VA=006EA490
c3_at 0x9476, 3, push dword fs:[eax] ; VA=006EA495
c3_at 0x9479, 3, mov dword fs:[eax], esp ; VA=006EA498
c3_at 0x947c, 2, push strict byte 0 ; VA=006EA49B
c3_at 0x947e, 2, push strict byte 0 ; VA=006EA49D
c3_at 0x9480, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EA49F
c3_at 0x9482, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA4A1
c3_at 0x9484, 3, mov eax, dword [byte ebp - 8] ; VA=006EA4A3
c3_at 0x9487, 5, call near 0x899dbc ; VA=006EA4A6
c3_at 0x948c, 2, mov cl, strict byte 1 ; VA=006EA4AB
c3_at 0x948e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA4AD
c3_at 0x9490, 5, call near 0x898270 ; VA=006EA4AF
c3_at 0x9495, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA4B4
c3_at 0x9498, 3, mov eax, dword [byte ebp - 8] ; VA=006EA4B7
c3_at 0x949b, 5, call near 0x89940c ; VA=006EA4BA
c3_at 0x94a0, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006EA4BF
c3_at 0x94a4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA4C3
c3_at 0x94a6, 1, pop edx ; VA=006EA4C5
c3_at 0x94a7, 1, pop ecx ; VA=006EA4C6
c3_at 0x94a8, 1, pop ecx ; VA=006EA4C7
c3_at 0x94a9, 3, mov dword fs:[eax], edx ; VA=006EA4C8
c3_at 0x94ac, 5, push strict dword 0x6ea4e0 ; VA=006EA4CB
c3_at 0x94b1, 3, mov eax, dword [byte ebp - 8] ; VA=006EA4D0
c3_at 0x94b4, 5, call near 0x404574 ; VA=006EA4D3
c3_at 0x94b9, 1, ret ; VA=006EA4D8
opaque 0x94ba, 0x2e98d9, 0x7
c3_at 0x94c1, 3, mov al, byte [byte ebp - 1] ; VA=006EA4E0
c3_at 0x94c4, 1, pop ebx ; VA=006EA4E3
c3_at 0x94c5, 1, pop ecx ; VA=006EA4E4
c3_at 0x94c6, 1, pop ecx ; VA=006EA4E5
c3_at 0x94c7, 1, pop ebp ; VA=006EA4E6
c3_at 0x94c8, 3, ret 8 ; VA=006EA4E7
opaque 0x94cb, 0x2e98ea, 0x2
c3_at 0x94cd, 1, push ebp ; VA=006EA4EC
c3_at 0x94ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA4ED
c3_at 0x94d0, 3, add esp, strict byte -8 ; VA=006EA4EF
c3_at 0x94d3, 1, push ebx ; VA=006EA4F2
c3_at 0x94d4, 1, push esi ; VA=006EA4F3
c3_at 0x94d5, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA4F4
c3_at 0x94d8, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006EA4F7
c3_at 0x94dc, 5, call near 0x705944 ; VA=006EA4FB
c3_at 0x94e1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA500
c3_at 0x94e3, 5, call near 0x70643c ; VA=006EA502
c3_at 0x94e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA507
c3_at 0x94ea, 2, je short 0x6ea582 ; VA=006EA509
c3_at 0x94ec, 2, mov dl, strict byte 1 ; VA=006EA50B
c3_at 0x94ee, 5, mov eax, dword [dword 0x894e68] ; VA=006EA50D
c3_at 0x94f3, 5, call near 0x8986c0 ; VA=006EA512
c3_at 0x94f8, 3, mov dword [byte ebp - 8], eax ; VA=006EA517
c3_at 0x94fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA51A
c3_at 0x94fd, 1, push ebp ; VA=006EA51C
c3_at 0x94fe, 5, push strict dword 0x6ea57b ; VA=006EA51D
c3_at 0x9503, 3, push dword fs:[eax] ; VA=006EA522
c3_at 0x9506, 3, mov dword fs:[eax], esp ; VA=006EA525
c3_at 0x9509, 2, c3rr 0x8b, esi, ebx ; mov esi, ebx ; VA=006EA528
c3_at 0x950b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA52A
c3_at 0x950d, 5, call near 0x895878 ; VA=006EA52C
c3_at 0x9512, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA531
c3_at 0x9515, 3, mov eax, dword [byte ebp - 8] ; VA=006EA534
c3_at 0x9518, 5, call near 0x8990cc ; VA=006EA537
c3_at 0x951d, 2, c3rr 0x84, al, al ; test al, al ; VA=006EA53C
c3_at 0x951f, 2, je short 0x6ea565 ; VA=006EA53E
c3_at 0x9521, 3, mov eax, dword [byte ebp - 8] ; VA=006EA540
c3_at 0x9524, 5, call near 0x89909c ; VA=006EA543
c3_at 0x9529, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA548
c3_at 0x952b, 2, jle short 0x6ea561 ; VA=006EA54A
c3_at 0x952d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA54C
c3_at 0x952f, 3, mov eax, dword [byte ebp - 8] ; VA=006EA54E
c3_at 0x9532, 5, call near 0x8990a4 ; VA=006EA551
c3_at 0x9537, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006EA556
c3_at 0x9539, 2, mov cl, strict byte 1 ; VA=006EA558
c3_at 0x953b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA55A
c3_at 0x953d, 5, call near 0x898270 ; VA=006EA55C
c3_at 0x9542, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006EA561
c3_at 0x9546, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA565
c3_at 0x9548, 1, pop edx ; VA=006EA567
c3_at 0x9549, 1, pop ecx ; VA=006EA568
c3_at 0x954a, 1, pop ecx ; VA=006EA569
c3_at 0x954b, 3, mov dword fs:[eax], edx ; VA=006EA56A
c3_at 0x954e, 5, push strict dword 0x6ea582 ; VA=006EA56D
c3_at 0x9553, 3, mov eax, dword [byte ebp - 8] ; VA=006EA572
c3_at 0x9556, 5, call near 0x404574 ; VA=006EA575
c3_at 0x955b, 1, ret ; VA=006EA57A
opaque 0x955c, 0x2e997b, 0x7
c3_at 0x9563, 3, mov al, byte [byte ebp - 1] ; VA=006EA582
c3_at 0x9566, 1, pop esi ; VA=006EA585
c3_at 0x9567, 1, pop ebx ; VA=006EA586
c3_at 0x9568, 1, pop ecx ; VA=006EA587
c3_at 0x9569, 1, pop ecx ; VA=006EA588
c3_at 0x956a, 1, pop ebp ; VA=006EA589
c3_at 0x956b, 3, ret 8 ; VA=006EA58A
opaque 0x956e, 0x2e998d, 0x3
c3_at 0x9571, 1, push ebp ; VA=006EA590
c3_at 0x9572, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA591
c3_at 0x9574, 2, push strict byte 0 ; VA=006EA593
c3_at 0x9576, 2, push strict byte 0 ; VA=006EA595
c3_at 0x9578, 2, push strict byte 0 ; VA=006EA597
c3_at 0x957a, 1, push ebx ; VA=006EA599
c3_at 0x957b, 1, push esi ; VA=006EA59A
c3_at 0x957c, 1, push edi ; VA=006EA59B
c3_at 0x957d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA59C
c3_at 0x957f, 1, push ebp ; VA=006EA59E
c3_at 0x9580, 5, push strict dword 0x6ea64c ; VA=006EA59F
c3_at 0x9585, 3, push dword fs:[eax] ; VA=006EA5A4
c3_at 0x9588, 3, mov dword fs:[eax], esp ; VA=006EA5A7
c3_at 0x958b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA5AA
c3_at 0x958d, 5, call near 0x705944 ; VA=006EA5AC
c3_at 0x9592, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA5B1
c3_at 0x9596, 2, je short 0x6ea631 ; VA=006EA5B5
c3_at 0x9598, 5, call near 0x705944 ; VA=006EA5B7
c3_at 0x959d, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA5BC
c3_at 0x95a0, 5, call near 0x895878 ; VA=006EA5BF
c3_at 0x95a5, 2, mov dl, strict byte 1 ; VA=006EA5C4
c3_at 0x95a7, 5, mov eax, dword [dword 0x4229d8] ; VA=006EA5C6
c3_at 0x95ac, 5, call near 0x404544 ; VA=006EA5CB
c3_at 0x95b1, 3, mov dword [byte ebp - 4], eax ; VA=006EA5D0
c3_at 0x95b4, 5, call near 0x705944 ; VA=006EA5D3
c3_at 0x95b9, 3, mov ecx, dword [byte ebp - 4] ; VA=006EA5D8
c3_at 0x95bc, 3, mov edx, dword [byte ebp + 8] ; VA=006EA5DB
c3_at 0x95bf, 5, call near 0x70adac ; VA=006EA5DE
c3_at 0x95c4, 3, mov eax, dword [byte ebp - 4] ; VA=006EA5E3
c3_at 0x95c7, 2, mov edx, dword [eax] ; VA=006EA5E6
c3_at 0x95c9, 3, call dword [byte edx + 0x14] ; VA=006EA5E8
c3_at 0x95cc, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EA5EB
c3_at 0x95ce, 1, dec esi ; VA=006EA5ED
c3_at 0x95cf, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EA5EE
c3_at 0x95d1, 2, jl short 0x6ea627 ; VA=006EA5F0
c3_at 0x95d3, 1, inc esi ; VA=006EA5F2
c3_at 0x95d4, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006EA5F3
c3_at 0x95d6, 3, lea ecx, [byte ebp - 8] ; VA=006EA5F5
c3_at 0x95d9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA5F8
c3_at 0x95db, 3, mov eax, dword [byte ebp - 4] ; VA=006EA5FA
c3_at 0x95de, 2, mov edi, dword [eax] ; VA=006EA5FD
c3_at 0x95e0, 3, call dword [byte edi + 0xc] ; VA=006EA5FF
c3_at 0x95e3, 3, mov eax, dword [byte ebp - 8] ; VA=006EA602
c3_at 0x95e6, 1, push eax ; VA=006EA605
c3_at 0x95e7, 3, lea edx, [byte ebp - 0xc] ; VA=006EA606
c3_at 0x95ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA609
c3_at 0x95ec, 5, call near 0x40c758 ; VA=006EA60B
c3_at 0x95f1, 3, mov eax, dword [byte ebp - 0xc] ; VA=006EA610
c3_at 0x95f4, 1, push eax ; VA=006EA613
c3_at 0x95f5, 5, call near 0x705944 ; VA=006EA614
c3_at 0x95fa, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA619
c3_at 0x95fd, 1, pop edx ; VA=006EA61C
c3_at 0x95fe, 1, pop ecx ; VA=006EA61D
c3_at 0x95ff, 5, call near 0x8971c4 ; VA=006EA61E
c3_at 0x9604, 1, inc ebx ; VA=006EA623
c3_at 0x9605, 1, dec esi ; VA=006EA624
c3_at 0x9606, 2, jne short 0x6ea5f5 ; VA=006EA625
c3_at 0x9608, 3, mov eax, dword [byte ebp - 4] ; VA=006EA627
c3_at 0x960b, 5, call near 0x404574 ; VA=006EA62A
c3_at 0x9610, 2, mov bl, strict byte 1 ; VA=006EA62F
c3_at 0x9612, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA631
c3_at 0x9614, 1, pop edx ; VA=006EA633
c3_at 0x9615, 1, pop ecx ; VA=006EA634
c3_at 0x9616, 1, pop ecx ; VA=006EA635
c3_at 0x9617, 3, mov dword fs:[eax], edx ; VA=006EA636
c3_at 0x961a, 5, push strict dword 0x6ea653 ; VA=006EA639
c3_at 0x961f, 3, lea eax, [byte ebp - 0xc] ; VA=006EA63E
c3_at 0x9622, 5, mov edx, strict dword 2 ; VA=006EA641
c3_at 0x9627, 5, call near 0x405424 ; VA=006EA646
c3_at 0x962c, 1, ret ; VA=006EA64B
opaque 0x962d, 0x2e9a4c, 0x14
c3_at 0x9641, 1, push ebp ; VA=006EA660
c3_at 0x9642, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA661
c3_at 0x9644, 5, call near 0x705944 ; VA=006EA663
c3_at 0x9649, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA668
c3_at 0x964d, 2, je short 0x6ea681 ; VA=006EA66C
c3_at 0x964f, 5, call near 0x705944 ; VA=006EA66E
c3_at 0x9654, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA673
c3_at 0x9657, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006EA676
c3_at 0x965a, 3, mov edx, dword [byte ebp + 8] ; VA=006EA679
c3_at 0x965d, 5, call near 0x8971c4 ; VA=006EA67C
c3_at 0x9662, 1, pop ebp ; VA=006EA681
c3_at 0x9663, 3, ret 8 ; VA=006EA682
    D7_linker_align 3
c3_at 0x9669, 1, push ebp ; VA=006EA688
c3_at 0x966a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA689
c3_at 0x966c, 1, push ebx ; VA=006EA68B
c3_at 0x966d, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EA68C
c3_at 0x9670, 5, mov ecx, strict dword 0xff ; VA=006EA68F
c3_at 0x9675, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA694
c3_at 0x9677, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA696
c3_at 0x9679, 5, call near 0x4a6e54 ; VA=006EA698
c3_at 0x967e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA69D
c3_at 0x9680, 5, call near 0x705944 ; VA=006EA69F
c3_at 0x9685, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA6A4
c3_at 0x9689, 2, je short 0x6ea6c3 ; VA=006EA6A8
c3_at 0x968b, 5, call near 0x705944 ; VA=006EA6AA
c3_at 0x9690, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA6AF
c3_at 0x9693, 6, mov edx, dword [dword 0x8fc6d8] ; VA=006EA6B2
c3_at 0x9699, 3, mov ecx, dword [edx + ebx*4] ; VA=006EA6B8
c3_at 0x969c, 3, mov edx, dword [byte ebp + 8] ; VA=006EA6BB
c3_at 0x969f, 5, call near 0x897250 ; VA=006EA6BE
c3_at 0x96a4, 1, pop ebx ; VA=006EA6C3
c3_at 0x96a5, 1, pop ebp ; VA=006EA6C4
c3_at 0x96a6, 3, ret 8 ; VA=006EA6C5
c3_at 0x96a9, 1, push ebp ; VA=006EA6C8
c3_at 0x96aa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA6C9
c3_at 0x96ac, 5, call near 0x705944 ; VA=006EA6CB
c3_at 0x96b1, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA6D0
c3_at 0x96b5, 2, je short 0x6ea6e9 ; VA=006EA6D4
c3_at 0x96b7, 5, call near 0x705944 ; VA=006EA6D6
c3_at 0x96bc, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA6DB
c3_at 0x96bf, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006EA6DE
c3_at 0x96c2, 3, mov edx, dword [byte ebp + 8] ; VA=006EA6E1
c3_at 0x96c5, 5, call near 0x8970b0 ; VA=006EA6E4
c3_at 0x96ca, 1, pop ebp ; VA=006EA6E9
c3_at 0x96cb, 3, ret 8 ; VA=006EA6EA
    D7_linker_align 3
c3_at 0x96d1, 1, push ebp ; VA=006EA6F0
c3_at 0x96d2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA6F1
c3_at 0x96d4, 5, call near 0x705944 ; VA=006EA6F3
c3_at 0x96d9, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA6F8
c3_at 0x96dd, 2, je short 0x6ea711 ; VA=006EA6FC
c3_at 0x96df, 3, push dword [byte ebp + 0xc] ; VA=006EA6FE
c3_at 0x96e2, 5, call near 0x705944 ; VA=006EA701
c3_at 0x96e7, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA706
c3_at 0x96ea, 3, mov edx, dword [byte ebp + 8] ; VA=006EA709
c3_at 0x96ed, 5, call near 0x89713c ; VA=006EA70C
c3_at 0x96f2, 1, pop ebp ; VA=006EA711
c3_at 0x96f3, 3, ret 8 ; VA=006EA712
    D7_linker_align 3
c3_at 0x96f9, 1, push ebp ; VA=006EA718
c3_at 0x96fa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA719
c3_at 0x96fc, 5, call near 0x705944 ; VA=006EA71B
c3_at 0x9701, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA720
c3_at 0x9705, 2, je short 0x6ea739 ; VA=006EA724
c3_at 0x9707, 5, call near 0x705944 ; VA=006EA726
c3_at 0x970c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA72B
c3_at 0x970f, 3, mov cl, byte [byte ebp + 0xc] ; VA=006EA72E
c3_at 0x9712, 3, mov edx, dword [byte ebp + 8] ; VA=006EA731
c3_at 0x9715, 5, call near 0x896e90 ; VA=006EA734
c3_at 0x971a, 1, pop ebp ; VA=006EA739
c3_at 0x971b, 3, ret 8 ; VA=006EA73A
    D7_linker_align 3
c3_at 0x9721, 1, push ebp ; VA=006EA740
c3_at 0x9722, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA741
c3_at 0x9724, 1, push ebx ; VA=006EA743
c3_at 0x9725, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA744
c3_at 0x9728, 5, call near 0x705944 ; VA=006EA747
c3_at 0x972d, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA74C
c3_at 0x9731, 2, je short 0x6ea781 ; VA=006EA750
c3_at 0x9733, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EA752
c3_at 0x9735, 2, jl short 0x6ea781 ; VA=006EA754
c3_at 0x9737, 5, call near 0x705944 ; VA=006EA756
c3_at 0x973c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA75B
c3_at 0x973f, 5, call near 0x8959b0 ; VA=006EA75E
c3_at 0x9744, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EA763
c3_at 0x9746, 2, jge short 0x6ea781 ; VA=006EA765
c3_at 0x9748, 5, call near 0x705944 ; VA=006EA767
c3_at 0x974d, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA76C
c3_at 0x9750, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA76F
c3_at 0x9752, 5, call near 0x895d5c ; VA=006EA771
c3_at 0x9757, 3, add eax, strict byte 0x10 ; VA=006EA776
c3_at 0x975a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA779
c3_at 0x975d, 5, call near 0x405454 ; VA=006EA77C
c3_at 0x9762, 1, pop ebx ; VA=006EA781
c3_at 0x9763, 1, pop ebp ; VA=006EA782
c3_at 0x9764, 3, ret 8 ; VA=006EA783
    D7_linker_align 2
c3_at 0x9769, 1, push ebp ; VA=006EA788
c3_at 0x976a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA789
c3_at 0x976c, 1, push ebx ; VA=006EA78B
c3_at 0x976d, 1, push esi ; VA=006EA78C
c3_at 0x976e, 3, mov esi, dword [byte ebp + 0xc] ; VA=006EA78D
c3_at 0x9771, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA790
c3_at 0x9774, 5, mov ecx, strict dword 0xff ; VA=006EA793
c3_at 0x9779, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA798
c3_at 0x977b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA79A
c3_at 0x977d, 5, call near 0x4a6e54 ; VA=006EA79C
c3_at 0x9782, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EA7A1
c3_at 0x9784, 5, call near 0x705944 ; VA=006EA7A3
c3_at 0x9789, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA7A8
c3_at 0x978d, 2, je short 0x6ea7e0 ; VA=006EA7AC
c3_at 0x978f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EA7AE
c3_at 0x9791, 2, jl short 0x6ea7e0 ; VA=006EA7B0
c3_at 0x9793, 5, call near 0x705944 ; VA=006EA7B2
c3_at 0x9798, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA7B7
c3_at 0x979b, 5, call near 0x8959b0 ; VA=006EA7BA
c3_at 0x97a0, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EA7BF
c3_at 0x97a2, 2, jge short 0x6ea7e0 ; VA=006EA7C1
c3_at 0x97a4, 5, call near 0x705944 ; VA=006EA7C3
c3_at 0x97a9, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA7C8
c3_at 0x97ac, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA7CB
c3_at 0x97ae, 5, call near 0x895d5c ; VA=006EA7CD
c3_at 0x97b3, 6, mov edx, dword [dword 0x8fc6d8] ; VA=006EA7D2
c3_at 0x97b9, 3, mov edx, dword [edx + esi*4] ; VA=006EA7D8
c3_at 0x97bc, 5, call near 0x8956f0 ; VA=006EA7DB
c3_at 0x97c1, 1, pop esi ; VA=006EA7E0
c3_at 0x97c2, 1, pop ebx ; VA=006EA7E1
c3_at 0x97c3, 1, pop ebp ; VA=006EA7E2
c3_at 0x97c4, 3, ret 8 ; VA=006EA7E3
    D7_linker_align 2
c3_at 0x97c9, 1, push ebp ; VA=006EA7E8
c3_at 0x97ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA7E9
c3_at 0x97cc, 1, push ebx ; VA=006EA7EB
c3_at 0x97cd, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA7EC
c3_at 0x97d0, 5, call near 0x705944 ; VA=006EA7EF
c3_at 0x97d5, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA7F4
c3_at 0x97d9, 2, je short 0x6ea826 ; VA=006EA7F8
c3_at 0x97db, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EA7FA
c3_at 0x97dd, 2, jl short 0x6ea826 ; VA=006EA7FC
c3_at 0x97df, 5, call near 0x705944 ; VA=006EA7FE
c3_at 0x97e4, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA803
c3_at 0x97e7, 5, call near 0x8959b0 ; VA=006EA806
c3_at 0x97ec, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EA80B
c3_at 0x97ee, 2, jge short 0x6ea826 ; VA=006EA80D
c3_at 0x97f0, 5, call near 0x705944 ; VA=006EA80F
c3_at 0x97f5, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA814
c3_at 0x97f8, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA817
c3_at 0x97fa, 5, call near 0x895d5c ; VA=006EA819
c3_at 0x97ff, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA81E
c3_at 0x9802, 5, call near 0x8957bc ; VA=006EA821
c3_at 0x9807, 1, pop ebx ; VA=006EA826
c3_at 0x9808, 1, pop ebp ; VA=006EA827
c3_at 0x9809, 3, ret 8 ; VA=006EA828
    D7_linker_align 1
c3_at 0x980d, 1, push ebp ; VA=006EA82C
c3_at 0x980e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA82D
c3_at 0x9810, 1, push ebx ; VA=006EA82F
c3_at 0x9811, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA830
c3_at 0x9814, 5, call near 0x705944 ; VA=006EA833
c3_at 0x9819, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA838
c3_at 0x981d, 2, je short 0x6ea86a ; VA=006EA83C
c3_at 0x981f, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EA83E
c3_at 0x9821, 2, jl short 0x6ea86a ; VA=006EA840
c3_at 0x9823, 5, call near 0x705944 ; VA=006EA842
c3_at 0x9828, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA847
c3_at 0x982b, 5, call near 0x8959b0 ; VA=006EA84A
c3_at 0x9830, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EA84F
c3_at 0x9832, 2, jge short 0x6ea86a ; VA=006EA851
c3_at 0x9834, 3, push dword [byte ebp + 0xc] ; VA=006EA853
c3_at 0x9837, 5, call near 0x705944 ; VA=006EA856
c3_at 0x983c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA85B
c3_at 0x983f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA85E
c3_at 0x9841, 5, call near 0x895d5c ; VA=006EA860
c3_at 0x9846, 5, call near 0x89580c ; VA=006EA865
c3_at 0x984b, 1, pop ebx ; VA=006EA86A
c3_at 0x984c, 1, pop ebp ; VA=006EA86B
c3_at 0x984d, 3, ret 8 ; VA=006EA86C
    D7_linker_align 1
c3_at 0x9851, 1, push ebp ; VA=006EA870
c3_at 0x9852, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA871
c3_at 0x9854, 1, push ebx ; VA=006EA873
c3_at 0x9855, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA874
c3_at 0x9858, 5, call near 0x705944 ; VA=006EA877
c3_at 0x985d, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA87C
c3_at 0x9861, 2, je short 0x6ea8ae ; VA=006EA880
c3_at 0x9863, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EA882
c3_at 0x9865, 2, jl short 0x6ea8ae ; VA=006EA884
c3_at 0x9867, 5, call near 0x705944 ; VA=006EA886
c3_at 0x986c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA88B
c3_at 0x986f, 5, call near 0x8959b0 ; VA=006EA88E
c3_at 0x9874, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EA893
c3_at 0x9876, 2, jge short 0x6ea8ae ; VA=006EA895
c3_at 0x9878, 5, call near 0x705944 ; VA=006EA897
c3_at 0x987d, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA89C
c3_at 0x9880, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA89F
c3_at 0x9882, 5, call near 0x895d5c ; VA=006EA8A1
c3_at 0x9887, 3, mov dl, byte [byte ebp + 0xc] ; VA=006EA8A6
c3_at 0x988a, 5, call near 0x895774 ; VA=006EA8A9
c3_at 0x988f, 1, pop ebx ; VA=006EA8AE
c3_at 0x9890, 1, pop ebp ; VA=006EA8AF
c3_at 0x9891, 3, ret 8 ; VA=006EA8B0
    D7_linker_align 1
c3_at 0x9895, 1, push ebp ; VA=006EA8B4
c3_at 0x9896, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA8B5
c3_at 0x9898, 1, push ebx ; VA=006EA8B7
c3_at 0x9899, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA8B8
c3_at 0x989c, 5, call near 0x705944 ; VA=006EA8BB
c3_at 0x98a1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA8C0
c3_at 0x98a3, 5, call near 0x70643c ; VA=006EA8C2
c3_at 0x98a8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA8C7
c3_at 0x98aa, 2, je short 0x6ea8d8 ; VA=006EA8C9
c3_at 0x98ac, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006EA8CB
c3_at 0x98af, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA8CE
c3_at 0x98b2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA8D1
c3_at 0x98b4, 5, call near 0x8971c4 ; VA=006EA8D3
c3_at 0x98b9, 1, pop ebx ; VA=006EA8D8
c3_at 0x98ba, 1, pop ebp ; VA=006EA8D9
c3_at 0x98bb, 3, ret 0xc ; VA=006EA8DA
opaque 0x98be, 0x2e9cdd, 0x3
c3_at 0x98c1, 1, push ebp ; VA=006EA8E0
c3_at 0x98c2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA8E1
c3_at 0x98c4, 1, push ebx ; VA=006EA8E3
c3_at 0x98c5, 1, push esi ; VA=006EA8E4
c3_at 0x98c6, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006EA8E5
c3_at 0x98c9, 3, mov esi, dword [byte ebp + 8] ; VA=006EA8E8
c3_at 0x98cc, 5, mov ecx, strict dword 0xff ; VA=006EA8EB
c3_at 0x98d1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EA8F0
c3_at 0x98d3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA8F2
c3_at 0x98d5, 5, call near 0x4a6e54 ; VA=006EA8F4
c3_at 0x98da, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EA8F9
c3_at 0x98dc, 5, call near 0x705944 ; VA=006EA8FB
c3_at 0x98e1, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EA900
c3_at 0x98e3, 5, call near 0x70643c ; VA=006EA902
c3_at 0x98e8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA907
c3_at 0x98ea, 2, je short 0x6ea91d ; VA=006EA909
c3_at 0x98ec, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EA90B
c3_at 0x98f1, 3, mov ecx, dword [eax + ebx*4] ; VA=006EA910
c3_at 0x98f4, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA913
c3_at 0x98f7, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EA916
c3_at 0x98f9, 5, call near 0x897250 ; VA=006EA918
c3_at 0x98fe, 1, pop esi ; VA=006EA91D
c3_at 0x98ff, 1, pop ebx ; VA=006EA91E
c3_at 0x9900, 1, pop ebp ; VA=006EA91F
c3_at 0x9901, 3, ret 0xc ; VA=006EA920
opaque 0x9904, 0x2e9d23, 0x1
c3_at 0x9905, 1, push ebp ; VA=006EA924
c3_at 0x9906, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA925
c3_at 0x9908, 1, push ebx ; VA=006EA927
c3_at 0x9909, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA928
c3_at 0x990c, 5, call near 0x705944 ; VA=006EA92B
c3_at 0x9911, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA930
c3_at 0x9913, 5, call near 0x70643c ; VA=006EA932
c3_at 0x9918, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA937
c3_at 0x991a, 2, je short 0x6ea948 ; VA=006EA939
c3_at 0x991c, 3, mov ecx, dword [byte ebp + 0x10] ; VA=006EA93B
c3_at 0x991f, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA93E
c3_at 0x9922, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA941
c3_at 0x9924, 5, call near 0x8970b0 ; VA=006EA943
c3_at 0x9929, 1, pop ebx ; VA=006EA948
c3_at 0x992a, 1, pop ebp ; VA=006EA949
c3_at 0x992b, 3, ret 0xc ; VA=006EA94A
    D7_linker_align 3
c3_at 0x9931, 1, push ebp ; VA=006EA950
c3_at 0x9932, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA951
c3_at 0x9934, 1, push ebx ; VA=006EA953
c3_at 0x9935, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA954
c3_at 0x9938, 5, call near 0x705944 ; VA=006EA957
c3_at 0x993d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA95C
c3_at 0x993f, 5, call near 0x70643c ; VA=006EA95E
c3_at 0x9944, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA963
c3_at 0x9946, 2, je short 0x6ea974 ; VA=006EA965
c3_at 0x9948, 3, push dword [byte ebp + 0x10] ; VA=006EA967
c3_at 0x994b, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA96A
c3_at 0x994e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA96D
c3_at 0x9950, 5, call near 0x89713c ; VA=006EA96F
c3_at 0x9955, 1, pop ebx ; VA=006EA974
c3_at 0x9956, 1, pop ebp ; VA=006EA975
c3_at 0x9957, 3, ret 0xc ; VA=006EA976
    D7_linker_align 3
c3_at 0x995d, 1, push ebp ; VA=006EA97C
c3_at 0x995e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA97D
c3_at 0x9960, 1, push ebx ; VA=006EA97F
c3_at 0x9961, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA980
c3_at 0x9964, 5, call near 0x705944 ; VA=006EA983
c3_at 0x9969, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EA988
c3_at 0x996b, 5, call near 0x70643c ; VA=006EA98A
c3_at 0x9970, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EA98F
c3_at 0x9972, 2, je short 0x6ea9a0 ; VA=006EA991
c3_at 0x9974, 3, mov cl, byte [byte ebp + 0x10] ; VA=006EA993
c3_at 0x9977, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA996
c3_at 0x997a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA999
c3_at 0x997c, 5, call near 0x896e90 ; VA=006EA99B
c3_at 0x9981, 1, pop ebx ; VA=006EA9A0
c3_at 0x9982, 1, pop ebp ; VA=006EA9A1
c3_at 0x9983, 3, ret 0xc ; VA=006EA9A2
opaque 0x9986, 0x2e9da5, 0x3
c3_at 0x9989, 1, push ebp ; VA=006EA9A8
c3_at 0x998a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA9A9
c3_at 0x998c, 1, push ebx ; VA=006EA9AB
c3_at 0x998d, 3, mov ebx, dword [byte ebp + 8] ; VA=006EA9AC
c3_at 0x9990, 5, call near 0x705944 ; VA=006EA9AF
c3_at 0x9995, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EA9B4
c3_at 0x9999, 2, je short 0x6ea9cf ; VA=006EA9B8
c3_at 0x999b, 1, push ebx ; VA=006EA9BA
c3_at 0x999c, 5, call near 0x705944 ; VA=006EA9BB
c3_at 0x99a1, 3, mov eax, dword [byte eax + 0x74] ; VA=006EA9C0
c3_at 0x99a4, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EA9C3
c3_at 0x99a6, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EA9C5
c3_at 0x99a9, 5, call near 0x896bac ; VA=006EA9C8
c3_at 0x99ae, 2, jmp short 0x6ea9de ; VA=006EA9CD
c3_at 0x99b0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EA9CF
c3_at 0x99b2, 6, mov edx, dword [dword 0x8fc930] ; VA=006EA9D1
c3_at 0x99b8, 2, mov edx, dword [edx] ; VA=006EA9D7
c3_at 0x99ba, 5, call near 0x405454 ; VA=006EA9D9
c3_at 0x99bf, 1, pop ebx ; VA=006EA9DE
c3_at 0x99c0, 1, pop ebp ; VA=006EA9DF
c3_at 0x99c1, 3, ret 8 ; VA=006EA9E0
opaque 0x99c4, 0x2e9de3, 0x1
c3_at 0x99c5, 1, push ebp ; VA=006EA9E4
c3_at 0x99c6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EA9E5
c3_at 0x99c8, 2, push strict byte 0 ; VA=006EA9E7
c3_at 0x99ca, 1, push ebx ; VA=006EA9E9
c3_at 0x99cb, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EA9EA
c3_at 0x99ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EA9ED
c3_at 0x99d0, 1, push ebp ; VA=006EA9EF
c3_at 0x99d1, 5, push strict dword 0x6eaa69 ; VA=006EA9F0
c3_at 0x99d6, 3, push dword fs:[eax] ; VA=006EA9F5
c3_at 0x99d9, 3, mov dword fs:[eax], esp ; VA=006EA9F8
c3_at 0x99dc, 5, mov ecx, strict dword 0xff ; VA=006EA9FB
c3_at 0x99e1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EAA00
c3_at 0x99e3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAA02
c3_at 0x99e5, 5, call near 0x4a6e54 ; VA=006EAA04
c3_at 0x99ea, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EAA09
c3_at 0x99ec, 5, call near 0x705944 ; VA=006EAA0B
c3_at 0x99f1, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAA10
c3_at 0x99f5, 2, je short 0x6eaa3e ; VA=006EAA14
c3_at 0x99f7, 3, lea eax, [byte ebp - 4] ; VA=006EAA16
c3_at 0x99fa, 1, push eax ; VA=006EAA19
c3_at 0x99fb, 5, call near 0x705944 ; VA=006EAA1A
c3_at 0x9a00, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAA1F
c3_at 0x9a03, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAA22
c3_at 0x9a05, 3, mov edx, dword [byte ebp + 8] ; VA=006EAA24
c3_at 0x9a08, 5, call near 0x896c48 ; VA=006EAA27
c3_at 0x9a0d, 3, mov edx, dword [byte ebp - 4] ; VA=006EAA2C
c3_at 0x9a10, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAA2F
c3_at 0x9a15, 3, lea eax, [eax + ebx*4] ; VA=006EAA34
c3_at 0x9a18, 5, call near 0x405b84 ; VA=006EAA37
c3_at 0x9a1d, 2, jmp short 0x6eaa53 ; VA=006EAA3C
c3_at 0x9a1f, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAA3E
c3_at 0x9a24, 3, lea eax, [eax + ebx*4] ; VA=006EAA43
c3_at 0x9a27, 6, mov edx, dword [dword 0x8fbee4] ; VA=006EAA46
c3_at 0x9a2d, 2, mov edx, dword [edx] ; VA=006EAA4C
c3_at 0x9a2f, 5, call near 0x405b84 ; VA=006EAA4E
c3_at 0x9a34, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAA53
c3_at 0x9a36, 1, pop edx ; VA=006EAA55
c3_at 0x9a37, 1, pop ecx ; VA=006EAA56
c3_at 0x9a38, 1, pop ecx ; VA=006EAA57
c3_at 0x9a39, 3, mov dword fs:[eax], edx ; VA=006EAA58
c3_at 0x9a3c, 5, push strict dword 0x6eaa70 ; VA=006EAA5B
c3_at 0x9a41, 3, lea eax, [byte ebp - 4] ; VA=006EAA60
c3_at 0x9a44, 5, call near 0x405b48 ; VA=006EAA63
c3_at 0x9a49, 1, ret ; VA=006EAA68
c3_at 0x9a4a, 5, jmp near 0x404d1c ; VA=006EAA69
c3_at 0x9a4f, 2, jmp short 0x6eaa60 ; VA=006EAA6E
c3_at 0x9a51, 1, pop ebx ; VA=006EAA70
c3_at 0x9a52, 1, pop ecx ; VA=006EAA71
c3_at 0x9a53, 1, pop ebp ; VA=006EAA72
c3_at 0x9a54, 3, ret 8 ; VA=006EAA73
opaque 0x9a57, 0x2e9e76, 0x2
c3_at 0x9a59, 1, push ebp ; VA=006EAA78
c3_at 0x9a5a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAA79
c3_at 0x9a5c, 5, call near 0x705944 ; VA=006EAA7B
c3_at 0x9a61, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAA80
c3_at 0x9a65, 2, je short 0x6eaa9a ; VA=006EAA84
c3_at 0x9a67, 5, call near 0x705944 ; VA=006EAA86
c3_at 0x9a6c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAA8B
c3_at 0x9a6f, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAA8E
c3_at 0x9a71, 3, mov edx, dword [byte ebp + 8] ; VA=006EAA90
c3_at 0x9a74, 5, call near 0x896a8c ; VA=006EAA93
c3_at 0x9a79, 2, jmp short 0x6eaa9c ; VA=006EAA98
c3_at 0x9a7b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAA9A
c3_at 0x9a7d, 1, pop ebp ; VA=006EAA9C
c3_at 0x9a7e, 3, ret 4 ; VA=006EAA9D
c3_at 0x9a81, 1, push ebp ; VA=006EAAA0
c3_at 0x9a82, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAAA1
c3_at 0x9a84, 1, push ecx ; VA=006EAAA3
c3_at 0x9a85, 5, call near 0x705944 ; VA=006EAAA4
c3_at 0x9a8a, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAAA9
c3_at 0x9a8e, 2, je short 0x6eaac7 ; VA=006EAAAD
c3_at 0x9a90, 2, push strict byte 0 ; VA=006EAAAF
c3_at 0x9a92, 5, call near 0x705944 ; VA=006EAAB1
c3_at 0x9a97, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAAB6
c3_at 0x9a9a, 3, mov edx, dword [byte ebp + 8] ; VA=006EAAB9
c3_at 0x9a9d, 5, call near 0x896b1c ; VA=006EAABC
c3_at 0x9aa2, 3, fstp dword [byte ebp - 4] ; VA=006EAAC1
c3_at 0x9aa5, 1, wait ; VA=006EAAC4
c3_at 0x9aa6, 2, jmp short 0x6eaacc ; VA=006EAAC5
c3_at 0x9aa8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAAC7
c3_at 0x9aaa, 3, mov dword [byte ebp - 4], eax ; VA=006EAAC9
c3_at 0x9aad, 3, fld dword [byte ebp - 4] ; VA=006EAACC
c3_at 0x9ab0, 1, pop ecx ; VA=006EAACF
c3_at 0x9ab1, 1, pop ebp ; VA=006EAAD0
c3_at 0x9ab2, 3, ret 4 ; VA=006EAAD1
c3_at 0x9ab5, 1, push ebp ; VA=006EAAD4
c3_at 0x9ab6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAAD5
c3_at 0x9ab8, 5, call near 0x705944 ; VA=006EAAD7
c3_at 0x9abd, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAADC
c3_at 0x9ac1, 2, je short 0x6eaaf6 ; VA=006EAAE0
c3_at 0x9ac3, 5, call near 0x705944 ; VA=006EAAE2
c3_at 0x9ac8, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAAE7
c3_at 0x9acb, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAAEA
c3_at 0x9acd, 3, mov edx, dword [byte ebp + 8] ; VA=006EAAEC
c3_at 0x9ad0, 5, call near 0x8967b4 ; VA=006EAAEF
c3_at 0x9ad5, 2, jmp short 0x6eaaf8 ; VA=006EAAF4
c3_at 0x9ad7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAAF6
c3_at 0x9ad9, 1, pop ebp ; VA=006EAAF8
c3_at 0x9ada, 3, ret 4 ; VA=006EAAF9
c3_at 0x9add, 1, push ebp ; VA=006EAAFC
c3_at 0x9ade, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAAFD
c3_at 0x9ae0, 1, push ebx ; VA=006EAAFF
c3_at 0x9ae1, 1, push esi ; VA=006EAB00
c3_at 0x9ae2, 3, mov esi, dword [byte ebp + 8] ; VA=006EAB01
c3_at 0x9ae5, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EAB04
c3_at 0x9ae8, 5, call near 0x705944 ; VA=006EAB07
c3_at 0x9aed, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAB0C
c3_at 0x9aef, 5, call near 0x70643c ; VA=006EAB0E
c3_at 0x9af4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAB13
c3_at 0x9af6, 2, je short 0x6eab26 ; VA=006EAB15
c3_at 0x9af8, 1, push esi ; VA=006EAB17
c3_at 0x9af9, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAB18
c3_at 0x9afb, 3, mov edx, dword [byte ebp + 0x10] ; VA=006EAB1A
c3_at 0x9afe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAB1D
c3_at 0x9b00, 5, call near 0x896bac ; VA=006EAB1F
c3_at 0x9b05, 2, jmp short 0x6eab35 ; VA=006EAB24
c3_at 0x9b07, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EAB26
c3_at 0x9b09, 6, mov edx, dword [dword 0x8fc930] ; VA=006EAB28
c3_at 0x9b0f, 2, mov edx, dword [edx] ; VA=006EAB2E
c3_at 0x9b11, 5, call near 0x405454 ; VA=006EAB30
c3_at 0x9b16, 1, pop esi ; VA=006EAB35
c3_at 0x9b17, 1, pop ebx ; VA=006EAB36
c3_at 0x9b18, 1, pop ebp ; VA=006EAB37
c3_at 0x9b19, 3, ret 0xc ; VA=006EAB38
opaque 0x9b1c, 0x2e9f3b, 0x1
c3_at 0x9b1d, 1, push ebp ; VA=006EAB3C
c3_at 0x9b1e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAB3D
c3_at 0x9b20, 2, push strict byte 0 ; VA=006EAB3F
c3_at 0x9b22, 1, push ebx ; VA=006EAB41
c3_at 0x9b23, 1, push esi ; VA=006EAB42
c3_at 0x9b24, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006EAB43
c3_at 0x9b27, 3, mov esi, dword [byte ebp + 8] ; VA=006EAB46
c3_at 0x9b2a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAB49
c3_at 0x9b2c, 1, push ebp ; VA=006EAB4B
c3_at 0x9b2d, 5, push strict dword 0x6eabc4 ; VA=006EAB4C
c3_at 0x9b32, 3, push dword fs:[eax] ; VA=006EAB51
c3_at 0x9b35, 3, mov dword fs:[eax], esp ; VA=006EAB54
c3_at 0x9b38, 5, mov ecx, strict dword 0xff ; VA=006EAB57
c3_at 0x9b3d, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EAB5C
c3_at 0x9b3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAB5E
c3_at 0x9b41, 5, call near 0x4a6e54 ; VA=006EAB60
c3_at 0x9b46, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EAB65
c3_at 0x9b48, 5, call near 0x705944 ; VA=006EAB67
c3_at 0x9b4d, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAB6C
c3_at 0x9b4f, 5, call near 0x70643c ; VA=006EAB6E
c3_at 0x9b54, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAB73
c3_at 0x9b56, 2, je short 0x6eab99 ; VA=006EAB75
c3_at 0x9b58, 3, lea eax, [byte ebp - 4] ; VA=006EAB77
c3_at 0x9b5b, 1, push eax ; VA=006EAB7A
c3_at 0x9b5c, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAB7B
c3_at 0x9b5e, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EAB7D
c3_at 0x9b61, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EAB80
c3_at 0x9b63, 5, call near 0x896c48 ; VA=006EAB82
c3_at 0x9b68, 3, mov edx, dword [byte ebp - 4] ; VA=006EAB87
c3_at 0x9b6b, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAB8A
c3_at 0x9b70, 3, lea eax, [eax + ebx*4] ; VA=006EAB8F
c3_at 0x9b73, 5, call near 0x405b84 ; VA=006EAB92
c3_at 0x9b78, 2, jmp short 0x6eabae ; VA=006EAB97
c3_at 0x9b7a, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAB99
c3_at 0x9b7f, 3, lea eax, [eax + ebx*4] ; VA=006EAB9E
c3_at 0x9b82, 6, mov edx, dword [dword 0x8fbee4] ; VA=006EABA1
c3_at 0x9b88, 2, mov edx, dword [edx] ; VA=006EABA7
c3_at 0x9b8a, 5, call near 0x405b84 ; VA=006EABA9
c3_at 0x9b8f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EABAE
c3_at 0x9b91, 1, pop edx ; VA=006EABB0
c3_at 0x9b92, 1, pop ecx ; VA=006EABB1
c3_at 0x9b93, 1, pop ecx ; VA=006EABB2
c3_at 0x9b94, 3, mov dword fs:[eax], edx ; VA=006EABB3
c3_at 0x9b97, 5, push strict dword 0x6eabcb ; VA=006EABB6
c3_at 0x9b9c, 3, lea eax, [byte ebp - 4] ; VA=006EABBB
c3_at 0x9b9f, 5, call near 0x405b48 ; VA=006EABBE
c3_at 0x9ba4, 1, ret ; VA=006EABC3
c3_at 0x9ba5, 5, jmp near 0x404d1c ; VA=006EABC4
c3_at 0x9baa, 2, jmp short 0x6eabbb ; VA=006EABC9
c3_at 0x9bac, 1, pop esi ; VA=006EABCB
c3_at 0x9bad, 1, pop ebx ; VA=006EABCC
c3_at 0x9bae, 1, pop ecx ; VA=006EABCD
c3_at 0x9baf, 1, pop ebp ; VA=006EABCE
c3_at 0x9bb0, 3, ret 0xc ; VA=006EABCF
opaque 0x9bb3, 0x2e9fd2, 0x2
c3_at 0x9bb5, 1, push ebp ; VA=006EABD4
c3_at 0x9bb6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EABD5
c3_at 0x9bb8, 1, push ebx ; VA=006EABD7
c3_at 0x9bb9, 3, mov ebx, dword [byte ebp + 8] ; VA=006EABD8
c3_at 0x9bbc, 5, call near 0x705944 ; VA=006EABDB
c3_at 0x9bc1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EABE0
c3_at 0x9bc3, 5, call near 0x70643c ; VA=006EABE2
c3_at 0x9bc8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EABE7
c3_at 0x9bca, 2, je short 0x6eabf9 ; VA=006EABE9
c3_at 0x9bcc, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EABEB
c3_at 0x9bce, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EABED
c3_at 0x9bd1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EABF0
c3_at 0x9bd3, 5, call near 0x896a8c ; VA=006EABF2
c3_at 0x9bd8, 2, jmp short 0x6eabfb ; VA=006EABF7
c3_at 0x9bda, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EABF9
c3_at 0x9bdc, 1, pop ebx ; VA=006EABFB
c3_at 0x9bdd, 1, pop ebp ; VA=006EABFC
c3_at 0x9bde, 3, ret 8 ; VA=006EABFD
c3_at 0x9be1, 1, push ebp ; VA=006EAC00
c3_at 0x9be2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAC01
c3_at 0x9be4, 1, push ecx ; VA=006EAC03
c3_at 0x9be5, 1, push ebx ; VA=006EAC04
c3_at 0x9be6, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAC05
c3_at 0x9be9, 5, call near 0x705944 ; VA=006EAC08
c3_at 0x9bee, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAC0D
c3_at 0x9bf0, 5, call near 0x70643c ; VA=006EAC0F
c3_at 0x9bf5, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAC14
c3_at 0x9bf7, 2, je short 0x6eac2a ; VA=006EAC16
c3_at 0x9bf9, 2, push strict byte 0 ; VA=006EAC18
c3_at 0x9bfb, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EAC1A
c3_at 0x9bfe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAC1D
c3_at 0x9c00, 5, call near 0x896b1c ; VA=006EAC1F
c3_at 0x9c05, 3, fstp dword [byte ebp - 4] ; VA=006EAC24
c3_at 0x9c08, 1, wait ; VA=006EAC27
c3_at 0x9c09, 2, jmp short 0x6eac2f ; VA=006EAC28
c3_at 0x9c0b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAC2A
c3_at 0x9c0d, 3, mov dword [byte ebp - 4], eax ; VA=006EAC2C
c3_at 0x9c10, 3, fld dword [byte ebp - 4] ; VA=006EAC2F
c3_at 0x9c13, 1, pop ebx ; VA=006EAC32
c3_at 0x9c14, 1, pop ecx ; VA=006EAC33
c3_at 0x9c15, 1, pop ebp ; VA=006EAC34
c3_at 0x9c16, 3, ret 8 ; VA=006EAC35
c3_at 0x9c19, 1, push ebp ; VA=006EAC38
c3_at 0x9c1a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAC39
c3_at 0x9c1c, 1, push ebx ; VA=006EAC3B
c3_at 0x9c1d, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAC3C
c3_at 0x9c20, 5, call near 0x705944 ; VA=006EAC3F
c3_at 0x9c25, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAC44
c3_at 0x9c27, 5, call near 0x70643c ; VA=006EAC46
c3_at 0x9c2c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAC4B
c3_at 0x9c2e, 2, je short 0x6eac5d ; VA=006EAC4D
c3_at 0x9c30, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EAC4F
c3_at 0x9c32, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EAC51
c3_at 0x9c35, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAC54
c3_at 0x9c37, 5, call near 0x8967b4 ; VA=006EAC56
c3_at 0x9c3c, 2, jmp short 0x6eac5f ; VA=006EAC5B
c3_at 0x9c3e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAC5D
c3_at 0x9c40, 1, pop ebx ; VA=006EAC5F
c3_at 0x9c41, 1, pop ebp ; VA=006EAC60
c3_at 0x9c42, 3, ret 8 ; VA=006EAC61
c3_at 0x9c45, 1, push ebp ; VA=006EAC64
c3_at 0x9c46, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAC65
c3_at 0x9c48, 1, push ebx ; VA=006EAC67
c3_at 0x9c49, 1, push esi ; VA=006EAC68
c3_at 0x9c4a, 3, mov esi, dword [byte ebp + 8] ; VA=006EAC69
c3_at 0x9c4d, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EAC6C
c3_at 0x9c50, 5, call near 0x705944 ; VA=006EAC6F
c3_at 0x9c55, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAC74
c3_at 0x9c59, 2, je short 0x6eacaa ; VA=006EAC78
c3_at 0x9c5b, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EAC7A
c3_at 0x9c5d, 2, jl short 0x6eacaa ; VA=006EAC7C
c3_at 0x9c5f, 5, call near 0x705944 ; VA=006EAC7E
c3_at 0x9c64, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAC83
c3_at 0x9c67, 5, call near 0x8959b0 ; VA=006EAC86
c3_at 0x9c6c, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EAC8B
c3_at 0x9c6e, 2, jge short 0x6eacaa ; VA=006EAC8D
c3_at 0x9c70, 5, call near 0x705944 ; VA=006EAC8F
c3_at 0x9c75, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAC94
c3_at 0x9c78, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAC97
c3_at 0x9c7a, 5, call near 0x895d5c ; VA=006EAC99
c3_at 0x9c7f, 3, mov edx, dword [byte eax + 0x10] ; VA=006EAC9E
c3_at 0x9c82, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EACA1
c3_at 0x9c84, 5, call near 0x405454 ; VA=006EACA3
c3_at 0x9c89, 2, jmp short 0x6eacb9 ; VA=006EACA8
c3_at 0x9c8b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EACAA
c3_at 0x9c8d, 6, mov edx, dword [dword 0x8fc930] ; VA=006EACAC
c3_at 0x9c93, 2, mov edx, dword [edx] ; VA=006EACB2
c3_at 0x9c95, 5, call near 0x405454 ; VA=006EACB4
c3_at 0x9c9a, 1, pop esi ; VA=006EACB9
c3_at 0x9c9b, 1, pop ebx ; VA=006EACBA
c3_at 0x9c9c, 1, pop ebp ; VA=006EACBB
c3_at 0x9c9d, 3, ret 8 ; VA=006EACBC
opaque 0x9ca0, 0x2ea0bf, 0x1
c3_at 0x9ca1, 1, push ebp ; VA=006EACC0
c3_at 0x9ca2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EACC1
c3_at 0x9ca4, 2, push strict byte 0 ; VA=006EACC3
c3_at 0x9ca6, 1, push ebx ; VA=006EACC5
c3_at 0x9ca7, 1, push esi ; VA=006EACC6
c3_at 0x9ca8, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EACC7
c3_at 0x9cab, 3, mov esi, dword [byte ebp + 8] ; VA=006EACCA
c3_at 0x9cae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EACCD
c3_at 0x9cb0, 1, push ebp ; VA=006EACCF
c3_at 0x9cb1, 5, push strict dword 0x6ead5f ; VA=006EACD0
c3_at 0x9cb6, 3, push dword fs:[eax] ; VA=006EACD5
c3_at 0x9cb9, 3, mov dword fs:[eax], esp ; VA=006EACD8
c3_at 0x9cbc, 5, mov ecx, strict dword 0xff ; VA=006EACDB
c3_at 0x9cc1, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EACE0
c3_at 0x9cc3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EACE2
c3_at 0x9cc5, 5, call near 0x4a6e54 ; VA=006EACE4
c3_at 0x9cca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EACE9
c3_at 0x9ccc, 5, call near 0x705944 ; VA=006EACEB
c3_at 0x9cd1, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EACF0
c3_at 0x9cd5, 2, je short 0x6ead34 ; VA=006EACF4
c3_at 0x9cd7, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EACF6
c3_at 0x9cd9, 2, jl short 0x6ead34 ; VA=006EACF8
c3_at 0x9cdb, 5, call near 0x705944 ; VA=006EACFA
c3_at 0x9ce0, 3, mov eax, dword [byte eax + 0x74] ; VA=006EACFF
c3_at 0x9ce3, 5, call near 0x8959b0 ; VA=006EAD02
c3_at 0x9ce8, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006EAD07
c3_at 0x9cea, 2, jge short 0x6ead34 ; VA=006EAD09
c3_at 0x9cec, 5, call near 0x705944 ; VA=006EAD0B
c3_at 0x9cf1, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAD10
c3_at 0x9cf4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAD13
c3_at 0x9cf6, 5, call near 0x895d5c ; VA=006EAD15
c3_at 0x9cfb, 3, lea edx, [byte ebp - 4] ; VA=006EAD1A
c3_at 0x9cfe, 5, call near 0x8955ec ; VA=006EAD1D
c3_at 0x9d03, 3, mov edx, dword [byte ebp - 4] ; VA=006EAD22
c3_at 0x9d06, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAD25
c3_at 0x9d0b, 3, lea eax, [eax + ebx*4] ; VA=006EAD2A
c3_at 0x9d0e, 5, call near 0x405b84 ; VA=006EAD2D
c3_at 0x9d13, 2, jmp short 0x6ead49 ; VA=006EAD32
c3_at 0x9d15, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAD34
c3_at 0x9d1a, 3, lea eax, [eax + ebx*4] ; VA=006EAD39
c3_at 0x9d1d, 6, mov edx, dword [dword 0x8fbee4] ; VA=006EAD3C
c3_at 0x9d23, 2, mov edx, dword [edx] ; VA=006EAD42
c3_at 0x9d25, 5, call near 0x405b84 ; VA=006EAD44
c3_at 0x9d2a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAD49
c3_at 0x9d2c, 1, pop edx ; VA=006EAD4B
c3_at 0x9d2d, 1, pop ecx ; VA=006EAD4C
c3_at 0x9d2e, 1, pop ecx ; VA=006EAD4D
c3_at 0x9d2f, 3, mov dword fs:[eax], edx ; VA=006EAD4E
c3_at 0x9d32, 5, push strict dword 0x6ead66 ; VA=006EAD51
c3_at 0x9d37, 3, lea eax, [byte ebp - 4] ; VA=006EAD56
c3_at 0x9d3a, 5, call near 0x405b48 ; VA=006EAD59
c3_at 0x9d3f, 1, ret ; VA=006EAD5E
c3_at 0x9d40, 5, jmp near 0x404d1c ; VA=006EAD5F
c3_at 0x9d45, 2, jmp short 0x6ead56 ; VA=006EAD64
c3_at 0x9d47, 1, pop esi ; VA=006EAD66
c3_at 0x9d48, 1, pop ebx ; VA=006EAD67
c3_at 0x9d49, 1, pop ecx ; VA=006EAD68
c3_at 0x9d4a, 1, pop ebp ; VA=006EAD69
c3_at 0x9d4b, 3, ret 8 ; VA=006EAD6A
opaque 0x9d4e, 0x2ea16d, 0x3
c3_at 0x9d51, 1, push ebp ; VA=006EAD70
c3_at 0x9d52, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAD71
c3_at 0x9d54, 1, push ebx ; VA=006EAD73
c3_at 0x9d55, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAD74
c3_at 0x9d58, 5, call near 0x705944 ; VA=006EAD77
c3_at 0x9d5d, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAD7C
c3_at 0x9d61, 2, je short 0x6eadad ; VA=006EAD80
c3_at 0x9d63, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EAD82
c3_at 0x9d65, 2, jl short 0x6eadad ; VA=006EAD84
c3_at 0x9d67, 5, call near 0x705944 ; VA=006EAD86
c3_at 0x9d6c, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAD8B
c3_at 0x9d6f, 5, call near 0x8959b0 ; VA=006EAD8E
c3_at 0x9d74, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EAD93
c3_at 0x9d76, 2, jge short 0x6eadad ; VA=006EAD95
c3_at 0x9d78, 5, call near 0x705944 ; VA=006EAD97
c3_at 0x9d7d, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAD9C
c3_at 0x9d80, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAD9F
c3_at 0x9d82, 5, call near 0x895d5c ; VA=006EADA1
c3_at 0x9d87, 5, call near 0x895594 ; VA=006EADA6
c3_at 0x9d8c, 2, jmp short 0x6eadaf ; VA=006EADAB
c3_at 0x9d8e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EADAD
c3_at 0x9d90, 1, pop ebx ; VA=006EADAF
c3_at 0x9d91, 1, pop ebp ; VA=006EADB0
c3_at 0x9d92, 3, ret 4 ; VA=006EADB1
c3_at 0x9d95, 1, push ebp ; VA=006EADB4
c3_at 0x9d96, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EADB5
c3_at 0x9d98, 1, push ecx ; VA=006EADB7
c3_at 0x9d99, 1, push ebx ; VA=006EADB8
c3_at 0x9d9a, 3, mov ebx, dword [byte ebp + 8] ; VA=006EADB9
c3_at 0x9d9d, 5, call near 0x705944 ; VA=006EADBC
c3_at 0x9da2, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EADC1
c3_at 0x9da6, 2, je short 0x6eadf6 ; VA=006EADC5
c3_at 0x9da8, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EADC7
c3_at 0x9daa, 2, jl short 0x6eadf6 ; VA=006EADC9
c3_at 0x9dac, 5, call near 0x705944 ; VA=006EADCB
c3_at 0x9db1, 3, mov eax, dword [byte eax + 0x74] ; VA=006EADD0
c3_at 0x9db4, 5, call near 0x8959b0 ; VA=006EADD3
c3_at 0x9db9, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EADD8
c3_at 0x9dbb, 2, jge short 0x6eadf6 ; VA=006EADDA
c3_at 0x9dbd, 5, call near 0x705944 ; VA=006EADDC
c3_at 0x9dc2, 3, mov eax, dword [byte eax + 0x74] ; VA=006EADE1
c3_at 0x9dc5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EADE4
c3_at 0x9dc7, 5, call near 0x895d5c ; VA=006EADE6
c3_at 0x9dcc, 5, call near 0x8955a0 ; VA=006EADEB
c3_at 0x9dd1, 3, fstp dword [byte ebp - 4] ; VA=006EADF0
c3_at 0x9dd4, 1, wait ; VA=006EADF3
c3_at 0x9dd5, 2, jmp short 0x6eadfb ; VA=006EADF4
c3_at 0x9dd7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EADF6
c3_at 0x9dd9, 3, mov dword [byte ebp - 4], eax ; VA=006EADF8
c3_at 0x9ddc, 3, fld dword [byte ebp - 4] ; VA=006EADFB
c3_at 0x9ddf, 1, pop ebx ; VA=006EADFE
c3_at 0x9de0, 1, pop ecx ; VA=006EADFF
c3_at 0x9de1, 1, pop ebp ; VA=006EAE00
c3_at 0x9de2, 3, ret 4 ; VA=006EAE01
c3_at 0x9de5, 1, push ebp ; VA=006EAE04
c3_at 0x9de6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAE05
c3_at 0x9de8, 1, push ebx ; VA=006EAE07
c3_at 0x9de9, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAE08
c3_at 0x9dec, 5, call near 0x705944 ; VA=006EAE0B
c3_at 0x9df1, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EAE10
c3_at 0x9df5, 2, je short 0x6eae41 ; VA=006EAE14
c3_at 0x9df7, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EAE16
c3_at 0x9df9, 2, jl short 0x6eae41 ; VA=006EAE18
c3_at 0x9dfb, 5, call near 0x705944 ; VA=006EAE1A
c3_at 0x9e00, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAE1F
c3_at 0x9e03, 5, call near 0x8959b0 ; VA=006EAE22
c3_at 0x9e08, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EAE27
c3_at 0x9e0a, 2, jge short 0x6eae41 ; VA=006EAE29
c3_at 0x9e0c, 5, call near 0x705944 ; VA=006EAE2B
c3_at 0x9e11, 3, mov eax, dword [byte eax + 0x74] ; VA=006EAE30
c3_at 0x9e14, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAE33
c3_at 0x9e16, 5, call near 0x895d5c ; VA=006EAE35
c3_at 0x9e1b, 5, call near 0x89554c ; VA=006EAE3A
c3_at 0x9e20, 2, jmp short 0x6eae43 ; VA=006EAE3F
c3_at 0x9e22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAE41
c3_at 0x9e24, 1, pop ebx ; VA=006EAE43
c3_at 0x9e25, 1, pop ebp ; VA=006EAE44
c3_at 0x9e26, 3, ret 4 ; VA=006EAE45
c3_at 0x9e29, 1, push ebp ; VA=006EAE48
c3_at 0x9e2a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAE49
c3_at 0x9e2c, 1, push ebx ; VA=006EAE4B
c3_at 0x9e2d, 1, push esi ; VA=006EAE4C
c3_at 0x9e2e, 1, push edi ; VA=006EAE4D
c3_at 0x9e2f, 3, mov edi, dword [byte ebp + 8] ; VA=006EAE4E
c3_at 0x9e32, 3, mov esi, dword [byte ebp + 0x10] ; VA=006EAE51
c3_at 0x9e35, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EAE54
c3_at 0x9e38, 5, call near 0x705944 ; VA=006EAE57
c3_at 0x9e3d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAE5C
c3_at 0x9e3f, 5, call near 0x70643c ; VA=006EAE5E
c3_at 0x9e44, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAE63
c3_at 0x9e46, 2, je short 0x6eae8b ; VA=006EAE65
c3_at 0x9e48, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EAE67
c3_at 0x9e4a, 2, jl short 0x6eae8b ; VA=006EAE69
c3_at 0x9e4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAE6B
c3_at 0x9e4e, 5, call near 0x8959b0 ; VA=006EAE6D
c3_at 0x9e53, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006EAE72
c3_at 0x9e55, 2, jge short 0x6eae8b ; VA=006EAE74
c3_at 0x9e57, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAE76
c3_at 0x9e59, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAE78
c3_at 0x9e5b, 5, call near 0x895d5c ; VA=006EAE7A
c3_at 0x9e60, 3, mov edx, dword [byte eax + 0x10] ; VA=006EAE7F
c3_at 0x9e63, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EAE82
c3_at 0x9e65, 5, call near 0x405454 ; VA=006EAE84
c3_at 0x9e6a, 2, jmp short 0x6eae9a ; VA=006EAE89
c3_at 0x9e6c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EAE8B
c3_at 0x9e6e, 6, mov edx, dword [dword 0x8fc930] ; VA=006EAE8D
c3_at 0x9e74, 2, mov edx, dword [edx] ; VA=006EAE93
c3_at 0x9e76, 5, call near 0x405454 ; VA=006EAE95
c3_at 0x9e7b, 1, pop edi ; VA=006EAE9A
c3_at 0x9e7c, 1, pop esi ; VA=006EAE9B
c3_at 0x9e7d, 1, pop ebx ; VA=006EAE9C
c3_at 0x9e7e, 1, pop ebp ; VA=006EAE9D
c3_at 0x9e7f, 3, ret 0xc ; VA=006EAE9E
opaque 0x9e82, 0x2ea2a1, 0x3
c3_at 0x9e85, 1, push ebp ; VA=006EAEA4
c3_at 0x9e86, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAEA5
c3_at 0x9e88, 2, push strict byte 0 ; VA=006EAEA7
c3_at 0x9e8a, 1, push ebx ; VA=006EAEA9
c3_at 0x9e8b, 1, push esi ; VA=006EAEAA
c3_at 0x9e8c, 1, push edi ; VA=006EAEAB
c3_at 0x9e8d, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006EAEAC
c3_at 0x9e90, 3, mov edi, dword [byte ebp + 0xc] ; VA=006EAEAF
c3_at 0x9e93, 3, mov esi, dword [byte ebp + 8] ; VA=006EAEB2
c3_at 0x9e96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAEB5
c3_at 0x9e98, 1, push ebp ; VA=006EAEB7
c3_at 0x9e99, 5, push strict dword 0x6eaf40 ; VA=006EAEB8
c3_at 0x9e9e, 3, push dword fs:[eax] ; VA=006EAEBD
c3_at 0x9ea1, 3, mov dword fs:[eax], esp ; VA=006EAEC0
c3_at 0x9ea4, 5, mov ecx, strict dword 0xff ; VA=006EAEC3
c3_at 0x9ea9, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EAEC8
c3_at 0x9eab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAECA
c3_at 0x9ead, 5, call near 0x4a6e54 ; VA=006EAECC
c3_at 0x9eb2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EAED1
c3_at 0x9eb4, 5, call near 0x705944 ; VA=006EAED3
c3_at 0x9eb9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAED8
c3_at 0x9ebb, 5, call near 0x70643c ; VA=006EAEDA
c3_at 0x9ec0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAEDF
c3_at 0x9ec2, 2, je short 0x6eaf15 ; VA=006EAEE1
c3_at 0x9ec4, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006EAEE3
c3_at 0x9ec6, 2, jl short 0x6eaf15 ; VA=006EAEE5
c3_at 0x9ec8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EAEE7
c3_at 0x9eca, 5, call near 0x8959b0 ; VA=006EAEE9
c3_at 0x9ecf, 2, c3rr 0x3b, edi, eax ; cmp edi, eax ; VA=006EAEEE
c3_at 0x9ed1, 2, jge short 0x6eaf15 ; VA=006EAEF0
c3_at 0x9ed3, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006EAEF2
c3_at 0x9ed5, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EAEF4
c3_at 0x9ed7, 5, call near 0x895d5c ; VA=006EAEF6
c3_at 0x9edc, 3, lea edx, [byte ebp - 4] ; VA=006EAEFB
c3_at 0x9edf, 5, call near 0x8955ec ; VA=006EAEFE
c3_at 0x9ee4, 3, mov edx, dword [byte ebp - 4] ; VA=006EAF03
c3_at 0x9ee7, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAF06
c3_at 0x9eec, 3, lea eax, [eax + ebx*4] ; VA=006EAF0B
c3_at 0x9eef, 5, call near 0x405b84 ; VA=006EAF0E
c3_at 0x9ef4, 2, jmp short 0x6eaf2a ; VA=006EAF13
c3_at 0x9ef6, 5, mov eax, dword [dword 0x8fc6d8] ; VA=006EAF15
c3_at 0x9efb, 3, lea eax, [eax + ebx*4] ; VA=006EAF1A
c3_at 0x9efe, 6, mov edx, dword [dword 0x8fbee4] ; VA=006EAF1D
c3_at 0x9f04, 2, mov edx, dword [edx] ; VA=006EAF23
c3_at 0x9f06, 5, call near 0x405b84 ; VA=006EAF25
c3_at 0x9f0b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAF2A
c3_at 0x9f0d, 1, pop edx ; VA=006EAF2C
c3_at 0x9f0e, 1, pop ecx ; VA=006EAF2D
c3_at 0x9f0f, 1, pop ecx ; VA=006EAF2E
c3_at 0x9f10, 3, mov dword fs:[eax], edx ; VA=006EAF2F
c3_at 0x9f13, 5, push strict dword 0x6eaf47 ; VA=006EAF32
c3_at 0x9f18, 3, lea eax, [byte ebp - 4] ; VA=006EAF37
c3_at 0x9f1b, 5, call near 0x405b48 ; VA=006EAF3A
c3_at 0x9f20, 1, ret ; VA=006EAF3F
c3_at 0x9f21, 5, jmp near 0x404d1c ; VA=006EAF40
c3_at 0x9f26, 2, jmp short 0x6eaf37 ; VA=006EAF45
c3_at 0x9f28, 1, pop edi ; VA=006EAF47
c3_at 0x9f29, 1, pop esi ; VA=006EAF48
c3_at 0x9f2a, 1, pop ebx ; VA=006EAF49
c3_at 0x9f2b, 1, pop ecx ; VA=006EAF4A
c3_at 0x9f2c, 1, pop ebp ; VA=006EAF4B
c3_at 0x9f2d, 3, ret 0xc ; VA=006EAF4C
opaque 0x9f30, 0x2ea34f, 0x1
c3_at 0x9f31, 1, push ebp ; VA=006EAF50
c3_at 0x9f32, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAF51
c3_at 0x9f34, 1, push ebx ; VA=006EAF53
c3_at 0x9f35, 1, push esi ; VA=006EAF54
c3_at 0x9f36, 3, mov esi, dword [byte ebp + 0xc] ; VA=006EAF55
c3_at 0x9f39, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAF58
c3_at 0x9f3c, 5, call near 0x705944 ; VA=006EAF5B
c3_at 0x9f41, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAF60
c3_at 0x9f43, 5, call near 0x70643c ; VA=006EAF62
c3_at 0x9f48, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAF67
c3_at 0x9f4a, 2, je short 0x6eaf8a ; VA=006EAF69
c3_at 0x9f4c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EAF6B
c3_at 0x9f4e, 2, jl short 0x6eaf8a ; VA=006EAF6D
c3_at 0x9f50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAF6F
c3_at 0x9f52, 5, call near 0x8959b0 ; VA=006EAF71
c3_at 0x9f57, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006EAF76
c3_at 0x9f59, 2, jge short 0x6eaf8a ; VA=006EAF78
c3_at 0x9f5b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAF7A
c3_at 0x9f5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAF7C
c3_at 0x9f5f, 5, call near 0x895d5c ; VA=006EAF7E
c3_at 0x9f64, 5, call near 0x895594 ; VA=006EAF83
c3_at 0x9f69, 2, jmp short 0x6eaf8c ; VA=006EAF88
c3_at 0x9f6b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAF8A
c3_at 0x9f6d, 1, pop esi ; VA=006EAF8C
c3_at 0x9f6e, 1, pop ebx ; VA=006EAF8D
c3_at 0x9f6f, 1, pop ebp ; VA=006EAF8E
c3_at 0x9f70, 3, ret 8 ; VA=006EAF8F
    D7_linker_align 2
c3_at 0x9f75, 1, push ebp ; VA=006EAF94
c3_at 0x9f76, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAF95
c3_at 0x9f78, 1, push ecx ; VA=006EAF97
c3_at 0x9f79, 1, push ebx ; VA=006EAF98
c3_at 0x9f7a, 1, push esi ; VA=006EAF99
c3_at 0x9f7b, 3, mov esi, dword [byte ebp + 0xc] ; VA=006EAF9A
c3_at 0x9f7e, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAF9D
c3_at 0x9f81, 5, call near 0x705944 ; VA=006EAFA0
c3_at 0x9f86, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAFA5
c3_at 0x9f88, 5, call near 0x70643c ; VA=006EAFA7
c3_at 0x9f8d, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAFAC
c3_at 0x9f8f, 2, je short 0x6eafd3 ; VA=006EAFAE
c3_at 0x9f91, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EAFB0
c3_at 0x9f93, 2, jl short 0x6eafd3 ; VA=006EAFB2
c3_at 0x9f95, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAFB4
c3_at 0x9f97, 5, call near 0x8959b0 ; VA=006EAFB6
c3_at 0x9f9c, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006EAFBB
c3_at 0x9f9e, 2, jge short 0x6eafd3 ; VA=006EAFBD
c3_at 0x9fa0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EAFBF
c3_at 0x9fa2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EAFC1
c3_at 0x9fa4, 5, call near 0x895d5c ; VA=006EAFC3
c3_at 0x9fa9, 5, call near 0x8955a0 ; VA=006EAFC8
c3_at 0x9fae, 3, fstp dword [byte ebp - 4] ; VA=006EAFCD
c3_at 0x9fb1, 1, wait ; VA=006EAFD0
c3_at 0x9fb2, 2, jmp short 0x6eafd8 ; VA=006EAFD1
c3_at 0x9fb4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EAFD3
c3_at 0x9fb6, 3, mov dword [byte ebp - 4], eax ; VA=006EAFD5
c3_at 0x9fb9, 3, fld dword [byte ebp - 4] ; VA=006EAFD8
c3_at 0x9fbc, 1, pop esi ; VA=006EAFDB
c3_at 0x9fbd, 1, pop ebx ; VA=006EAFDC
c3_at 0x9fbe, 1, pop ecx ; VA=006EAFDD
c3_at 0x9fbf, 1, pop ebp ; VA=006EAFDE
c3_at 0x9fc0, 3, ret 8 ; VA=006EAFDF
    D7_linker_align 2
c3_at 0x9fc5, 1, push ebp ; VA=006EAFE4
c3_at 0x9fc6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EAFE5
c3_at 0x9fc8, 1, push ebx ; VA=006EAFE7
c3_at 0x9fc9, 1, push esi ; VA=006EAFE8
c3_at 0x9fca, 3, mov esi, dword [byte ebp + 0xc] ; VA=006EAFE9
c3_at 0x9fcd, 3, mov ebx, dword [byte ebp + 8] ; VA=006EAFEC
c3_at 0x9fd0, 5, call near 0x705944 ; VA=006EAFEF
c3_at 0x9fd5, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EAFF4
c3_at 0x9fd7, 5, call near 0x70643c ; VA=006EAFF6
c3_at 0x9fdc, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EAFFB
c3_at 0x9fde, 2, je short 0x6eb01e ; VA=006EAFFD
c3_at 0x9fe0, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EAFFF
c3_at 0x9fe2, 2, jl short 0x6eb01e ; VA=006EB001
c3_at 0x9fe4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB003
c3_at 0x9fe6, 5, call near 0x8959b0 ; VA=006EB005
c3_at 0x9feb, 2, c3rr 0x3b, esi, eax ; cmp esi, eax ; VA=006EB00A
c3_at 0x9fed, 2, jge short 0x6eb01e ; VA=006EB00C
c3_at 0x9fef, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB00E
c3_at 0x9ff1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB010
c3_at 0x9ff3, 5, call near 0x895d5c ; VA=006EB012
c3_at 0x9ff8, 5, call near 0x89554c ; VA=006EB017
c3_at 0x9ffd, 2, jmp short 0x6eb020 ; VA=006EB01C
c3_at 0x9fff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB01E
c3_at 0xa001, 1, pop esi ; VA=006EB020
c3_at 0xa002, 1, pop ebx ; VA=006EB021
c3_at 0xa003, 1, pop ebp ; VA=006EB022
c3_at 0xa004, 3, ret 8 ; VA=006EB023
    D7_linker_align 2
c3_at 0xa009, 1, push ebp ; VA=006EB028
c3_at 0xa00a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB029
c3_at 0xa00c, 1, push ebx ; VA=006EB02B
c3_at 0xa00d, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB02C
c3_at 0xa010, 5, call near 0x705944 ; VA=006EB02F
c3_at 0xa015, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB034
c3_at 0xa017, 5, call near 0x70643c ; VA=006EB036
c3_at 0xa01c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB03B
c3_at 0xa01e, 2, je short 0x6eb048 ; VA=006EB03D
c3_at 0xa020, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB03F
c3_at 0xa022, 5, call near 0x8959b0 ; VA=006EB041
c3_at 0xa027, 2, jmp short 0x6eb04a ; VA=006EB046
c3_at 0xa029, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB048
c3_at 0xa02b, 1, pop ebx ; VA=006EB04A
c3_at 0xa02c, 1, pop ebp ; VA=006EB04B
c3_at 0xa02d, 3, ret 4 ; VA=006EB04C
    D7_linker_align 1
c3_at 0xa031, 1, push ebp ; VA=006EB050
c3_at 0xa032, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB051
c3_at 0xa034, 5, call near 0x705944 ; VA=006EB053
c3_at 0xa039, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EB058
c3_at 0xa03d, 2, je short 0x6eb07d ; VA=006EB05C
c3_at 0xa03f, 5, call near 0x705944 ; VA=006EB05E
c3_at 0xa044, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB063
c3_at 0xa047, 3, mov edx, dword [byte ebp + 8] ; VA=006EB066
c3_at 0xa04a, 5, call near 0x8959f8 ; VA=006EB069
c3_at 0xa04f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB06E
c3_at 0xa051, 2, jne short 0x6eb076 ; VA=006EB070
c3_at 0xa053, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB072
c3_at 0xa055, 2, jmp short 0x6eb07f ; VA=006EB074
c3_at 0xa057, 5, call near 0x8959b0 ; VA=006EB076
c3_at 0xa05c, 2, jmp short 0x6eb07f ; VA=006EB07B
c3_at 0xa05e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB07D
c3_at 0xa060, 1, pop ebp ; VA=006EB07F
c3_at 0xa061, 3, ret 4 ; VA=006EB080
    D7_linker_align 1
c3_at 0xa065, 1, push ebp ; VA=006EB084
c3_at 0xa066, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB085
c3_at 0xa068, 1, push ebx ; VA=006EB087
c3_at 0xa069, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB088
c3_at 0xa06c, 5, call near 0x705944 ; VA=006EB08B
c3_at 0xa071, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EB090
c3_at 0xa075, 2, je short 0x6eb0c9 ; VA=006EB094
c3_at 0xa077, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EB096
c3_at 0xa079, 2, jl short 0x6eb0c9 ; VA=006EB098
c3_at 0xa07b, 5, call near 0x705944 ; VA=006EB09A
c3_at 0xa080, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB09F
c3_at 0xa083, 5, call near 0x8959b0 ; VA=006EB0A2
c3_at 0xa088, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EB0A7
c3_at 0xa08a, 2, jge short 0x6eb0c9 ; VA=006EB0A9
c3_at 0xa08c, 5, call near 0x705944 ; VA=006EB0AB
c3_at 0xa091, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB0B0
c3_at 0xa094, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB0B3
c3_at 0xa096, 5, call near 0x895d5c ; VA=006EB0B5
c3_at 0xa09b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB0BA
c3_at 0xa09d, 2, jne short 0x6eb0c2 ; VA=006EB0BC
c3_at 0xa09f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB0BE
c3_at 0xa0a1, 2, jmp short 0x6eb0cb ; VA=006EB0C0
c3_at 0xa0a3, 5, call near 0x8959b0 ; VA=006EB0C2
c3_at 0xa0a8, 2, jmp short 0x6eb0cb ; VA=006EB0C7
c3_at 0xa0aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB0C9
c3_at 0xa0ac, 1, pop ebx ; VA=006EB0CB
c3_at 0xa0ad, 1, pop ebp ; VA=006EB0CC
c3_at 0xa0ae, 3, ret 4 ; VA=006EB0CD
c3_at 0xa0b1, 1, push ebp ; VA=006EB0D0
c3_at 0xa0b2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB0D1
c3_at 0xa0b4, 1, push ebx ; VA=006EB0D3
c3_at 0xa0b5, 1, push esi ; VA=006EB0D4
c3_at 0xa0b6, 3, mov esi, dword [byte ebp + 8] ; VA=006EB0D5
c3_at 0xa0b9, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EB0D8
c3_at 0xa0bc, 5, call near 0x705944 ; VA=006EB0DB
c3_at 0xa0c1, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB0E0
c3_at 0xa0c3, 5, call near 0x70643c ; VA=006EB0E2
c3_at 0xa0c8, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB0E7
c3_at 0xa0ca, 2, je short 0x6eb0f7 ; VA=006EB0E9
c3_at 0xa0cc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB0EB
c3_at 0xa0ce, 3, mov edx, dword [byte ebx + 0x14] ; VA=006EB0ED
c3_at 0xa0d1, 5, call near 0x405454 ; VA=006EB0F0
c3_at 0xa0d6, 2, jmp short 0x6eb0fe ; VA=006EB0F5
c3_at 0xa0d8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB0F7
c3_at 0xa0da, 5, call near 0x405400 ; VA=006EB0F9
c3_at 0xa0df, 1, pop esi ; VA=006EB0FE
c3_at 0xa0e0, 1, pop ebx ; VA=006EB0FF
c3_at 0xa0e1, 1, pop ebp ; VA=006EB100
c3_at 0xa0e2, 3, ret 8 ; VA=006EB101
c3_at 0xa0e5, 1, push ebp ; VA=006EB104
c3_at 0xa0e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB105
c3_at 0xa0e8, 1, push ebx ; VA=006EB107
c3_at 0xa0e9, 1, push esi ; VA=006EB108
c3_at 0xa0ea, 1, push edi ; VA=006EB109
c3_at 0xa0eb, 3, mov edi, dword [byte ebp + 8] ; VA=006EB10A
c3_at 0xa0ee, 3, mov esi, dword [byte ebp + 0x10] ; VA=006EB10D
c3_at 0xa0f1, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EB110
c3_at 0xa0f4, 5, call near 0x705944 ; VA=006EB113
c3_at 0xa0f9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB118
c3_at 0xa0fb, 5, call near 0x70643c ; VA=006EB11A
c3_at 0xa100, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB11F
c3_at 0xa102, 2, je short 0x6eb159 ; VA=006EB121
c3_at 0xa104, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB123
c3_at 0xa106, 5, call near 0x8959b0 ; VA=006EB125
c3_at 0xa10b, 1, cdq ; VA=006EB12A
c3_at 0xa10c, 1, push edx ; VA=006EB12B
c3_at 0xa10d, 1, push eax ; VA=006EB12C
c3_at 0xa10e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB12D
c3_at 0xa110, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EB12F
c3_at 0xa112, 4, cmp edx, dword [byte esp + 4] ; VA=006EB131
c3_at 0xa116, 2, jne short 0x6eb140 ; VA=006EB135
c3_at 0xa118, 3, cmp eax, dword [esp] ; VA=006EB137
c3_at 0xa11b, 1, pop edx ; VA=006EB13A
c3_at 0xa11c, 1, pop eax ; VA=006EB13B
c3_at 0xa11d, 2, jae short 0x6eb159 ; VA=006EB13C
c3_at 0xa11f, 2, jmp short 0x6eb144 ; VA=006EB13E
c3_at 0xa121, 1, pop edx ; VA=006EB140
c3_at 0xa122, 1, pop eax ; VA=006EB141
c3_at 0xa123, 2, jge short 0x6eb159 ; VA=006EB142
c3_at 0xa125, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB144
c3_at 0xa127, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB146
c3_at 0xa129, 5, call near 0x895d5c ; VA=006EB148
c3_at 0xa12e, 3, mov edx, dword [byte eax + 0x14] ; VA=006EB14D
c3_at 0xa131, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EB150
c3_at 0xa133, 5, call near 0x405454 ; VA=006EB152
c3_at 0xa138, 2, jmp short 0x6eb160 ; VA=006EB157
c3_at 0xa13a, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EB159
c3_at 0xa13c, 5, call near 0x405400 ; VA=006EB15B
c3_at 0xa141, 1, pop edi ; VA=006EB160
c3_at 0xa142, 1, pop esi ; VA=006EB161
c3_at 0xa143, 1, pop ebx ; VA=006EB162
c3_at 0xa144, 1, pop ebp ; VA=006EB163
c3_at 0xa145, 3, ret 0xc ; VA=006EB164
opaque 0xa148, 0x2ea567, 0x1
c3_at 0xa149, 1, push ebp ; VA=006EB168
c3_at 0xa14a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB169
c3_at 0xa14c, 1, push ebx ; VA=006EB16B
c3_at 0xa14d, 1, push esi ; VA=006EB16C
c3_at 0xa14e, 3, mov esi, dword [byte ebp + 8] ; VA=006EB16D
c3_at 0xa151, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006EB170
c3_at 0xa154, 5, call near 0x705944 ; VA=006EB173
c3_at 0xa159, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB178
c3_at 0xa15b, 5, call near 0x70643c ; VA=006EB17A
c3_at 0xa160, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB17F
c3_at 0xa162, 2, je short 0x6eb18e ; VA=006EB181
c3_at 0xa164, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB183
c3_at 0xa166, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB185
c3_at 0xa168, 5, call near 0x895d70 ; VA=006EB187
c3_at 0xa16d, 2, jmp short 0x6eb195 ; VA=006EB18C
c3_at 0xa16f, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB18E
c3_at 0xa171, 5, call near 0x405400 ; VA=006EB190
c3_at 0xa176, 1, pop esi ; VA=006EB195
c3_at 0xa177, 1, pop ebx ; VA=006EB196
c3_at 0xa178, 1, pop ebp ; VA=006EB197
c3_at 0xa179, 3, ret 8 ; VA=006EB198
    D7_linker_align 1
c3_at 0xa17d, 5, call near 0x705944 ; VA=006EB19C
c3_at 0xa182, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB1A1
c3_at 0xa185, 1, ret ; VA=006EB1A4
    D7_linker_align 3
c3_at 0xa189, 1, push ebp ; VA=006EB1A8
c3_at 0xa18a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB1A9
c3_at 0xa18c, 1, push ebx ; VA=006EB1AB
c3_at 0xa18d, 1, push esi ; VA=006EB1AC
c3_at 0xa18e, 1, push edi ; VA=006EB1AD
c3_at 0xa18f, 3, mov edi, dword [byte ebp + 8] ; VA=006EB1AE
c3_at 0xa192, 3, or esi, strict byte 0xffffffff ; VA=006EB1B1
c3_at 0xa195, 5, call near 0x705944 ; VA=006EB1B4
c3_at 0xa19a, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006EB1B9
c3_at 0xa19c, 5, call near 0x70643c ; VA=006EB1BB
c3_at 0xa1a1, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB1C0
c3_at 0xa1a3, 2, je short 0x6eb1f8 ; VA=006EB1C2
c3_at 0xa1a5, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EB1C4
c3_at 0xa1a7, 5, call near 0x8959b0 ; VA=006EB1C6
c3_at 0xa1ac, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB1CB
c3_at 0xa1ae, 1, dec ebx ; VA=006EB1CD
c3_at 0xa1af, 3, cmp ebx, strict byte 0 ; VA=006EB1CE
c3_at 0xa1b2, 2, jl short 0x6eb1f8 ; VA=006EB1D1
c3_at 0xa1b4, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB1D3
c3_at 0xa1b6, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006EB1D5
c3_at 0xa1b8, 5, call near 0x895d5c ; VA=006EB1D7
c3_at 0xa1bd, 3, mov eax, dword [byte eax + 0x14] ; VA=006EB1DC
c3_at 0xa1c0, 3, or edx, strict byte 0xffffffff ; VA=006EB1DF
c3_at 0xa1c3, 5, call near 0x40c9b4 ; VA=006EB1E2
c3_at 0xa1c8, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006EB1E7
c3_at 0xa1ca, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB1E9
c3_at 0xa1cc, 5, call near 0x43a1f4 ; VA=006EB1EB
c3_at 0xa1d1, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EB1F0
c3_at 0xa1d3, 1, dec ebx ; VA=006EB1F2
c3_at 0xa1d4, 3, cmp ebx, strict byte -1 ; VA=006EB1F3
c3_at 0xa1d7, 2, jne short 0x6eb1d3 ; VA=006EB1F6
c3_at 0xa1d9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EB1F8
c3_at 0xa1db, 1, pop edi ; VA=006EB1FA
c3_at 0xa1dc, 1, pop esi ; VA=006EB1FB
c3_at 0xa1dd, 1, pop ebx ; VA=006EB1FC
c3_at 0xa1de, 1, pop ebp ; VA=006EB1FD
c3_at 0xa1df, 3, ret 4 ; VA=006EB1FE
opaque 0xa1e2, 0x2ea601, 0x3
c3_at 0xa1e5, 1, push ebp ; VA=006EB204
c3_at 0xa1e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB205
c3_at 0xa1e8, 2, push strict byte 0 ; VA=006EB207
c3_at 0xa1ea, 1, push ebx ; VA=006EB209
c3_at 0xa1eb, 1, push esi ; VA=006EB20A
c3_at 0xa1ec, 1, push edi ; VA=006EB20B
c3_at 0xa1ed, 3, mov edi, dword [byte ebp + 0xc] ; VA=006EB20C
c3_at 0xa1f0, 3, mov esi, dword [byte ebp + 8] ; VA=006EB20F
c3_at 0xa1f3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB212
c3_at 0xa1f5, 1, push ebp ; VA=006EB214
c3_at 0xa1f6, 5, push strict dword 0x6eb289 ; VA=006EB215
c3_at 0xa1fb, 3, push dword fs:[eax] ; VA=006EB21A
c3_at 0xa1fe, 3, mov dword fs:[eax], esp ; VA=006EB21D
c3_at 0xa201, 5, call near 0x705944 ; VA=006EB220
c3_at 0xa206, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EB225
c3_at 0xa20a, 2, je short 0x6eb270 ; VA=006EB229
c3_at 0xa20c, 5, call near 0x705944 ; VA=006EB22B
c3_at 0xa211, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB230
c3_at 0xa214, 5, call near 0x8959b0 ; VA=006EB233
c3_at 0xa219, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB238
c3_at 0xa21b, 1, dec ebx ; VA=006EB23A
c3_at 0xa21c, 3, cmp ebx, strict byte 0 ; VA=006EB23B
c3_at 0xa21f, 2, jl short 0x6eb270 ; VA=006EB23E
c3_at 0xa221, 3, lea eax, [byte ebp - 4] ; VA=006EB240
c3_at 0xa224, 1, push eax ; VA=006EB243
c3_at 0xa225, 5, call near 0x705944 ; VA=006EB244
c3_at 0xa22a, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB249
c3_at 0xa22d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB24C
c3_at 0xa22f, 5, call near 0x895d5c ; VA=006EB24E
c3_at 0xa234, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EB253
c3_at 0xa236, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB255
c3_at 0xa238, 5, call near 0x896bac ; VA=006EB257
c3_at 0xa23d, 3, mov eax, dword [byte ebp - 4] ; VA=006EB25C
c3_at 0xa240, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006EB25F
c3_at 0xa242, 5, call near 0x40be30 ; VA=006EB261
c3_at 0xa247, 2, c3rr 0x84, al, al ; test al, al ; VA=006EB266
c3_at 0xa249, 2, jne short 0x6eb273 ; VA=006EB268
c3_at 0xa24b, 1, dec ebx ; VA=006EB26A
c3_at 0xa24c, 3, cmp ebx, strict byte -1 ; VA=006EB26B
c3_at 0xa24f, 2, jne short 0x6eb240 ; VA=006EB26E
c3_at 0xa251, 3, or ebx, strict byte 0xffffffff ; VA=006EB270
c3_at 0xa254, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB273
c3_at 0xa256, 1, pop edx ; VA=006EB275
c3_at 0xa257, 1, pop ecx ; VA=006EB276
c3_at 0xa258, 1, pop ecx ; VA=006EB277
c3_at 0xa259, 3, mov dword fs:[eax], edx ; VA=006EB278
c3_at 0xa25c, 5, push strict dword 0x6eb290 ; VA=006EB27B
c3_at 0xa261, 3, lea eax, [byte ebp - 4] ; VA=006EB280
c3_at 0xa264, 5, call near 0x405400 ; VA=006EB283
c3_at 0xa269, 1, ret ; VA=006EB288
opaque 0xa26a, 0x2ea689, 0x13
c3_at 0xa27d, 1, push ebp ; VA=006EB29C
c3_at 0xa27e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB29D
c3_at 0xa280, 2, push strict byte 0 ; VA=006EB29F
c3_at 0xa282, 2, push strict byte 0 ; VA=006EB2A1
c3_at 0xa284, 1, push ebx ; VA=006EB2A3
c3_at 0xa285, 1, push esi ; VA=006EB2A4
c3_at 0xa286, 1, push edi ; VA=006EB2A5
c3_at 0xa287, 3, mov edi, dword [byte ebp + 0xc] ; VA=006EB2A6
c3_at 0xa28a, 3, mov esi, dword [byte ebp + 8] ; VA=006EB2A9
c3_at 0xa28d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB2AC
c3_at 0xa28f, 1, push ebp ; VA=006EB2AE
c3_at 0xa290, 5, push strict dword 0x6eb375 ; VA=006EB2AF
c3_at 0xa295, 3, push dword fs:[eax] ; VA=006EB2B4
c3_at 0xa298, 3, mov dword fs:[eax], esp ; VA=006EB2B7
c3_at 0xa29b, 5, call near 0x705944 ; VA=006EB2BA
c3_at 0xa2a0, 4, cmp dword [byte eax + 0x74], strict byte 0 ; VA=006EB2BF
c3_at 0xa2a4, 6, je near 0x6eb357 ; VA=006EB2C3
c3_at 0xa2aa, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006EB2C9
c3_at 0xa2ac, 2, jne short 0x6eb30c ; VA=006EB2CB
c3_at 0xa2ae, 5, call near 0x705944 ; VA=006EB2CD
c3_at 0xa2b3, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB2D2
c3_at 0xa2b6, 5, call near 0x8959b0 ; VA=006EB2D5
c3_at 0xa2bb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB2DA
c3_at 0xa2bd, 1, dec ebx ; VA=006EB2DC
c3_at 0xa2be, 3, cmp ebx, strict byte 0 ; VA=006EB2DD
c3_at 0xa2c1, 2, jl short 0x6eb357 ; VA=006EB2E0
c3_at 0xa2c3, 3, lea eax, [byte ebp - 8] ; VA=006EB2E2
c3_at 0xa2c6, 1, push eax ; VA=006EB2E5
c3_at 0xa2c7, 5, call near 0x705944 ; VA=006EB2E6
c3_at 0xa2cc, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB2EB
c3_at 0xa2cf, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB2EE
c3_at 0xa2d1, 5, call near 0x895d5c ; VA=006EB2F0
c3_at 0xa2d6, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EB2F5
c3_at 0xa2d8, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB2F7
c3_at 0xa2da, 5, call near 0x896bac ; VA=006EB2F9
c3_at 0xa2df, 4, cmp dword [byte ebp - 8], strict byte 0 ; VA=006EB2FE
c3_at 0xa2e3, 2, jne short 0x6eb35a ; VA=006EB302
c3_at 0xa2e5, 1, dec ebx ; VA=006EB304
c3_at 0xa2e6, 3, cmp ebx, strict byte -1 ; VA=006EB305
c3_at 0xa2e9, 2, jne short 0x6eb2e2 ; VA=006EB308
c3_at 0xa2eb, 2, jmp short 0x6eb357 ; VA=006EB30A
c3_at 0xa2ed, 5, call near 0x705944 ; VA=006EB30C
c3_at 0xa2f2, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB311
c3_at 0xa2f5, 5, call near 0x8959b0 ; VA=006EB314
c3_at 0xa2fa, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB319
c3_at 0xa2fc, 1, dec ebx ; VA=006EB31B
c3_at 0xa2fd, 3, cmp ebx, strict byte 0 ; VA=006EB31C
c3_at 0xa300, 2, jl short 0x6eb357 ; VA=006EB31F
c3_at 0xa302, 3, lea eax, [byte ebp - 4] ; VA=006EB321
c3_at 0xa305, 1, push eax ; VA=006EB324
c3_at 0xa306, 5, call near 0x705944 ; VA=006EB325
c3_at 0xa30b, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB32A
c3_at 0xa30e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB32D
c3_at 0xa310, 5, call near 0x895d5c ; VA=006EB32F
c3_at 0xa315, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EB334
c3_at 0xa317, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EB336
c3_at 0xa319, 5, call near 0x896bac ; VA=006EB338
c3_at 0xa31e, 4, cmp dword [byte ebp - 4], strict byte 0 ; VA=006EB33D
c3_at 0xa322, 2, je short 0x6eb351 ; VA=006EB341
c3_at 0xa324, 2, c3rr 0x8b, edx, edi ; mov edx, edi ; VA=006EB343
c3_at 0xa326, 3, mov eax, dword [byte ebp - 4] ; VA=006EB345
c3_at 0xa329, 5, call near 0x40be30 ; VA=006EB348
c3_at 0xa32e, 2, c3rr 0x84, al, al ; test al, al ; VA=006EB34D
c3_at 0xa330, 2, je short 0x6eb35a ; VA=006EB34F
c3_at 0xa332, 1, dec ebx ; VA=006EB351
c3_at 0xa333, 3, cmp ebx, strict byte -1 ; VA=006EB352
c3_at 0xa336, 2, jne short 0x6eb321 ; VA=006EB355
c3_at 0xa338, 3, or ebx, strict byte 0xffffffff ; VA=006EB357
c3_at 0xa33b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB35A
c3_at 0xa33d, 1, pop edx ; VA=006EB35C
c3_at 0xa33e, 1, pop ecx ; VA=006EB35D
c3_at 0xa33f, 1, pop ecx ; VA=006EB35E
c3_at 0xa340, 3, mov dword fs:[eax], edx ; VA=006EB35F
c3_at 0xa343, 5, push strict dword 0x6eb37c ; VA=006EB362
c3_at 0xa348, 3, lea eax, [byte ebp - 8] ; VA=006EB367
c3_at 0xa34b, 5, mov edx, strict dword 2 ; VA=006EB36A
c3_at 0xa350, 5, call near 0x405424 ; VA=006EB36F
c3_at 0xa355, 1, ret ; VA=006EB374
opaque 0xa356, 0x2ea775, 0x13
c3_at 0xa369, 1, push ebp ; VA=006EB388
c3_at 0xa36a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB389
c3_at 0xa36c, 1, push ebx ; VA=006EB38B
c3_at 0xa36d, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB38C
c3_at 0xa370, 5, call near 0x705944 ; VA=006EB38F
c3_at 0xa375, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB394
c3_at 0xa377, 5, call near 0x70643c ; VA=006EB396
c3_at 0xa37c, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB39B
c3_at 0xa37e, 2, je short 0x6eb3b5 ; VA=006EB39D
c3_at 0xa380, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EB39F
c3_at 0xa383, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB3A2
c3_at 0xa385, 5, call near 0x895430 ; VA=006EB3A4
c3_at 0xa38a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB3A9
c3_at 0xa38c, 5, call near 0x705944 ; VA=006EB3AB
c3_at 0xa391, 3, mov dword [byte eax + 0x74], ebx ; VA=006EB3B0
c3_at 0xa394, 2, jmp short 0x6eb3bf ; VA=006EB3B3
c3_at 0xa396, 5, call near 0x705944 ; VA=006EB3B5
c3_at 0xa39b, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EB3BA
c3_at 0xa39d, 3, mov dword [byte eax + 0x74], edx ; VA=006EB3BC
c3_at 0xa3a0, 5, call near 0x705944 ; VA=006EB3BF
c3_at 0xa3a5, 3, mov eax, dword [byte eax + 0x74] ; VA=006EB3C4
c3_at 0xa3a8, 1, pop ebx ; VA=006EB3C7
c3_at 0xa3a9, 1, pop ebp ; VA=006EB3C8
c3_at 0xa3aa, 3, ret 8 ; VA=006EB3C9
c3_at 0xa3ad, 1, push ebp ; VA=006EB3CC
c3_at 0xa3ae, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB3CD
c3_at 0xa3b0, 1, push ebx ; VA=006EB3CF
c3_at 0xa3b1, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB3D0
c3_at 0xa3b4, 5, call near 0x705944 ; VA=006EB3D3
c3_at 0xa3b9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB3D8
c3_at 0xa3bb, 5, call near 0x70643c ; VA=006EB3DA
c3_at 0xa3c0, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB3DF
c3_at 0xa3c2, 2, je short 0x6eb3f6 ; VA=006EB3E1
c3_at 0xa3c4, 4, cmp dword [byte ebx + 4], strict byte 0 ; VA=006EB3E3
c3_at 0xa3c8, 2, je short 0x6eb3f6 ; VA=006EB3E7
c3_at 0xa3ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB3E9
c3_at 0xa3cc, 3, mov edx, dword [byte eax + 4] ; VA=006EB3EB
c3_at 0xa3cf, 1, xchg edx, eax ; VA=006EB3EE
c3_at 0xa3d0, 5, call near 0x898470 ; VA=006EB3EF
c3_at 0xa3d5, 2, jmp short 0x6eb3f9 ; VA=006EB3F4
c3_at 0xa3d7, 3, or eax, strict byte 0xffffffff ; VA=006EB3F6
c3_at 0xa3da, 1, pop ebx ; VA=006EB3F9
c3_at 0xa3db, 1, pop ebp ; VA=006EB3FA
c3_at 0xa3dc, 3, ret 4 ; VA=006EB3FB
    D7_linker_align 2
c3_at 0xa3e1, 1, push ebp ; VA=006EB400
c3_at 0xa3e2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB401
c3_at 0xa3e4, 1, push ebx ; VA=006EB403
c3_at 0xa3e5, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB404
c3_at 0xa3e8, 5, call near 0x705944 ; VA=006EB407
c3_at 0xa3ed, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB40C
c3_at 0xa3ef, 5, call near 0x70643c ; VA=006EB40E
c3_at 0xa3f4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB413
c3_at 0xa3f6, 2, je short 0x6eb41c ; VA=006EB415
c3_at 0xa3f8, 3, mov eax, dword [byte ebx + 4] ; VA=006EB417
c3_at 0xa3fb, 2, jmp short 0x6eb41e ; VA=006EB41A
c3_at 0xa3fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB41C
c3_at 0xa3ff, 1, pop ebx ; VA=006EB41E
c3_at 0xa400, 1, pop ebp ; VA=006EB41F
c3_at 0xa401, 3, ret 4 ; VA=006EB420
    D7_linker_align 1
c3_at 0xa405, 1, push ebp ; VA=006EB424
c3_at 0xa406, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EB425
c3_at 0xa408, 1, push ebx ; VA=006EB427
c3_at 0xa409, 3, mov ebx, dword [byte ebp + 8] ; VA=006EB428
c3_at 0xa40c, 5, call near 0x705944 ; VA=006EB42B
c3_at 0xa411, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EB430
c3_at 0xa413, 5, call near 0x70643c ; VA=006EB432
c3_at 0xa418, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EB437
c3_at 0xa41a, 2, je short 0x6eb447 ; VA=006EB439
c3_at 0xa41c, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EB43B
c3_at 0xa41f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB43E
c3_at 0xa421, 5, call near 0x89847c ; VA=006EB440
c3_at 0xa426, 2, jmp short 0x6eb449 ; VA=006EB445
c3_at 0xa428, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EB447
c3_at 0xa42a, 1, pop ebx ; VA=006EB449
c3_at 0xa42b, 1, pop ebp ; VA=006EB44A
c3_at 0xa42c, 3, ret 8 ; VA=006EB44B
    D7_linker_align 2
opaque 0xa431, 0x2ea850, 0x2e
    D7_linker_align 2
opaque 0xa461, 0x2ea880, 0x8
    dd C3_class_TDebugPoint_6eb4d4_vmtSelfPtr
    dd C3_class_TDebugPoint_6eb4d4_vmtIntfTable
    dd C3_class_TDebugPoint_6eb4d4_vmtAutoTable
    dd C3_class_TDebugPoint_6eb4d4_vmtInitTable
    dd C3_class_TDebugPoint_6eb4d4_vmtTypeInfo
    dd C3_class_TDebugPoint_6eb4d4_vmtFieldTable
    dd C3_class_TDebugPoint_6eb4d4_vmtMethodTable
    dd C3_class_TDebugPoint_6eb4d4_vmtDynamicTable
    dd C3_class_TDebugPoint_6eb4d4_vmtClassName
    dd 48 ; XDScriptDebug.TDebugPoint.instance_size
    dd C3_class_TDebugPoint_6eb4d4_vmtParent
    dd C3_class_TDebugPoint_6eb4d4_vmtSafeCallException
    dd C3_class_TDebugPoint_6eb4d4_vmtAfterConstruction
    dd C3_class_TDebugPoint_6eb4d4_vmtBeforeDestruction
    dd C3_class_TDebugPoint_6eb4d4_vmtDispatch
    dd C3_class_TDebugPoint_6eb4d4_vmtDefaultHandler
    dd C3_class_TDebugPoint_6eb4d4_vmtNewInstance
    dd C3_class_TDebugPoint_6eb4d4_vmtFreeInstance
    dd C3_class_TDebugPoint_6eb4d4_vmtDestroy
    dw D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_6eb4d4
    dd D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_6eb4d4
    dd D7_reflect_TDebugPoint_2e_init_5b__2d_1_5d__2e_count_6eb4d4
    dd D7_reflect_TDebugPoint_2e_init_5b_0_5d__2e_type_2d_cell_6eb4d4
    dd D7_reflect_TDebugPoint_2e_init_5b_0_5d__2e_field_2d_offset_6eb4d4
    db 11, "TDebugPoint" ; XDScriptDebug.TDebugPoint.class_name
opaque 0xa4d3, 0x2ea8f2, 0x2
    dd C3_class_TXDebugLines_6eb540_vmtSelfPtr
    dd C3_class_TXDebugLines_6eb540_vmtIntfTable
    dd C3_class_TXDebugLines_6eb540_vmtAutoTable
    dd C3_class_TXDebugLines_6eb540_vmtInitTable
    dd C3_class_TXDebugLines_6eb540_vmtTypeInfo
    dd C3_class_TXDebugLines_6eb540_vmtFieldTable
    dd C3_class_TXDebugLines_6eb540_vmtMethodTable
    dd C3_class_TXDebugLines_6eb540_vmtDynamicTable
    dd C3_class_TXDebugLines_6eb540_vmtClassName
opaque 0xa4f9, 0x2ea918, 0x4
    dd C3_class_TXDebugLines_6eb540_vmtParent
    dd C3_class_TXDebugLines_6eb540_vmtSafeCallException
    dd C3_class_TXDebugLines_6eb540_vmtAfterConstruction
    dd C3_class_TXDebugLines_6eb540_vmtBeforeDestruction
    dd C3_class_TXDebugLines_6eb540_vmtDispatch
    dd C3_class_TXDebugLines_6eb540_vmtDefaultHandler
    dd C3_class_TXDebugLines_6eb540_vmtNewInstance
    dd C3_class_TXDebugLines_6eb540_vmtFreeInstance
    dd C3_class_TXDebugLines_6eb540_vmtDestroy
    dd C3Declared27_GB006EBCC8_TX_M_c1029005 ; TXDebugLines.slot0 = GB006EBCC8.TX.M
    dd C3v_TXDebugLines_6eb540_slot1
    db 12, "TXDebugLines" ; D7_reflect_TXDebugLines_2e_class_5b__2d_1_5d__2e_name_6eb540
opaque 0xa536, 0x2ea955, 0x3
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtSelfPtr
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtIntfTable
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtAutoTable
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtInitTable
    dd C3Hdr28_1518e70d2b53 ; TXDebugLinesManager.vmtTypeInfo = tkClass.TXDebugLinesManager.kind
opaque 0xa54d, 0x2ea96c, 0x4
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtMethodTable
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtDynamicTable
    dd C3Hdr28_abe23e8075ba ; TXDebugLinesManager.vmtClassName = D7_reflect_TXDebugLinesManager_2e_class_5b__2d_1_5d__2e_name_6eb5a4
opaque 0xa55d, 0x2ea97c, 0x4
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtParent
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtSafeCallException
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtAfterConstruction
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtBeforeDestruction
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtDispatch
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtDefaultHandler
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtNewInstance
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtFreeInstance
    dd C3_class_TXDebugLinesManager_6eb5a4_vmtDestroy
    dd C3v_TXDebugLinesManager_6eb5a4_slot0
    dd C3v_TXDebugLinesManager_6eb5a4_slot1
    dd C3v_TXDebugLinesManager_6eb5a4_slot2
    dd C3v_TXDebugLinesManager_6eb5a4_slot3
    dd C3v_TXDebugLinesManager_6eb5a4_slot4
    dd C3v_TXDebugLinesManager_6eb5a4_slot5
    dd C3v_TXDebugLinesManager_6eb5a4_slot6
    dd C3Slot28d_GB0042EB5C_TX_M_ac4eb203 ; TXDebugLinesManager.slot7 = GB0042EB5C.TX.M (inherited from TComponent)
    dd C3v_TXDebugLinesManager_6eb5a4_slot8
    dd C3Method_Classes_TComponent_WriteState_59e911e0 ; TXDebugLinesManager.slot9 inherits TComponent.slot9 (Classes.TComponent.WriteState)
    dd C3v_TXDebugLinesManager_6eb5a4_slot10
    dd C3v_TXDebugLinesManager_6eb5a4_slot11
    dd C3Inherited27_GB008830EC_TXDebugLinesManager_sub_008830EC_6590ae72 ; TXDebugLinesManager.slot12 inherits TXTracerFXManager.slot12 (GB008830EC.TXDebugLinesManager.sub_008830EC)
opaque 0xa5b9, 0x2ea9d8, 0x18
    db 19, "TXDebugLinesManager" ; D7_reflect_TXDebugLinesManager_2e_class_5b__2d_1_5d__2e_name_6eb5a4
opaque 0xa5e5, 0x2eaa04, 0x8
    dd 0x6eb60c+4 ; tkClass.TXDebugLinesManager.self
    db 7 ; tkClass ; tkClass.TXDebugLinesManager.kind
    db 19, "TXDebugLinesManager" ; tkClass.TXDebugLinesManager.name
    dd 0x6eb5a4 ; tkClass.TXDebugLinesManager.vmt
    dd 0x881754 ; tkClass.TXDebugLinesManager.parent
    dw 2 ; published property count ; tkClass.TXDebugLinesManager.total_count
    db 13, "XDScriptDebug" ; tkClass.TXDebugLinesManager.unit
    dw 0 ; published property count ; tkClass.TXDebugLinesManager.own_count
opaque 0xa620, 0x2eaa3f, 0x1
c3_at 0xa621, 1, push ebx ; VA=006EB640
c3_at 0xa622, 1, push esi ; VA=006EB641
c3_at 0xa623, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EB642
c3_at 0xa625, 5, mov ecx, strict dword 0x6ebd30 ; VA=006EB644
c3_at 0xa62a, 5, mov edx, strict dword 0x6eb730 ; VA=006EB649
c3_at 0xa62f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB64E
c3_at 0xa631, 2, mov esi, dword [eax] ; VA=006EB650
c3_at 0xa633, 3, call dword [byte esi + 0x30] ; VA=006EB652
c3_at 0xa636, 5, mov ecx, strict dword 0x6ebda0 ; VA=006EB655
c3_at 0xa63b, 5, mov edx, strict dword 0x6eb768 ; VA=006EB65A
c3_at 0xa640, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB65F
c3_at 0xa642, 2, mov esi, dword [eax] ; VA=006EB661
c3_at 0xa644, 3, call dword [byte esi + 0x30] ; VA=006EB663
c3_at 0xa647, 5, mov ecx, strict dword 0x6ebe80 ; VA=006EB666
c3_at 0xa64c, 5, mov edx, strict dword 0x6eb7cc ; VA=006EB66B
c3_at 0xa651, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB670
c3_at 0xa653, 2, mov esi, dword [eax] ; VA=006EB672
c3_at 0xa655, 3, call dword [byte esi + 0x30] ; VA=006EB674
c3_at 0xa658, 5, mov ecx, strict dword 0x6ec364 ; VA=006EB677
c3_at 0xa65d, 5, mov edx, strict dword 0x6eb820 ; VA=006EB67C
c3_at 0xa662, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB681
c3_at 0xa664, 2, mov esi, dword [eax] ; VA=006EB683
c3_at 0xa666, 3, call dword [byte esi + 0x30] ; VA=006EB685
c3_at 0xa669, 5, mov ecx, strict dword 0x6ec668 ; VA=006EB688
c3_at 0xa66e, 5, mov edx, strict dword 0x6eb898 ; VA=006EB68D
c3_at 0xa673, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB692
c3_at 0xa675, 2, mov esi, dword [eax] ; VA=006EB694
c3_at 0xa677, 3, call dword [byte esi + 0x30] ; VA=006EB696
c3_at 0xa67a, 5, mov ecx, strict dword 0x6ec710 ; VA=006EB699
c3_at 0xa67f, 5, mov edx, strict dword 0x6eb8f8 ; VA=006EB69E
c3_at 0xa684, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6A3
c3_at 0xa686, 2, mov esi, dword [eax] ; VA=006EB6A5
c3_at 0xa688, 3, call dword [byte esi + 0x30] ; VA=006EB6A7
c3_at 0xa68b, 5, mov ecx, strict dword 0x6ec824 ; VA=006EB6AA
c3_at 0xa690, 5, mov edx, strict dword 0x6eb974 ; VA=006EB6AF
c3_at 0xa695, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6B4
c3_at 0xa697, 2, mov esi, dword [eax] ; VA=006EB6B6
c3_at 0xa699, 3, call dword [byte esi + 0x30] ; VA=006EB6B8
c3_at 0xa69c, 5, mov ecx, strict dword 0x6ec884 ; VA=006EB6BB
c3_at 0xa6a1, 5, mov edx, strict dword 0x6eb9a8 ; VA=006EB6C0
c3_at 0xa6a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6C5
c3_at 0xa6a8, 2, mov esi, dword [eax] ; VA=006EB6C7
c3_at 0xa6aa, 3, call dword [byte esi + 0x30] ; VA=006EB6C9
c3_at 0xa6ad, 5, mov ecx, strict dword 0x6ec89c ; VA=006EB6CC
c3_at 0xa6b2, 5, mov edx, strict dword 0x6eb9d4 ; VA=006EB6D1
c3_at 0xa6b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6D6
c3_at 0xa6b9, 2, mov esi, dword [eax] ; VA=006EB6D8
c3_at 0xa6bb, 3, call dword [byte esi + 0x30] ; VA=006EB6DA
c3_at 0xa6be, 5, mov ecx, strict dword 0x6ec8d8 ; VA=006EB6DD
c3_at 0xa6c3, 5, mov edx, strict dword 0x6eba0c ; VA=006EB6E2
c3_at 0xa6c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6E7
c3_at 0xa6ca, 2, mov esi, dword [eax] ; VA=006EB6E9
c3_at 0xa6cc, 3, call dword [byte esi + 0x30] ; VA=006EB6EB
c3_at 0xa6cf, 5, mov ecx, strict dword 0x6eca04 ; VA=006EB6EE
c3_at 0xa6d4, 5, mov edx, strict dword 0x6ebaa0 ; VA=006EB6F3
c3_at 0xa6d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB6F8
c3_at 0xa6db, 2, mov esi, dword [eax] ; VA=006EB6FA
c3_at 0xa6dd, 3, call dword [byte esi + 0x30] ; VA=006EB6FC
c3_at 0xa6e0, 5, mov ecx, strict dword 0x6ecb20 ; VA=006EB6FF
c3_at 0xa6e5, 5, mov edx, strict dword 0x6ebb3c ; VA=006EB704
c3_at 0xa6ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB709
c3_at 0xa6ec, 2, mov esi, dword [eax] ; VA=006EB70B
c3_at 0xa6ee, 3, call dword [byte esi + 0x30] ; VA=006EB70D
c3_at 0xa6f1, 5, mov ecx, strict dword 0x6ecb74 ; VA=006EB710
c3_at 0xa6f6, 5, mov edx, strict dword 0x6ebb7c ; VA=006EB715
c3_at 0xa6fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EB71A
c3_at 0xa6fd, 2, mov ebx, dword [eax] ; VA=006EB71C
c3_at 0xa6ff, 3, call dword [byte ebx + 0x30] ; VA=006EB71E
c3_at 0xa702, 2, mov al, strict byte 1 ; VA=006EB721
c3_at 0xa704, 1, pop esi ; VA=006EB723
c3_at 0xa705, 1, pop ebx ; VA=006EB724
c3_at 0xa706, 1, ret ; VA=006EB725
opaque 0xa707, 0x2eab26, 0x4b8
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006EB640 before Create
c3_at 0xabc1, 1, push ebp ; VA=006EBBE0
c3_at 0xabc2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBBE1
c3_at 0xabc4, 1, push ecx ; VA=006EBBE3
c3_at 0xabc5, 1, push ebx ; VA=006EBBE4
c3_at 0xabc6, 1, push esi ; VA=006EBBE5
c3_at 0xabc7, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=006EBBE6
c3_at 0xabc9, 2, je short 0x6ebbf2 ; VA=006EBBE8
c3_at 0xabcb, 3, add esp, strict byte -0x10 ; VA=006EBBEA
c3_at 0xabce, 5, call near 0x4048ec ; VA=006EBBED
c3_at 0xabd3, 3, mov byte [byte ebp - 1], dl ; VA=006EBBF2
c3_at 0xabd6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EBBF5
c3_at 0xabd8, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EBBF7
c3_at 0xabda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBBF9
c3_at 0xabdc, 5, call near 0x882c50 ; VA=006EBBFB
c3_at 0xabe1, 4, mov byte [byte ebx + 0x58], strict byte 0 ; VA=006EBC00
c3_at 0xabe5, 2, c3rr 0x8b, ecx, ebx ; mov ecx, ebx ; VA=006EBC04
c3_at 0xabe7, 2, mov dl, strict byte 1 ; VA=006EBC06
c3_at 0xabe9, 5, mov eax, dword [dword 0x6eb4f4] ; VA=006EBC08
c3_at 0xabee, 5, call near 0x6ebc44 ; VA=006EBC0D
c3_at 0xabf3, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EBC12
c3_at 0xabf5, 6, mov dword [dword ebx + 0xf8], esi ; VA=006EBC14
c3_at 0xabfb, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EBC1A
c3_at 0xabfd, 3, mov eax, dword [byte ebx + 0x48] ; VA=006EBC1C
c3_at 0xac00, 5, call near 0x89dd90 ; VA=006EBC1F
c3_at 0xac05, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBC24
c3_at 0xac07, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=006EBC26
c3_at 0xac0b, 2, je short 0x6ebc3b ; VA=006EBC2A
c3_at 0xac0d, 5, call near 0x404944 ; VA=006EBC2C
c3_at 0xac12, 7, pop dword fs:[dword 0] ; VA=006EBC31
c3_at 0xac19, 3, add esp, strict byte 0xc ; VA=006EBC38
c3_at 0xac1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBC3B
c3_at 0xac1e, 1, pop esi ; VA=006EBC3D
c3_at 0xac1f, 1, pop ebx ; VA=006EBC3E
c3_at 0xac20, 1, pop ecx ; VA=006EBC3F
c3_at 0xac21, 1, pop ebp ; VA=006EBC40
c3_at 0xac22, 1, ret ; VA=006EBC41
opaque 0xac23, 0x2eb042, 0x2
c3_at 0xac25, 1, push ebp ; VA=006EBC44
c3_at 0xac26, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBC45
c3_at 0xac28, 1, push ecx ; VA=006EBC47
c3_at 0xac29, 1, push ebx ; VA=006EBC48
c3_at 0xac2a, 1, push esi ; VA=006EBC49
c3_at 0xac2b, 2, c3rr 0x84, dl, dl ; test dl, dl ; VA=006EBC4A
c3_at 0xac2d, 2, je short 0x6ebc56 ; VA=006EBC4C
c3_at 0xac2f, 3, add esp, strict byte -0x10 ; VA=006EBC4E
c3_at 0xac32, 5, call near 0x4048ec ; VA=006EBC51
c3_at 0xac37, 3, mov byte [byte ebp - 1], dl ; VA=006EBC56
c3_at 0xac3a, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EBC59
c3_at 0xac3c, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006EBC5B
c3_at 0xac3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBC5D
c3_at 0xac40, 5, call near 0x881a10 ; VA=006EBC5F
c3_at 0xac45, 2, mov dl, strict byte 1 ; VA=006EBC64
c3_at 0xac47, 5, mov eax, dword [dword 0x89d1dc] ; VA=006EBC66
c3_at 0xac4c, 5, call near 0x89dd0c ; VA=006EBC6B
c3_at 0xac51, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EBC70
c3_at 0xac53, 3, mov dword [byte ebx + 0x48], esi ; VA=006EBC72
c3_at 0xac56, 4, mov byte [byte esi + 0x18], strict byte 0 ; VA=006EBC75
c3_at 0xac5a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBC79
c3_at 0xac5c, 4, cmp byte [byte ebp - 1], strict byte 0 ; VA=006EBC7B
c3_at 0xac60, 2, je short 0x6ebc90 ; VA=006EBC7F
c3_at 0xac62, 5, call near 0x404944 ; VA=006EBC81
c3_at 0xac67, 7, pop dword fs:[dword 0] ; VA=006EBC86
c3_at 0xac6e, 3, add esp, strict byte 0xc ; VA=006EBC8D
c3_at 0xac71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EBC90
c3_at 0xac73, 1, pop esi ; VA=006EBC92
c3_at 0xac74, 1, pop ebx ; VA=006EBC93
c3_at 0xac75, 1, pop ecx ; VA=006EBC94
c3_at 0xac76, 1, pop ebp ; VA=006EBC95
c3_at 0xac77, 1, ret ; VA=006EBC96
opaque 0xac78, 0x2eb097, 0x99
c3_at 0xad11, 1, push ebp ; VA=006EBD30
c3_at 0xad12, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBD31
c3_at 0xad14, 1, push ebx ; VA=006EBD33
c3_at 0xad15, 1, push esi ; VA=006EBD34
c3_at 0xad16, 3, mov esi, dword [byte ebp + 8] ; VA=006EBD35
c3_at 0xad19, 7, cmp dword [dword 0x8fa4dc], strict byte 0 ; VA=006EBD38
c3_at 0xad20, 2, je short 0x6ebd9a ; VA=006EBD3F
c3_at 0xad22, 5, mov eax, dword [dword 0x8fa4dc] ; VA=006EBD41
c3_at 0xad27, 6, mov eax, dword [dword eax + 0xf8] ; VA=006EBD46
c3_at 0xad2d, 3, mov eax, dword [byte eax + 0x48] ; VA=006EBD4C
c3_at 0xad30, 3, mov ebx, dword [byte eax + 0xc] ; VA=006EBD4F
c3_at 0xad33, 1, dec ebx ; VA=006EBD52
c3_at 0xad34, 3, cmp ebx, strict byte 0 ; VA=006EBD53
c3_at 0xad37, 2, jl short 0x6ebd9a ; VA=006EBD56
c3_at 0xad39, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EBD58
c3_at 0xad3b, 2, je short 0x6ebd7f ; VA=006EBD5A
c3_at 0xad3d, 5, mov eax, dword [dword 0x8fa4dc] ; VA=006EBD5C
c3_at 0xad42, 6, mov eax, dword [dword eax + 0xf8] ; VA=006EBD61
c3_at 0xad48, 3, mov eax, dword [byte eax + 0x48] ; VA=006EBD67
c3_at 0xad4b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EBD6A
c3_at 0xad4d, 5, call near 0x89df30 ; VA=006EBD6C
c3_at 0xad52, 3, mov eax, dword [byte eax + 0x2c] ; VA=006EBD71
c3_at 0xad55, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EBD74
c3_at 0xad57, 5, call near 0x40be30 ; VA=006EBD76
c3_at 0xad5c, 2, c3rr 0x84, al, al ; test al, al ; VA=006EBD7B
c3_at 0xad5e, 2, je short 0x6ebd94 ; VA=006EBD7D
c3_at 0xad60, 5, mov eax, dword [dword 0x8fa4dc] ; VA=006EBD7F
c3_at 0xad65, 6, mov eax, dword [dword eax + 0xf8] ; VA=006EBD84
c3_at 0xad6b, 3, mov eax, dword [byte eax + 0x48] ; VA=006EBD8A
c3_at 0xad6e, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EBD8D
c3_at 0xad70, 5, call near 0x89e128 ; VA=006EBD8F
c3_at 0xad75, 1, dec ebx ; VA=006EBD94
c3_at 0xad76, 3, cmp ebx, strict byte -1 ; VA=006EBD95
c3_at 0xad79, 2, jne short 0x6ebd58 ; VA=006EBD98
c3_at 0xad7b, 1, pop esi ; VA=006EBD9A
c3_at 0xad7c, 1, pop ebx ; VA=006EBD9B
c3_at 0xad7d, 1, pop ebp ; VA=006EBD9C
c3_at 0xad7e, 3, ret 4 ; VA=006EBD9D
c3_at 0xad81, 1, push ebp ; VA=006EBDA0
c3_at 0xad82, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBDA1
c3_at 0xad84, 1, push ebx ; VA=006EBDA3
c3_at 0xad85, 7, cmp dword [dword 0x8fa4dc], strict byte 0 ; VA=006EBDA4
c3_at 0xad8c, 2, jne short 0x6ebdde ; VA=006EBDAB
c3_at 0xad8e, 2, c3rr 0x33, ecx, ecx ; xor ecx, ecx ; VA=006EBDAD
c3_at 0xad90, 2, mov dl, strict byte 1 ; VA=006EBDAF
c3_at 0xad92, 5, mov eax, dword [dword 0x6eb558] ; VA=006EBDB1
c3_at 0xad97, 5, call near 0x6ebbe0 ; VA=006EBDB6
c3_at 0xad9c, 5, mov dword [dword 0x8fa4dc], eax ; VA=006EBDBB
c3_at 0xada1, 5, call near 0x705944 ; VA=006EBDC0
c3_at 0xada6, 3, mov eax, dword [byte eax + 0x4c] ; VA=006EBDC5
c3_at 0xada9, 3, mov eax, dword [byte eax + 0x50] ; VA=006EBDC8
c3_at 0xadac, 6, mov eax, dword [dword eax + 0x88] ; VA=006EBDCB
c3_at 0xadb2, 3, mov edx, dword [byte eax + 0x28] ; VA=006EBDD1
c3_at 0xadb5, 5, mov eax, dword [dword 0x8fa4dc] ; VA=006EBDD4
c3_at 0xadba, 5, call near 0x883154 ; VA=006EBDD9
c3_at 0xadbf, 2, mov dl, strict byte 1 ; VA=006EBDDE
c3_at 0xadc1, 5, mov eax, dword [dword 0x6eb488] ; VA=006EBDE0
c3_at 0xadc6, 5, call near 0x404544 ; VA=006EBDE5
c3_at 0xadcb, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EBDEA
c3_at 0xadcd, 3, lea eax, [byte ebx + 0x2c] ; VA=006EBDEC
c3_at 0xadd0, 3, mov edx, dword [byte ebp + 8] ; VA=006EBDEF
c3_at 0xadd3, 5, call near 0x405454 ; VA=006EBDF2
c3_at 0xadd8, 3, mov eax, dword [byte ebp + 0xc] ; VA=006EBDF7
c3_at 0xaddb, 3, mov dword [byte ebx + 4], eax ; VA=006EBDFA
c3_at 0xadde, 3, mov eax, dword [byte ebp + 0x10] ; VA=006EBDFD
c3_at 0xade1, 3, mov dword [byte ebx + 8], eax ; VA=006EBE00
c3_at 0xade4, 3, mov eax, dword [byte ebp + 0x14] ; VA=006EBE03
c3_at 0xade7, 3, mov dword [byte ebx + 0xc], eax ; VA=006EBE06
c3_at 0xadea, 3, mov eax, dword [byte ebp + 0x18] ; VA=006EBE09
c3_at 0xaded, 3, mov dword [byte ebx + 0x10], eax ; VA=006EBE0C
c3_at 0xadf0, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006EBE0F
c3_at 0xadf3, 3, mov dword [byte ebx + 0x14], eax ; VA=006EBE12
c3_at 0xadf6, 3, mov eax, dword [byte ebp + 0x20] ; VA=006EBE15
c3_at 0xadf9, 3, mov dword [byte ebx + 0x18], eax ; VA=006EBE18
c3_at 0xadfc, 3, mov eax, dword [byte ebp + 0x24] ; VA=006EBE1B
c3_at 0xadff, 3, mov dword [byte ebx + 0x1c], eax ; VA=006EBE1E
c3_at 0xae02, 3, mov eax, dword [byte ebp + 0x28] ; VA=006EBE21
c3_at 0xae05, 3, mov dword [byte ebx + 0x20], eax ; VA=006EBE24
c3_at 0xae08, 3, mov eax, dword [byte ebp + 0x2c] ; VA=006EBE27
c3_at 0xae0b, 3, mov dword [byte ebx + 0x24], eax ; VA=006EBE2A
c3_at 0xae0e, 7, mov dword [byte ebx + 0x28], strict dword 0x3f800000 ; VA=006EBE2D
c3_at 0xae15, 5, mov eax, dword [dword 0x8fa4dc] ; VA=006EBE34
c3_at 0xae1a, 6, mov eax, dword [dword eax + 0xf8] ; VA=006EBE39
c3_at 0xae20, 3, mov eax, dword [byte eax + 0x48] ; VA=006EBE3F
c3_at 0xae23, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EBE42
c3_at 0xae25, 5, call near 0x89dd90 ; VA=006EBE44
c3_at 0xae2a, 1, pop ebx ; VA=006EBE49
c3_at 0xae2b, 1, pop ebp ; VA=006EBE4A
c3_at 0xae2c, 3, ret 0x28 ; VA=006EBE4B
opaque 0xae2f, 0x2eb24e, 0x2
c3_at 0xae31, 1, push ebp ; VA=006EBE50
c3_at 0xae32, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBE51
c3_at 0xae34, 3, mov edx, dword [byte ebp + 0x10] ; VA=006EBE53
c3_at 0xae37, 3, mov eax, dword [byte ebp + 0xc] ; VA=006EBE56
c3_at 0xae3a, 3, push dword [byte ebp + 0x1c] ; VA=006EBE59
c3_at 0xae3d, 3, push dword [byte ebp + 0x18] ; VA=006EBE5C
c3_at 0xae40, 3, push dword [byte ebp + 0x14] ; VA=006EBE5F
c3_at 0xae43, 3, push dword [byte edx + 8] ; VA=006EBE62
c3_at 0xae46, 3, push dword [byte edx + 4] ; VA=006EBE65
c3_at 0xae49, 2, push dword [edx] ; VA=006EBE68
c3_at 0xae4b, 3, push dword [byte eax + 8] ; VA=006EBE6A
c3_at 0xae4e, 3, push dword [byte eax + 4] ; VA=006EBE6D
c3_at 0xae51, 2, push dword [eax] ; VA=006EBE70
c3_at 0xae53, 3, mov eax, dword [byte ebp + 8] ; VA=006EBE72
c3_at 0xae56, 1, push eax ; VA=006EBE75
c3_at 0xae57, 5, call near 0x6ebda0 ; VA=006EBE76
c3_at 0xae5c, 1, pop ebp ; VA=006EBE7B
c3_at 0xae5d, 3, ret 0x18 ; VA=006EBE7C
opaque 0xae60, 0x2eb27f, 0x1
c3_at 0xae61, 1, push ebp ; VA=006EBE80
c3_at 0xae62, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EBE81
c3_at 0xae64, 3, add esp, strict byte -0x30 ; VA=006EBE83
c3_at 0xae67, 1, push ebx ; VA=006EBE86
c3_at 0xae68, 1, push esi ; VA=006EBE87
c3_at 0xae69, 3, mov ebx, dword [byte ebp + 8] ; VA=006EBE88
c3_at 0xae6c, 3, lea esi, [byte ebp - 0xc] ; VA=006EBE8B
c3_at 0xae6f, 3, mov eax, dword [byte ebp + 0xc] ; VA=006EBE8E
c3_at 0xae72, 2, mov dword [esi], eax ; VA=006EBE91
c3_at 0xae74, 3, mov eax, dword [byte ebp + 0x10] ; VA=006EBE93
c3_at 0xae77, 3, mov dword [byte esi + 4], eax ; VA=006EBE96
c3_at 0xae7a, 3, mov eax, dword [byte ebp + 0x14] ; VA=006EBE99
c3_at 0xae7d, 3, mov dword [byte esi + 8], eax ; VA=006EBE9C
c3_at 0xae80, 3, push dword [byte ebp + 0x24] ; VA=006EBE9F
c3_at 0xae83, 3, push dword [byte ebp + 0x20] ; VA=006EBEA2
c3_at 0xae86, 3, push dword [byte ebp + 0x1c] ; VA=006EBEA5
c3_at 0xae89, 3, push dword [byte ebp + 0x18] ; VA=006EBEA8
c3_at 0xae8c, 5, push strict dword 0x3f800000 ; VA=006EBEAB
c3_at 0xae91, 5, push strict dword 0xbf800000 ; VA=006EBEB0
c3_at 0xae96, 5, push strict dword 0xbf800000 ; VA=006EBEB5
c3_at 0xae9b, 3, lea eax, [byte ebp - 0x24] ; VA=006EBEBA
c3_at 0xae9e, 5, call near 0x4a2144 ; VA=006EBEBD
c3_at 0xaea3, 3, lea edx, [byte ebp - 0x24] ; VA=006EBEC2
c3_at 0xaea6, 3, lea ecx, [byte ebp - 0x18] ; VA=006EBEC5
c3_at 0xaea9, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBEC8
c3_at 0xaeab, 5, call near 0x4a27a4 ; VA=006EBECA
c3_at 0xaeb0, 3, lea eax, [byte ebp - 0x18] ; VA=006EBECF
c3_at 0xaeb3, 1, push eax ; VA=006EBED2
c3_at 0xaeb4, 3, push dword [byte ebp + 0x18] ; VA=006EBED3
c3_at 0xaeb7, 5, push strict dword 0xbf800000 ; VA=006EBED6
c3_at 0xaebc, 5, push strict dword 0xbf800000 ; VA=006EBEDB
c3_at 0xaec1, 5, push strict dword 0xbf800000 ; VA=006EBEE0
c3_at 0xaec6, 3, lea eax, [byte ebp - 0x30] ; VA=006EBEE5
c3_at 0xaec9, 5, call near 0x4a2144 ; VA=006EBEE8
c3_at 0xaece, 3, lea edx, [byte ebp - 0x30] ; VA=006EBEED
c3_at 0xaed1, 3, lea ecx, [byte ebp - 0x24] ; VA=006EBEF0
c3_at 0xaed4, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBEF3
c3_at 0xaed6, 5, call near 0x4a27a4 ; VA=006EBEF5
c3_at 0xaedb, 3, lea eax, [byte ebp - 0x24] ; VA=006EBEFA
c3_at 0xaede, 1, push eax ; VA=006EBEFD
c3_at 0xaedf, 1, push ebx ; VA=006EBEFE
c3_at 0xaee0, 5, call near 0x6ebe50 ; VA=006EBEFF
c3_at 0xaee5, 3, push dword [byte ebp + 0x24] ; VA=006EBF04
c3_at 0xaee8, 3, push dword [byte ebp + 0x20] ; VA=006EBF07
c3_at 0xaeeb, 3, push dword [byte ebp + 0x1c] ; VA=006EBF0A
c3_at 0xaeee, 3, push dword [byte ebp + 0x18] ; VA=006EBF0D
c3_at 0xaef1, 5, push strict dword 0x3f800000 ; VA=006EBF10
c3_at 0xaef6, 5, push strict dword 0xbf800000 ; VA=006EBF15
c3_at 0xaefb, 5, push strict dword 0x3f800000 ; VA=006EBF1A
c3_at 0xaf00, 3, lea eax, [byte ebp - 0x24] ; VA=006EBF1F
c3_at 0xaf03, 5, call near 0x4a2144 ; VA=006EBF22
c3_at 0xaf08, 3, lea edx, [byte ebp - 0x24] ; VA=006EBF27
c3_at 0xaf0b, 3, lea ecx, [byte ebp - 0x18] ; VA=006EBF2A
c3_at 0xaf0e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBF2D
c3_at 0xaf10, 5, call near 0x4a27a4 ; VA=006EBF2F
c3_at 0xaf15, 3, lea eax, [byte ebp - 0x18] ; VA=006EBF34
c3_at 0xaf18, 1, push eax ; VA=006EBF37
c3_at 0xaf19, 3, push dword [byte ebp + 0x18] ; VA=006EBF38
c3_at 0xaf1c, 5, push strict dword 0xbf800000 ; VA=006EBF3B
c3_at 0xaf21, 5, push strict dword 0xbf800000 ; VA=006EBF40
c3_at 0xaf26, 5, push strict dword 0x3f800000 ; VA=006EBF45
c3_at 0xaf2b, 3, lea eax, [byte ebp - 0x30] ; VA=006EBF4A
c3_at 0xaf2e, 5, call near 0x4a2144 ; VA=006EBF4D
c3_at 0xaf33, 3, lea edx, [byte ebp - 0x30] ; VA=006EBF52
c3_at 0xaf36, 3, lea ecx, [byte ebp - 0x24] ; VA=006EBF55
c3_at 0xaf39, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBF58
c3_at 0xaf3b, 5, call near 0x4a27a4 ; VA=006EBF5A
c3_at 0xaf40, 3, lea eax, [byte ebp - 0x24] ; VA=006EBF5F
c3_at 0xaf43, 1, push eax ; VA=006EBF62
c3_at 0xaf44, 1, push ebx ; VA=006EBF63
c3_at 0xaf45, 5, call near 0x6ebe50 ; VA=006EBF64
c3_at 0xaf4a, 3, push dword [byte ebp + 0x24] ; VA=006EBF69
c3_at 0xaf4d, 3, push dword [byte ebp + 0x20] ; VA=006EBF6C
c3_at 0xaf50, 3, push dword [byte ebp + 0x1c] ; VA=006EBF6F
c3_at 0xaf53, 3, push dword [byte ebp + 0x18] ; VA=006EBF72
c3_at 0xaf56, 5, push strict dword 0x3f800000 ; VA=006EBF75
c3_at 0xaf5b, 5, push strict dword 0x3f800000 ; VA=006EBF7A
c3_at 0xaf60, 5, push strict dword 0xbf800000 ; VA=006EBF7F
c3_at 0xaf65, 3, lea eax, [byte ebp - 0x24] ; VA=006EBF84
c3_at 0xaf68, 5, call near 0x4a2144 ; VA=006EBF87
c3_at 0xaf6d, 3, lea edx, [byte ebp - 0x24] ; VA=006EBF8C
c3_at 0xaf70, 3, lea ecx, [byte ebp - 0x18] ; VA=006EBF8F
c3_at 0xaf73, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBF92
c3_at 0xaf75, 5, call near 0x4a27a4 ; VA=006EBF94
c3_at 0xaf7a, 3, lea eax, [byte ebp - 0x18] ; VA=006EBF99
c3_at 0xaf7d, 1, push eax ; VA=006EBF9C
c3_at 0xaf7e, 3, push dword [byte ebp + 0x18] ; VA=006EBF9D
c3_at 0xaf81, 5, push strict dword 0xbf800000 ; VA=006EBFA0
c3_at 0xaf86, 5, push strict dword 0x3f800000 ; VA=006EBFA5
c3_at 0xaf8b, 5, push strict dword 0xbf800000 ; VA=006EBFAA
c3_at 0xaf90, 3, lea eax, [byte ebp - 0x30] ; VA=006EBFAF
c3_at 0xaf93, 5, call near 0x4a2144 ; VA=006EBFB2
c3_at 0xaf98, 3, lea edx, [byte ebp - 0x30] ; VA=006EBFB7
c3_at 0xaf9b, 3, lea ecx, [byte ebp - 0x24] ; VA=006EBFBA
c3_at 0xaf9e, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBFBD
c3_at 0xafa0, 5, call near 0x4a27a4 ; VA=006EBFBF
c3_at 0xafa5, 3, lea eax, [byte ebp - 0x24] ; VA=006EBFC4
c3_at 0xafa8, 1, push eax ; VA=006EBFC7
c3_at 0xafa9, 1, push ebx ; VA=006EBFC8
c3_at 0xafaa, 5, call near 0x6ebe50 ; VA=006EBFC9
c3_at 0xafaf, 3, push dword [byte ebp + 0x24] ; VA=006EBFCE
c3_at 0xafb2, 3, push dword [byte ebp + 0x20] ; VA=006EBFD1
c3_at 0xafb5, 3, push dword [byte ebp + 0x1c] ; VA=006EBFD4
c3_at 0xafb8, 3, push dword [byte ebp + 0x18] ; VA=006EBFD7
c3_at 0xafbb, 5, push strict dword 0x3f800000 ; VA=006EBFDA
c3_at 0xafc0, 5, push strict dword 0x3f800000 ; VA=006EBFDF
c3_at 0xafc5, 5, push strict dword 0x3f800000 ; VA=006EBFE4
c3_at 0xafca, 3, lea eax, [byte ebp - 0x24] ; VA=006EBFE9
c3_at 0xafcd, 5, call near 0x4a2144 ; VA=006EBFEC
c3_at 0xafd2, 3, lea edx, [byte ebp - 0x24] ; VA=006EBFF1
c3_at 0xafd5, 3, lea ecx, [byte ebp - 0x18] ; VA=006EBFF4
c3_at 0xafd8, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EBFF7
c3_at 0xafda, 5, call near 0x4a27a4 ; VA=006EBFF9
c3_at 0xafdf, 3, lea eax, [byte ebp - 0x18] ; VA=006EBFFE
c3_at 0xafe2, 1, push eax ; VA=006EC001
c3_at 0xafe3, 3, push dword [byte ebp + 0x18] ; VA=006EC002
c3_at 0xafe6, 5, push strict dword 0xbf800000 ; VA=006EC005
c3_at 0xafeb, 5, push strict dword 0x3f800000 ; VA=006EC00A
c3_at 0xaff0, 5, push strict dword 0x3f800000 ; VA=006EC00F
c3_at 0xaff5, 3, lea eax, [byte ebp - 0x30] ; VA=006EC014
c3_at 0xaff8, 5, call near 0x4a2144 ; VA=006EC017
c3_at 0xaffd, 3, lea edx, [byte ebp - 0x30] ; VA=006EC01C
c3_at 0xb000, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC01F
c3_at 0xb003, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC022
c3_at 0xb005, 5, call near 0x4a27a4 ; VA=006EC024
c3_at 0xb00a, 3, lea eax, [byte ebp - 0x24] ; VA=006EC029
c3_at 0xb00d, 1, push eax ; VA=006EC02C
c3_at 0xb00e, 1, push ebx ; VA=006EC02D
c3_at 0xb00f, 5, call near 0x6ebe50 ; VA=006EC02E
c3_at 0xb014, 3, push dword [byte ebp + 0x24] ; VA=006EC033
c3_at 0xb017, 3, push dword [byte ebp + 0x20] ; VA=006EC036
c3_at 0xb01a, 3, push dword [byte ebp + 0x1c] ; VA=006EC039
c3_at 0xb01d, 3, push dword [byte ebp + 0x18] ; VA=006EC03C
c3_at 0xb020, 5, push strict dword 0xbf800000 ; VA=006EC03F
c3_at 0xb025, 5, push strict dword 0x3f800000 ; VA=006EC044
c3_at 0xb02a, 5, push strict dword 0xbf800000 ; VA=006EC049
c3_at 0xb02f, 3, lea eax, [byte ebp - 0x24] ; VA=006EC04E
c3_at 0xb032, 5, call near 0x4a2144 ; VA=006EC051
c3_at 0xb037, 3, lea edx, [byte ebp - 0x24] ; VA=006EC056
c3_at 0xb03a, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC059
c3_at 0xb03d, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC05C
c3_at 0xb03f, 5, call near 0x4a27a4 ; VA=006EC05E
c3_at 0xb044, 3, lea eax, [byte ebp - 0x18] ; VA=006EC063
c3_at 0xb047, 1, push eax ; VA=006EC066
c3_at 0xb048, 3, push dword [byte ebp + 0x18] ; VA=006EC067
c3_at 0xb04b, 5, push strict dword 0xbf800000 ; VA=006EC06A
c3_at 0xb050, 5, push strict dword 0xbf800000 ; VA=006EC06F
c3_at 0xb055, 5, push strict dword 0xbf800000 ; VA=006EC074
c3_at 0xb05a, 3, lea eax, [byte ebp - 0x30] ; VA=006EC079
c3_at 0xb05d, 5, call near 0x4a2144 ; VA=006EC07C
c3_at 0xb062, 3, lea edx, [byte ebp - 0x30] ; VA=006EC081
c3_at 0xb065, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC084
c3_at 0xb068, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC087
c3_at 0xb06a, 5, call near 0x4a27a4 ; VA=006EC089
c3_at 0xb06f, 3, lea eax, [byte ebp - 0x24] ; VA=006EC08E
c3_at 0xb072, 1, push eax ; VA=006EC091
c3_at 0xb073, 1, push ebx ; VA=006EC092
c3_at 0xb074, 5, call near 0x6ebe50 ; VA=006EC093
c3_at 0xb079, 3, push dword [byte ebp + 0x24] ; VA=006EC098
c3_at 0xb07c, 3, push dword [byte ebp + 0x20] ; VA=006EC09B
c3_at 0xb07f, 3, push dword [byte ebp + 0x1c] ; VA=006EC09E
c3_at 0xb082, 3, push dword [byte ebp + 0x18] ; VA=006EC0A1
c3_at 0xb085, 5, push strict dword 0x3f800000 ; VA=006EC0A4
c3_at 0xb08a, 5, push strict dword 0x3f800000 ; VA=006EC0A9
c3_at 0xb08f, 5, push strict dword 0xbf800000 ; VA=006EC0AE
c3_at 0xb094, 3, lea eax, [byte ebp - 0x24] ; VA=006EC0B3
c3_at 0xb097, 5, call near 0x4a2144 ; VA=006EC0B6
c3_at 0xb09c, 3, lea edx, [byte ebp - 0x24] ; VA=006EC0BB
c3_at 0xb09f, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC0BE
c3_at 0xb0a2, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC0C1
c3_at 0xb0a4, 5, call near 0x4a27a4 ; VA=006EC0C3
c3_at 0xb0a9, 3, lea eax, [byte ebp - 0x18] ; VA=006EC0C8
c3_at 0xb0ac, 1, push eax ; VA=006EC0CB
c3_at 0xb0ad, 3, push dword [byte ebp + 0x18] ; VA=006EC0CC
c3_at 0xb0b0, 5, push strict dword 0x3f800000 ; VA=006EC0CF
c3_at 0xb0b5, 5, push strict dword 0xbf800000 ; VA=006EC0D4
c3_at 0xb0ba, 5, push strict dword 0xbf800000 ; VA=006EC0D9
c3_at 0xb0bf, 3, lea eax, [byte ebp - 0x30] ; VA=006EC0DE
c3_at 0xb0c2, 5, call near 0x4a2144 ; VA=006EC0E1
c3_at 0xb0c7, 3, lea edx, [byte ebp - 0x30] ; VA=006EC0E6
c3_at 0xb0ca, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC0E9
c3_at 0xb0cd, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC0EC
c3_at 0xb0cf, 5, call near 0x4a27a4 ; VA=006EC0EE
c3_at 0xb0d4, 3, lea eax, [byte ebp - 0x24] ; VA=006EC0F3
c3_at 0xb0d7, 1, push eax ; VA=006EC0F6
c3_at 0xb0d8, 1, push ebx ; VA=006EC0F7
c3_at 0xb0d9, 5, call near 0x6ebe50 ; VA=006EC0F8
c3_at 0xb0de, 3, push dword [byte ebp + 0x24] ; VA=006EC0FD
c3_at 0xb0e1, 3, push dword [byte ebp + 0x20] ; VA=006EC100
c3_at 0xb0e4, 3, push dword [byte ebp + 0x1c] ; VA=006EC103
c3_at 0xb0e7, 3, push dword [byte ebp + 0x18] ; VA=006EC106
c3_at 0xb0ea, 5, push strict dword 0xbf800000 ; VA=006EC109
c3_at 0xb0ef, 5, push strict dword 0x3f800000 ; VA=006EC10E
c3_at 0xb0f4, 5, push strict dword 0x3f800000 ; VA=006EC113
c3_at 0xb0f9, 3, lea eax, [byte ebp - 0x24] ; VA=006EC118
c3_at 0xb0fc, 5, call near 0x4a2144 ; VA=006EC11B
c3_at 0xb101, 3, lea edx, [byte ebp - 0x24] ; VA=006EC120
c3_at 0xb104, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC123
c3_at 0xb107, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC126
c3_at 0xb109, 5, call near 0x4a27a4 ; VA=006EC128
c3_at 0xb10e, 3, lea eax, [byte ebp - 0x18] ; VA=006EC12D
c3_at 0xb111, 1, push eax ; VA=006EC130
c3_at 0xb112, 3, push dword [byte ebp + 0x18] ; VA=006EC131
c3_at 0xb115, 5, push strict dword 0xbf800000 ; VA=006EC134
c3_at 0xb11a, 5, push strict dword 0xbf800000 ; VA=006EC139
c3_at 0xb11f, 5, push strict dword 0x3f800000 ; VA=006EC13E
c3_at 0xb124, 3, lea eax, [byte ebp - 0x30] ; VA=006EC143
c3_at 0xb127, 5, call near 0x4a2144 ; VA=006EC146
c3_at 0xb12c, 3, lea edx, [byte ebp - 0x30] ; VA=006EC14B
c3_at 0xb12f, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC14E
c3_at 0xb132, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC151
c3_at 0xb134, 5, call near 0x4a27a4 ; VA=006EC153
c3_at 0xb139, 3, lea eax, [byte ebp - 0x24] ; VA=006EC158
c3_at 0xb13c, 1, push eax ; VA=006EC15B
c3_at 0xb13d, 1, push ebx ; VA=006EC15C
c3_at 0xb13e, 5, call near 0x6ebe50 ; VA=006EC15D
c3_at 0xb143, 3, push dword [byte ebp + 0x24] ; VA=006EC162
c3_at 0xb146, 3, push dword [byte ebp + 0x20] ; VA=006EC165
c3_at 0xb149, 3, push dword [byte ebp + 0x1c] ; VA=006EC168
c3_at 0xb14c, 3, push dword [byte ebp + 0x18] ; VA=006EC16B
c3_at 0xb14f, 5, push strict dword 0x3f800000 ; VA=006EC16E
c3_at 0xb154, 5, push strict dword 0x3f800000 ; VA=006EC173
c3_at 0xb159, 5, push strict dword 0x3f800000 ; VA=006EC178
c3_at 0xb15e, 3, lea eax, [byte ebp - 0x24] ; VA=006EC17D
c3_at 0xb161, 5, call near 0x4a2144 ; VA=006EC180
c3_at 0xb166, 3, lea edx, [byte ebp - 0x24] ; VA=006EC185
c3_at 0xb169, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC188
c3_at 0xb16c, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC18B
c3_at 0xb16e, 5, call near 0x4a27a4 ; VA=006EC18D
c3_at 0xb173, 3, lea eax, [byte ebp - 0x18] ; VA=006EC192
c3_at 0xb176, 1, push eax ; VA=006EC195
c3_at 0xb177, 3, push dword [byte ebp + 0x18] ; VA=006EC196
c3_at 0xb17a, 5, push strict dword 0x3f800000 ; VA=006EC199
c3_at 0xb17f, 5, push strict dword 0xbf800000 ; VA=006EC19E
c3_at 0xb184, 5, push strict dword 0x3f800000 ; VA=006EC1A3
c3_at 0xb189, 3, lea eax, [byte ebp - 0x30] ; VA=006EC1A8
c3_at 0xb18c, 5, call near 0x4a2144 ; VA=006EC1AB
c3_at 0xb191, 3, lea edx, [byte ebp - 0x30] ; VA=006EC1B0
c3_at 0xb194, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC1B3
c3_at 0xb197, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC1B6
c3_at 0xb199, 5, call near 0x4a27a4 ; VA=006EC1B8
c3_at 0xb19e, 3, lea eax, [byte ebp - 0x24] ; VA=006EC1BD
c3_at 0xb1a1, 1, push eax ; VA=006EC1C0
c3_at 0xb1a2, 1, push ebx ; VA=006EC1C1
c3_at 0xb1a3, 5, call near 0x6ebe50 ; VA=006EC1C2
c3_at 0xb1a8, 3, push dword [byte ebp + 0x24] ; VA=006EC1C7
c3_at 0xb1ab, 3, push dword [byte ebp + 0x20] ; VA=006EC1CA
c3_at 0xb1ae, 3, push dword [byte ebp + 0x1c] ; VA=006EC1CD
c3_at 0xb1b1, 3, push dword [byte ebp + 0x18] ; VA=006EC1D0
c3_at 0xb1b4, 5, push strict dword 0xbf800000 ; VA=006EC1D3
c3_at 0xb1b9, 5, push strict dword 0xbf800000 ; VA=006EC1D8
c3_at 0xb1be, 5, push strict dword 0x3f800000 ; VA=006EC1DD
c3_at 0xb1c3, 3, lea eax, [byte ebp - 0x24] ; VA=006EC1E2
c3_at 0xb1c6, 5, call near 0x4a2144 ; VA=006EC1E5
c3_at 0xb1cb, 3, lea edx, [byte ebp - 0x24] ; VA=006EC1EA
c3_at 0xb1ce, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC1ED
c3_at 0xb1d1, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC1F0
c3_at 0xb1d3, 5, call near 0x4a27a4 ; VA=006EC1F2
c3_at 0xb1d8, 3, lea eax, [byte ebp - 0x18] ; VA=006EC1F7
c3_at 0xb1db, 1, push eax ; VA=006EC1FA
c3_at 0xb1dc, 3, push dword [byte ebp + 0x18] ; VA=006EC1FB
c3_at 0xb1df, 5, push strict dword 0xbf800000 ; VA=006EC1FE
c3_at 0xb1e4, 5, push strict dword 0xbf800000 ; VA=006EC203
c3_at 0xb1e9, 5, push strict dword 0xbf800000 ; VA=006EC208
c3_at 0xb1ee, 3, lea eax, [byte ebp - 0x30] ; VA=006EC20D
c3_at 0xb1f1, 5, call near 0x4a2144 ; VA=006EC210
c3_at 0xb1f6, 3, lea edx, [byte ebp - 0x30] ; VA=006EC215
c3_at 0xb1f9, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC218
c3_at 0xb1fc, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC21B
c3_at 0xb1fe, 5, call near 0x4a27a4 ; VA=006EC21D
c3_at 0xb203, 3, lea eax, [byte ebp - 0x24] ; VA=006EC222
c3_at 0xb206, 1, push eax ; VA=006EC225
c3_at 0xb207, 1, push ebx ; VA=006EC226
c3_at 0xb208, 5, call near 0x6ebe50 ; VA=006EC227
c3_at 0xb20d, 3, push dword [byte ebp + 0x24] ; VA=006EC22C
c3_at 0xb210, 3, push dword [byte ebp + 0x20] ; VA=006EC22F
c3_at 0xb213, 3, push dword [byte ebp + 0x1c] ; VA=006EC232
c3_at 0xb216, 3, push dword [byte ebp + 0x18] ; VA=006EC235
c3_at 0xb219, 5, push strict dword 0xbf800000 ; VA=006EC238
c3_at 0xb21e, 5, push strict dword 0x3f800000 ; VA=006EC23D
c3_at 0xb223, 5, push strict dword 0x3f800000 ; VA=006EC242
c3_at 0xb228, 3, lea eax, [byte ebp - 0x24] ; VA=006EC247
c3_at 0xb22b, 5, call near 0x4a2144 ; VA=006EC24A
c3_at 0xb230, 3, lea edx, [byte ebp - 0x24] ; VA=006EC24F
c3_at 0xb233, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC252
c3_at 0xb236, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC255
c3_at 0xb238, 5, call near 0x4a27a4 ; VA=006EC257
c3_at 0xb23d, 3, lea eax, [byte ebp - 0x18] ; VA=006EC25C
c3_at 0xb240, 1, push eax ; VA=006EC25F
c3_at 0xb241, 3, push dword [byte ebp + 0x18] ; VA=006EC260
c3_at 0xb244, 5, push strict dword 0xbf800000 ; VA=006EC263
c3_at 0xb249, 5, push strict dword 0x3f800000 ; VA=006EC268
c3_at 0xb24e, 5, push strict dword 0xbf800000 ; VA=006EC26D
c3_at 0xb253, 3, lea eax, [byte ebp - 0x30] ; VA=006EC272
c3_at 0xb256, 5, call near 0x4a2144 ; VA=006EC275
c3_at 0xb25b, 3, lea edx, [byte ebp - 0x30] ; VA=006EC27A
c3_at 0xb25e, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC27D
c3_at 0xb261, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC280
c3_at 0xb263, 5, call near 0x4a27a4 ; VA=006EC282
c3_at 0xb268, 3, lea eax, [byte ebp - 0x24] ; VA=006EC287
c3_at 0xb26b, 1, push eax ; VA=006EC28A
c3_at 0xb26c, 1, push ebx ; VA=006EC28B
c3_at 0xb26d, 5, call near 0x6ebe50 ; VA=006EC28C
c3_at 0xb272, 3, push dword [byte ebp + 0x24] ; VA=006EC291
c3_at 0xb275, 3, push dword [byte ebp + 0x20] ; VA=006EC294
c3_at 0xb278, 3, push dword [byte ebp + 0x1c] ; VA=006EC297
c3_at 0xb27b, 3, push dword [byte ebp + 0x18] ; VA=006EC29A
c3_at 0xb27e, 5, push strict dword 0x3f800000 ; VA=006EC29D
c3_at 0xb283, 5, push strict dword 0xbf800000 ; VA=006EC2A2
c3_at 0xb288, 5, push strict dword 0x3f800000 ; VA=006EC2A7
c3_at 0xb28d, 3, lea eax, [byte ebp - 0x24] ; VA=006EC2AC
c3_at 0xb290, 5, call near 0x4a2144 ; VA=006EC2AF
c3_at 0xb295, 3, lea edx, [byte ebp - 0x24] ; VA=006EC2B4
c3_at 0xb298, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC2B7
c3_at 0xb29b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC2BA
c3_at 0xb29d, 5, call near 0x4a27a4 ; VA=006EC2BC
c3_at 0xb2a2, 3, lea eax, [byte ebp - 0x18] ; VA=006EC2C1
c3_at 0xb2a5, 1, push eax ; VA=006EC2C4
c3_at 0xb2a6, 3, push dword [byte ebp + 0x18] ; VA=006EC2C5
c3_at 0xb2a9, 5, push strict dword 0x3f800000 ; VA=006EC2C8
c3_at 0xb2ae, 5, push strict dword 0xbf800000 ; VA=006EC2CD
c3_at 0xb2b3, 5, push strict dword 0xbf800000 ; VA=006EC2D2
c3_at 0xb2b8, 3, lea eax, [byte ebp - 0x30] ; VA=006EC2D7
c3_at 0xb2bb, 5, call near 0x4a2144 ; VA=006EC2DA
c3_at 0xb2c0, 3, lea edx, [byte ebp - 0x30] ; VA=006EC2DF
c3_at 0xb2c3, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC2E2
c3_at 0xb2c6, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC2E5
c3_at 0xb2c8, 5, call near 0x4a27a4 ; VA=006EC2E7
c3_at 0xb2cd, 3, lea eax, [byte ebp - 0x24] ; VA=006EC2EC
c3_at 0xb2d0, 1, push eax ; VA=006EC2EF
c3_at 0xb2d1, 1, push ebx ; VA=006EC2F0
c3_at 0xb2d2, 5, call near 0x6ebe50 ; VA=006EC2F1
c3_at 0xb2d7, 3, push dword [byte ebp + 0x24] ; VA=006EC2F6
c3_at 0xb2da, 3, push dword [byte ebp + 0x20] ; VA=006EC2F9
c3_at 0xb2dd, 3, push dword [byte ebp + 0x1c] ; VA=006EC2FC
c3_at 0xb2e0, 3, push dword [byte ebp + 0x18] ; VA=006EC2FF
c3_at 0xb2e3, 5, push strict dword 0x3f800000 ; VA=006EC302
c3_at 0xb2e8, 5, push strict dword 0x3f800000 ; VA=006EC307
c3_at 0xb2ed, 5, push strict dword 0x3f800000 ; VA=006EC30C
c3_at 0xb2f2, 3, lea eax, [byte ebp - 0x24] ; VA=006EC311
c3_at 0xb2f5, 5, call near 0x4a2144 ; VA=006EC314
c3_at 0xb2fa, 3, lea edx, [byte ebp - 0x24] ; VA=006EC319
c3_at 0xb2fd, 3, lea ecx, [byte ebp - 0x18] ; VA=006EC31C
c3_at 0xb300, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC31F
c3_at 0xb302, 5, call near 0x4a27a4 ; VA=006EC321
c3_at 0xb307, 3, lea eax, [byte ebp - 0x18] ; VA=006EC326
c3_at 0xb30a, 1, push eax ; VA=006EC329
c3_at 0xb30b, 3, push dword [byte ebp + 0x18] ; VA=006EC32A
c3_at 0xb30e, 5, push strict dword 0x3f800000 ; VA=006EC32D
c3_at 0xb313, 5, push strict dword 0x3f800000 ; VA=006EC332
c3_at 0xb318, 5, push strict dword 0xbf800000 ; VA=006EC337
c3_at 0xb31d, 3, lea eax, [byte ebp - 0x30] ; VA=006EC33C
c3_at 0xb320, 5, call near 0x4a2144 ; VA=006EC33F
c3_at 0xb325, 3, lea edx, [byte ebp - 0x30] ; VA=006EC344
c3_at 0xb328, 3, lea ecx, [byte ebp - 0x24] ; VA=006EC347
c3_at 0xb32b, 2, c3rr 0x8b, eax, esi ; mov eax, esi ; VA=006EC34A
c3_at 0xb32d, 5, call near 0x4a27a4 ; VA=006EC34C
c3_at 0xb332, 3, lea eax, [byte ebp - 0x24] ; VA=006EC351
c3_at 0xb335, 1, push eax ; VA=006EC354
c3_at 0xb336, 1, push ebx ; VA=006EC355
c3_at 0xb337, 5, call near 0x6ebe50 ; VA=006EC356
c3_at 0xb33c, 1, pop esi ; VA=006EC35B
c3_at 0xb33d, 1, pop ebx ; VA=006EC35C
c3_at 0xb33e, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006EC35D
c3_at 0xb340, 1, pop ebp ; VA=006EC35F
c3_at 0xb341, 3, ret 0x20 ; VA=006EC360
opaque 0xb344, 0x2eb763, 0x1
c3_at 0xb345, 1, push ebp ; VA=006EC364
c3_at 0xb346, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC365
c3_at 0xb348, 6, add esp, strict dword 0xfffffee4 ; VA=006EC367
c3_at 0xb34e, 1, push ebx ; VA=006EC36D
c3_at 0xb34f, 1, push esi ; VA=006EC36E
c3_at 0xb350, 1, push edi ; VA=006EC36F
c3_at 0xb351, 3, mov ebx, dword [byte ebp + 0x20] ; VA=006EC370
c3_at 0xb354, 3, mov esi, dword [byte ebp + 8] ; VA=006EC373
c3_at 0xb357, 6, lea edi, [dword ebp - 0x100] ; VA=006EC376
c3_at 0xb35d, 5, push strict dword 0x4005 ; VA=006EC37C
c3_at 0xb362, 5, push strict dword 0xb4000000 ; VA=006EC381
c3_at 0xb367, 2, push strict byte 0 ; VA=006EC386
c3_at 0xb369, 5, call near 0x439f20 ; VA=006EC388
c3_at 0xb36e, 3, db 0xdb,0x7d,0xf0 ; VA=006EC38D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb371, 1, wait ; VA=006EC390
c3_at 0xb372, 5, push strict dword 0xc005 ; VA=006EC391
c3_at 0xb377, 5, push strict dword 0xb4000000 ; VA=006EC396
c3_at 0xb37c, 2, push strict byte 0 ; VA=006EC39B
c3_at 0xb37e, 5, call near 0x439f20 ; VA=006EC39D
c3_at 0xb383, 3, db 0xdb,0x7d,0xe0 ; VA=006EC3A2 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb386, 1, wait ; VA=006EC3A5
c3_at 0xb387, 2, push strict byte 0 ; VA=006EC3A6
c3_at 0xb389, 2, push strict byte 0 ; VA=006EC3A8
c3_at 0xb38b, 2, push strict byte 0 ; VA=006EC3AA
c3_at 0xb38d, 5, call near 0x439f20 ; VA=006EC3AC
c3_at 0xb392, 3, db 0xdb,0x7d,0xd0 ; VA=006EC3B1 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb395, 1, wait ; VA=006EC3B4
c3_at 0xb396, 5, push strict dword 0x4007 ; VA=006EC3B5
c3_at 0xb39b, 5, push strict dword 0xb4000000 ; VA=006EC3BA
c3_at 0xb3a0, 2, push strict byte 0 ; VA=006EC3BF
c3_at 0xb3a2, 5, call near 0x439f20 ; VA=006EC3C1
c3_at 0xb3a7, 3, db 0xdb,0x7d,0xc0 ; VA=006EC3C6 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3aa, 1, wait ; VA=006EC3C9
c3_at 0xb3ab, 3, db 0xdb,0x6d,0xc0 ; VA=006EC3CA OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3ae, 3, db 0xdb,0x6d,0xd0 ; VA=006EC3CD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3b1, 2, fsubp st1 ; VA=006EC3D0
c3_at 0xb3b3, 3, fild dword [byte ebp + 0x1c] ; VA=006EC3D2
c3_at 0xb3b6, 2, fdivp st1 ; VA=006EC3D5
c3_at 0xb3b8, 3, db 0xdb,0x7d,0xa0 ; VA=006EC3D7 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3bb, 1, wait ; VA=006EC3DA
c3_at 0xb3bc, 3, db 0xdb,0x6d,0xf0 ; VA=006EC3DB OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3bf, 3, db 0xdb,0x6d,0xe0 ; VA=006EC3DE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3c2, 2, fsubp st1 ; VA=006EC3E1
c3_at 0xb3c4, 6, mov dword [dword ebp - 0x11c], ebx ; VA=006EC3E3
c3_at 0xb3ca, 6, fild dword [dword ebp - 0x11c] ; VA=006EC3E9
c3_at 0xb3d0, 2, fdivp st1 ; VA=006EC3EF
c3_at 0xb3d2, 3, db 0xdb,0x7d,0xb0 ; VA=006EC3F1 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3d5, 1, wait ; VA=006EC3F4
c3_at 0xb3d6, 3, mov eax, dword [byte ebp - 0x10] ; VA=006EC3F5
c3_at 0xb3d9, 6, mov dword [dword ebp - 0xd0], eax ; VA=006EC3F8
c3_at 0xb3df, 3, mov eax, dword [byte ebp - 0xc] ; VA=006EC3FE
c3_at 0xb3e2, 6, mov dword [dword ebp - 0xcc], eax ; VA=006EC401
c3_at 0xb3e8, 4, mov ax, word [byte ebp - 8] ; VA=006EC407
c3_at 0xb3ec, 7, mov word [dword ebp - 0xc8], ax ; VA=006EC40B
c3_at 0xb3f3, 6, db 0xdb,0xad,0x30,0xff,0xff,0xff ; VA=006EC412 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3f9, 3, db 0xdb,0x6d,0xb0 ; VA=006EC418 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb3fc, 2, fsubp st1 ; VA=006EC41B
c3_at 0xb3fe, 6, db 0xdb,0xbd,0x20,0xff,0xff,0xff ; VA=006EC41D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb404, 1, wait ; VA=006EC423
c3_at 0xb405, 1, dec ebx ; VA=006EC424
c3_at 0xb406, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EC425
c3_at 0xb408, 6, jl near 0x6ec65c ; VA=006EC427
c3_at 0xb40e, 1, inc ebx ; VA=006EC42D
c3_at 0xb40f, 6, mov dword [dword ebp - 0xf4], ebx ; VA=006EC42E
c3_at 0xb415, 3, mov eax, dword [byte ebp - 0x30] ; VA=006EC434
c3_at 0xb418, 6, mov dword [dword ebp - 0xf0], eax ; VA=006EC437
c3_at 0xb41e, 3, mov eax, dword [byte ebp - 0x2c] ; VA=006EC43D
c3_at 0xb421, 6, mov dword [dword ebp - 0xec], eax ; VA=006EC440
c3_at 0xb427, 4, mov ax, word [byte ebp - 0x28] ; VA=006EC446
c3_at 0xb42b, 7, mov word [dword ebp - 0xe8], ax ; VA=006EC44A
c3_at 0xb432, 7, mov ax, word [dword ebp - 0xc8] ; VA=006EC451
c3_at 0xb439, 1, push eax ; VA=006EC458
c3_at 0xb43a, 6, push dword [dword ebp - 0xcc] ; VA=006EC459
c3_at 0xb440, 6, push dword [dword ebp - 0xd0] ; VA=006EC45F
c3_at 0xb446, 3, lea edx, [byte ebp - 0x80] ; VA=006EC465
c3_at 0xb449, 3, lea eax, [byte ebp - 0x70] ; VA=006EC468
c3_at 0xb44c, 5, call near 0x439fa8 ; VA=006EC46B
c3_at 0xb451, 7, mov ax, word [dword ebp - 0xd8] ; VA=006EC470
c3_at 0xb458, 1, push eax ; VA=006EC477
c3_at 0xb459, 6, push dword [dword ebp - 0xdc] ; VA=006EC478
c3_at 0xb45f, 6, push dword [dword ebp - 0xe0] ; VA=006EC47E
c3_at 0xb465, 6, lea edx, [dword ebp - 0xa0] ; VA=006EC484
c3_at 0xb46b, 6, lea eax, [dword ebp - 0x90] ; VA=006EC48A
c3_at 0xb471, 5, call near 0x439fa8 ; VA=006EC490
c3_at 0xb476, 7, mov ax, word [dword ebp - 0xe8] ; VA=006EC495
c3_at 0xb47d, 1, push eax ; VA=006EC49C
c3_at 0xb47e, 6, push dword [dword ebp - 0xec] ; VA=006EC49D
c3_at 0xb484, 6, push dword [dword ebp - 0xf0] ; VA=006EC4A3
c3_at 0xb48a, 6, lea edx, [dword ebp - 0xc0] ; VA=006EC4A9
c3_at 0xb490, 6, lea eax, [dword ebp - 0xb0] ; VA=006EC4AF
c3_at 0xb496, 5, call near 0x439fa8 ; VA=006EC4B5
c3_at 0xb49b, 3, db 0xdb,0x6d,0x80 ; VA=006EC4BA OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb49e, 6, db 0xdb,0xad,0x50,0xff,0xff,0xff ; VA=006EC4BD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb4a4, 2, fmulp st1 ; VA=006EC4C3
c3_at 0xb4a6, 3, fmul dword [byte ebp + 0x18] ; VA=006EC4C5
c3_at 0xb4a9, 3, fadd dword [byte ebp + 0xc] ; VA=006EC4C8
c3_at 0xb4ac, 2, fstp dword [edi] ; VA=006EC4CB
c3_at 0xb4ae, 1, wait ; VA=006EC4CD
c3_at 0xb4af, 3, db 0xdb,0x6d,0x90 ; VA=006EC4CE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb4b2, 3, fmul dword [byte ebp + 0x18] ; VA=006EC4D1
c3_at 0xb4b5, 3, fadd dword [byte ebp + 0x10] ; VA=006EC4D4
c3_at 0xb4b8, 3, fstp dword [byte edi + 4] ; VA=006EC4D7
c3_at 0xb4bb, 1, wait ; VA=006EC4DA
c3_at 0xb4bc, 3, db 0xdb,0x6d,0x80 ; VA=006EC4DB OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb4bf, 6, db 0xdb,0xad,0x40,0xff,0xff,0xff ; VA=006EC4DE OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb4c5, 2, fmulp st1 ; VA=006EC4E4
c3_at 0xb4c7, 3, fmul dword [byte ebp + 0x18] ; VA=006EC4E6
c3_at 0xb4ca, 3, fadd dword [byte ebp + 0x14] ; VA=006EC4E9
c3_at 0xb4cd, 3, fstp dword [byte edi + 8] ; VA=006EC4EC
c3_at 0xb4d0, 1, wait ; VA=006EC4EF
c3_at 0xb4d1, 6, db 0xdb,0xad,0x70,0xff,0xff,0xff ; VA=006EC4F0 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb4d7, 3, fmul dword [byte ebp + 0x18] ; VA=006EC4F6
c3_at 0xb4da, 3, fadd dword [byte ebp + 0x10] ; VA=006EC4F9
c3_at 0xb4dd, 6, fstp dword [dword ebp - 0x108] ; VA=006EC4FC
c3_at 0xb4e3, 1, wait ; VA=006EC502
c3_at 0xb4e4, 2, mov eax, dword [edi] ; VA=006EC503
c3_at 0xb4e6, 6, mov dword [dword ebp - 0x118], eax ; VA=006EC505
c3_at 0xb4ec, 3, mov eax, dword [byte edi + 4] ; VA=006EC50B
c3_at 0xb4ef, 6, mov dword [dword ebp - 0x114], eax ; VA=006EC50E
c3_at 0xb4f5, 3, mov eax, dword [byte edi + 8] ; VA=006EC514
c3_at 0xb4f8, 6, mov dword [dword ebp - 0x110], eax ; VA=006EC517
c3_at 0xb4fe, 3, mov ebx, dword [byte ebp + 0x1c] ; VA=006EC51D
c3_at 0xb501, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EC520
c3_at 0xb503, 6, jl near 0x6ec618 ; VA=006EC522
c3_at 0xb509, 1, inc ebx ; VA=006EC528
c3_at 0xb50a, 7, mov ax, word [dword ebp - 0xe8] ; VA=006EC529
c3_at 0xb511, 1, push eax ; VA=006EC530
c3_at 0xb512, 6, push dword [dword ebp - 0xec] ; VA=006EC531
c3_at 0xb518, 6, push dword [dword ebp - 0xf0] ; VA=006EC537
c3_at 0xb51e, 6, lea edx, [dword ebp - 0xc0] ; VA=006EC53D
c3_at 0xb524, 6, lea eax, [dword ebp - 0xb0] ; VA=006EC543
c3_at 0xb52a, 5, call near 0x439fa8 ; VA=006EC549
c3_at 0xb52f, 3, db 0xdb,0x6d,0x80 ; VA=006EC54E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb532, 6, db 0xdb,0xad,0x50,0xff,0xff,0xff ; VA=006EC551 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb538, 2, fmulp st1 ; VA=006EC557
c3_at 0xb53a, 3, fmul dword [byte ebp + 0x18] ; VA=006EC559
c3_at 0xb53d, 3, fadd dword [byte ebp + 0xc] ; VA=006EC55C
c3_at 0xb540, 2, fstp dword [edi] ; VA=006EC55F
c3_at 0xb542, 1, wait ; VA=006EC561
c3_at 0xb543, 3, db 0xdb,0x6d,0x80 ; VA=006EC562 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb546, 6, db 0xdb,0xad,0x40,0xff,0xff,0xff ; VA=006EC565 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb54c, 2, fmulp st1 ; VA=006EC56B
c3_at 0xb54e, 3, fmul dword [byte ebp + 0x18] ; VA=006EC56D
c3_at 0xb551, 3, fadd dword [byte ebp + 0x14] ; VA=006EC570
c3_at 0xb554, 3, fstp dword [byte edi + 8] ; VA=006EC573
c3_at 0xb557, 1, wait ; VA=006EC576
c3_at 0xb558, 6, db 0xdb,0xad,0x60,0xff,0xff,0xff ; VA=006EC577 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb55e, 6, db 0xdb,0xad,0x50,0xff,0xff,0xff ; VA=006EC57D OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb564, 2, fmulp st1 ; VA=006EC583
c3_at 0xb566, 3, fmul dword [byte ebp + 0x18] ; VA=006EC585
c3_at 0xb569, 3, fadd dword [byte ebp + 0xc] ; VA=006EC588
c3_at 0xb56c, 6, fstp dword [dword ebp - 0x10c] ; VA=006EC58B
c3_at 0xb572, 1, wait ; VA=006EC591
c3_at 0xb573, 6, db 0xdb,0xad,0x60,0xff,0xff,0xff ; VA=006EC592 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb579, 6, db 0xdb,0xad,0x40,0xff,0xff,0xff ; VA=006EC598 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb57f, 2, fmulp st1 ; VA=006EC59E
c3_at 0xb581, 3, fmul dword [byte ebp + 0x18] ; VA=006EC5A0
c3_at 0xb584, 3, fadd dword [byte ebp + 0x14] ; VA=006EC5A3
c3_at 0xb587, 6, fstp dword [dword ebp - 0x104] ; VA=006EC5A6
c3_at 0xb58d, 1, wait ; VA=006EC5AC
c3_at 0xb58e, 6, db 0xdb,0xad,0x10,0xff,0xff,0xff ; VA=006EC5AD OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb594, 3, db 0xdb,0x6d,0xa0 ; VA=006EC5B3 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb597, 2, faddp st1 ; VA=006EC5B6
c3_at 0xb599, 6, db 0xdb,0xbd,0x10,0xff,0xff,0xff ; VA=006EC5B8 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb59f, 1, wait ; VA=006EC5BE
c3_at 0xb5a0, 3, push dword [byte ebp + 0x2c] ; VA=006EC5BF
c3_at 0xb5a3, 3, push dword [byte ebp + 0x28] ; VA=006EC5C2
c3_at 0xb5a6, 3, push dword [byte ebp + 0x24] ; VA=006EC5C5
c3_at 0xb5a9, 1, push edi ; VA=006EC5C8
c3_at 0xb5aa, 6, lea eax, [dword ebp - 0x118] ; VA=006EC5C9
c3_at 0xb5b0, 1, push eax ; VA=006EC5CF
c3_at 0xb5b1, 1, push esi ; VA=006EC5D0
c3_at 0xb5b2, 5, call near 0x6ebe50 ; VA=006EC5D1
c3_at 0xb5b7, 3, push dword [byte ebp + 0x2c] ; VA=006EC5D6
c3_at 0xb5ba, 3, push dword [byte ebp + 0x28] ; VA=006EC5D9
c3_at 0xb5bd, 3, push dword [byte ebp + 0x24] ; VA=006EC5DC
c3_at 0xb5c0, 6, lea eax, [dword ebp - 0x10c] ; VA=006EC5DF
c3_at 0xb5c6, 1, push eax ; VA=006EC5E5
c3_at 0xb5c7, 1, push edi ; VA=006EC5E6
c3_at 0xb5c8, 1, push esi ; VA=006EC5E7
c3_at 0xb5c9, 5, call near 0x6ebe50 ; VA=006EC5E8
c3_at 0xb5ce, 6, mov eax, dword [dword ebp - 0x10c] ; VA=006EC5ED
c3_at 0xb5d4, 6, mov dword [dword ebp - 0x118], eax ; VA=006EC5F3
c3_at 0xb5da, 6, mov eax, dword [dword ebp - 0x108] ; VA=006EC5F9
c3_at 0xb5e0, 6, mov dword [dword ebp - 0x114], eax ; VA=006EC5FF
c3_at 0xb5e6, 6, mov eax, dword [dword ebp - 0x104] ; VA=006EC605
c3_at 0xb5ec, 6, mov dword [dword ebp - 0x110], eax ; VA=006EC60B
c3_at 0xb5f2, 1, dec ebx ; VA=006EC611
c3_at 0xb5f3, 6, jne near 0x6ec529 ; VA=006EC612
c3_at 0xb5f9, 6, mov eax, dword [dword ebp - 0xe0] ; VA=006EC618
c3_at 0xb5ff, 6, mov dword [dword ebp - 0xd0], eax ; VA=006EC61E
c3_at 0xb605, 6, mov eax, dword [dword ebp - 0xdc] ; VA=006EC624
c3_at 0xb60b, 6, mov dword [dword ebp - 0xcc], eax ; VA=006EC62A
c3_at 0xb611, 7, mov ax, word [dword ebp - 0xd8] ; VA=006EC630
c3_at 0xb618, 7, mov word [dword ebp - 0xc8], ax ; VA=006EC637
c3_at 0xb61f, 6, db 0xdb,0xad,0x20,0xff,0xff,0xff ; VA=006EC63E OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb625, 3, db 0xdb,0x6d,0xb0 ; VA=006EC644 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb628, 2, fsubp st1 ; VA=006EC647
c3_at 0xb62a, 6, db 0xdb,0xbd,0x20,0xff,0xff,0xff ; VA=006EC649 OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb630, 1, wait ; VA=006EC64F
c3_at 0xb631, 6, dec dword [dword ebp - 0xf4] ; VA=006EC650
c3_at 0xb637, 6, jne near 0x6ec434 ; VA=006EC656
c3_at 0xb63d, 1, pop edi ; VA=006EC65C
c3_at 0xb63e, 1, pop esi ; VA=006EC65D
c3_at 0xb63f, 1, pop ebx ; VA=006EC65E
c3_at 0xb640, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006EC65F
c3_at 0xb642, 1, pop ebp ; VA=006EC661
c3_at 0xb643, 3, ret 0x28 ; VA=006EC662
opaque 0xb646, 0x2eba65, 0x3
c3_at 0xb649, 1, push ebp ; VA=006EC668
c3_at 0xb64a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC669
c3_at 0xb64c, 3, add esp, strict byte -0xc ; VA=006EC66B
c3_at 0xb64f, 1, push ebx ; VA=006EC66E
c3_at 0xb650, 3, mov ebx, dword [byte ebp + 8] ; VA=006EC66F
c3_at 0xb653, 3, push dword [byte ebp + 0x18] ; VA=006EC672
c3_at 0xb656, 3, push dword [byte ebp + 0x1c] ; VA=006EC675
c3_at 0xb659, 3, push dword [byte ebp + 0x20] ; VA=006EC678
c3_at 0xb65c, 3, lea eax, [byte ebp - 0xc] ; VA=006EC67B
c3_at 0xb65f, 5, call near 0x4a2144 ; VA=006EC67E
c3_at 0xb664, 3, lea eax, [byte ebp - 0xc] ; VA=006EC683
c3_at 0xb667, 5, call near 0x4a31fc ; VA=006EC686
c3_at 0xb66c, 6, db 0xdb,0x2d,0x04,0xc7,0x6e,0x00 ; VA=006EC68B OPAQUE-INSTRUCTION: NASM rejects encoding: symbol `xword' not defined
c3_at 0xb672, 2, fcompp ; VA=006EC691
c3_at 0xb674, 2, fnstsw ax ; VA=006EC693
c3_at 0xb676, 1, sahf ; VA=006EC695
c3_at 0xb677, 2, jae short 0x6ec6fc ; VA=006EC696
c3_at 0xb679, 3, lea eax, [byte ebp - 0xc] ; VA=006EC698
c3_at 0xb67c, 5, call near 0x4a328c ; VA=006EC69B
c3_at 0xb681, 3, push dword [byte ebp + 0x2c] ; VA=006EC6A0
c3_at 0xb684, 3, push dword [byte ebp + 0x28] ; VA=006EC6A3
c3_at 0xb687, 3, push dword [byte ebp + 0x24] ; VA=006EC6A6
c3_at 0xb68a, 5, push strict dword 0x3ba3d70a ; VA=006EC6A9
c3_at 0xb68f, 3, push dword [byte ebp + 0x14] ; VA=006EC6AE
c3_at 0xb692, 3, push dword [byte ebp + 0x10] ; VA=006EC6B1
c3_at 0xb695, 3, push dword [byte ebp + 0xc] ; VA=006EC6B4
c3_at 0xb698, 1, push ebx ; VA=006EC6B7
c3_at 0xb699, 5, call near 0x6ebe80 ; VA=006EC6B8
c3_at 0xb69e, 3, push dword [byte ebp + 0x2c] ; VA=006EC6BD
c3_at 0xb6a1, 3, push dword [byte ebp + 0x28] ; VA=006EC6C0
c3_at 0xb6a4, 3, push dword [byte ebp + 0x24] ; VA=006EC6C3
c3_at 0xb6a7, 3, fld dword [byte ebp + 0x14] ; VA=006EC6C6
c3_at 0xb6aa, 3, fadd dword [byte ebp - 4] ; VA=006EC6C9
c3_at 0xb6ad, 3, add esp, strict byte -4 ; VA=006EC6CC
c3_at 0xb6b0, 3, fstp dword [esp] ; VA=006EC6CF
c3_at 0xb6b3, 1, wait ; VA=006EC6D2
c3_at 0xb6b4, 3, fld dword [byte ebp + 0x10] ; VA=006EC6D3
c3_at 0xb6b7, 3, fadd dword [byte ebp - 8] ; VA=006EC6D6
c3_at 0xb6ba, 3, add esp, strict byte -4 ; VA=006EC6D9
c3_at 0xb6bd, 3, fstp dword [esp] ; VA=006EC6DC
c3_at 0xb6c0, 1, wait ; VA=006EC6DF
c3_at 0xb6c1, 3, fld dword [byte ebp + 0xc] ; VA=006EC6E0
c3_at 0xb6c4, 3, fadd dword [byte ebp - 0xc] ; VA=006EC6E3
c3_at 0xb6c7, 3, add esp, strict byte -4 ; VA=006EC6E6
c3_at 0xb6ca, 3, fstp dword [esp] ; VA=006EC6E9
c3_at 0xb6cd, 1, wait ; VA=006EC6EC
c3_at 0xb6ce, 3, push dword [byte ebp + 0x14] ; VA=006EC6ED
c3_at 0xb6d1, 3, push dword [byte ebp + 0x10] ; VA=006EC6F0
c3_at 0xb6d4, 3, push dword [byte ebp + 0xc] ; VA=006EC6F3
c3_at 0xb6d7, 1, push ebx ; VA=006EC6F6
c3_at 0xb6d8, 5, call near 0x6ebda0 ; VA=006EC6F7
c3_at 0xb6dd, 1, pop ebx ; VA=006EC6FC
c3_at 0xb6de, 2, c3rr 0x8b, esp, ebp ; mov esp, ebp ; VA=006EC6FD
c3_at 0xb6e0, 1, pop ebp ; VA=006EC6FF
c3_at 0xb6e1, 3, ret 0x28 ; VA=006EC700
    db C3AlignZero30 ; zero alignment before literal Bytes b6696caf05bd3786eb3f read by Pascal 0x6ec668+37 (game-template-bodies-DebugGeometry-20261125)
opaque 0xb6e5, 0x2ebb04, 0xa
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006EC668 before sub_006EC710
c3_at 0xb6f1, 1, push ebp ; VA=006EC710
c3_at 0xb6f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC711
c3_at 0xb6f4, 1, push ebx ; VA=006EC713
c3_at 0xb6f5, 1, push esi ; VA=006EC714
c3_at 0xb6f6, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006EC715
c3_at 0xb6fd, 2, jne short 0x6ec770 ; VA=006EC71C
c3_at 0xb6ff, 5, call near 0x705944 ; VA=006EC71E
c3_at 0xb704, 3, mov eax, dword [byte eax + 0x4c] ; VA=006EC723
c3_at 0xb707, 5, call near 0x7101f0 ; VA=006EC726
c3_at 0xb70c, 6, mov eax, dword [dword eax + 0x158] ; VA=006EC72B
c3_at 0xb712, 6, mov edx, dword [dword 0x4c6550] ; VA=006EC731
c3_at 0xb718, 2, mov ecx, dword [eax] ; VA=006EC737
c3_at 0xb71a, 3, call dword [byte ecx + 0x6c] ; VA=006EC739
c3_at 0xb71d, 5, mov dword [dword 0x8fa4e0], eax ; VA=006EC73C
c3_at 0xb722, 2, mov dl, strict byte 1 ; VA=006EC741
c3_at 0xb724, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC743
c3_at 0xb729, 5, call near 0x4cc3b4 ; VA=006EC748
c3_at 0xb72e, 2, mov dl, strict byte 2 ; VA=006EC74D
c3_at 0xb730, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC74F
c3_at 0xb735, 5, call near 0x4cc3c0 ; VA=006EC754
c3_at 0xb73a, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC759
c3_at 0xb73f, 3, mov al, byte [byte eax + 0x3c] ; VA=006EC75E
c3_at 0xb742, 6, or al, byte [dword 0x6ec820] ; VA=006EC761
c3_at 0xb748, 6, mov edx, dword [dword 0x8fa4e0] ; VA=006EC767
c3_at 0xb74e, 3, mov byte [byte edx + 0x3c], al ; VA=006EC76D
c3_at 0xb751, 5, call near 0x705944 ; VA=006EC770
c3_at 0xb756, 3, mov eax, dword [byte eax + 0x4c] ; VA=006EC775
c3_at 0xb759, 5, call near 0x710248 ; VA=006EC778
c3_at 0xb75e, 6, mov eax, dword [dword eax + 0x26c] ; VA=006EC77D
c3_at 0xb764, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EC783
c3_at 0xb767, 5, call near 0x5a47c0 ; VA=006EC786
c3_at 0xb76c, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006EC78B
c3_at 0xb76e, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EC78D
c3_at 0xb770, 6, je near 0x6ec818 ; VA=006EC78F
c3_at 0xb776, 6, mov edx, dword [dword 0x53b0a4] ; VA=006EC795
c3_at 0xb77c, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC79B
c3_at 0xb781, 2, mov ecx, dword [eax] ; VA=006EC7A0
c3_at 0xb783, 3, call dword [byte ecx + 0x6c] ; VA=006EC7A2
c3_at 0xb786, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EC7A5
c3_at 0xb788, 5, mov al, byte [dword 0x6ec820] ; VA=006EC7A7
c3_at 0xb78d, 2, not eax ; VA=006EC7AC
c3_at 0xb78f, 3, and al, byte [byte ebx + 0x3c] ; VA=006EC7AE
c3_at 0xb792, 3, mov byte [byte ebx + 0x3c], al ; VA=006EC7B1
c3_at 0xb795, 3, mov edx, dword [byte ebp + 8] ; VA=006EC7B4
c3_at 0xb798, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC7B7
c3_at 0xb79a, 2, mov ecx, dword [eax] ; VA=006EC7B9
c3_at 0xb79c, 3, call dword [byte ecx + 0x18] ; VA=006EC7BB
c3_at 0xb79f, 3, mov edx, dword [byte ebp + 0x10] ; VA=006EC7BE
c3_at 0xb7a2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC7C1
c3_at 0xb7a4, 5, call near 0x53da6c ; VA=006EC7C3
c3_at 0xb7a9, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EC7C8
c3_at 0xb7ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC7CA
c3_at 0xb7ad, 5, call near 0x53da24 ; VA=006EC7CC
c3_at 0xb7b2, 3, push dword [byte ebp + 0x14] ; VA=006EC7D1
c3_at 0xb7b5, 3, push dword [byte ebp + 0x18] ; VA=006EC7D4
c3_at 0xb7b8, 3, push dword [byte ebp + 0x1c] ; VA=006EC7D7
c3_at 0xb7bb, 3, mov eax, dword [byte ebx + 0x44] ; VA=006EC7DA
c3_at 0xb7be, 5, call near 0x890ca4 ; VA=006EC7DD
c3_at 0xb7c3, 3, push dword [byte ebp + 0x20] ; VA=006EC7E2
c3_at 0xb7c6, 3, mov eax, dword [byte ebx + 0x50] ; VA=006EC7E5
c3_at 0xb7c9, 5, call near 0x890bbc ; VA=006EC7E8
c3_at 0xb7ce, 3, push dword [byte ebp + 0x24] ; VA=006EC7ED
c3_at 0xb7d1, 3, push dword [byte ebp + 0x28] ; VA=006EC7F0
c3_at 0xb7d4, 3, push dword [byte ebp + 0x2c] ; VA=006EC7F3
c3_at 0xb7d7, 3, push dword [byte ebp + 0x30] ; VA=006EC7F6
c3_at 0xb7da, 6, mov eax, dword [dword ebx + 0xb4] ; VA=006EC7F9
c3_at 0xb7e0, 5, call near 0x4e9bf0 ; VA=006EC7FF
c3_at 0xb7e5, 3, mov dl, byte [byte ebp + 0x34] ; VA=006EC804
c3_at 0xb7e8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC807
c3_at 0xb7ea, 5, call near 0x53da8c ; VA=006EC809
c3_at 0xb7ef, 3, mov dl, byte [byte ebp + 0x38] ; VA=006EC80E
c3_at 0xb7f2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC811
c3_at 0xb7f4, 5, call near 0x53da9c ; VA=006EC813
c3_at 0xb7f9, 1, pop esi ; VA=006EC818
c3_at 0xb7fa, 1, pop ebx ; VA=006EC819
c3_at 0xb7fb, 1, pop ebp ; VA=006EC81A
c3_at 0xb7fc, 3, ret 0x34 ; VA=006EC81B
    dw C3AlignZero30 ; zero alignment before literal Bytes 08 read by Pascal 0x6ec710+83 (game-template-bodies-70-20261123)
opaque 0xb801, 0x2ebc20, 0x1
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006EC710 before sub_006EC824
c3_at 0xb805, 1, push ebp ; VA=006EC824
c3_at 0xb806, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC825
c3_at 0xb808, 1, push ebx ; VA=006EC827
c3_at 0xb809, 1, push esi ; VA=006EC828
c3_at 0xb80a, 3, mov esi, dword [byte ebp + 8] ; VA=006EC829
c3_at 0xb80d, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006EC82C
c3_at 0xb814, 2, je short 0x6ec87e ; VA=006EC833
c3_at 0xb816, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC835
c3_at 0xb81b, 5, call near 0x4c9d90 ; VA=006EC83A
c3_at 0xb820, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EC83F
c3_at 0xb822, 1, dec ebx ; VA=006EC841
c3_at 0xb823, 3, cmp ebx, strict byte 0 ; VA=006EC842
c3_at 0xb826, 2, jl short 0x6ec87e ; VA=006EC845
c3_at 0xb828, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006EC847
c3_at 0xb82a, 2, je short 0x6ec865 ; VA=006EC849
c3_at 0xb82c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EC84B
c3_at 0xb82e, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC84D
c3_at 0xb833, 5, call near 0x4c9d70 ; VA=006EC852
c3_at 0xb838, 3, mov eax, dword [byte eax + 8] ; VA=006EC857
c3_at 0xb83b, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006EC85A
c3_at 0xb83d, 5, call near 0x40be30 ; VA=006EC85C
c3_at 0xb842, 2, c3rr 0x84, al, al ; test al, al ; VA=006EC861
c3_at 0xb844, 2, je short 0x6ec878 ; VA=006EC863
c3_at 0xb846, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EC865
c3_at 0xb848, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC867
c3_at 0xb84d, 5, call near 0x4c9d70 ; VA=006EC86C
c3_at 0xb852, 2, mov dl, strict byte 1 ; VA=006EC871
c3_at 0xb854, 2, mov ecx, dword [eax] ; VA=006EC873
c3_at 0xb856, 3, call dword [byte ecx - 4] ; VA=006EC875
c3_at 0xb859, 1, dec ebx ; VA=006EC878
c3_at 0xb85a, 3, cmp ebx, strict byte -1 ; VA=006EC879
c3_at 0xb85d, 2, jne short 0x6ec847 ; VA=006EC87C
c3_at 0xb85f, 1, pop esi ; VA=006EC87E
c3_at 0xb860, 1, pop ebx ; VA=006EC87F
c3_at 0xb861, 1, pop ebp ; VA=006EC880
c3_at 0xb862, 3, ret 4 ; VA=006EC881
c3_at 0xb865, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006EC884
c3_at 0xb86c, 2, je short 0x6ec898 ; VA=006EC88B
c3_at 0xb86e, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC88D
c3_at 0xb873, 5, call near 0x4c9d90 ; VA=006EC892
c3_at 0xb878, 1, ret ; VA=006EC897
c3_at 0xb879, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EC898
c3_at 0xb87b, 1, ret ; VA=006EC89A
    D7_linker_align 1
c3_at 0xb87d, 1, push ebp ; VA=006EC89C
c3_at 0xb87e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC89D
c3_at 0xb880, 1, push ebx ; VA=006EC89F
c3_at 0xb881, 3, mov ebx, dword [byte ebp + 8] ; VA=006EC8A0
c3_at 0xb884, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006EC8A3
c3_at 0xb88b, 2, je short 0x6ec8d1 ; VA=006EC8AA
c3_at 0xb88d, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EC8AC
c3_at 0xb88f, 2, jl short 0x6ec8d1 ; VA=006EC8AE
c3_at 0xb891, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC8B0
c3_at 0xb896, 5, call near 0x4c9d90 ; VA=006EC8B5
c3_at 0xb89b, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EC8BA
c3_at 0xb89d, 2, jge short 0x6ec8d1 ; VA=006EC8BC
c3_at 0xb89f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EC8BE
c3_at 0xb8a1, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC8C0
c3_at 0xb8a6, 5, call near 0x4c9d70 ; VA=006EC8C5
c3_at 0xb8ab, 2, mov dl, strict byte 1 ; VA=006EC8CA
c3_at 0xb8ad, 2, mov ecx, dword [eax] ; VA=006EC8CC
c3_at 0xb8af, 3, call dword [byte ecx - 4] ; VA=006EC8CE
c3_at 0xb8b2, 1, pop ebx ; VA=006EC8D1
c3_at 0xb8b3, 1, pop ebp ; VA=006EC8D2
c3_at 0xb8b4, 3, ret 4 ; VA=006EC8D3
opaque 0xb8b7, 0x2ebcd6, 0x2
c3_at 0xb8b9, 1, push ebp ; VA=006EC8D8
c3_at 0xb8ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006EC8D9
c3_at 0xb8bc, 1, push ebx ; VA=006EC8DB
c3_at 0xb8bd, 3, mov ebx, dword [byte ebp + 8] ; VA=006EC8DC
c3_at 0xb8c0, 3, mov eax, dword [byte ebp + 0xc] ; VA=006EC8DF
c3_at 0xb8c3, 5, call near 0x4058b0 ; VA=006EC8E2
c3_at 0xb8c8, 3, mov eax, dword [byte ebp + 0x10] ; VA=006EC8E7
c3_at 0xb8cb, 5, call near 0x4058b0 ; VA=006EC8EA
c3_at 0xb8d0, 3, mov eax, dword [byte ebp + 0x14] ; VA=006EC8EF
c3_at 0xb8d3, 5, call near 0x4058b0 ; VA=006EC8F2
c3_at 0xb8d8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EC8F7
c3_at 0xb8da, 1, push ebp ; VA=006EC8F9
c3_at 0xb8db, 5, push strict dword 0x6ec9f7 ; VA=006EC8FA
c3_at 0xb8e0, 3, push dword fs:[eax] ; VA=006EC8FF
c3_at 0xb8e3, 3, mov dword fs:[eax], esp ; VA=006EC902
c3_at 0xb8e6, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006EC905
c3_at 0xb8ed, 6, je near 0x6ec9dc ; VA=006EC90C
c3_at 0xb8f3, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006EC912
c3_at 0xb8f5, 6, jl near 0x6ec9dc ; VA=006EC914
c3_at 0xb8fb, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC91A
c3_at 0xb900, 5, call near 0x4c9d90 ; VA=006EC91F
c3_at 0xb905, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006EC924
c3_at 0xb907, 6, jge near 0x6ec9dc ; VA=006EC926
c3_at 0xb90d, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EC92C
c3_at 0xb90f, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC92E
c3_at 0xb914, 5, call near 0x4c9d70 ; VA=006EC933
c3_at 0xb919, 6, mov edx, dword [dword 0x53b0a4] ; VA=006EC938
c3_at 0xb91f, 5, call near 0x40470c ; VA=006EC93E
c3_at 0xb924, 2, c3rr 0x84, al, al ; test al, al ; VA=006EC943
c3_at 0xb926, 6, je near 0x6ec9dc ; VA=006EC945
c3_at 0xb92c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006EC94B
c3_at 0xb92e, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006EC94D
c3_at 0xb933, 5, call near 0x4c9d70 ; VA=006EC952
c3_at 0xb938, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006EC957
c3_at 0xb93a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006EC959
c3_at 0xb93d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC95C
c3_at 0xb93f, 2, mov ecx, dword [eax] ; VA=006EC95E
c3_at 0xb941, 3, call dword [byte ecx + 0x18] ; VA=006EC960
c3_at 0xb944, 5, call near 0x705944 ; VA=006EC963
c3_at 0xb949, 3, mov eax, dword [byte eax + 0x4c] ; VA=006EC968
c3_at 0xb94c, 5, call near 0x710248 ; VA=006EC96B
c3_at 0xb951, 6, mov eax, dword [dword eax + 0x26c] ; VA=006EC970
c3_at 0xb957, 3, mov edx, dword [byte ebp + 0x10] ; VA=006EC976
c3_at 0xb95a, 5, call near 0x5a47c0 ; VA=006EC979
c3_at 0xb95f, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006EC97E
c3_at 0xb961, 2, je short 0x6ec98b ; VA=006EC980
c3_at 0xb963, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006EC982
c3_at 0xb965, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC984
c3_at 0xb967, 5, call near 0x53da24 ; VA=006EC986
c3_at 0xb96c, 3, mov edx, dword [byte ebp + 0x14] ; VA=006EC98B
c3_at 0xb96f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC98E
c3_at 0xb971, 5, call near 0x53da6c ; VA=006EC990
c3_at 0xb976, 3, push dword [byte ebp + 0x18] ; VA=006EC995
c3_at 0xb979, 3, push dword [byte ebp + 0x1c] ; VA=006EC998
c3_at 0xb97c, 3, push dword [byte ebp + 0x20] ; VA=006EC99B
c3_at 0xb97f, 3, mov eax, dword [byte ebx + 0x44] ; VA=006EC99E
c3_at 0xb982, 5, call near 0x890ca4 ; VA=006EC9A1
c3_at 0xb987, 3, push dword [byte ebp + 0x24] ; VA=006EC9A6
c3_at 0xb98a, 3, mov eax, dword [byte ebx + 0x50] ; VA=006EC9A9
c3_at 0xb98d, 5, call near 0x890bbc ; VA=006EC9AC
c3_at 0xb992, 3, push dword [byte ebp + 0x28] ; VA=006EC9B1
c3_at 0xb995, 3, push dword [byte ebp + 0x2c] ; VA=006EC9B4
c3_at 0xb998, 3, push dword [byte ebp + 0x30] ; VA=006EC9B7
c3_at 0xb99b, 3, push dword [byte ebp + 0x34] ; VA=006EC9BA
c3_at 0xb99e, 6, mov eax, dword [dword ebx + 0xb4] ; VA=006EC9BD
c3_at 0xb9a4, 5, call near 0x4e9bf0 ; VA=006EC9C3
c3_at 0xb9a9, 3, mov dl, byte [byte ebp + 0x38] ; VA=006EC9C8
c3_at 0xb9ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC9CB
c3_at 0xb9ae, 5, call near 0x53da8c ; VA=006EC9CD
c3_at 0xb9b3, 3, mov dl, byte [byte ebp + 0x3c] ; VA=006EC9D2
c3_at 0xb9b6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006EC9D5
c3_at 0xb9b8, 5, call near 0x53da9c ; VA=006EC9D7
c3_at 0xb9bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EC9DC
c3_at 0xb9bf, 1, pop edx ; VA=006EC9DE
c3_at 0xb9c0, 1, pop ecx ; VA=006EC9DF
c3_at 0xb9c1, 1, pop ecx ; VA=006EC9E0
c3_at 0xb9c2, 3, mov dword fs:[eax], edx ; VA=006EC9E1
c3_at 0xb9c5, 5, push strict dword 0x6ec9fe ; VA=006EC9E4
c3_at 0xb9ca, 3, lea eax, [byte ebp + 0xc] ; VA=006EC9E9
c3_at 0xb9cd, 5, mov edx, strict dword 3 ; VA=006EC9EC
c3_at 0xb9d2, 5, call near 0x405424 ; VA=006EC9F1
c3_at 0xb9d7, 1, ret ; VA=006EC9F6
c3_at 0xb9d8, 5, jmp near 0x404d1c ; VA=006EC9F7
c3_at 0xb9dd, 2, jmp short 0x6ec9e9 ; VA=006EC9FC
c3_at 0xb9df, 1, pop ebx ; VA=006EC9FE
c3_at 0xb9e0, 1, pop ebp ; VA=006EC9FF
c3_at 0xb9e1, 3, ret 0x38 ; VA=006ECA00
opaque 0xb9e4, 0x2ebe03, 0x1
c3_at 0xb9e5, 1, push ebp ; VA=006ECA04
c3_at 0xb9e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECA05
c3_at 0xb9e8, 1, push ebx ; VA=006ECA07
c3_at 0xb9e9, 1, push esi ; VA=006ECA08
c3_at 0xb9ea, 3, mov ebx, dword [byte ebp + 8] ; VA=006ECA09
c3_at 0xb9ed, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006ECA0C
c3_at 0xb9f4, 6, je near 0x6ecb18 ; VA=006ECA13
c3_at 0xb9fa, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006ECA19
c3_at 0xb9fc, 6, jl near 0x6ecb18 ; VA=006ECA1B
c3_at 0xba02, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006ECA21
c3_at 0xba07, 5, call near 0x4c9d90 ; VA=006ECA26
c3_at 0xba0c, 2, c3rr 0x3b, ebx, eax ; cmp ebx, eax ; VA=006ECA2B
c3_at 0xba0e, 6, jge near 0x6ecb18 ; VA=006ECA2D
c3_at 0xba14, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECA33
c3_at 0xba16, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006ECA35
c3_at 0xba1b, 5, call near 0x4c9d70 ; VA=006ECA3A
c3_at 0xba20, 6, mov edx, dword [dword 0x53b0a4] ; VA=006ECA3F
c3_at 0xba26, 5, call near 0x40470c ; VA=006ECA45
c3_at 0xba2b, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECA4A
c3_at 0xba2d, 6, je near 0x6ecb18 ; VA=006ECA4C
c3_at 0xba33, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECA52
c3_at 0xba35, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006ECA54
c3_at 0xba3a, 5, call near 0x4c9d70 ; VA=006ECA59
c3_at 0xba3f, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECA5E
c3_at 0xba41, 3, mov eax, dword [byte ebp + 0xc] ; VA=006ECA60
c3_at 0xba44, 3, mov edx, dword [byte ebx + 8] ; VA=006ECA63
c3_at 0xba47, 5, call near 0x405454 ; VA=006ECA66
c3_at 0xba4c, 5, call near 0x705944 ; VA=006ECA6B
c3_at 0xba51, 3, mov eax, dword [byte eax + 0x4c] ; VA=006ECA70
c3_at 0xba54, 5, call near 0x710248 ; VA=006ECA73
c3_at 0xba59, 6, mov eax, dword [dword eax + 0x26c] ; VA=006ECA78
c3_at 0xba5f, 6, mov edx, dword [dword ebx + 0xa8] ; VA=006ECA7E
c3_at 0xba65, 5, call near 0x5a4818 ; VA=006ECA84
c3_at 0xba6a, 2, c3rr 0x8b, esi, eax ; mov esi, eax ; VA=006ECA89
c3_at 0xba6c, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006ECA8B
c3_at 0xba6e, 2, je short 0x6eca9c ; VA=006ECA8D
c3_at 0xba70, 3, mov eax, dword [byte ebp + 0x10] ; VA=006ECA8F
c3_at 0xba73, 3, mov edx, dword [byte esi + 0x10] ; VA=006ECA92
c3_at 0xba76, 5, call near 0x405454 ; VA=006ECA95
c3_at 0xba7b, 2, jmp short 0x6ecaa4 ; VA=006ECA9A
c3_at 0xba7d, 3, mov eax, dword [byte ebp + 0x10] ; VA=006ECA9C
c3_at 0xba80, 5, call near 0x405400 ; VA=006ECA9F
c3_at 0xba85, 3, mov eax, dword [byte ebp + 0x14] ; VA=006ECAA4
c3_at 0xba88, 6, mov edx, dword [dword ebx + 0xac] ; VA=006ECAA7
c3_at 0xba8e, 5, call near 0x405454 ; VA=006ECAAD
c3_at 0xba93, 3, mov eax, dword [byte ebx + 0x44] ; VA=006ECAB2
c3_at 0xba96, 3, mov edx, dword [byte eax + 0x1c] ; VA=006ECAB5
c3_at 0xba99, 3, mov ecx, dword [byte ebp + 0x18] ; VA=006ECAB8
c3_at 0xba9c, 2, mov dword [ecx], edx ; VA=006ECABB
c3_at 0xba9e, 3, mov edx, dword [byte eax + 0x20] ; VA=006ECABD
c3_at 0xbaa1, 3, mov ecx, dword [byte ebp + 0x1c] ; VA=006ECAC0
c3_at 0xbaa4, 2, mov dword [ecx], edx ; VA=006ECAC3
c3_at 0xbaa6, 3, mov eax, dword [byte eax + 0x24] ; VA=006ECAC5
c3_at 0xbaa9, 3, mov edx, dword [byte ebp + 0x20] ; VA=006ECAC8
c3_at 0xbaac, 2, mov dword [edx], eax ; VA=006ECACB
c3_at 0xbaae, 3, mov eax, dword [byte ebx + 0x50] ; VA=006ECACD
c3_at 0xbab1, 3, mov eax, dword [byte eax + 0x1c] ; VA=006ECAD0
c3_at 0xbab4, 3, mov edx, dword [byte ebp + 0x24] ; VA=006ECAD3
c3_at 0xbab7, 2, mov dword [edx], eax ; VA=006ECAD6
c3_at 0xbab9, 6, mov eax, dword [dword ebx + 0xb4] ; VA=006ECAD8
c3_at 0xbabf, 3, mov edx, dword [byte eax + 0x18] ; VA=006ECADE
c3_at 0xbac2, 3, mov ecx, dword [byte ebp + 0x28] ; VA=006ECAE1
c3_at 0xbac5, 2, mov dword [ecx], edx ; VA=006ECAE4
c3_at 0xbac7, 3, mov edx, dword [byte eax + 0x1c] ; VA=006ECAE6
c3_at 0xbaca, 3, mov ecx, dword [byte ebp + 0x2c] ; VA=006ECAE9
c3_at 0xbacd, 2, mov dword [ecx], edx ; VA=006ECAEC
c3_at 0xbacf, 3, mov edx, dword [byte eax + 0x20] ; VA=006ECAEE
c3_at 0xbad2, 3, mov ecx, dword [byte ebp + 0x30] ; VA=006ECAF1
c3_at 0xbad5, 2, mov dword [ecx], edx ; VA=006ECAF4
c3_at 0xbad7, 3, mov eax, dword [byte eax + 0x24] ; VA=006ECAF6
c3_at 0xbada, 3, mov edx, dword [byte ebp + 0x34] ; VA=006ECAF9
c3_at 0xbadd, 2, mov dword [edx], eax ; VA=006ECAFC
c3_at 0xbadf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECAFE
c3_at 0xbae1, 6, mov al, byte [dword ebx + 0xb0] ; VA=006ECB00
c3_at 0xbae7, 3, mov edx, dword [byte ebp + 0x38] ; VA=006ECB06
c3_at 0xbaea, 2, mov dword [edx], eax ; VA=006ECB09
c3_at 0xbaec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECB0B
c3_at 0xbaee, 6, mov al, byte [dword ebx + 0xb1] ; VA=006ECB0D
c3_at 0xbaf4, 3, mov edx, dword [byte ebp + 0x3c] ; VA=006ECB13
c3_at 0xbaf7, 2, mov dword [edx], eax ; VA=006ECB16
c3_at 0xbaf9, 1, pop esi ; VA=006ECB18
c3_at 0xbafa, 1, pop ebx ; VA=006ECB19
c3_at 0xbafb, 1, pop ebp ; VA=006ECB1A
c3_at 0xbafc, 3, ret 0x38 ; VA=006ECB1B
opaque 0xbaff, 0x2ebf1e, 0x2
c3_at 0xbb01, 1, push ebp ; VA=006ECB20
c3_at 0xbb02, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECB21
c3_at 0xbb04, 1, push ebx ; VA=006ECB23
c3_at 0xbb05, 1, push esi ; VA=006ECB24
c3_at 0xbb06, 1, push edi ; VA=006ECB25
c3_at 0xbb07, 3, mov esi, dword [byte ebp + 8] ; VA=006ECB26
c3_at 0xbb0a, 3, or edi, strict byte 0xffffffff ; VA=006ECB29
c3_at 0xbb0d, 7, cmp dword [dword 0x8fa4e0], strict byte 0 ; VA=006ECB2C
c3_at 0xbb14, 2, je short 0x6ecb6b ; VA=006ECB33
c3_at 0xbb16, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006ECB35
c3_at 0xbb1b, 5, call near 0x4c9d90 ; VA=006ECB3A
c3_at 0xbb20, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECB3F
c3_at 0xbb22, 1, dec ebx ; VA=006ECB41
c3_at 0xbb23, 3, cmp ebx, strict byte 0 ; VA=006ECB42
c3_at 0xbb26, 2, jl short 0x6ecb6b ; VA=006ECB45
c3_at 0xbb28, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECB47
c3_at 0xbb2a, 5, mov eax, dword [dword 0x8fa4e0] ; VA=006ECB49
c3_at 0xbb2f, 5, call near 0x4c9d70 ; VA=006ECB4E
c3_at 0xbb34, 3, mov eax, dword [byte eax + 8] ; VA=006ECB53
c3_at 0xbb37, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006ECB56
c3_at 0xbb39, 5, call near 0x40be30 ; VA=006ECB58
c3_at 0xbb3e, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECB5D
c3_at 0xbb40, 2, je short 0x6ecb65 ; VA=006ECB5F
c3_at 0xbb42, 2, c3rr 0x8b, edi, ebx ; mov edi, ebx ; VA=006ECB61
c3_at 0xbb44, 2, jmp short 0x6ecb6b ; VA=006ECB63
c3_at 0xbb46, 1, dec ebx ; VA=006ECB65
c3_at 0xbb47, 3, cmp ebx, strict byte -1 ; VA=006ECB66
c3_at 0xbb4a, 2, jne short 0x6ecb47 ; VA=006ECB69
c3_at 0xbb4c, 2, c3rr 0x8b, eax, edi ; mov eax, edi ; VA=006ECB6B
c3_at 0xbb4e, 1, pop edi ; VA=006ECB6D
c3_at 0xbb4f, 1, pop esi ; VA=006ECB6E
c3_at 0xbb50, 1, pop ebx ; VA=006ECB6F
c3_at 0xbb51, 1, pop ebp ; VA=006ECB70
c3_at 0xbb52, 3, ret 4 ; VA=006ECB71
c3_at 0xbb55, 1, push ebp ; VA=006ECB74
c3_at 0xbb56, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECB75
c3_at 0xbb58, 5, call near 0x4b004c ; VA=006ECB77
c3_at 0xbb5d, 3, and eax, strict byte 0x7f ; VA=006ECB7C
c3_at 0xbb60, 3, mov edx, dword [byte ebp + 8] ; VA=006ECB7F
c3_at 0xbb63, 2, mov dword [edx], eax ; VA=006ECB82
c3_at 0xbb65, 5, call near 0x4b016c ; VA=006ECB84
c3_at 0xbb6a, 3, mov edx, dword [byte ebp + 0xc] ; VA=006ECB89
c3_at 0xbb6d, 2, mov dword [edx], eax ; VA=006ECB8C
c3_at 0xbb6f, 5, call near 0x4b0234 ; VA=006ECB8E
c3_at 0xbb74, 3, mov edx, dword [byte ebp + 0x10] ; VA=006ECB93
c3_at 0xbb77, 2, mov dword [edx], eax ; VA=006ECB96
c3_at 0xbb79, 1, pop ebp ; VA=006ECB98
c3_at 0xbb7a, 3, ret 0xc ; VA=006ECB99
c3_at 0xbb7d, 1, push ebp ; VA=006ECB9C
c3_at 0xbb7e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECB9D
c3_at 0xbb80, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECB9F
c3_at 0xbb82, 1, push ebp ; VA=006ECBA1
c3_at 0xbb83, 5, push strict dword 0x6ecbd6 ; VA=006ECBA2
c3_at 0xbb88, 3, push dword fs:[eax] ; VA=006ECBA7
c3_at 0xbb8b, 3, mov dword fs:[eax], esp ; VA=006ECBAA
c3_at 0xbb8e, 6, inc dword [dword 0x904930] ; VA=006ECBAD
c3_at 0xbb94, 2, jne short 0x6ecbc8 ; VA=006ECBB3
c3_at 0xbb96, 7, cmp dword [dword 0x8fa4dc], strict byte 0 ; VA=006ECBB5
c3_at 0xbb9d, 2, je short 0x6ecbc8 ; VA=006ECBBC
c3_at 0xbb9f, 5, mov eax, strict dword 0x8fa4dc ; VA=006ECBBE
c3_at 0xbba4, 5, call near 0x89151c ; VA=006ECBC3
c3_at 0xbba9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECBC8
c3_at 0xbbab, 1, pop edx ; VA=006ECBCA
c3_at 0xbbac, 1, pop ecx ; VA=006ECBCB
c3_at 0xbbad, 1, pop ecx ; VA=006ECBCC
c3_at 0xbbae, 3, mov dword fs:[eax], edx ; VA=006ECBCD
c3_at 0xbbb1, 5, push strict dword 0x6ecbdd ; VA=006ECBD0
c3_at 0xbbb6, 1, ret ; VA=006ECBD5
c3_at 0xbbb7, 5, jmp near 0x404d1c ; VA=006ECBD6
c3_at 0xbbbc, 2, jmp short 0x6ecbd5 ; VA=006ECBDB
c3_at 0xbbbe, 1, pop ebp ; VA=006ECBDD
c3_at 0xbbbf, 1, ret ; VA=006ECBDE
opaque 0xbbc0, 0x2ebfdf, 0x9
c3_at 0xbbc9, 2, mov eax, dword [eax] ; VA=006ECBE8
c3_at 0xbbcb, 1, ret ; VA=006ECBEA
opaque 0xbbcc, 0x2ebfeb, 0x1
c3_at 0xbbcd, 3, mov dl, byte [byte eax + 6] ; VA=006ECBEC
c3_at 0xbbd0, 3, and dl, strict byte 0xf ; VA=006ECBEF
c3_at 0xbbd3, 6, and edx, strict dword 0xff ; VA=006ECBF2
c3_at 0xbbd9, 3, shl edx, strict byte 0x10 ; VA=006ECBF8
c3_at 0xbbdc, 4, movzx eax, word [byte eax + 4] ; VA=006ECBFB
c3_at 0xbbe0, 2, c3rr 0x03, edx, eax ; add edx, eax ; VA=006ECBFF
c3_at 0xbbe2, 2, c3rr 0x8b, eax, edx ; mov eax, edx ; VA=006ECC01
c3_at 0xbbe4, 1, ret ; VA=006ECC03
c3_at 0xbbe5, 4, movzx eax, byte [byte eax + 6] ; VA=006ECC04
c3_at 0xbbe9, 3, shr eax, strict byte 4 ; VA=006ECC08
c3_at 0xbbec, 1, ret ; VA=006ECC0B
c3_at 0xbbed, 3, mov al, byte [byte eax + 7] ; VA=006ECC0C
c3_at 0xbbf0, 1, ret ; VA=006ECC0F
c3_at 0xbbf1, 1, push ebp ; VA=006ECC10
c3_at 0xbbf2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECC11
c3_at 0xbbf4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECC13
c3_at 0xbbf6, 1, push ebp ; VA=006ECC15
c3_at 0xbbf7, 5, push strict dword 0x6ecc35 ; VA=006ECC16
c3_at 0xbbfc, 3, push dword fs:[eax] ; VA=006ECC1B
c3_at 0xbbff, 3, mov dword fs:[eax], esp ; VA=006ECC1E
c3_at 0xbc02, 6, inc dword [dword 0x904934] ; VA=006ECC21
c3_at 0xbc08, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECC27
c3_at 0xbc0a, 1, pop edx ; VA=006ECC29
c3_at 0xbc0b, 1, pop ecx ; VA=006ECC2A
c3_at 0xbc0c, 1, pop ecx ; VA=006ECC2B
c3_at 0xbc0d, 3, mov dword fs:[eax], edx ; VA=006ECC2C
c3_at 0xbc10, 5, push strict dword 0x6ecc3c ; VA=006ECC2F
c3_at 0xbc15, 1, ret ; VA=006ECC34
c3_at 0xbc16, 5, jmp near 0x404d1c ; VA=006ECC35
c3_at 0xbc1b, 2, jmp short 0x6ecc34 ; VA=006ECC3A
c3_at 0xbc1d, 1, pop ebp ; VA=006ECC3C
c3_at 0xbc1e, 1, ret ; VA=006ECC3D
    D7_linker_align 2
opaque 0xbc21, 0x2ec040, 0x36
    D7_linker_align 2
opaque 0xbc59, 0x2ec078, 0x8
    db 0xff, 0xff, 0xff, 0xff, 0xc, 0x0, 0x0, 0x0, 0x73, 0x74, 0x65, 0x61, 0x6d, 0x61, 0x70, 0x70, 0x2e, 0x64, 0x6c, 0x6c, 0x0, 0x0, 0x0, 0x0 ; literal@006ecc80.lit:SteamAppLibName+0@006ecc88
c3_at 0xbc79, 1, push edx ; VA=006ECC98
c3_at 0xbc7a, 1, push eax ; VA=006ECC99
c3_at 0xbc7b, 5, call near 0x4082bc ; VA=006ECC9A
c3_at 0xbc80, 1, ret ; VA=006ECC9F
c3_at 0xbc81, 1, push ebp ; VA=006ECCA0
c3_at 0xbc82, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECCA1
c3_at 0xbc84, 2, push strict byte 0 ; VA=006ECCA3
c3_at 0xbc86, 2, push strict byte 0 ; VA=006ECCA5
c3_at 0xbc88, 2, push strict byte 0 ; VA=006ECCA7
c3_at 0xbc8a, 1, push ebx ; VA=006ECCA9
c3_at 0xbc8b, 1, push esi ; VA=006ECCAA
c3_at 0xbc8c, 1, push edi ; VA=006ECCAB
c3_at 0xbc8d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECCAC
c3_at 0xbc8f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECCAE
c3_at 0xbc91, 1, push ebp ; VA=006ECCB0
c3_at 0xbc92, 5, push strict dword 0x6ecdae ; VA=006ECCB1
c3_at 0xbc97, 3, push dword fs:[eax] ; VA=006ECCB6
c3_at 0xbc9a, 3, mov dword fs:[eax], esp ; VA=006ECCB9
c3_at 0xbc9d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECCBC
c3_at 0xbc9f, 1, push ebp ; VA=006ECCBE
c3_at 0xbca0, 5, push strict dword 0x6ecd84 ; VA=006ECCBF
c3_at 0xbca5, 3, push dword fs:[eax] ; VA=006ECCC4
c3_at 0xbca8, 3, mov dword fs:[eax], esp ; VA=006ECCC7
c3_at 0xbcab, 4, mov byte [byte ebp - 1], strict byte 0 ; VA=006ECCCA
c3_at 0xbcaf, 5, call near 0x6ece00 ; VA=006ECCCE
c3_at 0xbcb4, 3, lea eax, [byte ebp - 8] ; VA=006ECCD3
c3_at 0xbcb7, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECCD6
c3_at 0xbcb9, 5, call near 0x4055f8 ; VA=006ECCD8
c3_at 0xbcbe, 3, mov eax, dword [byte ebp - 8] ; VA=006ECCDD
c3_at 0xbcc1, 5, call near 0x4056c0 ; VA=006ECCE0
c3_at 0xbcc6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ECCE5
c3_at 0xbcc8, 2, jne short 0x6eccf5 ; VA=006ECCE7
c3_at 0xbcca, 5, mov eax, dword [dword 0x8fa4e4] ; VA=006ECCE9
c3_at 0xbccf, 5, call near 0x4058c0 ; VA=006ECCEE
c3_at 0xbcd4, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECCF3
c3_at 0xbcd6, 3, lea eax, [byte ebp - 0xc] ; VA=006ECCF5
c3_at 0xbcd9, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECCF8
c3_at 0xbcdb, 5, call near 0x4055f8 ; VA=006ECCFA
c3_at 0xbce0, 3, mov eax, dword [byte ebp - 0xc] ; VA=006ECCFF
c3_at 0xbce3, 5, call near 0x40ceb0 ; VA=006ECD02
c3_at 0xbce8, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECD07
c3_at 0xbcea, 2, je short 0x6ecd16 ; VA=006ECD09
c3_at 0xbcec, 1, push ebx ; VA=006ECD0B
c3_at 0xbced, 5, call near 0x40836c ; VA=006ECD0C
c3_at 0xbcf2, 5, mov dword [dword 0x8fa4e8], eax ; VA=006ECD11
c3_at 0xbcf7, 7, cmp dword [dword 0x8fa4e8], strict byte 0 ; VA=006ECD16
c3_at 0xbcfe, 2, jne short 0x6ecd2e ; VA=006ECD1D
c3_at 0xbd00, 5, call near 0x6ece00 ; VA=006ECD1F
c3_at 0xbd05, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECD24
c3_at 0xbd07, 1, pop edx ; VA=006ECD26
c3_at 0xbd08, 1, pop ecx ; VA=006ECD27
c3_at 0xbd09, 1, pop ecx ; VA=006ECD28
c3_at 0xbd0a, 3, mov dword fs:[eax], edx ; VA=006ECD29
c3_at 0xbd0d, 2, jmp short 0x6ecd93 ; VA=006ECD2C
c3_at 0xbd0f, 5, mov eax, strict dword 0x8fa4e4 ; VA=006ECD2E
c3_at 0xbd14, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECD33
c3_at 0xbd16, 5, call near 0x4055f8 ; VA=006ECD35
c3_at 0xbd1b, 5, mov edx, strict dword 0x6ecdc0 ; VA=006ECD3A
c3_at 0xbd20, 5, mov eax, dword [dword 0x8fa4e8] ; VA=006ECD3F
c3_at 0xbd25, 5, call near 0x6ecc98 ; VA=006ECD44
c3_at 0xbd2a, 5, mov dword [dword 0x904940], eax ; VA=006ECD49
c3_at 0xbd2f, 5, mov edx, strict dword 0x6ecdcc ; VA=006ECD4E
c3_at 0xbd34, 5, mov eax, dword [dword 0x8fa4e8] ; VA=006ECD53
c3_at 0xbd39, 5, call near 0x6ecc98 ; VA=006ECD58
c3_at 0xbd3e, 5, mov dword [dword 0x904944], eax ; VA=006ECD5D
c3_at 0xbd43, 5, mov edx, strict dword 0x6ecde8 ; VA=006ECD62
c3_at 0xbd48, 5, mov eax, dword [dword 0x8fa4e8] ; VA=006ECD67
c3_at 0xbd4d, 5, call near 0x6ecc98 ; VA=006ECD6C
c3_at 0xbd52, 5, mov dword [dword 0x904948], eax ; VA=006ECD71
c3_at 0xbd57, 4, mov byte [byte ebp - 1], strict byte 1 ; VA=006ECD76
c3_at 0xbd5b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECD7A
c3_at 0xbd5d, 1, pop edx ; VA=006ECD7C
c3_at 0xbd5e, 1, pop ecx ; VA=006ECD7D
c3_at 0xbd5f, 1, pop ecx ; VA=006ECD7E
c3_at 0xbd60, 3, mov dword fs:[eax], edx ; VA=006ECD7F
c3_at 0xbd63, 2, jmp short 0x6ecd93 ; VA=006ECD82
opaque 0xbd65, 0x2ec184, 0xf
c3_at 0xbd74, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECD93
c3_at 0xbd76, 1, pop edx ; VA=006ECD95
c3_at 0xbd77, 1, pop ecx ; VA=006ECD96
c3_at 0xbd78, 1, pop ecx ; VA=006ECD97
c3_at 0xbd79, 3, mov dword fs:[eax], edx ; VA=006ECD98
c3_at 0xbd7c, 5, push strict dword 0x6ecdb5 ; VA=006ECD9B
c3_at 0xbd81, 3, lea eax, [byte ebp - 0xc] ; VA=006ECDA0
c3_at 0xbd84, 5, mov edx, strict dword 2 ; VA=006ECDA3
c3_at 0xbd89, 5, call near 0x405424 ; VA=006ECDA8
c3_at 0xbd8e, 1, ret ; VA=006ECDAD
opaque 0xbd8f, 0x2ec1ae, 0x11
    db C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6ecca0+155 (game-template-bodies-218-20261123)
opaque 0xbda1, 0x2ec1c0, 0xa
    dw C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6ecca0+175 (game-template-bodies-218-20261123)
opaque 0xbdad, 0x2ec1cc, 0x19
    dw C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6ecca0+195 (game-template-bodies-218-20261123)
    db C3AlignZero30 ; zero alignment before literal pchar_bindings read by Pascal 0x6ecca0+195 (game-template-bodies-218-20261123)
opaque 0xbdc9, 0x2ec1e8, 0x17
    db 0x00 ; Delphi literal-pool tail fill after the pool of 006ECCA0 before sub_006ECE00
c3_at 0xbde1, 1, push ebp ; VA=006ECE00
c3_at 0xbde2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECE01
c3_at 0xbde4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE03
c3_at 0xbde6, 1, push ebp ; VA=006ECE05
c3_at 0xbde7, 5, push strict dword 0x6ece4f ; VA=006ECE06
c3_at 0xbdec, 3, push dword fs:[eax] ; VA=006ECE0B
c3_at 0xbdef, 3, mov dword fs:[eax], esp ; VA=006ECE0E
c3_at 0xbdf2, 7, cmp dword [dword 0x8fa4e8], strict byte 0 ; VA=006ECE11
c3_at 0xbdf9, 2, je short 0x6ece25 ; VA=006ECE18
c3_at 0xbdfb, 5, mov eax, dword [dword 0x8fa4e8] ; VA=006ECE1A
c3_at 0xbe00, 1, push eax ; VA=006ECE1F
c3_at 0xbe01, 5, call near 0x4081ec ; VA=006ECE20
c3_at 0xbe06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE25
c3_at 0xbe08, 1, pop edx ; VA=006ECE27
c3_at 0xbe09, 1, pop ecx ; VA=006ECE28
c3_at 0xbe0a, 1, pop ecx ; VA=006ECE29
c3_at 0xbe0b, 3, mov dword fs:[eax], edx ; VA=006ECE2A
c3_at 0xbe0e, 5, push strict dword 0x6ece56 ; VA=006ECE2D
c3_at 0xbe13, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE32
c3_at 0xbe15, 5, mov dword [dword 0x904940], eax ; VA=006ECE34
c3_at 0xbe1a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE39
c3_at 0xbe1c, 5, mov dword [dword 0x904944], eax ; VA=006ECE3B
c3_at 0xbe21, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE40
c3_at 0xbe23, 5, mov dword [dword 0x904948], eax ; VA=006ECE42
c3_at 0xbe28, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE47
c3_at 0xbe2a, 5, mov dword [dword 0x8fa4e8], eax ; VA=006ECE49
c3_at 0xbe2f, 1, ret ; VA=006ECE4E
c3_at 0xbe30, 5, jmp near 0x404d1c ; VA=006ECE4F
c3_at 0xbe35, 2, jmp short 0x6ece32 ; VA=006ECE54
c3_at 0xbe37, 1, pop ebp ; VA=006ECE56
c3_at 0xbe38, 1, ret ; VA=006ECE57
c3_at 0xbe39, 7, cmp dword [dword 0x8fa4e8], strict byte 0 ; VA=006ECE58
c3_at 0xbe40, 3, setne al ; VA=006ECE5F
c3_at 0xbe43, 1, ret ; VA=006ECE62
opaque 0xbe44, 0x2ec263, 0x1
c3_at 0xbe45, 1, push ebp ; VA=006ECE64
c3_at 0xbe46, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECE65
c3_at 0xbe48, 1, push ebx ; VA=006ECE67
c3_at 0xbe49, 1, push esi ; VA=006ECE68
c3_at 0xbe4a, 1, push edi ; VA=006ECE69
c3_at 0xbe4b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE6A
c3_at 0xbe4d, 1, push ebp ; VA=006ECE6C
c3_at 0xbe4e, 5, push strict dword 0x6ecea1 ; VA=006ECE6D
c3_at 0xbe53, 3, push dword fs:[eax] ; VA=006ECE72
c3_at 0xbe56, 3, mov dword fs:[eax], esp ; VA=006ECE75
c3_at 0xbe59, 5, call near 0x6ece58 ; VA=006ECE78
c3_at 0xbe5e, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECE7D
c3_at 0xbe60, 2, je short 0x6ece94 ; VA=006ECE7F
c3_at 0xbe62, 7, cmp dword [dword 0x904940], strict byte 0 ; VA=006ECE81
c3_at 0xbe69, 2, je short 0x6ece94 ; VA=006ECE88
c3_at 0xbe6b, 6, call dword [dword 0x904940] ; VA=006ECE8A
c3_at 0xbe71, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECE90
c3_at 0xbe73, 2, jmp short 0x6ece97 ; VA=006ECE92
c3_at 0xbe75, 3, or ebx, strict byte 0xffffffff ; VA=006ECE94
c3_at 0xbe78, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECE97
c3_at 0xbe7a, 1, pop edx ; VA=006ECE99
c3_at 0xbe7b, 1, pop ecx ; VA=006ECE9A
c3_at 0xbe7c, 1, pop ecx ; VA=006ECE9B
c3_at 0xbe7d, 3, mov dword fs:[eax], edx ; VA=006ECE9C
c3_at 0xbe80, 2, jmp short 0x6eceae ; VA=006ECE9F
opaque 0xbe82, 0x2ec2a1, 0xd
c3_at 0xbe8f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006ECEAE
c3_at 0xbe91, 1, pop edi ; VA=006ECEB0
c3_at 0xbe92, 1, pop esi ; VA=006ECEB1
c3_at 0xbe93, 1, pop ebx ; VA=006ECEB2
c3_at 0xbe94, 1, pop ebp ; VA=006ECEB3
c3_at 0xbe95, 1, ret ; VA=006ECEB4
opaque 0xbe96, 0x2ec2b5, 0x3
c3_at 0xbe99, 1, push ebp ; VA=006ECEB8
c3_at 0xbe9a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECEB9
c3_at 0xbe9c, 3, add esp, strict byte -0xc ; VA=006ECEBB
c3_at 0xbe9f, 1, push ebx ; VA=006ECEBE
c3_at 0xbea0, 1, push esi ; VA=006ECEBF
c3_at 0xbea1, 1, push edi ; VA=006ECEC0
c3_at 0xbea2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006ECEC1
c3_at 0xbea4, 3, mov dword [byte ebp - 0xc], ebx ; VA=006ECEC3
c3_at 0xbea7, 3, mov byte [byte ebp - 5], cl ; VA=006ECEC6
c3_at 0xbeaa, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006ECEC9
c3_at 0xbeac, 3, mov dword [byte ebp - 4], eax ; VA=006ECECB
c3_at 0xbeaf, 3, mov eax, dword [byte ebp - 4] ; VA=006ECECE
c3_at 0xbeb2, 5, call near 0x4058b0 ; VA=006ECED1
c3_at 0xbeb7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECED6
c3_at 0xbeb9, 1, push ebp ; VA=006ECED8
c3_at 0xbeba, 5, push strict dword 0x6ecfe8 ; VA=006ECED9
c3_at 0xbebf, 3, push dword fs:[eax] ; VA=006ECEDE
c3_at 0xbec2, 3, mov dword fs:[eax], esp ; VA=006ECEE1
c3_at 0xbec5, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ECEE4
c3_at 0xbec7, 1, push ebp ; VA=006ECEE6
c3_at 0xbec8, 5, push strict dword 0x6ecfbd ; VA=006ECEE7
c3_at 0xbecd, 3, push dword fs:[edx] ; VA=006ECEEC
c3_at 0xbed0, 3, mov dword fs:[edx], esp ; VA=006ECEEF
c3_at 0xbed3, 5, call near 0x6ece58 ; VA=006ECEF2
c3_at 0xbed8, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECEF7
c3_at 0xbeda, 6, je near 0x6ecfb0 ; VA=006ECEF9
c3_at 0xbee0, 7, cmp dword [dword 0x904944], strict byte 0 ; VA=006ECEFF
c3_at 0xbee7, 6, je near 0x6ecfb0 ; VA=006ECF06
c3_at 0xbeed, 5, mov eax, dword [dword 0x90493c] ; VA=006ECF0C
c3_at 0xbef2, 5, call near 0x4a96c4 ; VA=006ECF11
c3_at 0xbef7, 3, mov eax, dword [byte ebp - 4] ; VA=006ECF16
c3_at 0xbefa, 5, call near 0x848484 ; VA=006ECF19
c3_at 0xbeff, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECF1E
c3_at 0xbf01, 2, je short 0x6ecf3a ; VA=006ECF20
c3_at 0xbf03, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ECF22
c3_at 0xbf05, 3, mov eax, dword [byte ebp - 4] ; VA=006ECF24
c3_at 0xbf08, 5, call near 0x40c9b4 ; VA=006ECF27
c3_at 0xbf0d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006ECF2C
c3_at 0xbf0f, 5, mov eax, dword [dword 0x90493c] ; VA=006ECF2E
c3_at 0xbf14, 5, call near 0x4aa56c ; VA=006ECF33
c3_at 0xbf19, 2, jmp short 0x6ecf8b ; VA=006ECF38
c3_at 0xbf1b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECF3A
c3_at 0xbf1d, 3, mov eax, dword [byte ebp - 4] ; VA=006ECF3C
c3_at 0xbf20, 5, call near 0x89af80 ; VA=006ECF3F
c3_at 0xbf25, 2, c3rr 0x84, al, al ; test al, al ; VA=006ECF44
c3_at 0xbf27, 2, je short 0x6ecf8b ; VA=006ECF46
c3_at 0xbf29, 3, mov cl, byte [byte ebp - 5] ; VA=006ECF48
c3_at 0xbf2c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECF4B
c3_at 0xbf2e, 3, mov eax, dword [byte ebp - 4] ; VA=006ECF4D
c3_at 0xbf31, 5, call near 0x89afc0 ; VA=006ECF50
c3_at 0xbf36, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006ECF55
c3_at 0xbf38, 1, dec edi ; VA=006ECF57
c3_at 0xbf39, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006ECF58
c3_at 0xbf3b, 2, jl short 0x6ecf8b ; VA=006ECF5A
c3_at 0xbf3d, 1, inc edi ; VA=006ECF5C
c3_at 0xbf3e, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006ECF5D
c3_at 0xbf40, 1, push esi ; VA=006ECF5F
c3_at 0xbf41, 3, lea eax, [byte ebp - 0xc] ; VA=006ECF60
c3_at 0xbf44, 1, push eax ; VA=006ECF63
c3_at 0xbf45, 3, mov cl, byte [byte ebp - 5] ; VA=006ECF64
c3_at 0xbf48, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ECF67
c3_at 0xbf4a, 3, mov eax, dword [byte ebp - 4] ; VA=006ECF69
c3_at 0xbf4d, 5, call near 0x89b0b8 ; VA=006ECF6C
c3_at 0xbf52, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ECF71
c3_at 0xbf54, 3, mov eax, dword [byte ebp - 0xc] ; VA=006ECF73
c3_at 0xbf57, 5, call near 0x40c9b4 ; VA=006ECF76
c3_at 0xbf5c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006ECF7B
c3_at 0xbf5e, 5, mov eax, dword [dword 0x90493c] ; VA=006ECF7D
c3_at 0xbf63, 5, call near 0x4aa56c ; VA=006ECF82
c3_at 0xbf68, 1, inc esi ; VA=006ECF87
c3_at 0xbf69, 1, dec edi ; VA=006ECF88
c3_at 0xbf6a, 2, jne short 0x6ecf5f ; VA=006ECF89
c3_at 0xbf6c, 5, mov eax, dword [dword 0x90493c] ; VA=006ECF8B
c3_at 0xbf71, 3, mov eax, dword [byte eax + 8] ; VA=006ECF90
c3_at 0xbf74, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ECF93
c3_at 0xbf76, 2, jle short 0x6ecfac ; VA=006ECF95
c3_at 0xbf78, 6, mov edx, dword [dword 0x90493c] ; VA=006ECF97
c3_at 0xbf7e, 3, mov edx, dword [byte edx + 0x24] ; VA=006ECF9D
c3_at 0xbf81, 1, push edx ; VA=006ECFA0
c3_at 0xbf82, 1, push eax ; VA=006ECFA1
c3_at 0xbf83, 6, call dword [dword 0x904944] ; VA=006ECFA2
c3_at 0xbf89, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECFA8
c3_at 0xbf8b, 2, jmp short 0x6ecfb3 ; VA=006ECFAA
c3_at 0xbf8d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ECFAC
c3_at 0xbf8f, 2, jmp short 0x6ecfb3 ; VA=006ECFAE
c3_at 0xbf91, 3, or ebx, strict byte 0xffffffff ; VA=006ECFB0
c3_at 0xbf94, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECFB3
c3_at 0xbf96, 1, pop edx ; VA=006ECFB5
c3_at 0xbf97, 1, pop ecx ; VA=006ECFB6
c3_at 0xbf98, 1, pop ecx ; VA=006ECFB7
c3_at 0xbf99, 3, mov dword fs:[eax], edx ; VA=006ECFB8
c3_at 0xbf9c, 2, jmp short 0x6ecfca ; VA=006ECFBB
opaque 0xbf9e, 0x2ec3bd, 0xd
c3_at 0xbfab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ECFCA
c3_at 0xbfad, 1, pop edx ; VA=006ECFCC
c3_at 0xbfae, 1, pop ecx ; VA=006ECFCD
c3_at 0xbfaf, 1, pop ecx ; VA=006ECFCE
c3_at 0xbfb0, 3, mov dword fs:[eax], edx ; VA=006ECFCF
c3_at 0xbfb3, 5, push strict dword 0x6ecfef ; VA=006ECFD2
c3_at 0xbfb8, 3, lea eax, [byte ebp - 0xc] ; VA=006ECFD7
c3_at 0xbfbb, 5, call near 0x405400 ; VA=006ECFDA
c3_at 0xbfc0, 3, lea eax, [byte ebp - 4] ; VA=006ECFDF
c3_at 0xbfc3, 5, call near 0x405400 ; VA=006ECFE2
c3_at 0xbfc8, 1, ret ; VA=006ECFE7
opaque 0xbfc9, 0x2ec3e8, 0x10
c3_at 0xbfd9, 1, push ebp ; VA=006ECFF8
c3_at 0xbfda, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ECFF9
c3_at 0xbfdc, 3, add esp, strict byte -0xc ; VA=006ECFFB
c3_at 0xbfdf, 1, push ebx ; VA=006ECFFE
c3_at 0xbfe0, 1, push esi ; VA=006ECFFF
c3_at 0xbfe1, 1, push edi ; VA=006ED000
c3_at 0xbfe2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006ED001
c3_at 0xbfe4, 3, mov dword [byte ebp - 0xc], ebx ; VA=006ED003
c3_at 0xbfe7, 3, mov byte [byte ebp - 5], cl ; VA=006ED006
c3_at 0xbfea, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006ED009
c3_at 0xbfec, 3, mov dword [byte ebp - 4], eax ; VA=006ED00B
c3_at 0xbfef, 3, mov eax, dword [byte ebp - 4] ; VA=006ED00E
c3_at 0xbff2, 5, call near 0x4058b0 ; VA=006ED011
c3_at 0xbff7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED016
c3_at 0xbff9, 1, push ebp ; VA=006ED018
c3_at 0xbffa, 5, push strict dword 0x6ed128 ; VA=006ED019
c3_at 0xbfff, 3, push dword fs:[eax] ; VA=006ED01E
c3_at 0xc002, 3, mov dword fs:[eax], esp ; VA=006ED021
c3_at 0xc005, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ED024
c3_at 0xc007, 1, push ebp ; VA=006ED026
c3_at 0xc008, 5, push strict dword 0x6ed0fd ; VA=006ED027
c3_at 0xc00d, 3, push dword fs:[edx] ; VA=006ED02C
c3_at 0xc010, 3, mov dword fs:[edx], esp ; VA=006ED02F
c3_at 0xc013, 5, call near 0x6ece58 ; VA=006ED032
c3_at 0xc018, 2, c3rr 0x84, al, al ; test al, al ; VA=006ED037
c3_at 0xc01a, 6, je near 0x6ed0f0 ; VA=006ED039
c3_at 0xc020, 7, cmp dword [dword 0x904948], strict byte 0 ; VA=006ED03F
c3_at 0xc027, 6, je near 0x6ed0f0 ; VA=006ED046
c3_at 0xc02d, 5, mov eax, dword [dword 0x90493c] ; VA=006ED04C
c3_at 0xc032, 5, call near 0x4a96c4 ; VA=006ED051
c3_at 0xc037, 3, mov eax, dword [byte ebp - 4] ; VA=006ED056
c3_at 0xc03a, 5, call near 0x848484 ; VA=006ED059
c3_at 0xc03f, 2, c3rr 0x84, al, al ; test al, al ; VA=006ED05E
c3_at 0xc041, 2, je short 0x6ed07a ; VA=006ED060
c3_at 0xc043, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ED062
c3_at 0xc045, 3, mov eax, dword [byte ebp - 4] ; VA=006ED064
c3_at 0xc048, 5, call near 0x40c9b4 ; VA=006ED067
c3_at 0xc04d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006ED06C
c3_at 0xc04f, 5, mov eax, dword [dword 0x90493c] ; VA=006ED06E
c3_at 0xc054, 5, call near 0x4aa56c ; VA=006ED073
c3_at 0xc059, 2, jmp short 0x6ed0cb ; VA=006ED078
c3_at 0xc05b, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ED07A
c3_at 0xc05d, 3, mov eax, dword [byte ebp - 4] ; VA=006ED07C
c3_at 0xc060, 5, call near 0x89af80 ; VA=006ED07F
c3_at 0xc065, 2, c3rr 0x84, al, al ; test al, al ; VA=006ED084
c3_at 0xc067, 2, je short 0x6ed0cb ; VA=006ED086
c3_at 0xc069, 3, mov cl, byte [byte ebp - 5] ; VA=006ED088
c3_at 0xc06c, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ED08B
c3_at 0xc06e, 3, mov eax, dword [byte ebp - 4] ; VA=006ED08D
c3_at 0xc071, 5, call near 0x89afc0 ; VA=006ED090
c3_at 0xc076, 2, c3rr 0x8b, edi, eax ; mov edi, eax ; VA=006ED095
c3_at 0xc078, 1, dec edi ; VA=006ED097
c3_at 0xc079, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006ED098
c3_at 0xc07b, 2, jl short 0x6ed0cb ; VA=006ED09A
c3_at 0xc07d, 1, inc edi ; VA=006ED09C
c3_at 0xc07e, 2, c3rr 0x33, esi, esi ; xor esi, esi ; VA=006ED09D
c3_at 0xc080, 1, push esi ; VA=006ED09F
c3_at 0xc081, 3, lea eax, [byte ebp - 0xc] ; VA=006ED0A0
c3_at 0xc084, 1, push eax ; VA=006ED0A3
c3_at 0xc085, 3, mov cl, byte [byte ebp - 5] ; VA=006ED0A4
c3_at 0xc088, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006ED0A7
c3_at 0xc08a, 3, mov eax, dword [byte ebp - 4] ; VA=006ED0A9
c3_at 0xc08d, 5, call near 0x89b0b8 ; VA=006ED0AC
c3_at 0xc092, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006ED0B1
c3_at 0xc094, 3, mov eax, dword [byte ebp - 0xc] ; VA=006ED0B3
c3_at 0xc097, 5, call near 0x40c9b4 ; VA=006ED0B6
c3_at 0xc09c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006ED0BB
c3_at 0xc09e, 5, mov eax, dword [dword 0x90493c] ; VA=006ED0BD
c3_at 0xc0a3, 5, call near 0x4aa56c ; VA=006ED0C2
c3_at 0xc0a8, 1, inc esi ; VA=006ED0C7
c3_at 0xc0a9, 1, dec edi ; VA=006ED0C8
c3_at 0xc0aa, 2, jne short 0x6ed09f ; VA=006ED0C9
c3_at 0xc0ac, 5, mov eax, dword [dword 0x90493c] ; VA=006ED0CB
c3_at 0xc0b1, 3, mov eax, dword [byte eax + 8] ; VA=006ED0D0
c3_at 0xc0b4, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ED0D3
c3_at 0xc0b6, 2, jle short 0x6ed0ec ; VA=006ED0D5
c3_at 0xc0b8, 6, mov edx, dword [dword 0x90493c] ; VA=006ED0D7
c3_at 0xc0be, 3, mov edx, dword [byte edx + 0x24] ; VA=006ED0DD
c3_at 0xc0c1, 1, push edx ; VA=006ED0E0
c3_at 0xc0c2, 1, push eax ; VA=006ED0E1
c3_at 0xc0c3, 6, call dword [dword 0x904948] ; VA=006ED0E2
c3_at 0xc0c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ED0E8
c3_at 0xc0cb, 2, jmp short 0x6ed0f3 ; VA=006ED0EA
c3_at 0xc0cd, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006ED0EC
c3_at 0xc0cf, 2, jmp short 0x6ed0f3 ; VA=006ED0EE
c3_at 0xc0d1, 3, or ebx, strict byte 0xffffffff ; VA=006ED0F0
c3_at 0xc0d4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED0F3
c3_at 0xc0d6, 1, pop edx ; VA=006ED0F5
c3_at 0xc0d7, 1, pop ecx ; VA=006ED0F6
c3_at 0xc0d8, 1, pop ecx ; VA=006ED0F7
c3_at 0xc0d9, 3, mov dword fs:[eax], edx ; VA=006ED0F8
c3_at 0xc0dc, 2, jmp short 0x6ed10a ; VA=006ED0FB
opaque 0xc0de, 0x2ec4fd, 0xd
c3_at 0xc0eb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED10A
c3_at 0xc0ed, 1, pop edx ; VA=006ED10C
c3_at 0xc0ee, 1, pop ecx ; VA=006ED10D
c3_at 0xc0ef, 1, pop ecx ; VA=006ED10E
c3_at 0xc0f0, 3, mov dword fs:[eax], edx ; VA=006ED10F
c3_at 0xc0f3, 5, push strict dword 0x6ed12f ; VA=006ED112
c3_at 0xc0f8, 3, lea eax, [byte ebp - 0xc] ; VA=006ED117
c3_at 0xc0fb, 5, call near 0x405400 ; VA=006ED11A
c3_at 0xc100, 3, lea eax, [byte ebp - 4] ; VA=006ED11F
c3_at 0xc103, 5, call near 0x405400 ; VA=006ED122
c3_at 0xc108, 1, ret ; VA=006ED127
opaque 0xc109, 0x2ec528, 0x9d
    db 0x8d, 0x40, 0x0 ; trailer@006ed1c5.GB006ED18C
    db 0xff, 0xff, 0xff, 0xff, 0xd, 0x0, 0x0, 0x0, 0x73, 0x74, 0x65, 0x61, 0x6d, 0x77, 0x72, 0x61, 0x70, 0x2e, 0x64, 0x6c, 0x6c, 0x0, 0x0, 0x0 ; literal@006ed1c8.lit:SteamWrapLibName+0@006ed1d0
c3_at 0xc1c1, 1, push eax ; VA=006ED1E0
c3_at 0xc1c2, 5, mov eax, dword [dword 0x8fa4f0] ; VA=006ED1E1
c3_at 0xc1c7, 1, push eax ; VA=006ED1E6
c3_at 0xc1c8, 5, call near 0x4082bc ; VA=006ED1E7
c3_at 0xc1cd, 1, ret ; VA=006ED1EC
opaque 0xc1ce, 0x2ec5ed, 0x3
c3_at 0xc1d1, 1, push ebp ; VA=006ED1F0
c3_at 0xc1d2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006ED1F1
c3_at 0xc1d4, 3, add esp, strict byte -8 ; VA=006ED1F3
c3_at 0xc1d7, 1, push ebx ; VA=006ED1F6
c3_at 0xc1d8, 1, push esi ; VA=006ED1F7
c3_at 0xc1d9, 1, push edi ; VA=006ED1F8
c3_at 0xc1da, 3, mov dword [byte ebp - 4], eax ; VA=006ED1F9
c3_at 0xc1dd, 3, mov eax, dword [byte ebp - 4] ; VA=006ED1FC
c3_at 0xc1e0, 5, call near 0x4058b0 ; VA=006ED1FF
c3_at 0xc1e5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED204
c3_at 0xc1e7, 1, push ebp ; VA=006ED206
c3_at 0xc1e8, 5, push strict dword 0x6eefed ; VA=006ED207
c3_at 0xc1ed, 3, push dword fs:[eax] ; VA=006ED20C
c3_at 0xc1f0, 3, mov dword fs:[eax], esp ; VA=006ED20F
c3_at 0xc1f3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED212
c3_at 0xc1f5, 1, push ebp ; VA=006ED214
c3_at 0xc1f6, 5, push strict dword 0x6eefc8 ; VA=006ED215
c3_at 0xc1fb, 3, push dword fs:[eax] ; VA=006ED21A
c3_at 0xc1fe, 3, mov dword fs:[eax], esp ; VA=006ED21D
c3_at 0xc201, 4, mov byte [byte ebp - 5], strict byte 0 ; VA=006ED220
c3_at 0xc205, 5, call near 0x6f3370 ; VA=006ED224
c3_at 0xc20a, 3, mov eax, dword [byte ebp - 4] ; VA=006ED229
c3_at 0xc20d, 5, call near 0x4056c0 ; VA=006ED22C
c3_at 0xc212, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006ED231
c3_at 0xc214, 2, jne short 0x6ed242 ; VA=006ED233
c3_at 0xc216, 3, lea eax, [byte ebp - 4] ; VA=006ED235
c3_at 0xc219, 5, mov edx, strict dword 0x6ef008 ; VA=006ED238
c3_at 0xc21e, 5, call near 0x405498 ; VA=006ED23D
c3_at 0xc223, 3, mov eax, dword [byte ebp - 4] ; VA=006ED242
c3_at 0xc226, 5, call near 0x4058c0 ; VA=006ED245
c3_at 0xc22b, 1, push eax ; VA=006ED24A
c3_at 0xc22c, 5, call near 0x40836c ; VA=006ED24B
c3_at 0xc231, 5, mov dword [dword 0x8fa4f0], eax ; VA=006ED250
c3_at 0xc236, 7, cmp dword [dword 0x8fa4f0], strict byte 0 ; VA=006ED255
c3_at 0xc23d, 2, jne short 0x6ed270 ; VA=006ED25C
c3_at 0xc23f, 5, call near 0x6f3370 ; VA=006ED25E
c3_at 0xc244, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006ED263
c3_at 0xc246, 1, pop edx ; VA=006ED265
c3_at 0xc247, 1, pop ecx ; VA=006ED266
c3_at 0xc248, 1, pop ecx ; VA=006ED267
c3_at 0xc249, 3, mov dword fs:[eax], edx ; VA=006ED268
c3_at 0xc24c, 5, jmp near 0x6eefd7 ; VA=006ED26B
c3_at 0xc251, 5, mov eax, strict dword 0x8fa4ec ; VA=006ED270
c3_at 0xc256, 3, mov edx, dword [byte ebp - 4] ; VA=006ED275
c3_at 0xc259, 5, call near 0x405454 ; VA=006ED278
c3_at 0xc25e, 5, mov eax, strict dword 0x6ef018 ; VA=006ED27D
c3_at 0xc263, 5, call near 0x6ed1e0 ; VA=006ED282
c3_at 0xc268, 5, mov dword [dword 0x904954], eax ; VA=006ED287
c3_at 0xc26d, 5, mov eax, strict dword 0x6ef02c ; VA=006ED28C
c3_at 0xc272, 5, call near 0x6ed1e0 ; VA=006ED291
c3_at 0xc277, 5, mov dword [dword 0x904958], eax ; VA=006ED296
c3_at 0xc27c, 5, mov eax, strict dword 0x6ef044 ; VA=006ED29B
c3_at 0xc281, 5, call near 0x6ed1e0 ; VA=006ED2A0
c3_at 0xc286, 5, mov dword [dword 0x90495c], eax ; VA=006ED2A5
c3_at 0xc28b, 5, mov eax, strict dword 0x6ef05c ; VA=006ED2AA
c3_at 0xc290, 5, call near 0x6ed1e0 ; VA=006ED2AF
c3_at 0xc295, 5, mov dword [dword 0x904960], eax ; VA=006ED2B4
c3_at 0xc29a, 5, mov eax, strict dword 0x6ef07c ; VA=006ED2B9
c3_at 0xc29f, 5, call near 0x6ed1e0 ; VA=006ED2BE
c3_at 0xc2a4, 5, mov dword [dword 0x904964], eax ; VA=006ED2C3
c3_at 0xc2a9, 5, mov eax, strict dword 0x6ef094 ; VA=006ED2C8
c3_at 0xc2ae, 5, call near 0x6ed1e0 ; VA=006ED2CD
c3_at 0xc2b3, 5, mov dword [dword 0x904968], eax ; VA=006ED2D2
c3_at 0xc2b8, 5, mov eax, strict dword 0x6ef0b0 ; VA=006ED2D7
c3_at 0xc2bd, 5, call near 0x6ed1e0 ; VA=006ED2DC
c3_at 0xc2c2, 5, mov dword [dword 0x90496c], eax ; VA=006ED2E1
c3_at 0xc2c7, 5, mov eax, strict dword 0x6ef0c4 ; VA=006ED2E6
c3_at 0xc2cc, 5, call near 0x6ed1e0 ; VA=006ED2EB
c3_at 0xc2d1, 5, mov dword [dword 0x904970], eax ; VA=006ED2F0
c3_at 0xc2d6, 5, mov eax, strict dword 0x6ef0e0 ; VA=006ED2F5
c3_at 0xc2db, 5, call near 0x6ed1e0 ; VA=006ED2FA
c3_at 0xc2e0, 5, mov dword [dword 0x904974], eax ; VA=006ED2FF
c3_at 0xc2e5, 5, mov eax, strict dword 0x6ef0f8 ; VA=006ED304
c3_at 0xc2ea, 5, call near 0x6ed1e0 ; VA=006ED309
c3_at 0xc2ef, 5, mov dword [dword 0x904978], eax ; VA=006ED30E
c3_at 0xc2f4, 5, mov eax, strict dword 0x6ef110 ; VA=006ED313
c3_at 0xc2f9, 5, call near 0x6ed1e0 ; VA=006ED318
c3_at 0xc2fe, 5, mov dword [dword 0x90497c], eax ; VA=006ED31D
c3_at 0xc303, 5, mov eax, strict dword 0x6ef130 ; VA=006ED322
c3_at 0xc308, 5, call near 0x6ed1e0 ; VA=006ED327
c3_at 0xc30d, 5, mov dword [dword 0x904980], eax ; VA=006ED32C
c3_at 0xc312, 5, mov eax, strict dword 0x6ef140 ; VA=006ED331
c3_at 0xc317, 5, call near 0x6ed1e0 ; VA=006ED336
c3_at 0xc31c, 5, mov dword [dword 0x904984], eax ; VA=006ED33B
c3_at 0xc321, 5, mov eax, strict dword 0x6ef154 ; VA=006ED340
c3_at 0xc326, 5, call near 0x6ed1e0 ; VA=006ED345
c3_at 0xc32b, 5, mov dword [dword 0x904988], eax ; VA=006ED34A
c3_at 0xc330, 5, mov eax, strict dword 0x6ef16c ; VA=006ED34F
c3_at 0xc335, 5, call near 0x6ed1e0 ; VA=006ED354
c3_at 0xc33a, 5, mov dword [dword 0x90498c], eax ; VA=006ED359
c3_at 0xc33f, 5, mov eax, strict dword 0x6ef180 ; VA=006ED35E
c3_at 0xc344, 5, call near 0x6ed1e0 ; VA=006ED363
c3_at 0xc349, 5, mov dword [dword 0x904990], eax ; VA=006ED368
c3_at 0xc34e, 5, mov eax, strict dword 0x6ef198 ; VA=006ED36D
c3_at 0xc353, 5, call near 0x6ed1e0 ; VA=006ED372
c3_at 0xc358, 5, mov dword [dword 0x904994], eax ; VA=006ED377
c3_at 0xc35d, 5, mov eax, strict dword 0x6ef1b0 ; VA=006ED37C
c3_at 0xc362, 5, call near 0x6ed1e0 ; VA=006ED381
c3_at 0xc367, 5, mov dword [dword 0x904998], eax ; VA=006ED386
c3_at 0xc36c, 5, mov eax, strict dword 0x6ef1dc ; VA=006ED38B
c3_at 0xc371, 5, call near 0x6ed1e0 ; VA=006ED390
c3_at 0xc376, 5, mov dword [dword 0x90499c], eax ; VA=006ED395
c3_at 0xc37b, 5, mov eax, strict dword 0x6ef208 ; VA=006ED39A
c3_at 0xc380, 5, call near 0x6ed1e0 ; VA=006ED39F
c3_at 0xc385, 5, mov dword [dword 0x9049a0], eax ; VA=006ED3A4
c3_at 0xc38a, 5, mov eax, strict dword 0x6ef230 ; VA=006ED3A9
c3_at 0xc38f, 5, call near 0x6ed1e0 ; VA=006ED3AE
c3_at 0xc394, 5, mov dword [dword 0x9049a4], eax ; VA=006ED3B3
c3_at 0xc399, 5, mov eax, strict dword 0x6ef254 ; VA=006ED3B8
c3_at 0xc39e, 5, call near 0x6ed1e0 ; VA=006ED3BD
c3_at 0xc3a3, 5, mov dword [dword 0x9049a8], eax ; VA=006ED3C2
c3_at 0xc3a8, 5, mov eax, strict dword 0x6ef274 ; VA=006ED3C7
c3_at 0xc3ad, 5, call near 0x6ed1e0 ; VA=006ED3CC
c3_at 0xc3b2, 5, mov dword [dword 0x9049ac], eax ; VA=006ED3D1
c3_at 0xc3b7, 5, mov eax, strict dword 0x6ef298 ; VA=006ED3D6
c3_at 0xc3bc, 5, call near 0x6ed1e0 ; VA=006ED3DB
c3_at 0xc3c1, 5, mov dword [dword 0x9049b0], eax ; VA=006ED3E0
c3_at 0xc3c6, 5, mov eax, strict dword 0x6ef2bc ; VA=006ED3E5
c3_at 0xc3cb, 5, call near 0x6ed1e0 ; VA=006ED3EA
c3_at 0xc3d0, 5, mov dword [dword 0x9049b4], eax ; VA=006ED3EF
c3_at 0xc3d5, 5, mov eax, strict dword 0x6ef2dc ; VA=006ED3F4
c3_at 0xc3da, 5, call near 0x6ed1e0 ; VA=006ED3F9
c3_at 0xc3df, 5, mov dword [dword 0x9049b8], eax ; VA=006ED3FE
c3_at 0xc3e4, 5, mov eax, strict dword 0x6ef2fc ; VA=006ED403
c3_at 0xc3e9, 5, call near 0x6ed1e0 ; VA=006ED408
c3_at 0xc3ee, 5, mov dword [dword 0x9049bc], eax ; VA=006ED40D
c3_at 0xc3f3, 5, mov eax, strict dword 0x6ef31c ; VA=006ED412
c3_at 0xc3f8, 5, call near 0x6ed1e0 ; VA=006ED417
c3_at 0xc3fd, 5, mov dword [dword 0x9049c0], eax ; VA=006ED41C
c3_at 0xc402, 5, mov eax, strict dword 0x6ef33c ; VA=006ED421
c3_at 0xc407, 5, call near 0x6ed1e0 ; VA=006ED426
c3_at 0xc40c, 5, mov dword [dword 0x9049c4], eax ; VA=006ED42B
c3_at 0xc411, 5, mov eax, strict dword 0x6ef360 ; VA=006ED430
c3_at 0xc416, 5, call near 0x6ed1e0 ; VA=006ED435
c3_at 0xc41b, 5, mov dword [dword 0x9049c8], eax ; VA=006ED43A
c3_at 0xc420, 5, mov eax, strict dword 0x6ef388 ; VA=006ED43F
c3_at 0xc425, 5, call near 0x6ed1e0 ; VA=006ED444
c3_at 0xc42a, 5, mov dword [dword 0x9049cc], eax ; VA=006ED449
c3_at 0xc42f, 5, mov eax, strict dword 0x6ef3a8 ; VA=006ED44E
c3_at 0xc434, 5, call near 0x6ed1e0 ; VA=006ED453
c3_at 0xc439, 5, mov dword [dword 0x9049d0], eax ; VA=006ED458
c3_at 0xc43e, 5, mov eax, strict dword 0x6ef3c8 ; VA=006ED45D
c3_at 0xc443, 5, call near 0x6ed1e0 ; VA=006ED462
c3_at 0xc448, 5, mov dword [dword 0x9049d4], eax ; VA=006ED467
c3_at 0xc44d, 5, mov eax, strict dword 0x6ef3e8 ; VA=006ED46C
c3_at 0xc452, 5, call near 0x6ed1e0 ; VA=006ED471
c3_at 0xc457, 5, mov dword [dword 0x9049d8], eax ; VA=006ED476
c3_at 0xc45c, 5, mov eax, strict dword 0x6ef410 ; VA=006ED47B
c3_at 0xc461, 5, call near 0x6ed1e0 ; VA=006ED480
c3_at 0xc466, 5, mov dword [dword 0x9049dc], eax ; VA=006ED485
c3_at 0xc46b, 5, mov eax, strict dword 0x6ef43c ; VA=006ED48A
c3_at 0xc470, 5, call near 0x6ed1e0 ; VA=006ED48F
c3_at 0xc475, 5, mov dword [dword 0x9049e0], eax ; VA=006ED494
c3_at 0xc47a, 5, mov eax, strict dword 0x6ef464 ; VA=006ED499
c3_at 0xc47f, 5, call near 0x6ed1e0 ; VA=006ED49E
c3_at 0xc484, 5, mov dword [dword 0x9049e4], eax ; VA=006ED4A3
c3_at 0xc489, 5, mov eax, strict dword 0x6ef498 ; VA=006ED4A8
c3_at 0xc48e, 5, call near 0x6ed1e0 ; VA=006ED4AD
c3_at 0xc493, 5, mov dword [dword 0x9049e8], eax ; VA=006ED4B2
c3_at 0xc498, 5, mov eax, strict dword 0x6ef4c4 ; VA=006ED4B7
c3_at 0xc49d, 5, call near 0x6ed1e0 ; VA=006ED4BC
c3_at 0xc4a2, 5, mov dword [dword 0x9049ec], eax ; VA=006ED4C1
c3_at 0xc4a7, 5, mov eax, strict dword 0x6ef4ec ; VA=006ED4C6
c3_at 0xc4ac, 5, call near 0x6ed1e0 ; VA=006ED4CB
c3_at 0xc4b1, 5, mov dword [dword 0x9049f0], eax ; VA=006ED4D0
c3_at 0xc4b6, 5, mov eax, strict dword 0x6ef510 ; VA=006ED4D5
c3_at 0xc4bb, 5, call near 0x6ed1e0 ; VA=006ED4DA
c3_at 0xc4c0, 5, mov dword [dword 0x9049f4], eax ; VA=006ED4DF
c3_at 0xc4c5, 5, mov eax, strict dword 0x6ef534 ; VA=006ED4E4
c3_at 0xc4ca, 5, call near 0x6ed1e0 ; VA=006ED4E9
c3_at 0xc4cf, 5, mov dword [dword 0x9049f8], eax ; VA=006ED4EE
c3_at 0xc4d4, 5, mov eax, strict dword 0x6ef554 ; VA=006ED4F3
c3_at 0xc4d9, 5, call near 0x6ed1e0 ; VA=006ED4F8
c3_at 0xc4de, 5, mov dword [dword 0x9049fc], eax ; VA=006ED4FD
c3_at 0xc4e3, 5, mov eax, strict dword 0x6ef57c ; VA=006ED502
c3_at 0xc4e8, 5, call near 0x6ed1e0 ; VA=006ED507
c3_at 0xc4ed, 5, mov dword [dword 0x904a00], eax ; VA=006ED50C
c3_at 0xc4f2, 5, mov eax, strict dword 0x6ef59c ; VA=006ED511
c3_at 0xc4f7, 5, call near 0x6ed1e0 ; VA=006ED516
c3_at 0xc4fc, 5, mov dword [dword 0x904a04], eax ; VA=006ED51B
c3_at 0xc501, 5, mov eax, strict dword 0x6ef5c0 ; VA=006ED520
c3_at 0xc506, 5, call near 0x6ed1e0 ; VA=006ED525
c3_at 0xc50b, 5, mov dword [dword 0x904a08], eax ; VA=006ED52A
c3_at 0xc510, 5, mov eax, strict dword 0x6ef5e8 ; VA=006ED52F
c3_at 0xc515, 5, call near 0x6ed1e0 ; VA=006ED534
c3_at 0xc51a, 5, mov dword [dword 0x904a0c], eax ; VA=006ED539
c3_at 0xc51f, 5, mov eax, strict dword 0x6ef60c ; VA=006ED53E
c3_at 0xc524, 5, call near 0x6ed1e0 ; VA=006ED543
c3_at 0xc529, 5, mov dword [dword 0x904a10], eax ; VA=006ED548
c3_at 0xc52e, 5, mov eax, strict dword 0x6ef638 ; VA=006ED54D
c3_at 0xc533, 5, call near 0x6ed1e0 ; VA=006ED552
c3_at 0xc538, 5, mov dword [dword 0x904a14], eax ; VA=006ED557
c3_at 0xc53d, 5, mov eax, strict dword 0x6ef65c ; VA=006ED55C
c3_at 0xc542, 5, call near 0x6ed1e0 ; VA=006ED561
c3_at 0xc547, 5, mov dword [dword 0x904a18], eax ; VA=006ED566
c3_at 0xc54c, 5, mov eax, strict dword 0x6ef680 ; VA=006ED56B
c3_at 0xc551, 5, call near 0x6ed1e0 ; VA=006ED570
c3_at 0xc556, 5, mov dword [dword 0x904a1c], eax ; VA=006ED575
c3_at 0xc55b, 5, mov eax, strict dword 0x6ef6ac ; VA=006ED57A
c3_at 0xc560, 5, call near 0x6ed1e0 ; VA=006ED57F
c3_at 0xc565, 5, mov dword [dword 0x904a20], eax ; VA=006ED584
c3_at 0xc56a, 5, mov eax, strict dword 0x6ef6cc ; VA=006ED589
c3_at 0xc56f, 5, call near 0x6ed1e0 ; VA=006ED58E
c3_at 0xc574, 5, mov dword [dword 0x904a24], eax ; VA=006ED593
c3_at 0xc579, 5, mov eax, strict dword 0x6ef6ec ; VA=006ED598
c3_at 0xc57e, 5, call near 0x6ed1e0 ; VA=006ED59D
c3_at 0xc583, 5, mov dword [dword 0x904a28], eax ; VA=006ED5A2
c3_at 0xc588, 5, mov eax, strict dword 0x6ef704 ; VA=006ED5A7
c3_at 0xc58d, 5, call near 0x6ed1e0 ; VA=006ED5AC
c3_at 0xc592, 5, mov dword [dword 0x904a2c], eax ; VA=006ED5B1
c3_at 0xc597, 5, mov eax, strict dword 0x6ef71c ; VA=006ED5B6
c3_at 0xc59c, 5, call near 0x6ed1e0 ; VA=006ED5BB
c3_at 0xc5a1, 5, mov dword [dword 0x904a30], eax ; VA=006ED5C0
c3_at 0xc5a6, 5, mov eax, strict dword 0x6ef734 ; VA=006ED5C5
c3_at 0xc5ab, 5, call near 0x6ed1e0 ; VA=006ED5CA
c3_at 0xc5b0, 5, mov dword [dword 0x904a34], eax ; VA=006ED5CF
c3_at 0xc5b5, 5, mov eax, strict dword 0x6ef750 ; VA=006ED5D4
c3_at 0xc5ba, 5, call near 0x6ed1e0 ; VA=006ED5D9
c3_at 0xc5bf, 5, mov dword [dword 0x904a38], eax ; VA=006ED5DE
c3_at 0xc5c4, 5, mov eax, strict dword 0x6ef774 ; VA=006ED5E3
c3_at 0xc5c9, 5, call near 0x6ed1e0 ; VA=006ED5E8
c3_at 0xc5ce, 5, mov dword [dword 0x904a3c], eax ; VA=006ED5ED
c3_at 0xc5d3, 5, mov eax, strict dword 0x6ef788 ; VA=006ED5F2
c3_at 0xc5d8, 5, call near 0x6ed1e0 ; VA=006ED5F7
c3_at 0xc5dd, 5, mov dword [dword 0x904a40], eax ; VA=006ED5FC
c3_at 0xc5e2, 5, mov eax, strict dword 0x6ef7b4 ; VA=006ED601
c3_at 0xc5e7, 5, call near 0x6ed1e0 ; VA=006ED606
c3_at 0xc5ec, 5, mov dword [dword 0x904a44], eax ; VA=006ED60B
c3_at 0xc5f1, 5, mov eax, strict dword 0x6ef7d4 ; VA=006ED610
c3_at 0xc5f6, 5, call near 0x6ed1e0 ; VA=006ED615
c3_at 0xc5fb, 5, mov dword [dword 0x904a48], eax ; VA=006ED61A
c3_at 0xc600, 5, mov eax, strict dword 0x6ef7f8 ; VA=006ED61F
c3_at 0xc605, 5, call near 0x6ed1e0 ; VA=006ED624
c3_at 0xc60a, 5, mov dword [dword 0x904a4c], eax ; VA=006ED629
c3_at 0xc60f, 5, mov eax, strict dword 0x6ef814 ; VA=006ED62E
c3_at 0xc614, 5, call near 0x6ed1e0 ; VA=006ED633
c3_at 0xc619, 5, mov dword [dword 0x904a50], eax ; VA=006ED638
c3_at 0xc61e, 5, mov eax, strict dword 0x6ef830 ; VA=006ED63D
c3_at 0xc623, 5, call near 0x6ed1e0 ; VA=006ED642
c3_at 0xc628, 5, mov dword [dword 0x904a54], eax ; VA=006ED647
c3_at 0xc62d, 5, mov eax, strict dword 0x6ef854 ; VA=006ED64C
c3_at 0xc632, 5, call near 0x6ed1e0 ; VA=006ED651
c3_at 0xc637, 5, mov dword [dword 0x904a58], eax ; VA=006ED656
c3_at 0xc63c, 5, mov eax, strict dword 0x6ef870 ; VA=006ED65B
c3_at 0xc641, 5, call near 0x6ed1e0 ; VA=006ED660
c3_at 0xc646, 5, mov dword [dword 0x904a5c], eax ; VA=006ED665
c3_at 0xc64b, 5, mov eax, strict dword 0x6ef890 ; VA=006ED66A
c3_at 0xc650, 5, call near 0x6ed1e0 ; VA=006ED66F
c3_at 0xc655, 5, mov dword [dword 0x904a60], eax ; VA=006ED674
c3_at 0xc65a, 5, mov eax, strict dword 0x6ef8b0 ; VA=006ED679
c3_at 0xc65f, 5, call near 0x6ed1e0 ; VA=006ED67E
c3_at 0xc664, 5, mov dword [dword 0x904a64], eax ; VA=006ED683
c3_at 0xc669, 5, mov eax, strict dword 0x6ef8d8 ; VA=006ED688
c3_at 0xc66e, 5, call near 0x6ed1e0 ; VA=006ED68D
c3_at 0xc673, 5, mov dword [dword 0x904a68], eax ; VA=006ED692
c3_at 0xc678, 5, mov eax, strict dword 0x6ef900 ; VA=006ED697
c3_at 0xc67d, 5, call near 0x6ed1e0 ; VA=006ED69C
c3_at 0xc682, 5, mov dword [dword 0x904a6c], eax ; VA=006ED6A1
c3_at 0xc687, 5, mov eax, strict dword 0x6ef920 ; VA=006ED6A6
c3_at 0xc68c, 5, call near 0x6ed1e0 ; VA=006ED6AB
c3_at 0xc691, 5, mov dword [dword 0x904a70], eax ; VA=006ED6B0
c3_at 0xc696, 5, mov eax, strict dword 0x6ef940 ; VA=006ED6B5
c3_at 0xc69b, 5, call near 0x6ed1e0 ; VA=006ED6BA
c3_at 0xc6a0, 5, mov dword [dword 0x904a74], eax ; VA=006ED6BF
c3_at 0xc6a5, 5, mov eax, strict dword 0x6ef958 ; VA=006ED6C4
c3_at 0xc6aa, 5, call near 0x6ed1e0 ; VA=006ED6C9
c3_at 0xc6af, 5, mov dword [dword 0x904a78], eax ; VA=006ED6CE
c3_at 0xc6b4, 5, mov eax, strict dword 0x6ef970 ; VA=006ED6D3
c3_at 0xc6b9, 5, call near 0x6ed1e0 ; VA=006ED6D8
c3_at 0xc6be, 5, mov dword [dword 0x904a7c], eax ; VA=006ED6DD
c3_at 0xc6c3, 5, mov eax, strict dword 0x6ef988 ; VA=006ED6E2
c3_at 0xc6c8, 5, call near 0x6ed1e0 ; VA=006ED6E7
c3_at 0xc6cd, 5, mov dword [dword 0x904a80], eax ; VA=006ED6EC
c3_at 0xc6d2, 5, mov eax, strict dword 0x6ef9ac ; VA=006ED6F1
c3_at 0xc6d7, 5, call near 0x6ed1e0 ; VA=006ED6F6
c3_at 0xc6dc, 5, mov dword [dword 0x904a84], eax ; VA=006ED6FB
c3_at 0xc6e1, 5, mov eax, strict dword 0x6ef9d0 ; VA=006ED700
c3_at 0xc6e6, 5, call near 0x6ed1e0 ; VA=006ED705
c3_at 0xc6eb, 5, mov dword [dword 0x904a88], eax ; VA=006ED70A
c3_at 0xc6f0, 5, mov eax, strict dword 0x6ef9f0 ; VA=006ED70F
c3_at 0xc6f5, 5, call near 0x6ed1e0 ; VA=006ED714
c3_at 0xc6fa, 5, mov dword [dword 0x904a8c], eax ; VA=006ED719
c3_at 0xc6ff, 5, mov eax, strict dword 0x6efa0c ; VA=006ED71E
c3_at 0xc704, 5, call near 0x6ed1e0 ; VA=006ED723
c3_at 0xc709, 5, mov dword [dword 0x904a90], eax ; VA=006ED728
c3_at 0xc70e, 5, mov eax, strict dword 0x6efa2c ; VA=006ED72D
c3_at 0xc713, 5, call near 0x6ed1e0 ; VA=006ED732
c3_at 0xc718, 5, mov dword [dword 0x904a94], eax ; VA=006ED737
c3_at 0xc71d, 5, mov eax, strict dword 0x6efa4c ; VA=006ED73C
c3_at 0xc722, 5, call near 0x6ed1e0 ; VA=006ED741
c3_at 0xc727, 5, mov dword [dword 0x904a98], eax ; VA=006ED746
c3_at 0xc72c, 5, mov eax, strict dword 0x6efa68 ; VA=006ED74B
c3_at 0xc731, 5, call near 0x6ed1e0 ; VA=006ED750
c3_at 0xc736, 5, mov dword [dword 0x904a9c], eax ; VA=006ED755
c3_at 0xc73b, 5, mov eax, strict dword 0x6efa7c ; VA=006ED75A
c3_at 0xc740, 5, call near 0x6ed1e0 ; VA=006ED75F
c3_at 0xc745, 5, mov dword [dword 0x904aa0], eax ; VA=006ED764
c3_at 0xc74a, 5, mov eax, strict dword 0x6efa98 ; VA=006ED769
c3_at 0xc74f, 5, call near 0x6ed1e0 ; VA=006ED76E
c3_at 0xc754, 5, mov dword [dword 0x904aa4], eax ; VA=006ED773
c3_at 0xc759, 5, mov eax, strict dword 0x6efabc ; VA=006ED778
c3_at 0xc75e, 5, call near 0x6ed1e0 ; VA=006ED77D
c3_at 0xc763, 5, mov dword [dword 0x904aa8], eax ; VA=006ED782
c3_at 0xc768, 5, mov eax, strict dword 0x6efadc ; VA=006ED787
c3_at 0xc76d, 5, call near 0x6ed1e0 ; VA=006ED78C
c3_at 0xc772, 5, mov dword [dword 0x904aac], eax ; VA=006ED791
c3_at 0xc777, 5, mov eax, strict dword 0x6efaf8 ; VA=006ED796
c3_at 0xc77c, 5, call near 0x6ed1e0 ; VA=006ED79B
c3_at 0xc781, 5, mov dword [dword 0x904ab0], eax ; VA=006ED7A0
c3_at 0xc786, 5, mov eax, strict dword 0x6efb14 ; VA=006ED7A5
c3_at 0xc78b, 5, call near 0x6ed1e0 ; VA=006ED7AA
c3_at 0xc790, 5, mov dword [dword 0x904ab4], eax ; VA=006ED7AF
c3_at 0xc795, 5, mov eax, strict dword 0x6efb30 ; VA=006ED7B4
c3_at 0xc79a, 5, call near 0x6ed1e0 ; VA=006ED7B9
c3_at 0xc79f, 5, mov dword [dword 0x904ab8], eax ; VA=006ED7BE
c3_at 0xc7a4, 5, mov eax, strict dword 0x6efb50 ; VA=006ED7C3
c3_at 0xc7a9, 5, call near 0x6ed1e0 ; VA=006ED7C8
c3_at 0xc7ae, 5, mov dword [dword 0x904abc], eax ; VA=006ED7CD
c3_at 0xc7b3, 5, mov eax, strict dword 0x6efb68 ; VA=006ED7D2
c3_at 0xc7b8, 5, call near 0x6ed1e0 ; VA=006ED7D7
c3_at 0xc7bd, 5, mov dword [dword 0x904ac0], eax ; VA=006ED7DC
c3_at 0xc7c2, 5, mov eax, strict dword 0x6efb80 ; VA=006ED7E1
c3_at 0xc7c7, 5, call near 0x6ed1e0 ; VA=006ED7E6
c3_at 0xc7cc, 5, mov dword [dword 0x904ac4], eax ; VA=006ED7EB
c3_at 0xc7d1, 5, mov eax, strict dword 0x6efba4 ; VA=006ED7F0
c3_at 0xc7d6, 5, call near 0x6ed1e0 ; VA=006ED7F5
c3_at 0xc7db, 5, mov dword [dword 0x904ac8], eax ; VA=006ED7FA
c3_at 0xc7e0, 5, mov eax, strict dword 0x6efbc4 ; VA=006ED7FF
c3_at 0xc7e5, 5, call near 0x6ed1e0 ; VA=006ED804
c3_at 0xc7ea, 5, mov dword [dword 0x904acc], eax ; VA=006ED809
c3_at 0xc7ef, 5, mov eax, strict dword 0x6efbe0 ; VA=006ED80E
c3_at 0xc7f4, 5, call near 0x6ed1e0 ; VA=006ED813
c3_at 0xc7f9, 5, mov dword [dword 0x904ad0], eax ; VA=006ED818
c3_at 0xc7fe, 5, mov eax, strict dword 0x6efc00 ; VA=006ED81D
c3_at 0xc803, 5, call near 0x6ed1e0 ; VA=006ED822
c3_at 0xc808, 5, mov dword [dword 0x904ad4], eax ; VA=006ED827
c3_at 0xc80d, 5, mov eax, strict dword 0x6efc18 ; VA=006ED82C
c3_at 0xc812, 5, call near 0x6ed1e0 ; VA=006ED831
c3_at 0xc817, 5, mov dword [dword 0x904ad8], eax ; VA=006ED836
c3_at 0xc81c, 5, mov eax, strict dword 0x6efc34 ; VA=006ED83B
c3_at 0xc821, 5, call near 0x6ed1e0 ; VA=006ED840
c3_at 0xc826, 5, mov dword [dword 0x904adc], eax ; VA=006ED845
c3_at 0xc82b, 5, mov eax, strict dword 0x6efc54 ; VA=006ED84A
c3_at 0xc830, 5, call near 0x6ed1e0 ; VA=006ED84F
c3_at 0xc835, 5, mov dword [dword 0x904ae0], eax ; VA=006ED854
c3_at 0xc83a, 5, mov eax, strict dword 0x6efc70 ; VA=006ED859
c3_at 0xc83f, 5, call near 0x6ed1e0 ; VA=006ED85E
c3_at 0xc844, 5, mov dword [dword 0x904ae4], eax ; VA=006ED863
c3_at 0xc849, 5, mov eax, strict dword 0x6efc88 ; VA=006ED868
c3_at 0xc84e, 5, call near 0x6ed1e0 ; VA=006ED86D
c3_at 0xc853, 5, mov dword [dword 0x904ae8], eax ; VA=006ED872
c3_at 0xc858, 5, mov eax, strict dword 0x6efca8 ; VA=006ED877
c3_at 0xc85d, 5, call near 0x6ed1e0 ; VA=006ED87C
c3_at 0xc862, 5, mov dword [dword 0x904aec], eax ; VA=006ED881
c3_at 0xc867, 5, mov eax, strict dword 0x6efcc4 ; VA=006ED886
c3_at 0xc86c, 5, call near 0x6ed1e0 ; VA=006ED88B
c3_at 0xc871, 5, mov dword [dword 0x904af0], eax ; VA=006ED890
c3_at 0xc876, 5, mov eax, strict dword 0x6efce0 ; VA=006ED895
c3_at 0xc87b, 5, call near 0x6ed1e0 ; VA=006ED89A
c3_at 0xc880, 5, mov dword [dword 0x904af4], eax ; VA=006ED89F
c3_at 0xc885, 5, mov eax, strict dword 0x6efd04 ; VA=006ED8A4
c3_at 0xc88a, 5, call near 0x6ed1e0 ; VA=006ED8A9
c3_at 0xc88f, 5, mov dword [dword 0x904af8], eax ; VA=006ED8AE
c3_at 0xc894, 5, mov eax, strict dword 0x6efd20 ; VA=006ED8B3
c3_at 0xc899, 5, call near 0x6ed1e0 ; VA=006ED8B8
c3_at 0xc89e, 5, mov dword [dword 0x904afc], eax ; VA=006ED8BD
c3_at 0xc8a3, 5, mov eax, strict dword 0x6efd3c ; VA=006ED8C2
c3_at 0xc8a8, 5, call near 0x6ed1e0 ; VA=006ED8C7
c3_at 0xc8ad, 5, mov dword [dword 0x904b00], eax ; VA=006ED8CC
c3_at 0xc8b2, 5, mov eax, strict dword 0x6efd58 ; VA=006ED8D1
c3_at 0xc8b7, 5, call near 0x6ed1e0 ; VA=006ED8D6
c3_at 0xc8bc, 5, mov dword [dword 0x904b04], eax ; VA=006ED8DB
c3_at 0xc8c1, 5, mov eax, strict dword 0x6efd70 ; VA=006ED8E0
c3_at 0xc8c6, 5, call near 0x6ed1e0 ; VA=006ED8E5
c3_at 0xc8cb, 5, mov dword [dword 0x904b08], eax ; VA=006ED8EA
c3_at 0xc8d0, 5, mov eax, strict dword 0x6efd8c ; VA=006ED8EF
c3_at 0xc8d5, 5, call near 0x6ed1e0 ; VA=006ED8F4
c3_at 0xc8da, 5, mov dword [dword 0x904b0c], eax ; VA=006ED8F9
c3_at 0xc8df, 5, mov eax, strict dword 0x6efdb0 ; VA=006ED8FE
c3_at 0xc8e4, 5, call near 0x6ed1e0 ; VA=006ED903
c3_at 0xc8e9, 5, mov dword [dword 0x904b10], eax ; VA=006ED908
c3_at 0xc8ee, 5, mov eax, strict dword 0x6efdd4 ; VA=006ED90D
c3_at 0xc8f3, 5, call near 0x6ed1e0 ; VA=006ED912
c3_at 0xc8f8, 5, mov dword [dword 0x904b14], eax ; VA=006ED917
c3_at 0xc8fd, 5, mov eax, strict dword 0x6efdfc ; VA=006ED91C
c3_at 0xc902, 5, call near 0x6ed1e0 ; VA=006ED921
c3_at 0xc907, 5, mov dword [dword 0x904b18], eax ; VA=006ED926
c3_at 0xc90c, 5, mov eax, strict dword 0x6efe18 ; VA=006ED92B
c3_at 0xc911, 5, call near 0x6ed1e0 ; VA=006ED930
c3_at 0xc916, 5, mov dword [dword 0x904b1c], eax ; VA=006ED935
c3_at 0xc91b, 5, mov eax, strict dword 0x6efe30 ; VA=006ED93A
c3_at 0xc920, 5, call near 0x6ed1e0 ; VA=006ED93F
c3_at 0xc925, 5, mov dword [dword 0x904b20], eax ; VA=006ED944
c3_at 0xc92a, 5, mov eax, strict dword 0x6efe48 ; VA=006ED949
c3_at 0xc92f, 5, call near 0x6ed1e0 ; VA=006ED94E
c3_at 0xc934, 5, mov dword [dword 0x904b24], eax ; VA=006ED953
c3_at 0xc939, 5, mov eax, strict dword 0x6efe64 ; VA=006ED958
c3_at 0xc93e, 5, call near 0x6ed1e0 ; VA=006ED95D
c3_at 0xc943, 5, mov dword [dword 0x904b28], eax ; VA=006ED962
c3_at 0xc948, 5, mov eax, strict dword 0x6efe80 ; VA=006ED967
c3_at 0xc94d, 5, call near 0x6ed1e0 ; VA=006ED96C
c3_at 0xc952, 5, mov dword [dword 0x904b2c], eax ; VA=006ED971
c3_at 0xc957, 5, mov eax, strict dword 0x6efea4 ; VA=006ED976
c3_at 0xc95c, 5, call near 0x6ed1e0 ; VA=006ED97B
c3_at 0xc961, 5, mov dword [dword 0x904b30], eax ; VA=006ED980
c3_at 0xc966, 5, mov eax, strict dword 0x6efecc ; VA=006ED985
c3_at 0xc96b, 5, call near 0x6ed1e0 ; VA=006ED98A
c3_at 0xc970, 5, mov dword [dword 0x904b34], eax ; VA=006ED98F
c3_at 0xc975, 5, mov eax, strict dword 0x6efef0 ; VA=006ED994
c3_at 0xc97a, 5, call near 0x6ed1e0 ; VA=006ED999
c3_at 0xc97f, 5, mov dword [dword 0x904b38], eax ; VA=006ED99E
c3_at 0xc984, 5, mov eax, strict dword 0x6eff10 ; VA=006ED9A3
c3_at 0xc989, 5, call near 0x6ed1e0 ; VA=006ED9A8
c3_at 0xc98e, 5, mov dword [dword 0x904b3c], eax ; VA=006ED9AD
c3_at 0xc993, 5, mov eax, strict dword 0x6eff2c ; VA=006ED9B2
c3_at 0xc998, 5, call near 0x6ed1e0 ; VA=006ED9B7
c3_at 0xc99d, 5, mov dword [dword 0x904b40], eax ; VA=006ED9BC
c3_at 0xc9a2, 5, mov eax, strict dword 0x6eff50 ; VA=006ED9C1
c3_at 0xc9a7, 5, call near 0x6ed1e0 ; VA=006ED9C6
c3_at 0xc9ac, 5, mov dword [dword 0x904b44], eax ; VA=006ED9CB
c3_at 0xc9b1, 5, mov eax, strict dword 0x6eff74 ; VA=006ED9D0
c3_at 0xc9b6, 5, call near 0x6ed1e0 ; VA=006ED9D5
c3_at 0xc9bb, 5, mov dword [dword 0x904b48], eax ; VA=006ED9DA
c3_at 0xc9c0, 5, mov eax, strict dword 0x6eff8c ; VA=006ED9DF
c3_at 0xc9c5, 5, call near 0x6ed1e0 ; VA=006ED9E4
c3_at 0xc9ca, 5, mov dword [dword 0x904b4c], eax ; VA=006ED9E9
c3_at 0xc9cf, 5, mov eax, strict dword 0x6effa8 ; VA=006ED9EE
c3_at 0xc9d4, 5, call near 0x6ed1e0 ; VA=006ED9F3
c3_at 0xc9d9, 5, mov dword [dword 0x904b50], eax ; VA=006ED9F8
c3_at 0xc9de, 5, mov eax, strict dword 0x6effcc ; VA=006ED9FD
c3_at 0xc9e3, 5, call near 0x6ed1e0 ; VA=006EDA02
c3_at 0xc9e8, 5, mov dword [dword 0x904b54], eax ; VA=006EDA07
c3_at 0xc9ed, 5, mov eax, strict dword 0x6effe8 ; VA=006EDA0C
c3_at 0xc9f2, 5, call near 0x6ed1e0 ; VA=006EDA11
c3_at 0xc9f7, 5, mov dword [dword 0x904b58], eax ; VA=006EDA16
c3_at 0xc9fc, 5, mov eax, strict dword 0x6f000c ; VA=006EDA1B
c3_at 0xca01, 5, call near 0x6ed1e0 ; VA=006EDA20
c3_at 0xca06, 5, mov dword [dword 0x904b5c], eax ; VA=006EDA25
c3_at 0xca0b, 5, mov eax, strict dword 0x6f0030 ; VA=006EDA2A
c3_at 0xca10, 5, call near 0x6ed1e0 ; VA=006EDA2F
c3_at 0xca15, 5, mov dword [dword 0x904b60], eax ; VA=006EDA34
c3_at 0xca1a, 5, mov eax, strict dword 0x6f004c ; VA=006EDA39
c3_at 0xca1f, 5, call near 0x6ed1e0 ; VA=006EDA3E
c3_at 0xca24, 5, mov dword [dword 0x904b64], eax ; VA=006EDA43
c3_at 0xca29, 5, mov eax, strict dword 0x6f0068 ; VA=006EDA48
c3_at 0xca2e, 5, call near 0x6ed1e0 ; VA=006EDA4D
c3_at 0xca33, 5, mov dword [dword 0x904b68], eax ; VA=006EDA52
c3_at 0xca38, 5, mov eax, strict dword 0x6f0084 ; VA=006EDA57
c3_at 0xca3d, 5, call near 0x6ed1e0 ; VA=006EDA5C
c3_at 0xca42, 5, mov dword [dword 0x904b6c], eax ; VA=006EDA61
c3_at 0xca47, 5, mov eax, strict dword 0x6f00a0 ; VA=006EDA66
c3_at 0xca4c, 5, call near 0x6ed1e0 ; VA=006EDA6B
c3_at 0xca51, 5, mov dword [dword 0x904b70], eax ; VA=006EDA70
c3_at 0xca56, 5, mov eax, strict dword 0x6f00c4 ; VA=006EDA75
c3_at 0xca5b, 5, call near 0x6ed1e0 ; VA=006EDA7A
c3_at 0xca60, 5, mov dword [dword 0x904b74], eax ; VA=006EDA7F
c3_at 0xca65, 5, mov eax, strict dword 0x6f00e4 ; VA=006EDA84
c3_at 0xca6a, 5, call near 0x6ed1e0 ; VA=006EDA89
c3_at 0xca6f, 5, mov dword [dword 0x904b78], eax ; VA=006EDA8E
c3_at 0xca74, 5, mov eax, strict dword 0x6f0104 ; VA=006EDA93
c3_at 0xca79, 5, call near 0x6ed1e0 ; VA=006EDA98
c3_at 0xca7e, 5, mov dword [dword 0x904b7c], eax ; VA=006EDA9D
c3_at 0xca83, 5, mov eax, strict dword 0x6f0124 ; VA=006EDAA2
c3_at 0xca88, 5, call near 0x6ed1e0 ; VA=006EDAA7
c3_at 0xca8d, 5, mov dword [dword 0x904b80], eax ; VA=006EDAAC
c3_at 0xca92, 5, mov eax, strict dword 0x6f0150 ; VA=006EDAB1
c3_at 0xca97, 5, call near 0x6ed1e0 ; VA=006EDAB6
c3_at 0xca9c, 5, mov dword [dword 0x904b84], eax ; VA=006EDABB
c3_at 0xcaa1, 5, mov eax, strict dword 0x6f016c ; VA=006EDAC0
c3_at 0xcaa6, 5, call near 0x6ed1e0 ; VA=006EDAC5
c3_at 0xcaab, 5, mov dword [dword 0x904b88], eax ; VA=006EDACA
c3_at 0xcab0, 5, mov eax, strict dword 0x6f0190 ; VA=006EDACF
c3_at 0xcab5, 5, call near 0x6ed1e0 ; VA=006EDAD4
c3_at 0xcaba, 5, mov dword [dword 0x904b8c], eax ; VA=006EDAD9
c3_at 0xcabf, 5, mov eax, strict dword 0x6f01c0 ; VA=006EDADE
c3_at 0xcac4, 5, call near 0x6ed1e0 ; VA=006EDAE3
c3_at 0xcac9, 5, mov dword [dword 0x904b90], eax ; VA=006EDAE8
c3_at 0xcace, 5, mov eax, strict dword 0x6f01ec ; VA=006EDAED
c3_at 0xcad3, 5, call near 0x6ed1e0 ; VA=006EDAF2
c3_at 0xcad8, 5, mov dword [dword 0x904b94], eax ; VA=006EDAF7
c3_at 0xcadd, 5, mov eax, strict dword 0x6f0210 ; VA=006EDAFC
c3_at 0xcae2, 5, call near 0x6ed1e0 ; VA=006EDB01
c3_at 0xcae7, 5, mov dword [dword 0x904b98], eax ; VA=006EDB06
c3_at 0xcaec, 5, mov eax, strict dword 0x6f0234 ; VA=006EDB0B
c3_at 0xcaf1, 5, call near 0x6ed1e0 ; VA=006EDB10
c3_at 0xcaf6, 5, mov dword [dword 0x904b9c], eax ; VA=006EDB15
c3_at 0xcafb, 5, mov eax, strict dword 0x6f0254 ; VA=006EDB1A
c3_at 0xcb00, 5, call near 0x6ed1e0 ; VA=006EDB1F
c3_at 0xcb05, 5, mov dword [dword 0x904ba0], eax ; VA=006EDB24
c3_at 0xcb0a, 5, mov eax, strict dword 0x6f0274 ; VA=006EDB29
c3_at 0xcb0f, 5, call near 0x6ed1e0 ; VA=006EDB2E
c3_at 0xcb14, 5, mov dword [dword 0x904ba4], eax ; VA=006EDB33
c3_at 0xcb19, 5, mov eax, strict dword 0x6f0294 ; VA=006EDB38
c3_at 0xcb1e, 5, call near 0x6ed1e0 ; VA=006EDB3D
c3_at 0xcb23, 5, mov dword [dword 0x904ba8], eax ; VA=006EDB42
c3_at 0xcb28, 5, mov eax, strict dword 0x6f02b8 ; VA=006EDB47
c3_at 0xcb2d, 5, call near 0x6ed1e0 ; VA=006EDB4C
c3_at 0xcb32, 5, mov dword [dword 0x904bac], eax ; VA=006EDB51
c3_at 0xcb37, 5, mov eax, strict dword 0x6f02e8 ; VA=006EDB56
c3_at 0xcb3c, 5, call near 0x6ed1e0 ; VA=006EDB5B
c3_at 0xcb41, 5, mov dword [dword 0x904bb0], eax ; VA=006EDB60
c3_at 0xcb46, 5, mov eax, strict dword 0x6f0308 ; VA=006EDB65
c3_at 0xcb4b, 5, call near 0x6ed1e0 ; VA=006EDB6A
c3_at 0xcb50, 5, mov dword [dword 0x904bb4], eax ; VA=006EDB6F
c3_at 0xcb55, 5, mov eax, strict dword 0x6f0330 ; VA=006EDB74
c3_at 0xcb5a, 5, call near 0x6ed1e0 ; VA=006EDB79
c3_at 0xcb5f, 5, mov dword [dword 0x904bb8], eax ; VA=006EDB7E
c3_at 0xcb64, 5, mov eax, strict dword 0x6f0350 ; VA=006EDB83
c3_at 0xcb69, 5, call near 0x6ed1e0 ; VA=006EDB88
c3_at 0xcb6e, 5, mov dword [dword 0x904bbc], eax ; VA=006EDB8D
c3_at 0xcb73, 5, mov eax, strict dword 0x6f0374 ; VA=006EDB92
c3_at 0xcb78, 5, call near 0x6ed1e0 ; VA=006EDB97
c3_at 0xcb7d, 5, mov dword [dword 0x904bc0], eax ; VA=006EDB9C
c3_at 0xcb82, 5, mov eax, strict dword 0x6f039c ; VA=006EDBA1
c3_at 0xcb87, 5, call near 0x6ed1e0 ; VA=006EDBA6
c3_at 0xcb8c, 5, mov dword [dword 0x904bc4], eax ; VA=006EDBAB
c3_at 0xcb91, 5, mov eax, strict dword 0x6f03c4 ; VA=006EDBB0
c3_at 0xcb96, 5, call near 0x6ed1e0 ; VA=006EDBB5
c3_at 0xcb9b, 5, mov dword [dword 0x904bc8], eax ; VA=006EDBBA
c3_at 0xcba0, 5, mov eax, strict dword 0x6f03f0 ; VA=006EDBBF
c3_at 0xcba5, 5, call near 0x6ed1e0 ; VA=006EDBC4
c3_at 0xcbaa, 5, mov dword [dword 0x904bcc], eax ; VA=006EDBC9
c3_at 0xcbaf, 5, mov eax, strict dword 0x6f041c ; VA=006EDBCE
c3_at 0xcbb4, 5, call near 0x6ed1e0 ; VA=006EDBD3
c3_at 0xcbb9, 5, mov dword [dword 0x904bd0], eax ; VA=006EDBD8
c3_at 0xcbbe, 5, mov eax, strict dword 0x6f0450 ; VA=006EDBDD
c3_at 0xcbc3, 5, call near 0x6ed1e0 ; VA=006EDBE2
c3_at 0xcbc8, 5, mov dword [dword 0x904bd4], eax ; VA=006EDBE7
c3_at 0xcbcd, 5, mov eax, strict dword 0x6f0480 ; VA=006EDBEC
c3_at 0xcbd2, 5, call near 0x6ed1e0 ; VA=006EDBF1
c3_at 0xcbd7, 5, mov dword [dword 0x904bd8], eax ; VA=006EDBF6
c3_at 0xcbdc, 5, mov eax, strict dword 0x6f04a8 ; VA=006EDBFB
c3_at 0xcbe1, 5, call near 0x6ed1e0 ; VA=006EDC00
c3_at 0xcbe6, 5, mov dword [dword 0x904bdc], eax ; VA=006EDC05
c3_at 0xcbeb, 5, mov eax, strict dword 0x6f04cc ; VA=006EDC0A
c3_at 0xcbf0, 5, call near 0x6ed1e0 ; VA=006EDC0F
c3_at 0xcbf5, 5, mov dword [dword 0x904be0], eax ; VA=006EDC14
c3_at 0xcbfa, 5, mov eax, strict dword 0x6f04f8 ; VA=006EDC19
c3_at 0xcbff, 5, call near 0x6ed1e0 ; VA=006EDC1E
c3_at 0xcc04, 5, mov dword [dword 0x904be4], eax ; VA=006EDC23
c3_at 0xcc09, 5, mov eax, strict dword 0x6f052c ; VA=006EDC28
c3_at 0xcc0e, 5, call near 0x6ed1e0 ; VA=006EDC2D
c3_at 0xcc13, 5, mov dword [dword 0x904be8], eax ; VA=006EDC32
c3_at 0xcc18, 5, mov eax, strict dword 0x6f055c ; VA=006EDC37
c3_at 0xcc1d, 5, call near 0x6ed1e0 ; VA=006EDC3C
c3_at 0xcc22, 5, mov dword [dword 0x904bec], eax ; VA=006EDC41
c3_at 0xcc27, 5, mov eax, strict dword 0x6f0590 ; VA=006EDC46
c3_at 0xcc2c, 5, call near 0x6ed1e0 ; VA=006EDC4B
c3_at 0xcc31, 5, mov dword [dword 0x904bf0], eax ; VA=006EDC50
c3_at 0xcc36, 5, mov eax, strict dword 0x6f05c0 ; VA=006EDC55
c3_at 0xcc3b, 5, call near 0x6ed1e0 ; VA=006EDC5A
c3_at 0xcc40, 5, mov dword [dword 0x904bf4], eax ; VA=006EDC5F
c3_at 0xcc45, 5, mov eax, strict dword 0x6f05e4 ; VA=006EDC64
c3_at 0xcc4a, 5, call near 0x6ed1e0 ; VA=006EDC69
c3_at 0xcc4f, 5, mov dword [dword 0x904bf8], eax ; VA=006EDC6E
c3_at 0xcc54, 5, mov eax, strict dword 0x6f0608 ; VA=006EDC73
c3_at 0xcc59, 5, call near 0x6ed1e0 ; VA=006EDC78
c3_at 0xcc5e, 5, mov dword [dword 0x904bfc], eax ; VA=006EDC7D
c3_at 0xcc63, 5, mov eax, strict dword 0x6f062c ; VA=006EDC82
c3_at 0xcc68, 5, call near 0x6ed1e0 ; VA=006EDC87
c3_at 0xcc6d, 5, mov dword [dword 0x904c00], eax ; VA=006EDC8C
c3_at 0xcc72, 5, mov eax, strict dword 0x6f0658 ; VA=006EDC91
c3_at 0xcc77, 5, call near 0x6ed1e0 ; VA=006EDC96
c3_at 0xcc7c, 5, mov dword [dword 0x904c04], eax ; VA=006EDC9B
c3_at 0xcc81, 5, mov eax, strict dword 0x6f0684 ; VA=006EDCA0
c3_at 0xcc86, 5, call near 0x6ed1e0 ; VA=006EDCA5
c3_at 0xcc8b, 5, mov dword [dword 0x904c08], eax ; VA=006EDCAA
c3_at 0xcc90, 5, mov eax, strict dword 0x6f06a4 ; VA=006EDCAF
c3_at 0xcc95, 5, call near 0x6ed1e0 ; VA=006EDCB4
c3_at 0xcc9a, 5, mov dword [dword 0x904c0c], eax ; VA=006EDCB9
c3_at 0xcc9f, 5, mov eax, strict dword 0x6f06d0 ; VA=006EDCBE
c3_at 0xcca4, 5, call near 0x6ed1e0 ; VA=006EDCC3
c3_at 0xcca9, 5, mov dword [dword 0x904c10], eax ; VA=006EDCC8
c3_at 0xccae, 5, mov eax, strict dword 0x6f06fc ; VA=006EDCCD
c3_at 0xccb3, 5, call near 0x6ed1e0 ; VA=006EDCD2
c3_at 0xccb8, 5, mov dword [dword 0x904c14], eax ; VA=006EDCD7
c3_at 0xccbd, 5, mov eax, strict dword 0x6f0720 ; VA=006EDCDC
c3_at 0xccc2, 5, call near 0x6ed1e0 ; VA=006EDCE1
c3_at 0xccc7, 5, mov dword [dword 0x904c18], eax ; VA=006EDCE6
c3_at 0xcccc, 5, mov eax, strict dword 0x6f0748 ; VA=006EDCEB
c3_at 0xccd1, 5, call near 0x6ed1e0 ; VA=006EDCF0
c3_at 0xccd6, 5, mov dword [dword 0x904c1c], eax ; VA=006EDCF5
c3_at 0xccdb, 5, mov eax, strict dword 0x6f076c ; VA=006EDCFA
c3_at 0xcce0, 5, call near 0x6ed1e0 ; VA=006EDCFF
c3_at 0xcce5, 5, mov dword [dword 0x904c20], eax ; VA=006EDD04
c3_at 0xccea, 5, mov eax, strict dword 0x6f0790 ; VA=006EDD09
c3_at 0xccef, 5, call near 0x6ed1e0 ; VA=006EDD0E
c3_at 0xccf4, 5, mov dword [dword 0x904c24], eax ; VA=006EDD13
c3_at 0xccf9, 5, mov eax, strict dword 0x6f07b0 ; VA=006EDD18
c3_at 0xccfe, 5, call near 0x6ed1e0 ; VA=006EDD1D
c3_at 0xcd03, 5, mov dword [dword 0x904c28], eax ; VA=006EDD22
c3_at 0xcd08, 5, mov eax, strict dword 0x6f07cc ; VA=006EDD27
c3_at 0xcd0d, 5, call near 0x6ed1e0 ; VA=006EDD2C
c3_at 0xcd12, 5, mov dword [dword 0x904c2c], eax ; VA=006EDD31
c3_at 0xcd17, 5, mov eax, strict dword 0x6f07ec ; VA=006EDD36
c3_at 0xcd1c, 5, call near 0x6ed1e0 ; VA=006EDD3B
c3_at 0xcd21, 5, mov dword [dword 0x904c30], eax ; VA=006EDD40
c3_at 0xcd26, 5, mov eax, strict dword 0x6f0804 ; VA=006EDD45
c3_at 0xcd2b, 5, call near 0x6ed1e0 ; VA=006EDD4A
c3_at 0xcd30, 5, mov dword [dword 0x904c34], eax ; VA=006EDD4F
c3_at 0xcd35, 5, mov eax, strict dword 0x6f081c ; VA=006EDD54
c3_at 0xcd3a, 5, call near 0x6ed1e0 ; VA=006EDD59
c3_at 0xcd3f, 5, mov dword [dword 0x904c38], eax ; VA=006EDD5E
c3_at 0xcd44, 5, mov eax, strict dword 0x6f0840 ; VA=006EDD63
c3_at 0xcd49, 5, call near 0x6ed1e0 ; VA=006EDD68
c3_at 0xcd4e, 5, mov dword [dword 0x904c3c], eax ; VA=006EDD6D
c3_at 0xcd53, 5, mov eax, strict dword 0x6f085c ; VA=006EDD72
c3_at 0xcd58, 5, call near 0x6ed1e0 ; VA=006EDD77
c3_at 0xcd5d, 5, mov dword [dword 0x904c40], eax ; VA=006EDD7C
c3_at 0xcd62, 5, mov eax, strict dword 0x6f087c ; VA=006EDD81
c3_at 0xcd67, 5, call near 0x6ed1e0 ; VA=006EDD86
c3_at 0xcd6c, 5, mov dword [dword 0x904c44], eax ; VA=006EDD8B
c3_at 0xcd71, 5, mov eax, strict dword 0x6f089c ; VA=006EDD90
c3_at 0xcd76, 5, call near 0x6ed1e0 ; VA=006EDD95
c3_at 0xcd7b, 5, mov dword [dword 0x904c48], eax ; VA=006EDD9A
c3_at 0xcd80, 5, mov eax, strict dword 0x6f08b4 ; VA=006EDD9F
c3_at 0xcd85, 5, call near 0x6ed1e0 ; VA=006EDDA4
c3_at 0xcd8a, 5, mov dword [dword 0x904c4c], eax ; VA=006EDDA9
c3_at 0xcd8f, 5, mov eax, strict dword 0x6f08cc ; VA=006EDDAE
c3_at 0xcd94, 5, call near 0x6ed1e0 ; VA=006EDDB3
c3_at 0xcd99, 5, mov dword [dword 0x904c50], eax ; VA=006EDDB8
c3_at 0xcd9e, 5, mov eax, strict dword 0x6f08ec ; VA=006EDDBD
c3_at 0xcda3, 5, call near 0x6ed1e0 ; VA=006EDDC2
c3_at 0xcda8, 5, mov dword [dword 0x904c54], eax ; VA=006EDDC7
c3_at 0xcdad, 5, mov eax, strict dword 0x6f0908 ; VA=006EDDCC
c3_at 0xcdb2, 5, call near 0x6ed1e0 ; VA=006EDDD1
c3_at 0xcdb7, 5, mov dword [dword 0x904c58], eax ; VA=006EDDD6
c3_at 0xcdbc, 5, mov eax, strict dword 0x6f091c ; VA=006EDDDB
c3_at 0xcdc1, 5, call near 0x6ed1e0 ; VA=006EDDE0
c3_at 0xcdc6, 5, mov dword [dword 0x904c5c], eax ; VA=006EDDE5
c3_at 0xcdcb, 5, mov eax, strict dword 0x6f0938 ; VA=006EDDEA
c3_at 0xcdd0, 5, call near 0x6ed1e0 ; VA=006EDDEF
c3_at 0xcdd5, 5, mov dword [dword 0x904c60], eax ; VA=006EDDF4
c3_at 0xcdda, 5, mov eax, strict dword 0x6f0950 ; VA=006EDDF9
c3_at 0xcddf, 5, call near 0x6ed1e0 ; VA=006EDDFE
c3_at 0xcde4, 5, mov dword [dword 0x904c64], eax ; VA=006EDE03
c3_at 0xcde9, 5, mov eax, strict dword 0x6f096c ; VA=006EDE08
c3_at 0xcdee, 5, call near 0x6ed1e0 ; VA=006EDE0D
c3_at 0xcdf3, 5, mov dword [dword 0x904c68], eax ; VA=006EDE12
c3_at 0xcdf8, 5, mov eax, strict dword 0x6f0988 ; VA=006EDE17
c3_at 0xcdfd, 5, call near 0x6ed1e0 ; VA=006EDE1C
c3_at 0xce02, 5, mov dword [dword 0x904c6c], eax ; VA=006EDE21
c3_at 0xce07, 5, mov eax, strict dword 0x6f09a0 ; VA=006EDE26
c3_at 0xce0c, 5, call near 0x6ed1e0 ; VA=006EDE2B
c3_at 0xce11, 5, mov dword [dword 0x904c70], eax ; VA=006EDE30
c3_at 0xce16, 5, mov eax, strict dword 0x6f09b8 ; VA=006EDE35
c3_at 0xce1b, 5, call near 0x6ed1e0 ; VA=006EDE3A
c3_at 0xce20, 5, mov dword [dword 0x904c74], eax ; VA=006EDE3F
c3_at 0xce25, 5, mov eax, strict dword 0x6f09d0 ; VA=006EDE44
c3_at 0xce2a, 5, call near 0x6ed1e0 ; VA=006EDE49
c3_at 0xce2f, 5, mov dword [dword 0x904c78], eax ; VA=006EDE4E
c3_at 0xce34, 5, mov eax, strict dword 0x6f09ec ; VA=006EDE53
c3_at 0xce39, 5, call near 0x6ed1e0 ; VA=006EDE58
c3_at 0xce3e, 5, mov dword [dword 0x904c7c], eax ; VA=006EDE5D
c3_at 0xce43, 5, mov eax, strict dword 0x6f0a0c ; VA=006EDE62
c3_at 0xce48, 5, call near 0x6ed1e0 ; VA=006EDE67
c3_at 0xce4d, 5, mov dword [dword 0x904c80], eax ; VA=006EDE6C
c3_at 0xce52, 5, mov eax, strict dword 0x6f0a24 ; VA=006EDE71
c3_at 0xce57, 5, call near 0x6ed1e0 ; VA=006EDE76
c3_at 0xce5c, 5, mov dword [dword 0x904c84], eax ; VA=006EDE7B
c3_at 0xce61, 5, mov eax, strict dword 0x6f0a40 ; VA=006EDE80
c3_at 0xce66, 5, call near 0x6ed1e0 ; VA=006EDE85
c3_at 0xce6b, 5, mov dword [dword 0x904c88], eax ; VA=006EDE8A
c3_at 0xce70, 5, mov eax, strict dword 0x6f0a60 ; VA=006EDE8F
c3_at 0xce75, 5, call near 0x6ed1e0 ; VA=006EDE94
c3_at 0xce7a, 5, mov dword [dword 0x904c8c], eax ; VA=006EDE99
c3_at 0xce7f, 5, mov eax, strict dword 0x6f0a7c ; VA=006EDE9E
c3_at 0xce84, 5, call near 0x6ed1e0 ; VA=006EDEA3
c3_at 0xce89, 5, mov dword [dword 0x904c90], eax ; VA=006EDEA8
c3_at 0xce8e, 5, mov eax, strict dword 0x6f0a94 ; VA=006EDEAD
c3_at 0xce93, 5, call near 0x6ed1e0 ; VA=006EDEB2
c3_at 0xce98, 5, mov dword [dword 0x904c94], eax ; VA=006EDEB7
c3_at 0xce9d, 5, mov eax, strict dword 0x6f0ab0 ; VA=006EDEBC
c3_at 0xcea2, 5, call near 0x6ed1e0 ; VA=006EDEC1
c3_at 0xcea7, 5, mov dword [dword 0x904c98], eax ; VA=006EDEC6
c3_at 0xceac, 5, mov eax, strict dword 0x6f0ad4 ; VA=006EDECB
c3_at 0xceb1, 5, call near 0x6ed1e0 ; VA=006EDED0
c3_at 0xceb6, 5, mov dword [dword 0x904c9c], eax ; VA=006EDED5
c3_at 0xcebb, 5, mov eax, strict dword 0x6f0afc ; VA=006EDEDA
c3_at 0xcec0, 5, call near 0x6ed1e0 ; VA=006EDEDF
c3_at 0xcec5, 5, mov dword [dword 0x904ca0], eax ; VA=006EDEE4
c3_at 0xceca, 5, mov eax, strict dword 0x6f0b20 ; VA=006EDEE9
c3_at 0xcecf, 5, call near 0x6ed1e0 ; VA=006EDEEE
c3_at 0xced4, 5, mov dword [dword 0x904ca4], eax ; VA=006EDEF3
c3_at 0xced9, 5, mov eax, strict dword 0x6f0b44 ; VA=006EDEF8
c3_at 0xcede, 5, call near 0x6ed1e0 ; VA=006EDEFD
c3_at 0xcee3, 5, mov dword [dword 0x904ca8], eax ; VA=006EDF02
c3_at 0xcee8, 5, mov eax, strict dword 0x6f0b64 ; VA=006EDF07
c3_at 0xceed, 5, call near 0x6ed1e0 ; VA=006EDF0C
c3_at 0xcef2, 5, mov dword [dword 0x904cac], eax ; VA=006EDF11
c3_at 0xcef7, 5, mov eax, strict dword 0x6f0b80 ; VA=006EDF16
c3_at 0xcefc, 5, call near 0x6ed1e0 ; VA=006EDF1B
c3_at 0xcf01, 5, mov dword [dword 0x904cb0], eax ; VA=006EDF20
c3_at 0xcf06, 5, mov eax, strict dword 0x6f0ba4 ; VA=006EDF25
c3_at 0xcf0b, 5, call near 0x6ed1e0 ; VA=006EDF2A
c3_at 0xcf10, 5, mov dword [dword 0x904cb4], eax ; VA=006EDF2F
c3_at 0xcf15, 5, mov eax, strict dword 0x6f0bc4 ; VA=006EDF34
c3_at 0xcf1a, 5, call near 0x6ed1e0 ; VA=006EDF39
c3_at 0xcf1f, 5, mov dword [dword 0x904cb8], eax ; VA=006EDF3E
c3_at 0xcf24, 5, mov eax, strict dword 0x6f0be0 ; VA=006EDF43
c3_at 0xcf29, 5, call near 0x6ed1e0 ; VA=006EDF48
c3_at 0xcf2e, 5, mov dword [dword 0x904cbc], eax ; VA=006EDF4D
c3_at 0xcf33, 5, mov eax, strict dword 0x6f0c00 ; VA=006EDF52
c3_at 0xcf38, 5, call near 0x6ed1e0 ; VA=006EDF57
c3_at 0xcf3d, 5, mov dword [dword 0x904cc0], eax ; VA=006EDF5C
c3_at 0xcf42, 5, mov eax, strict dword 0x6f0c20 ; VA=006EDF61
c3_at 0xcf47, 5, call near 0x6ed1e0 ; VA=006EDF66
c3_at 0xcf4c, 5, mov dword [dword 0x904cc4], eax ; VA=006EDF6B
c3_at 0xcf51, 5, mov eax, strict dword 0x6f0c40 ; VA=006EDF70
c3_at 0xcf56, 5, call near 0x6ed1e0 ; VA=006EDF75
c3_at 0xcf5b, 5, mov dword [dword 0x904cc8], eax ; VA=006EDF7A
c3_at 0xcf60, 5, mov eax, strict dword 0x6f0c64 ; VA=006EDF7F
c3_at 0xcf65, 5, call near 0x6ed1e0 ; VA=006EDF84
c3_at 0xcf6a, 5, mov dword [dword 0x904ccc], eax ; VA=006EDF89
c3_at 0xcf6f, 5, mov eax, strict dword 0x6f0c8c ; VA=006EDF8E
c3_at 0xcf74, 5, call near 0x6ed1e0 ; VA=006EDF93
c3_at 0xcf79, 5, mov dword [dword 0x904cd0], eax ; VA=006EDF98
c3_at 0xcf7e, 5, mov eax, strict dword 0x6f0cbc ; VA=006EDF9D
c3_at 0xcf83, 5, call near 0x6ed1e0 ; VA=006EDFA2
c3_at 0xcf88, 5, mov dword [dword 0x904cd4], eax ; VA=006EDFA7
c3_at 0xcf8d, 5, mov eax, strict dword 0x6f0ce4 ; VA=006EDFAC
c3_at 0xcf92, 5, call near 0x6ed1e0 ; VA=006EDFB1
c3_at 0xcf97, 5, mov dword [dword 0x904cd8], eax ; VA=006EDFB6
c3_at 0xcf9c, 5, mov eax, strict dword 0x6f0d10 ; VA=006EDFBB
c3_at 0xcfa1, 5, call near 0x6ed1e0 ; VA=006EDFC0
c3_at 0xcfa6, 5, mov dword [dword 0x904cdc], eax ; VA=006EDFC5
c3_at 0xcfab, 5, mov eax, strict dword 0x6f0d30 ; VA=006EDFCA
c3_at 0xcfb0, 5, call near 0x6ed1e0 ; VA=006EDFCF
c3_at 0xcfb5, 5, mov dword [dword 0x904ce0], eax ; VA=006EDFD4
c3_at 0xcfba, 5, mov eax, strict dword 0x6f0d54 ; VA=006EDFD9
c3_at 0xcfbf, 5, call near 0x6ed1e0 ; VA=006EDFDE
c3_at 0xcfc4, 5, mov dword [dword 0x904ce4], eax ; VA=006EDFE3
c3_at 0xcfc9, 5, mov eax, strict dword 0x6f0d74 ; VA=006EDFE8
c3_at 0xcfce, 5, call near 0x6ed1e0 ; VA=006EDFED
c3_at 0xcfd3, 5, mov dword [dword 0x904ce8], eax ; VA=006EDFF2
c3_at 0xcfd8, 5, mov eax, strict dword 0x6f0d98 ; VA=006EDFF7
c3_at 0xcfdd, 5, call near 0x6ed1e0 ; VA=006EDFFC
c3_at 0xcfe2, 5, mov dword [dword 0x904cec], eax ; VA=006EE001
c3_at 0xcfe7, 5, mov eax, strict dword 0x6f0dbc ; VA=006EE006
c3_at 0xcfec, 5, call near 0x6ed1e0 ; VA=006EE00B
c3_at 0xcff1, 5, mov dword [dword 0x904cf0], eax ; VA=006EE010
c3_at 0xcff6, 5, mov eax, strict dword 0x6f0ddc ; VA=006EE015
c3_at 0xcffb, 5, call near 0x6ed1e0 ; VA=006EE01A
c3_at 0xd000, 5, mov dword [dword 0x904cf4], eax ; VA=006EE01F
c3_at 0xd005, 5, mov eax, strict dword 0x6f0e04 ; VA=006EE024
c3_at 0xd00a, 5, call near 0x6ed1e0 ; VA=006EE029
c3_at 0xd00f, 5, mov dword [dword 0x904cf8], eax ; VA=006EE02E
c3_at 0xd014, 5, mov eax, strict dword 0x6f0e20 ; VA=006EE033
c3_at 0xd019, 5, call near 0x6ed1e0 ; VA=006EE038
c3_at 0xd01e, 5, mov dword [dword 0x904cfc], eax ; VA=006EE03D
c3_at 0xd023, 5, mov eax, strict dword 0x6f0e4c ; VA=006EE042
c3_at 0xd028, 5, call near 0x6ed1e0 ; VA=006EE047
c3_at 0xd02d, 5, mov dword [dword 0x904d00], eax ; VA=006EE04C
c3_at 0xd032, 5, mov eax, strict dword 0x6f0e74 ; VA=006EE051
c3_at 0xd037, 5, call near 0x6ed1e0 ; VA=006EE056
c3_at 0xd03c, 5, mov dword [dword 0x904d04], eax ; VA=006EE05B
c3_at 0xd041, 5, mov eax, strict dword 0x6f0ea0 ; VA=006EE060
c3_at 0xd046, 5, call near 0x6ed1e0 ; VA=006EE065
c3_at 0xd04b, 5, mov dword [dword 0x904d08], eax ; VA=006EE06A
c3_at 0xd050, 5, mov eax, strict dword 0x6f0ec0 ; VA=006EE06F
c3_at 0xd055, 5, call near 0x6ed1e0 ; VA=006EE074
c3_at 0xd05a, 5, mov dword [dword 0x904d0c], eax ; VA=006EE079
c3_at 0xd05f, 5, mov eax, strict dword 0x6f0eec ; VA=006EE07E
c3_at 0xd064, 5, call near 0x6ed1e0 ; VA=006EE083
c3_at 0xd069, 5, mov dword [dword 0x904d10], eax ; VA=006EE088
c3_at 0xd06e, 5, mov eax, strict dword 0x6f0f10 ; VA=006EE08D
c3_at 0xd073, 5, call near 0x6ed1e0 ; VA=006EE092
c3_at 0xd078, 5, mov dword [dword 0x904d14], eax ; VA=006EE097
c3_at 0xd07d, 5, mov eax, strict dword 0x6f0f2c ; VA=006EE09C
c3_at 0xd082, 5, call near 0x6ed1e0 ; VA=006EE0A1
c3_at 0xd087, 5, mov dword [dword 0x904d18], eax ; VA=006EE0A6
c3_at 0xd08c, 5, mov eax, strict dword 0x6f0f54 ; VA=006EE0AB
c3_at 0xd091, 5, call near 0x6ed1e0 ; VA=006EE0B0
c3_at 0xd096, 5, mov dword [dword 0x904d1c], eax ; VA=006EE0B5
c3_at 0xd09b, 5, mov eax, strict dword 0x6f0f7c ; VA=006EE0BA
c3_at 0xd0a0, 5, call near 0x6ed1e0 ; VA=006EE0BF
c3_at 0xd0a5, 5, mov dword [dword 0x904d20], eax ; VA=006EE0C4
c3_at 0xd0aa, 5, mov eax, strict dword 0x6f0fa4 ; VA=006EE0C9
c3_at 0xd0af, 5, call near 0x6ed1e0 ; VA=006EE0CE
c3_at 0xd0b4, 5, mov dword [dword 0x904d24], eax ; VA=006EE0D3
c3_at 0xd0b9, 5, mov eax, strict dword 0x6f0fd8 ; VA=006EE0D8
c3_at 0xd0be, 5, call near 0x6ed1e0 ; VA=006EE0DD
c3_at 0xd0c3, 5, mov dword [dword 0x904d28], eax ; VA=006EE0E2
c3_at 0xd0c8, 5, mov eax, strict dword 0x6f1004 ; VA=006EE0E7
c3_at 0xd0cd, 5, call near 0x6ed1e0 ; VA=006EE0EC
c3_at 0xd0d2, 5, mov dword [dword 0x904d2c], eax ; VA=006EE0F1
c3_at 0xd0d7, 5, mov eax, strict dword 0x6f1038 ; VA=006EE0F6
c3_at 0xd0dc, 5, call near 0x6ed1e0 ; VA=006EE0FB
c3_at 0xd0e1, 5, mov dword [dword 0x904d30], eax ; VA=006EE100
c3_at 0xd0e6, 5, mov eax, strict dword 0x6f1064 ; VA=006EE105
c3_at 0xd0eb, 5, call near 0x6ed1e0 ; VA=006EE10A
c3_at 0xd0f0, 5, mov dword [dword 0x904d34], eax ; VA=006EE10F
c3_at 0xd0f5, 5, mov eax, strict dword 0x6f1098 ; VA=006EE114
c3_at 0xd0fa, 5, call near 0x6ed1e0 ; VA=006EE119
c3_at 0xd0ff, 5, mov dword [dword 0x904d38], eax ; VA=006EE11E
c3_at 0xd104, 5, mov eax, strict dword 0x6f10cc ; VA=006EE123
c3_at 0xd109, 5, call near 0x6ed1e0 ; VA=006EE128
c3_at 0xd10e, 5, mov dword [dword 0x904d3c], eax ; VA=006EE12D
c3_at 0xd113, 5, mov eax, strict dword 0x6f10f8 ; VA=006EE132
c3_at 0xd118, 5, call near 0x6ed1e0 ; VA=006EE137
c3_at 0xd11d, 5, mov dword [dword 0x904d40], eax ; VA=006EE13C
c3_at 0xd122, 5, mov eax, strict dword 0x6f1128 ; VA=006EE141
c3_at 0xd127, 5, call near 0x6ed1e0 ; VA=006EE146
c3_at 0xd12c, 5, mov dword [dword 0x904d44], eax ; VA=006EE14B
c3_at 0xd131, 5, mov eax, strict dword 0x6f1154 ; VA=006EE150
c3_at 0xd136, 5, call near 0x6ed1e0 ; VA=006EE155
c3_at 0xd13b, 5, mov dword [dword 0x904d48], eax ; VA=006EE15A
c3_at 0xd140, 5, mov eax, strict dword 0x6f117c ; VA=006EE15F
c3_at 0xd145, 5, call near 0x6ed1e0 ; VA=006EE164
c3_at 0xd14a, 5, mov dword [dword 0x904d4c], eax ; VA=006EE169
c3_at 0xd14f, 5, mov eax, strict dword 0x6f11ac ; VA=006EE16E
c3_at 0xd154, 5, call near 0x6ed1e0 ; VA=006EE173
c3_at 0xd159, 5, mov dword [dword 0x904d50], eax ; VA=006EE178
c3_at 0xd15e, 5, mov eax, strict dword 0x6f11d8 ; VA=006EE17D
c3_at 0xd163, 5, call near 0x6ed1e0 ; VA=006EE182
c3_at 0xd168, 5, mov dword [dword 0x904d54], eax ; VA=006EE187
c3_at 0xd16d, 5, mov eax, strict dword 0x6f1208 ; VA=006EE18C
c3_at 0xd172, 5, call near 0x6ed1e0 ; VA=006EE191
c3_at 0xd177, 5, mov dword [dword 0x904d58], eax ; VA=006EE196
c3_at 0xd17c, 5, mov eax, strict dword 0x6f1234 ; VA=006EE19B
c3_at 0xd181, 5, call near 0x6ed1e0 ; VA=006EE1A0
c3_at 0xd186, 5, mov dword [dword 0x904d5c], eax ; VA=006EE1A5
c3_at 0xd18b, 5, mov eax, strict dword 0x6f1270 ; VA=006EE1AA
c3_at 0xd190, 5, call near 0x6ed1e0 ; VA=006EE1AF
c3_at 0xd195, 5, mov dword [dword 0x904d60], eax ; VA=006EE1B4
c3_at 0xd19a, 5, mov eax, strict dword 0x6f12a0 ; VA=006EE1B9
c3_at 0xd19f, 5, call near 0x6ed1e0 ; VA=006EE1BE
c3_at 0xd1a4, 5, mov dword [dword 0x904d64], eax ; VA=006EE1C3
c3_at 0xd1a9, 5, mov eax, strict dword 0x6f12d0 ; VA=006EE1C8
c3_at 0xd1ae, 5, call near 0x6ed1e0 ; VA=006EE1CD
c3_at 0xd1b3, 5, mov dword [dword 0x904d68], eax ; VA=006EE1D2
c3_at 0xd1b8, 5, mov eax, strict dword 0x6f1304 ; VA=006EE1D7
c3_at 0xd1bd, 5, call near 0x6ed1e0 ; VA=006EE1DC
c3_at 0xd1c2, 5, mov dword [dword 0x904d6c], eax ; VA=006EE1E1
c3_at 0xd1c7, 5, mov eax, strict dword 0x6f1338 ; VA=006EE1E6
c3_at 0xd1cc, 5, call near 0x6ed1e0 ; VA=006EE1EB
c3_at 0xd1d1, 5, mov dword [dword 0x904d70], eax ; VA=006EE1F0
c3_at 0xd1d6, 5, mov eax, strict dword 0x6f1358 ; VA=006EE1F5
c3_at 0xd1db, 5, call near 0x6ed1e0 ; VA=006EE1FA
c3_at 0xd1e0, 5, mov dword [dword 0x904d74], eax ; VA=006EE1FF
c3_at 0xd1e5, 5, mov eax, strict dword 0x6f1388 ; VA=006EE204
c3_at 0xd1ea, 5, call near 0x6ed1e0 ; VA=006EE209
c3_at 0xd1ef, 5, mov dword [dword 0x904d78], eax ; VA=006EE20E
c3_at 0xd1f4, 5, mov eax, strict dword 0x6f13c0 ; VA=006EE213
c3_at 0xd1f9, 5, call near 0x6ed1e0 ; VA=006EE218
c3_at 0xd1fe, 5, mov dword [dword 0x904d7c], eax ; VA=006EE21D
c3_at 0xd203, 5, mov eax, strict dword 0x6f13f4 ; VA=006EE222
c3_at 0xd208, 5, call near 0x6ed1e0 ; VA=006EE227
c3_at 0xd20d, 5, mov dword [dword 0x904d80], eax ; VA=006EE22C
c3_at 0xd212, 5, mov eax, strict dword 0x6f1420 ; VA=006EE231
c3_at 0xd217, 5, call near 0x6ed1e0 ; VA=006EE236
c3_at 0xd21c, 5, mov dword [dword 0x904d84], eax ; VA=006EE23B
c3_at 0xd221, 5, mov eax, strict dword 0x6f1440 ; VA=006EE240
c3_at 0xd226, 5, call near 0x6ed1e0 ; VA=006EE245
c3_at 0xd22b, 5, mov dword [dword 0x904d88], eax ; VA=006EE24A
c3_at 0xd230, 5, mov eax, strict dword 0x6f1468 ; VA=006EE24F
c3_at 0xd235, 5, call near 0x6ed1e0 ; VA=006EE254
c3_at 0xd23a, 5, mov dword [dword 0x904d8c], eax ; VA=006EE259
c3_at 0xd23f, 5, mov eax, strict dword 0x6f1488 ; VA=006EE25E
c3_at 0xd244, 5, call near 0x6ed1e0 ; VA=006EE263
c3_at 0xd249, 5, mov dword [dword 0x904d90], eax ; VA=006EE268
c3_at 0xd24e, 5, mov eax, strict dword 0x6f14b4 ; VA=006EE26D
c3_at 0xd253, 5, call near 0x6ed1e0 ; VA=006EE272
c3_at 0xd258, 5, mov dword [dword 0x904d94], eax ; VA=006EE277
c3_at 0xd25d, 5, mov eax, strict dword 0x6f14dc ; VA=006EE27C
c3_at 0xd262, 5, call near 0x6ed1e0 ; VA=006EE281
c3_at 0xd267, 5, mov dword [dword 0x904d98], eax ; VA=006EE286
c3_at 0xd26c, 5, mov eax, strict dword 0x6f1504 ; VA=006EE28B
c3_at 0xd271, 5, call near 0x6ed1e0 ; VA=006EE290
c3_at 0xd276, 5, mov dword [dword 0x904d9c], eax ; VA=006EE295
c3_at 0xd27b, 5, mov eax, strict dword 0x6f1528 ; VA=006EE29A
c3_at 0xd280, 5, call near 0x6ed1e0 ; VA=006EE29F
c3_at 0xd285, 5, mov dword [dword 0x904da0], eax ; VA=006EE2A4
c3_at 0xd28a, 5, mov eax, strict dword 0x6f154c ; VA=006EE2A9
c3_at 0xd28f, 5, call near 0x6ed1e0 ; VA=006EE2AE
c3_at 0xd294, 5, mov dword [dword 0x904da4], eax ; VA=006EE2B3
c3_at 0xd299, 5, mov eax, strict dword 0x6f1570 ; VA=006EE2B8
c3_at 0xd29e, 5, call near 0x6ed1e0 ; VA=006EE2BD
c3_at 0xd2a3, 5, mov dword [dword 0x904da8], eax ; VA=006EE2C2
c3_at 0xd2a8, 5, mov eax, strict dword 0x6f159c ; VA=006EE2C7
c3_at 0xd2ad, 5, call near 0x6ed1e0 ; VA=006EE2CC
c3_at 0xd2b2, 5, mov dword [dword 0x904dac], eax ; VA=006EE2D1
c3_at 0xd2b7, 5, mov eax, strict dword 0x6f15c4 ; VA=006EE2D6
c3_at 0xd2bc, 5, call near 0x6ed1e0 ; VA=006EE2DB
c3_at 0xd2c1, 5, mov dword [dword 0x904db0], eax ; VA=006EE2E0
c3_at 0xd2c6, 5, mov eax, strict dword 0x6f15e4 ; VA=006EE2E5
c3_at 0xd2cb, 5, call near 0x6ed1e0 ; VA=006EE2EA
c3_at 0xd2d0, 5, mov dword [dword 0x904db4], eax ; VA=006EE2EF
c3_at 0xd2d5, 5, mov eax, strict dword 0x6f1608 ; VA=006EE2F4
c3_at 0xd2da, 5, call near 0x6ed1e0 ; VA=006EE2F9
c3_at 0xd2df, 5, mov dword [dword 0x904db8], eax ; VA=006EE2FE
c3_at 0xd2e4, 5, mov eax, strict dword 0x6f162c ; VA=006EE303
c3_at 0xd2e9, 5, call near 0x6ed1e0 ; VA=006EE308
c3_at 0xd2ee, 5, mov dword [dword 0x904dbc], eax ; VA=006EE30D
c3_at 0xd2f3, 5, mov eax, strict dword 0x6f1654 ; VA=006EE312
c3_at 0xd2f8, 5, call near 0x6ed1e0 ; VA=006EE317
c3_at 0xd2fd, 5, mov dword [dword 0x904dc0], eax ; VA=006EE31C
c3_at 0xd302, 5, mov eax, strict dword 0x6f167c ; VA=006EE321
c3_at 0xd307, 5, call near 0x6ed1e0 ; VA=006EE326
c3_at 0xd30c, 5, mov dword [dword 0x904dc4], eax ; VA=006EE32B
c3_at 0xd311, 5, mov eax, strict dword 0x6f169c ; VA=006EE330
c3_at 0xd316, 5, call near 0x6ed1e0 ; VA=006EE335
c3_at 0xd31b, 5, mov dword [dword 0x904dc8], eax ; VA=006EE33A
c3_at 0xd320, 5, mov eax, strict dword 0x6f16bc ; VA=006EE33F
c3_at 0xd325, 5, call near 0x6ed1e0 ; VA=006EE344
c3_at 0xd32a, 5, mov dword [dword 0x904dcc], eax ; VA=006EE349
c3_at 0xd32f, 5, mov eax, strict dword 0x6f16dc ; VA=006EE34E
c3_at 0xd334, 5, call near 0x6ed1e0 ; VA=006EE353
c3_at 0xd339, 5, mov dword [dword 0x904dd0], eax ; VA=006EE358
c3_at 0xd33e, 5, mov eax, strict dword 0x6f1700 ; VA=006EE35D
c3_at 0xd343, 5, call near 0x6ed1e0 ; VA=006EE362
c3_at 0xd348, 5, mov dword [dword 0x904dd4], eax ; VA=006EE367
c3_at 0xd34d, 5, mov eax, strict dword 0x6f1728 ; VA=006EE36C
c3_at 0xd352, 5, call near 0x6ed1e0 ; VA=006EE371
c3_at 0xd357, 5, mov dword [dword 0x904dd8], eax ; VA=006EE376
c3_at 0xd35c, 5, mov eax, strict dword 0x6f174c ; VA=006EE37B
c3_at 0xd361, 5, call near 0x6ed1e0 ; VA=006EE380
c3_at 0xd366, 5, mov dword [dword 0x904ddc], eax ; VA=006EE385
c3_at 0xd36b, 5, mov eax, strict dword 0x6f1774 ; VA=006EE38A
c3_at 0xd370, 5, call near 0x6ed1e0 ; VA=006EE38F
c3_at 0xd375, 5, mov dword [dword 0x904de0], eax ; VA=006EE394
c3_at 0xd37a, 5, mov eax, strict dword 0x6f1798 ; VA=006EE399
c3_at 0xd37f, 5, call near 0x6ed1e0 ; VA=006EE39E
c3_at 0xd384, 5, mov dword [dword 0x904de4], eax ; VA=006EE3A3
c3_at 0xd389, 5, mov eax, strict dword 0x6f17bc ; VA=006EE3A8
c3_at 0xd38e, 5, call near 0x6ed1e0 ; VA=006EE3AD
c3_at 0xd393, 5, mov dword [dword 0x904de8], eax ; VA=006EE3B2
c3_at 0xd398, 5, mov eax, strict dword 0x6f17e0 ; VA=006EE3B7
c3_at 0xd39d, 5, call near 0x6ed1e0 ; VA=006EE3BC
c3_at 0xd3a2, 5, mov dword [dword 0x904dec], eax ; VA=006EE3C1
c3_at 0xd3a7, 5, mov eax, strict dword 0x6f1804 ; VA=006EE3C6
c3_at 0xd3ac, 5, call near 0x6ed1e0 ; VA=006EE3CB
c3_at 0xd3b1, 5, mov dword [dword 0x904df0], eax ; VA=006EE3D0
c3_at 0xd3b6, 5, mov eax, strict dword 0x6f1838 ; VA=006EE3D5
c3_at 0xd3bb, 5, call near 0x6ed1e0 ; VA=006EE3DA
c3_at 0xd3c0, 5, mov dword [dword 0x904df4], eax ; VA=006EE3DF
c3_at 0xd3c5, 5, mov eax, strict dword 0x6f186c ; VA=006EE3E4
c3_at 0xd3ca, 5, call near 0x6ed1e0 ; VA=006EE3E9
c3_at 0xd3cf, 5, mov dword [dword 0x904df8], eax ; VA=006EE3EE
c3_at 0xd3d4, 5, mov eax, strict dword 0x6f18a0 ; VA=006EE3F3
c3_at 0xd3d9, 5, call near 0x6ed1e0 ; VA=006EE3F8
c3_at 0xd3de, 5, mov dword [dword 0x904dfc], eax ; VA=006EE3FD
c3_at 0xd3e3, 5, mov eax, strict dword 0x6f18dc ; VA=006EE402
c3_at 0xd3e8, 5, call near 0x6ed1e0 ; VA=006EE407
c3_at 0xd3ed, 5, mov dword [dword 0x904e00], eax ; VA=006EE40C
c3_at 0xd3f2, 5, mov eax, strict dword 0x6f1910 ; VA=006EE411
c3_at 0xd3f7, 5, call near 0x6ed1e0 ; VA=006EE416
c3_at 0xd3fc, 5, mov dword [dword 0x904e04], eax ; VA=006EE41B
c3_at 0xd401, 5, mov eax, strict dword 0x6f1948 ; VA=006EE420
c3_at 0xd406, 5, call near 0x6ed1e0 ; VA=006EE425
c3_at 0xd40b, 5, mov dword [dword 0x904e08], eax ; VA=006EE42A
c3_at 0xd410, 5, mov eax, strict dword 0x6f1984 ; VA=006EE42F
c3_at 0xd415, 5, call near 0x6ed1e0 ; VA=006EE434
c3_at 0xd41a, 5, mov dword [dword 0x904e0c], eax ; VA=006EE439
c3_at 0xd41f, 5, mov eax, strict dword 0x6f19a8 ; VA=006EE43E
c3_at 0xd424, 5, call near 0x6ed1e0 ; VA=006EE443
c3_at 0xd429, 5, mov dword [dword 0x904e10], eax ; VA=006EE448
c3_at 0xd42e, 5, mov eax, strict dword 0x6f19c8 ; VA=006EE44D
c3_at 0xd433, 5, call near 0x6ed1e0 ; VA=006EE452
c3_at 0xd438, 5, mov dword [dword 0x904e14], eax ; VA=006EE457
c3_at 0xd43d, 5, mov eax, strict dword 0x6f19e4 ; VA=006EE45C
c3_at 0xd442, 5, call near 0x6ed1e0 ; VA=006EE461
c3_at 0xd447, 5, mov dword [dword 0x904e18], eax ; VA=006EE466
c3_at 0xd44c, 5, mov eax, strict dword 0x6f1a00 ; VA=006EE46B
c3_at 0xd451, 5, call near 0x6ed1e0 ; VA=006EE470
c3_at 0xd456, 5, mov dword [dword 0x904e1c], eax ; VA=006EE475
c3_at 0xd45b, 5, mov eax, strict dword 0x6f1a24 ; VA=006EE47A
c3_at 0xd460, 5, call near 0x6ed1e0 ; VA=006EE47F
c3_at 0xd465, 5, mov dword [dword 0x904e20], eax ; VA=006EE484
c3_at 0xd46a, 5, mov eax, strict dword 0x6f1a48 ; VA=006EE489
c3_at 0xd46f, 5, call near 0x6ed1e0 ; VA=006EE48E
c3_at 0xd474, 5, mov dword [dword 0x904e24], eax ; VA=006EE493
c3_at 0xd479, 5, mov eax, strict dword 0x6f1a70 ; VA=006EE498
c3_at 0xd47e, 5, call near 0x6ed1e0 ; VA=006EE49D
c3_at 0xd483, 5, mov dword [dword 0x904e28], eax ; VA=006EE4A2
c3_at 0xd488, 5, mov eax, strict dword 0x6f1a90 ; VA=006EE4A7
c3_at 0xd48d, 5, call near 0x6ed1e0 ; VA=006EE4AC
c3_at 0xd492, 5, mov dword [dword 0x904e2c], eax ; VA=006EE4B1
c3_at 0xd497, 5, mov eax, strict dword 0x6f1ab0 ; VA=006EE4B6
c3_at 0xd49c, 5, call near 0x6ed1e0 ; VA=006EE4BB
c3_at 0xd4a1, 5, mov dword [dword 0x904e30], eax ; VA=006EE4C0
c3_at 0xd4a6, 5, mov eax, strict dword 0x6f1ad4 ; VA=006EE4C5
c3_at 0xd4ab, 5, call near 0x6ed1e0 ; VA=006EE4CA
c3_at 0xd4b0, 5, mov dword [dword 0x904e34], eax ; VA=006EE4CF
c3_at 0xd4b5, 5, mov eax, strict dword 0x6f1afc ; VA=006EE4D4
c3_at 0xd4ba, 5, call near 0x6ed1e0 ; VA=006EE4D9
c3_at 0xd4bf, 5, mov dword [dword 0x904e38], eax ; VA=006EE4DE
c3_at 0xd4c4, 5, mov eax, strict dword 0x6f1b20 ; VA=006EE4E3
c3_at 0xd4c9, 5, call near 0x6ed1e0 ; VA=006EE4E8
c3_at 0xd4ce, 5, mov dword [dword 0x904e3c], eax ; VA=006EE4ED
c3_at 0xd4d3, 5, mov eax, strict dword 0x6f1b44 ; VA=006EE4F2
c3_at 0xd4d8, 5, call near 0x6ed1e0 ; VA=006EE4F7
c3_at 0xd4dd, 5, mov dword [dword 0x904e40], eax ; VA=006EE4FC
c3_at 0xd4e2, 5, mov eax, strict dword 0x6f1b68 ; VA=006EE501
c3_at 0xd4e7, 5, call near 0x6ed1e0 ; VA=006EE506
c3_at 0xd4ec, 5, mov dword [dword 0x904e44], eax ; VA=006EE50B
c3_at 0xd4f1, 5, mov eax, strict dword 0x6f1b8c ; VA=006EE510
c3_at 0xd4f6, 5, call near 0x6ed1e0 ; VA=006EE515
c3_at 0xd4fb, 5, mov dword [dword 0x904e48], eax ; VA=006EE51A
c3_at 0xd500, 5, mov eax, strict dword 0x6f1bb0 ; VA=006EE51F
c3_at 0xd505, 5, call near 0x6ed1e0 ; VA=006EE524
c3_at 0xd50a, 5, mov dword [dword 0x904e4c], eax ; VA=006EE529
c3_at 0xd50f, 5, mov eax, strict dword 0x6f1bd4 ; VA=006EE52E
c3_at 0xd514, 5, call near 0x6ed1e0 ; VA=006EE533
c3_at 0xd519, 5, mov dword [dword 0x904e50], eax ; VA=006EE538
c3_at 0xd51e, 5, mov eax, strict dword 0x6f1bf8 ; VA=006EE53D
c3_at 0xd523, 5, call near 0x6ed1e0 ; VA=006EE542
c3_at 0xd528, 5, mov dword [dword 0x904e54], eax ; VA=006EE547
c3_at 0xd52d, 5, mov eax, strict dword 0x6f1c1c ; VA=006EE54C
c3_at 0xd532, 5, call near 0x6ed1e0 ; VA=006EE551
c3_at 0xd537, 5, mov dword [dword 0x904e58], eax ; VA=006EE556
c3_at 0xd53c, 5, mov eax, strict dword 0x6f1c44 ; VA=006EE55B
c3_at 0xd541, 5, call near 0x6ed1e0 ; VA=006EE560
c3_at 0xd546, 5, mov dword [dword 0x904e5c], eax ; VA=006EE565
c3_at 0xd54b, 5, mov eax, strict dword 0x6f1c6c ; VA=006EE56A
c3_at 0xd550, 5, call near 0x6ed1e0 ; VA=006EE56F
c3_at 0xd555, 5, mov dword [dword 0x904e60], eax ; VA=006EE574
c3_at 0xd55a, 5, mov eax, strict dword 0x6f1c8c ; VA=006EE579
c3_at 0xd55f, 5, call near 0x6ed1e0 ; VA=006EE57E
c3_at 0xd564, 5, mov dword [dword 0x904e64], eax ; VA=006EE583
c3_at 0xd569, 5, mov eax, strict dword 0x6f1cb0 ; VA=006EE588
c3_at 0xd56e, 5, call near 0x6ed1e0 ; VA=006EE58D
c3_at 0xd573, 5, mov dword [dword 0x904e68], eax ; VA=006EE592
c3_at 0xd578, 5, mov eax, strict dword 0x6f1cd0 ; VA=006EE597
c3_at 0xd57d, 5, call near 0x6ed1e0 ; VA=006EE59C
c3_at 0xd582, 5, mov dword [dword 0x904e6c], eax ; VA=006EE5A1
c3_at 0xd587, 5, mov eax, strict dword 0x6f1cf0 ; VA=006EE5A6
c3_at 0xd58c, 5, call near 0x6ed1e0 ; VA=006EE5AB
c3_at 0xd591, 5, mov dword [dword 0x904e70], eax ; VA=006EE5B0
c3_at 0xd596, 5, mov eax, strict dword 0x6f1d10 ; VA=006EE5B5
c3_at 0xd59b, 5, call near 0x6ed1e0 ; VA=006EE5BA
c3_at 0xd5a0, 5, mov dword [dword 0x904e74], eax ; VA=006EE5BF
c3_at 0xd5a5, 5, mov eax, strict dword 0x6f1d44 ; VA=006EE5C4
c3_at 0xd5aa, 5, call near 0x6ed1e0 ; VA=006EE5C9
c3_at 0xd5af, 5, mov dword [dword 0x904e78], eax ; VA=006EE5CE
c3_at 0xd5b4, 5, mov eax, strict dword 0x6f1d74 ; VA=006EE5D3
c3_at 0xd5b9, 5, call near 0x6ed1e0 ; VA=006EE5D8
c3_at 0xd5be, 5, mov dword [dword 0x904e7c], eax ; VA=006EE5DD
c3_at 0xd5c3, 5, mov eax, strict dword 0x6f1da8 ; VA=006EE5E2
c3_at 0xd5c8, 5, call near 0x6ed1e0 ; VA=006EE5E7
c3_at 0xd5cd, 5, mov dword [dword 0x904e80], eax ; VA=006EE5EC
c3_at 0xd5d2, 5, mov eax, strict dword 0x6f1ddc ; VA=006EE5F1
c3_at 0xd5d7, 5, call near 0x6ed1e0 ; VA=006EE5F6
c3_at 0xd5dc, 5, mov dword [dword 0x904e84], eax ; VA=006EE5FB
c3_at 0xd5e1, 5, mov eax, strict dword 0x6f1e10 ; VA=006EE600
c3_at 0xd5e6, 5, call near 0x6ed1e0 ; VA=006EE605
c3_at 0xd5eb, 5, mov dword [dword 0x904e88], eax ; VA=006EE60A
c3_at 0xd5f0, 5, mov eax, strict dword 0x6f1e44 ; VA=006EE60F
c3_at 0xd5f5, 5, call near 0x6ed1e0 ; VA=006EE614
c3_at 0xd5fa, 5, mov dword [dword 0x904e8c], eax ; VA=006EE619
c3_at 0xd5ff, 5, mov eax, strict dword 0x6f1e64 ; VA=006EE61E
c3_at 0xd604, 5, call near 0x6ed1e0 ; VA=006EE623
c3_at 0xd609, 5, mov dword [dword 0x904e90], eax ; VA=006EE628
c3_at 0xd60e, 5, mov eax, strict dword 0x6f1e88 ; VA=006EE62D
c3_at 0xd613, 5, call near 0x6ed1e0 ; VA=006EE632
c3_at 0xd618, 5, mov dword [dword 0x904e94], eax ; VA=006EE637
c3_at 0xd61d, 5, mov eax, strict dword 0x6f1eac ; VA=006EE63C
c3_at 0xd622, 5, call near 0x6ed1e0 ; VA=006EE641
c3_at 0xd627, 5, mov dword [dword 0x904e98], eax ; VA=006EE646
c3_at 0xd62c, 5, mov eax, strict dword 0x6f1ec8 ; VA=006EE64B
c3_at 0xd631, 5, call near 0x6ed1e0 ; VA=006EE650
c3_at 0xd636, 5, mov dword [dword 0x904e9c], eax ; VA=006EE655
c3_at 0xd63b, 5, mov eax, strict dword 0x6f1ee8 ; VA=006EE65A
c3_at 0xd640, 5, call near 0x6ed1e0 ; VA=006EE65F
c3_at 0xd645, 5, mov dword [dword 0x904ea0], eax ; VA=006EE664
c3_at 0xd64a, 5, mov eax, strict dword 0x6f1f08 ; VA=006EE669
c3_at 0xd64f, 5, call near 0x6ed1e0 ; VA=006EE66E
c3_at 0xd654, 5, mov dword [dword 0x904ea4], eax ; VA=006EE673
c3_at 0xd659, 5, mov eax, strict dword 0x6f1f28 ; VA=006EE678
c3_at 0xd65e, 5, call near 0x6ed1e0 ; VA=006EE67D
c3_at 0xd663, 5, mov dword [dword 0x904ea8], eax ; VA=006EE682
c3_at 0xd668, 5, mov eax, strict dword 0x6f1f48 ; VA=006EE687
c3_at 0xd66d, 5, call near 0x6ed1e0 ; VA=006EE68C
c3_at 0xd672, 5, mov dword [dword 0x904eac], eax ; VA=006EE691
c3_at 0xd677, 5, mov eax, strict dword 0x6f1f68 ; VA=006EE696
c3_at 0xd67c, 5, call near 0x6ed1e0 ; VA=006EE69B
c3_at 0xd681, 5, mov dword [dword 0x904eb0], eax ; VA=006EE6A0
c3_at 0xd686, 5, mov eax, strict dword 0x6f1f8c ; VA=006EE6A5
c3_at 0xd68b, 5, call near 0x6ed1e0 ; VA=006EE6AA
c3_at 0xd690, 5, mov dword [dword 0x904eb4], eax ; VA=006EE6AF
c3_at 0xd695, 5, mov eax, strict dword 0x6f1fac ; VA=006EE6B4
c3_at 0xd69a, 5, call near 0x6ed1e0 ; VA=006EE6B9
c3_at 0xd69f, 5, mov dword [dword 0x904eb8], eax ; VA=006EE6BE
c3_at 0xd6a4, 5, mov eax, strict dword 0x6f1fd0 ; VA=006EE6C3
c3_at 0xd6a9, 5, call near 0x6ed1e0 ; VA=006EE6C8
c3_at 0xd6ae, 5, mov dword [dword 0x904ebc], eax ; VA=006EE6CD
c3_at 0xd6b3, 5, mov eax, strict dword 0x6f1fec ; VA=006EE6D2
c3_at 0xd6b8, 5, call near 0x6ed1e0 ; VA=006EE6D7
c3_at 0xd6bd, 5, mov dword [dword 0x904ec0], eax ; VA=006EE6DC
c3_at 0xd6c2, 5, mov eax, strict dword 0x6f2014 ; VA=006EE6E1
c3_at 0xd6c7, 5, call near 0x6ed1e0 ; VA=006EE6E6
c3_at 0xd6cc, 5, mov dword [dword 0x904ec4], eax ; VA=006EE6EB
c3_at 0xd6d1, 5, mov eax, strict dword 0x6f2044 ; VA=006EE6F0
c3_at 0xd6d6, 5, call near 0x6ed1e0 ; VA=006EE6F5
c3_at 0xd6db, 5, mov dword [dword 0x904ec8], eax ; VA=006EE6FA
c3_at 0xd6e0, 5, mov eax, strict dword 0x6f2068 ; VA=006EE6FF
c3_at 0xd6e5, 5, call near 0x6ed1e0 ; VA=006EE704
c3_at 0xd6ea, 5, mov dword [dword 0x904ecc], eax ; VA=006EE709
c3_at 0xd6ef, 5, mov eax, strict dword 0x6f2094 ; VA=006EE70E
c3_at 0xd6f4, 5, call near 0x6ed1e0 ; VA=006EE713
c3_at 0xd6f9, 5, mov dword [dword 0x904ed0], eax ; VA=006EE718
c3_at 0xd6fe, 5, mov eax, strict dword 0x6f20b0 ; VA=006EE71D
c3_at 0xd703, 5, call near 0x6ed1e0 ; VA=006EE722
c3_at 0xd708, 5, mov dword [dword 0x904ed4], eax ; VA=006EE727
c3_at 0xd70d, 5, mov eax, strict dword 0x6f20dc ; VA=006EE72C
c3_at 0xd712, 5, call near 0x6ed1e0 ; VA=006EE731
c3_at 0xd717, 5, mov dword [dword 0x904ed8], eax ; VA=006EE736
c3_at 0xd71c, 5, mov eax, strict dword 0x6f20f8 ; VA=006EE73B
c3_at 0xd721, 5, call near 0x6ed1e0 ; VA=006EE740
c3_at 0xd726, 5, mov dword [dword 0x904edc], eax ; VA=006EE745
c3_at 0xd72b, 5, mov eax, strict dword 0x6f2118 ; VA=006EE74A
c3_at 0xd730, 5, call near 0x6ed1e0 ; VA=006EE74F
c3_at 0xd735, 5, mov dword [dword 0x904ee0], eax ; VA=006EE754
c3_at 0xd73a, 5, mov eax, strict dword 0x6f213c ; VA=006EE759
c3_at 0xd73f, 5, call near 0x6ed1e0 ; VA=006EE75E
c3_at 0xd744, 5, mov dword [dword 0x904ee4], eax ; VA=006EE763
c3_at 0xd749, 5, mov eax, strict dword 0x6f2164 ; VA=006EE768
c3_at 0xd74e, 5, call near 0x6ed1e0 ; VA=006EE76D
c3_at 0xd753, 5, mov dword [dword 0x904ee8], eax ; VA=006EE772
c3_at 0xd758, 5, mov eax, strict dword 0x6f2188 ; VA=006EE777
c3_at 0xd75d, 5, call near 0x6ed1e0 ; VA=006EE77C
c3_at 0xd762, 5, mov dword [dword 0x904eec], eax ; VA=006EE781
c3_at 0xd767, 5, mov eax, strict dword 0x6f21ac ; VA=006EE786
c3_at 0xd76c, 5, call near 0x6ed1e0 ; VA=006EE78B
c3_at 0xd771, 5, mov dword [dword 0x904ef0], eax ; VA=006EE790
c3_at 0xd776, 5, mov eax, strict dword 0x6f21d8 ; VA=006EE795
c3_at 0xd77b, 5, call near 0x6ed1e0 ; VA=006EE79A
c3_at 0xd780, 5, mov dword [dword 0x904ef4], eax ; VA=006EE79F
c3_at 0xd785, 5, mov eax, strict dword 0x6f21f8 ; VA=006EE7A4
c3_at 0xd78a, 5, call near 0x6ed1e0 ; VA=006EE7A9
c3_at 0xd78f, 5, mov dword [dword 0x904ef8], eax ; VA=006EE7AE
c3_at 0xd794, 5, mov eax, strict dword 0x6f2220 ; VA=006EE7B3
c3_at 0xd799, 5, call near 0x6ed1e0 ; VA=006EE7B8
c3_at 0xd79e, 5, mov dword [dword 0x904efc], eax ; VA=006EE7BD
c3_at 0xd7a3, 5, mov eax, strict dword 0x6f2244 ; VA=006EE7C2
c3_at 0xd7a8, 5, call near 0x6ed1e0 ; VA=006EE7C7
c3_at 0xd7ad, 5, mov dword [dword 0x904f00], eax ; VA=006EE7CC
c3_at 0xd7b2, 5, mov eax, strict dword 0x6f2258 ; VA=006EE7D1
c3_at 0xd7b7, 5, call near 0x6ed1e0 ; VA=006EE7D6
c3_at 0xd7bc, 5, mov dword [dword 0x904f04], eax ; VA=006EE7DB
c3_at 0xd7c1, 5, mov eax, strict dword 0x6f2270 ; VA=006EE7E0
c3_at 0xd7c6, 5, call near 0x6ed1e0 ; VA=006EE7E5
c3_at 0xd7cb, 5, mov dword [dword 0x904f08], eax ; VA=006EE7EA
c3_at 0xd7d0, 5, mov eax, strict dword 0x6f2290 ; VA=006EE7EF
c3_at 0xd7d5, 5, call near 0x6ed1e0 ; VA=006EE7F4
c3_at 0xd7da, 5, mov dword [dword 0x904f0c], eax ; VA=006EE7F9
c3_at 0xd7df, 5, mov eax, strict dword 0x6f22a8 ; VA=006EE7FE
c3_at 0xd7e4, 5, call near 0x6ed1e0 ; VA=006EE803
c3_at 0xd7e9, 5, mov dword [dword 0x904f10], eax ; VA=006EE808
c3_at 0xd7ee, 5, mov eax, strict dword 0x6f22bc ; VA=006EE80D
c3_at 0xd7f3, 5, call near 0x6ed1e0 ; VA=006EE812
c3_at 0xd7f8, 5, mov dword [dword 0x904f14], eax ; VA=006EE817
c3_at 0xd7fd, 5, mov eax, strict dword 0x6f22d0 ; VA=006EE81C
c3_at 0xd802, 5, call near 0x6ed1e0 ; VA=006EE821
c3_at 0xd807, 5, mov dword [dword 0x904f18], eax ; VA=006EE826
c3_at 0xd80c, 5, mov eax, strict dword 0x6f22ec ; VA=006EE82B
c3_at 0xd811, 5, call near 0x6ed1e0 ; VA=006EE830
c3_at 0xd816, 5, mov dword [dword 0x904f1c], eax ; VA=006EE835
c3_at 0xd81b, 5, mov eax, strict dword 0x6f2300 ; VA=006EE83A
c3_at 0xd820, 5, call near 0x6ed1e0 ; VA=006EE83F
c3_at 0xd825, 5, mov dword [dword 0x904f20], eax ; VA=006EE844
c3_at 0xd82a, 5, mov eax, strict dword 0x6f2318 ; VA=006EE849
c3_at 0xd82f, 5, call near 0x6ed1e0 ; VA=006EE84E
c3_at 0xd834, 5, mov dword [dword 0x904f24], eax ; VA=006EE853
c3_at 0xd839, 5, mov eax, strict dword 0x6f2330 ; VA=006EE858
c3_at 0xd83e, 5, call near 0x6ed1e0 ; VA=006EE85D
c3_at 0xd843, 5, mov dword [dword 0x904f28], eax ; VA=006EE862
c3_at 0xd848, 5, mov eax, strict dword 0x6f2348 ; VA=006EE867
c3_at 0xd84d, 5, call near 0x6ed1e0 ; VA=006EE86C
c3_at 0xd852, 5, mov dword [dword 0x904f2c], eax ; VA=006EE871
c3_at 0xd857, 5, mov eax, strict dword 0x6f2368 ; VA=006EE876
c3_at 0xd85c, 5, call near 0x6ed1e0 ; VA=006EE87B
c3_at 0xd861, 5, mov dword [dword 0x904f30], eax ; VA=006EE880
c3_at 0xd866, 5, mov eax, strict dword 0x6f2388 ; VA=006EE885
c3_at 0xd86b, 5, call near 0x6ed1e0 ; VA=006EE88A
c3_at 0xd870, 5, mov dword [dword 0x904f34], eax ; VA=006EE88F
c3_at 0xd875, 5, mov eax, strict dword 0x6f23a8 ; VA=006EE894
c3_at 0xd87a, 5, call near 0x6ed1e0 ; VA=006EE899
c3_at 0xd87f, 5, mov dword [dword 0x904f38], eax ; VA=006EE89E
c3_at 0xd884, 5, mov eax, strict dword 0x6f23c4 ; VA=006EE8A3
c3_at 0xd889, 5, call near 0x6ed1e0 ; VA=006EE8A8
c3_at 0xd88e, 5, mov dword [dword 0x904f3c], eax ; VA=006EE8AD
c3_at 0xd893, 5, mov eax, strict dword 0x6f23dc ; VA=006EE8B2
c3_at 0xd898, 5, call near 0x6ed1e0 ; VA=006EE8B7
c3_at 0xd89d, 5, mov dword [dword 0x904f40], eax ; VA=006EE8BC
c3_at 0xd8a2, 5, mov eax, strict dword 0x6f2400 ; VA=006EE8C1
c3_at 0xd8a7, 5, call near 0x6ed1e0 ; VA=006EE8C6
c3_at 0xd8ac, 5, mov dword [dword 0x904f44], eax ; VA=006EE8CB
c3_at 0xd8b1, 5, mov eax, strict dword 0x6f2420 ; VA=006EE8D0
c3_at 0xd8b6, 5, call near 0x6ed1e0 ; VA=006EE8D5
c3_at 0xd8bb, 5, mov dword [dword 0x904f48], eax ; VA=006EE8DA
c3_at 0xd8c0, 5, mov eax, strict dword 0x6f2444 ; VA=006EE8DF
c3_at 0xd8c5, 5, call near 0x6ed1e0 ; VA=006EE8E4
c3_at 0xd8ca, 5, mov dword [dword 0x904f4c], eax ; VA=006EE8E9
c3_at 0xd8cf, 5, mov eax, strict dword 0x6f2464 ; VA=006EE8EE
c3_at 0xd8d4, 5, call near 0x6ed1e0 ; VA=006EE8F3
c3_at 0xd8d9, 5, mov dword [dword 0x904f50], eax ; VA=006EE8F8
c3_at 0xd8de, 5, mov eax, strict dword 0x6f247c ; VA=006EE8FD
c3_at 0xd8e3, 5, call near 0x6ed1e0 ; VA=006EE902
c3_at 0xd8e8, 5, mov dword [dword 0x904f54], eax ; VA=006EE907
c3_at 0xd8ed, 5, mov eax, strict dword 0x6f2494 ; VA=006EE90C
c3_at 0xd8f2, 5, call near 0x6ed1e0 ; VA=006EE911
c3_at 0xd8f7, 5, mov dword [dword 0x904f58], eax ; VA=006EE916
c3_at 0xd8fc, 5, mov eax, strict dword 0x6f24ac ; VA=006EE91B
c3_at 0xd901, 5, call near 0x6ed1e0 ; VA=006EE920
c3_at 0xd906, 5, mov dword [dword 0x904f5c], eax ; VA=006EE925
c3_at 0xd90b, 5, mov eax, strict dword 0x6f24c4 ; VA=006EE92A
c3_at 0xd910, 5, call near 0x6ed1e0 ; VA=006EE92F
c3_at 0xd915, 5, mov dword [dword 0x904f60], eax ; VA=006EE934
c3_at 0xd91a, 5, mov eax, strict dword 0x6f24f0 ; VA=006EE939
c3_at 0xd91f, 5, call near 0x6ed1e0 ; VA=006EE93E
c3_at 0xd924, 5, mov dword [dword 0x904f64], eax ; VA=006EE943
c3_at 0xd929, 5, mov eax, strict dword 0x6f2520 ; VA=006EE948
c3_at 0xd92e, 5, call near 0x6ed1e0 ; VA=006EE94D
c3_at 0xd933, 5, mov dword [dword 0x904f68], eax ; VA=006EE952
c3_at 0xd938, 5, mov eax, strict dword 0x6f2540 ; VA=006EE957
c3_at 0xd93d, 5, call near 0x6ed1e0 ; VA=006EE95C
c3_at 0xd942, 5, mov dword [dword 0x904f6c], eax ; VA=006EE961
c3_at 0xd947, 5, mov eax, strict dword 0x6f255c ; VA=006EE966
c3_at 0xd94c, 5, call near 0x6ed1e0 ; VA=006EE96B
c3_at 0xd951, 5, mov dword [dword 0x904f70], eax ; VA=006EE970
c3_at 0xd956, 5, mov eax, strict dword 0x6f2580 ; VA=006EE975
c3_at 0xd95b, 5, call near 0x6ed1e0 ; VA=006EE97A
c3_at 0xd960, 5, mov dword [dword 0x904f74], eax ; VA=006EE97F
c3_at 0xd965, 5, mov eax, strict dword 0x6f25a0 ; VA=006EE984
c3_at 0xd96a, 5, call near 0x6ed1e0 ; VA=006EE989
c3_at 0xd96f, 5, mov dword [dword 0x904f78], eax ; VA=006EE98E
c3_at 0xd974, 5, mov eax, strict dword 0x6f25bc ; VA=006EE993
c3_at 0xd979, 5, call near 0x6ed1e0 ; VA=006EE998
c3_at 0xd97e, 5, mov dword [dword 0x904f7c], eax ; VA=006EE99D
c3_at 0xd983, 5, mov eax, strict dword 0x6f25dc ; VA=006EE9A2
c3_at 0xd988, 5, call near 0x6ed1e0 ; VA=006EE9A7
c3_at 0xd98d, 5, mov dword [dword 0x904f80], eax ; VA=006EE9AC
c3_at 0xd992, 5, mov eax, strict dword 0x6f2600 ; VA=006EE9B1
c3_at 0xd997, 5, call near 0x6ed1e0 ; VA=006EE9B6
c3_at 0xd99c, 5, mov dword [dword 0x904f84], eax ; VA=006EE9BB
c3_at 0xd9a1, 5, mov eax, strict dword 0x6f2624 ; VA=006EE9C0
c3_at 0xd9a6, 5, call near 0x6ed1e0 ; VA=006EE9C5
c3_at 0xd9ab, 5, mov dword [dword 0x904f88], eax ; VA=006EE9CA
c3_at 0xd9b0, 5, mov eax, strict dword 0x6f263c ; VA=006EE9CF
c3_at 0xd9b5, 5, call near 0x6ed1e0 ; VA=006EE9D4
c3_at 0xd9ba, 5, mov dword [dword 0x904f8c], eax ; VA=006EE9D9
c3_at 0xd9bf, 5, mov eax, strict dword 0x6f2660 ; VA=006EE9DE
c3_at 0xd9c4, 5, call near 0x6ed1e0 ; VA=006EE9E3
c3_at 0xd9c9, 5, mov dword [dword 0x904f90], eax ; VA=006EE9E8
c3_at 0xd9ce, 5, mov eax, strict dword 0x6f2684 ; VA=006EE9ED
c3_at 0xd9d3, 5, call near 0x6ed1e0 ; VA=006EE9F2
c3_at 0xd9d8, 5, mov dword [dword 0x904f94], eax ; VA=006EE9F7
c3_at 0xd9dd, 5, mov eax, strict dword 0x6f26a4 ; VA=006EE9FC
c3_at 0xd9e2, 5, call near 0x6ed1e0 ; VA=006EEA01
c3_at 0xd9e7, 5, mov dword [dword 0x904f98], eax ; VA=006EEA06
c3_at 0xd9ec, 5, mov eax, strict dword 0x6f26c8 ; VA=006EEA0B
c3_at 0xd9f1, 5, call near 0x6ed1e0 ; VA=006EEA10
c3_at 0xd9f6, 5, mov dword [dword 0x904f9c], eax ; VA=006EEA15
c3_at 0xd9fb, 5, mov eax, strict dword 0x6f26e4 ; VA=006EEA1A
c3_at 0xda00, 5, call near 0x6ed1e0 ; VA=006EEA1F
c3_at 0xda05, 5, mov dword [dword 0x904fa0], eax ; VA=006EEA24
c3_at 0xda0a, 5, mov eax, strict dword 0x6f2704 ; VA=006EEA29
c3_at 0xda0f, 5, call near 0x6ed1e0 ; VA=006EEA2E
c3_at 0xda14, 5, mov dword [dword 0x904fa4], eax ; VA=006EEA33
c3_at 0xda19, 5, mov eax, strict dword 0x6f2730 ; VA=006EEA38
c3_at 0xda1e, 5, call near 0x6ed1e0 ; VA=006EEA3D
c3_at 0xda23, 5, mov dword [dword 0x904fa8], eax ; VA=006EEA42
c3_at 0xda28, 5, mov eax, strict dword 0x6f274c ; VA=006EEA47
c3_at 0xda2d, 5, call near 0x6ed1e0 ; VA=006EEA4C
c3_at 0xda32, 5, mov dword [dword 0x904fac], eax ; VA=006EEA51
c3_at 0xda37, 5, mov eax, strict dword 0x6f2768 ; VA=006EEA56
c3_at 0xda3c, 5, call near 0x6ed1e0 ; VA=006EEA5B
c3_at 0xda41, 5, mov dword [dword 0x904fb0], eax ; VA=006EEA60
c3_at 0xda46, 5, mov eax, strict dword 0x6f2788 ; VA=006EEA65
c3_at 0xda4b, 5, call near 0x6ed1e0 ; VA=006EEA6A
c3_at 0xda50, 5, mov dword [dword 0x904fb4], eax ; VA=006EEA6F
c3_at 0xda55, 5, mov eax, strict dword 0x6f27a4 ; VA=006EEA74
c3_at 0xda5a, 5, call near 0x6ed1e0 ; VA=006EEA79
c3_at 0xda5f, 5, mov dword [dword 0x904fb8], eax ; VA=006EEA7E
c3_at 0xda64, 5, mov eax, strict dword 0x6f27c4 ; VA=006EEA83
c3_at 0xda69, 5, call near 0x6ed1e0 ; VA=006EEA88
c3_at 0xda6e, 5, mov dword [dword 0x904fbc], eax ; VA=006EEA8D
c3_at 0xda73, 5, mov eax, strict dword 0x6f27e8 ; VA=006EEA92
c3_at 0xda78, 5, call near 0x6ed1e0 ; VA=006EEA97
c3_at 0xda7d, 5, mov dword [dword 0x904fc0], eax ; VA=006EEA9C
c3_at 0xda82, 5, mov eax, strict dword 0x6f280c ; VA=006EEAA1
c3_at 0xda87, 5, call near 0x6ed1e0 ; VA=006EEAA6
c3_at 0xda8c, 5, mov dword [dword 0x904fc4], eax ; VA=006EEAAB
c3_at 0xda91, 5, mov eax, strict dword 0x6f2830 ; VA=006EEAB0
c3_at 0xda96, 5, call near 0x6ed1e0 ; VA=006EEAB5
c3_at 0xda9b, 5, mov dword [dword 0x904fc8], eax ; VA=006EEABA
c3_at 0xdaa0, 5, mov eax, strict dword 0x6f2854 ; VA=006EEABF
c3_at 0xdaa5, 5, call near 0x6ed1e0 ; VA=006EEAC4
c3_at 0xdaaa, 5, mov dword [dword 0x904fcc], eax ; VA=006EEAC9
c3_at 0xdaaf, 5, mov eax, strict dword 0x6f2880 ; VA=006EEACE
c3_at 0xdab4, 5, call near 0x6ed1e0 ; VA=006EEAD3
c3_at 0xdab9, 5, mov dword [dword 0x904fd0], eax ; VA=006EEAD8
c3_at 0xdabe, 5, mov eax, strict dword 0x6f28a0 ; VA=006EEADD
c3_at 0xdac3, 5, call near 0x6ed1e0 ; VA=006EEAE2
c3_at 0xdac8, 5, mov dword [dword 0x904fd4], eax ; VA=006EEAE7
c3_at 0xdacd, 5, mov eax, strict dword 0x6f28b8 ; VA=006EEAEC
c3_at 0xdad2, 5, call near 0x6ed1e0 ; VA=006EEAF1
c3_at 0xdad7, 5, mov dword [dword 0x904fd8], eax ; VA=006EEAF6
c3_at 0xdadc, 5, mov eax, strict dword 0x6f28d4 ; VA=006EEAFB
c3_at 0xdae1, 5, call near 0x6ed1e0 ; VA=006EEB00
c3_at 0xdae6, 5, mov dword [dword 0x904fdc], eax ; VA=006EEB05
c3_at 0xdaeb, 5, mov eax, strict dword 0x6f28f0 ; VA=006EEB0A
c3_at 0xdaf0, 5, call near 0x6ed1e0 ; VA=006EEB0F
c3_at 0xdaf5, 5, mov dword [dword 0x904fe0], eax ; VA=006EEB14
c3_at 0xdafa, 5, mov eax, strict dword 0x6f290c ; VA=006EEB19
c3_at 0xdaff, 5, call near 0x6ed1e0 ; VA=006EEB1E
c3_at 0xdb04, 5, mov dword [dword 0x904fe4], eax ; VA=006EEB23
c3_at 0xdb09, 5, mov eax, strict dword 0x6f2924 ; VA=006EEB28
c3_at 0xdb0e, 5, call near 0x6ed1e0 ; VA=006EEB2D
c3_at 0xdb13, 5, mov dword [dword 0x904fe8], eax ; VA=006EEB32
c3_at 0xdb18, 5, mov eax, strict dword 0x6f2948 ; VA=006EEB37
c3_at 0xdb1d, 5, call near 0x6ed1e0 ; VA=006EEB3C
c3_at 0xdb22, 5, mov dword [dword 0x904fec], eax ; VA=006EEB41
c3_at 0xdb27, 5, mov eax, strict dword 0x6f2970 ; VA=006EEB46
c3_at 0xdb2c, 5, call near 0x6ed1e0 ; VA=006EEB4B
c3_at 0xdb31, 5, mov dword [dword 0x904ff0], eax ; VA=006EEB50
c3_at 0xdb36, 5, mov eax, strict dword 0x6f2998 ; VA=006EEB55
c3_at 0xdb3b, 5, call near 0x6ed1e0 ; VA=006EEB5A
c3_at 0xdb40, 5, mov dword [dword 0x904ff4], eax ; VA=006EEB5F
c3_at 0xdb45, 5, mov eax, strict dword 0x6f29c0 ; VA=006EEB64
c3_at 0xdb4a, 5, call near 0x6ed1e0 ; VA=006EEB69
c3_at 0xdb4f, 5, mov dword [dword 0x904ff8], eax ; VA=006EEB6E
c3_at 0xdb54, 5, mov eax, strict dword 0x6f29dc ; VA=006EEB73
c3_at 0xdb59, 5, call near 0x6ed1e0 ; VA=006EEB78
c3_at 0xdb5e, 5, mov dword [dword 0x904ffc], eax ; VA=006EEB7D
c3_at 0xdb63, 5, mov eax, strict dword 0x6f2a00 ; VA=006EEB82
c3_at 0xdb68, 5, call near 0x6ed1e0 ; VA=006EEB87
c3_at 0xdb6d, 5, mov dword [dword 0x905000], eax ; VA=006EEB8C
c3_at 0xdb72, 5, mov eax, strict dword 0x6f2a24 ; VA=006EEB91
c3_at 0xdb77, 5, call near 0x6ed1e0 ; VA=006EEB96
c3_at 0xdb7c, 5, mov dword [dword 0x905004], eax ; VA=006EEB9B
c3_at 0xdb81, 5, mov eax, strict dword 0x6f2a4c ; VA=006EEBA0
c3_at 0xdb86, 5, call near 0x6ed1e0 ; VA=006EEBA5
c3_at 0xdb8b, 5, mov dword [dword 0x905008], eax ; VA=006EEBAA
c3_at 0xdb90, 5, mov eax, strict dword 0x6f2a78 ; VA=006EEBAF
c3_at 0xdb95, 5, call near 0x6ed1e0 ; VA=006EEBB4
c3_at 0xdb9a, 5, mov dword [dword 0x90500c], eax ; VA=006EEBB9
c3_at 0xdb9f, 5, mov eax, strict dword 0x6f2aa0 ; VA=006EEBBE
c3_at 0xdba4, 5, call near 0x6ed1e0 ; VA=006EEBC3
c3_at 0xdba9, 5, mov dword [dword 0x905010], eax ; VA=006EEBC8
c3_at 0xdbae, 5, mov eax, strict dword 0x6f2abc ; VA=006EEBCD
c3_at 0xdbb3, 5, call near 0x6ed1e0 ; VA=006EEBD2
c3_at 0xdbb8, 5, mov dword [dword 0x905014], eax ; VA=006EEBD7
c3_at 0xdbbd, 5, mov eax, strict dword 0x6f2aec ; VA=006EEBDC
c3_at 0xdbc2, 5, call near 0x6ed1e0 ; VA=006EEBE1
c3_at 0xdbc7, 5, mov dword [dword 0x905018], eax ; VA=006EEBE6
c3_at 0xdbcc, 5, mov eax, strict dword 0x6f2b10 ; VA=006EEBEB
c3_at 0xdbd1, 5, call near 0x6ed1e0 ; VA=006EEBF0
c3_at 0xdbd6, 5, mov dword [dword 0x90501c], eax ; VA=006EEBF5
c3_at 0xdbdb, 5, mov eax, strict dword 0x6f2b34 ; VA=006EEBFA
c3_at 0xdbe0, 5, call near 0x6ed1e0 ; VA=006EEBFF
c3_at 0xdbe5, 5, mov dword [dword 0x905020], eax ; VA=006EEC04
c3_at 0xdbea, 5, mov eax, strict dword 0x6f2b58 ; VA=006EEC09
c3_at 0xdbef, 5, call near 0x6ed1e0 ; VA=006EEC0E
c3_at 0xdbf4, 5, mov dword [dword 0x905024], eax ; VA=006EEC13
c3_at 0xdbf9, 5, mov eax, strict dword 0x6f2b7c ; VA=006EEC18
c3_at 0xdbfe, 5, call near 0x6ed1e0 ; VA=006EEC1D
c3_at 0xdc03, 5, mov dword [dword 0x905028], eax ; VA=006EEC22
c3_at 0xdc08, 5, mov eax, strict dword 0x6f2ba0 ; VA=006EEC27
c3_at 0xdc0d, 5, call near 0x6ed1e0 ; VA=006EEC2C
c3_at 0xdc12, 5, mov dword [dword 0x90502c], eax ; VA=006EEC31
c3_at 0xdc17, 5, mov eax, strict dword 0x6f2bbc ; VA=006EEC36
c3_at 0xdc1c, 5, call near 0x6ed1e0 ; VA=006EEC3B
c3_at 0xdc21, 5, mov dword [dword 0x905030], eax ; VA=006EEC40
c3_at 0xdc26, 5, mov eax, strict dword 0x6f2be0 ; VA=006EEC45
c3_at 0xdc2b, 5, call near 0x6ed1e0 ; VA=006EEC4A
c3_at 0xdc30, 5, mov dword [dword 0x905034], eax ; VA=006EEC4F
c3_at 0xdc35, 5, mov eax, strict dword 0x6f2c04 ; VA=006EEC54
c3_at 0xdc3a, 5, call near 0x6ed1e0 ; VA=006EEC59
c3_at 0xdc3f, 5, mov dword [dword 0x905038], eax ; VA=006EEC5E
c3_at 0xdc44, 5, mov eax, strict dword 0x6f2c28 ; VA=006EEC63
c3_at 0xdc49, 5, call near 0x6ed1e0 ; VA=006EEC68
c3_at 0xdc4e, 5, mov dword [dword 0x90503c], eax ; VA=006EEC6D
c3_at 0xdc53, 5, mov eax, strict dword 0x6f2c48 ; VA=006EEC72
c3_at 0xdc58, 5, call near 0x6ed1e0 ; VA=006EEC77
c3_at 0xdc5d, 5, mov dword [dword 0x905040], eax ; VA=006EEC7C
c3_at 0xdc62, 5, mov eax, strict dword 0x6f2c68 ; VA=006EEC81
c3_at 0xdc67, 5, call near 0x6ed1e0 ; VA=006EEC86
c3_at 0xdc6c, 5, mov dword [dword 0x905044], eax ; VA=006EEC8B
c3_at 0xdc71, 5, mov eax, strict dword 0x6f2c8c ; VA=006EEC90
c3_at 0xdc76, 5, call near 0x6ed1e0 ; VA=006EEC95
c3_at 0xdc7b, 5, mov dword [dword 0x905048], eax ; VA=006EEC9A
c3_at 0xdc80, 5, mov eax, strict dword 0x6f2cb8 ; VA=006EEC9F
c3_at 0xdc85, 5, call near 0x6ed1e0 ; VA=006EECA4
c3_at 0xdc8a, 5, mov dword [dword 0x90504c], eax ; VA=006EECA9
c3_at 0xdc8f, 5, mov eax, strict dword 0x6f2ce8 ; VA=006EECAE
c3_at 0xdc94, 5, call near 0x6ed1e0 ; VA=006EECB3
c3_at 0xdc99, 5, mov dword [dword 0x905050], eax ; VA=006EECB8
c3_at 0xdc9e, 5, mov eax, strict dword 0x6f2d10 ; VA=006EECBD
c3_at 0xdca3, 5, call near 0x6ed1e0 ; VA=006EECC2
c3_at 0xdca8, 5, mov dword [dword 0x905054], eax ; VA=006EECC7
c3_at 0xdcad, 5, mov eax, strict dword 0x6f2d30 ; VA=006EECCC
c3_at 0xdcb2, 5, call near 0x6ed1e0 ; VA=006EECD1
c3_at 0xdcb7, 5, mov dword [dword 0x905058], eax ; VA=006EECD6
c3_at 0xdcbc, 5, mov eax, strict dword 0x6f2d54 ; VA=006EECDB
c3_at 0xdcc1, 5, call near 0x6ed1e0 ; VA=006EECE0
c3_at 0xdcc6, 5, mov dword [dword 0x90505c], eax ; VA=006EECE5
c3_at 0xdccb, 5, mov eax, strict dword 0x6f2d74 ; VA=006EECEA
c3_at 0xdcd0, 5, call near 0x6ed1e0 ; VA=006EECEF
c3_at 0xdcd5, 5, mov dword [dword 0x905060], eax ; VA=006EECF4
c3_at 0xdcda, 5, mov eax, strict dword 0x6f2d98 ; VA=006EECF9
c3_at 0xdcdf, 5, call near 0x6ed1e0 ; VA=006EECFE
c3_at 0xdce4, 5, mov dword [dword 0x905064], eax ; VA=006EED03
c3_at 0xdce9, 5, mov eax, strict dword 0x6f2dbc ; VA=006EED08
c3_at 0xdcee, 5, call near 0x6ed1e0 ; VA=006EED0D
c3_at 0xdcf3, 5, mov dword [dword 0x905068], eax ; VA=006EED12
c3_at 0xdcf8, 5, mov eax, strict dword 0x6f2ddc ; VA=006EED17
c3_at 0xdcfd, 5, call near 0x6ed1e0 ; VA=006EED1C
c3_at 0xdd02, 5, mov dword [dword 0x90506c], eax ; VA=006EED21
c3_at 0xdd07, 5, mov eax, strict dword 0x6f2dfc ; VA=006EED26
c3_at 0xdd0c, 5, call near 0x6ed1e0 ; VA=006EED2B
c3_at 0xdd11, 5, mov dword [dword 0x905070], eax ; VA=006EED30
c3_at 0xdd16, 5, mov eax, strict dword 0x6f2e20 ; VA=006EED35
c3_at 0xdd1b, 5, call near 0x6ed1e0 ; VA=006EED3A
c3_at 0xdd20, 5, mov dword [dword 0x905074], eax ; VA=006EED3F
c3_at 0xdd25, 5, mov eax, strict dword 0x6f2e44 ; VA=006EED44
c3_at 0xdd2a, 5, call near 0x6ed1e0 ; VA=006EED49
c3_at 0xdd2f, 5, mov dword [dword 0x905078], eax ; VA=006EED4E
c3_at 0xdd34, 5, mov eax, strict dword 0x6f2e68 ; VA=006EED53
c3_at 0xdd39, 5, call near 0x6ed1e0 ; VA=006EED58
c3_at 0xdd3e, 5, mov dword [dword 0x90507c], eax ; VA=006EED5D
c3_at 0xdd43, 5, mov eax, strict dword 0x6f2e88 ; VA=006EED62
c3_at 0xdd48, 5, call near 0x6ed1e0 ; VA=006EED67
c3_at 0xdd4d, 5, mov dword [dword 0x905080], eax ; VA=006EED6C
c3_at 0xdd52, 5, mov eax, strict dword 0x6f2ea8 ; VA=006EED71
c3_at 0xdd57, 5, call near 0x6ed1e0 ; VA=006EED76
c3_at 0xdd5c, 5, mov dword [dword 0x905084], eax ; VA=006EED7B
c3_at 0xdd61, 5, mov eax, strict dword 0x6f2ed4 ; VA=006EED80
c3_at 0xdd66, 5, call near 0x6ed1e0 ; VA=006EED85
c3_at 0xdd6b, 5, mov dword [dword 0x905088], eax ; VA=006EED8A
c3_at 0xdd70, 5, mov eax, strict dword 0x6f2efc ; VA=006EED8F
c3_at 0xdd75, 5, call near 0x6ed1e0 ; VA=006EED94
c3_at 0xdd7a, 5, mov dword [dword 0x90508c], eax ; VA=006EED99
c3_at 0xdd7f, 5, mov eax, strict dword 0x6f2f24 ; VA=006EED9E
c3_at 0xdd84, 5, call near 0x6ed1e0 ; VA=006EEDA3
c3_at 0xdd89, 5, mov dword [dword 0x905090], eax ; VA=006EEDA8
c3_at 0xdd8e, 5, mov eax, strict dword 0x6f2f50 ; VA=006EEDAD
c3_at 0xdd93, 5, call near 0x6ed1e0 ; VA=006EEDB2
c3_at 0xdd98, 5, mov dword [dword 0x905094], eax ; VA=006EEDB7
c3_at 0xdd9d, 5, mov eax, strict dword 0x6f2f74 ; VA=006EEDBC
c3_at 0xdda2, 5, call near 0x6ed1e0 ; VA=006EEDC1
c3_at 0xdda7, 5, mov dword [dword 0x905098], eax ; VA=006EEDC6
c3_at 0xddac, 5, mov eax, strict dword 0x6f2f94 ; VA=006EEDCB
c3_at 0xddb1, 5, call near 0x6ed1e0 ; VA=006EEDD0
c3_at 0xddb6, 5, mov dword [dword 0x90509c], eax ; VA=006EEDD5
c3_at 0xddbb, 5, mov eax, strict dword 0x6f2fb4 ; VA=006EEDDA
c3_at 0xddc0, 5, call near 0x6ed1e0 ; VA=006EEDDF
c3_at 0xddc5, 5, mov dword [dword 0x9050a0], eax ; VA=006EEDE4
c3_at 0xddca, 5, mov eax, strict dword 0x6f2fd0 ; VA=006EEDE9
c3_at 0xddcf, 5, call near 0x6ed1e0 ; VA=006EEDEE
c3_at 0xddd4, 5, mov dword [dword 0x9050a4], eax ; VA=006EEDF3
c3_at 0xddd9, 5, mov eax, strict dword 0x6f2ff4 ; VA=006EEDF8
c3_at 0xddde, 5, call near 0x6ed1e0 ; VA=006EEDFD
c3_at 0xdde3, 5, mov dword [dword 0x9050a8], eax ; VA=006EEE02
c3_at 0xdde8, 5, mov eax, strict dword 0x6f300c ; VA=006EEE07
c3_at 0xdded, 5, call near 0x6ed1e0 ; VA=006EEE0C
c3_at 0xddf2, 5, mov dword [dword 0x9050ac], eax ; VA=006EEE11
c3_at 0xddf7, 5, mov eax, strict dword 0x6f3028 ; VA=006EEE16
c3_at 0xddfc, 5, call near 0x6ed1e0 ; VA=006EEE1B
c3_at 0xde01, 5, mov dword [dword 0x9050b0], eax ; VA=006EEE20
c3_at 0xde06, 5, mov eax, strict dword 0x6f304c ; VA=006EEE25
c3_at 0xde0b, 5, call near 0x6ed1e0 ; VA=006EEE2A
c3_at 0xde10, 5, mov dword [dword 0x9050b4], eax ; VA=006EEE2F
c3_at 0xde15, 5, mov eax, strict dword 0x6f3064 ; VA=006EEE34
c3_at 0xde1a, 5, call near 0x6ed1e0 ; VA=006EEE39
c3_at 0xde1f, 5, mov dword [dword 0x9050b8], eax ; VA=006EEE3E
c3_at 0xde24, 5, mov eax, strict dword 0x6f307c ; VA=006EEE43
c3_at 0xde29, 5, call near 0x6ed1e0 ; VA=006EEE48
c3_at 0xde2e, 5, mov dword [dword 0x9050bc], eax ; VA=006EEE4D
c3_at 0xde33, 5, mov eax, strict dword 0x6f3094 ; VA=006EEE52
c3_at 0xde38, 5, call near 0x6ed1e0 ; VA=006EEE57
c3_at 0xde3d, 5, mov dword [dword 0x9050c0], eax ; VA=006EEE5C
c3_at 0xde42, 5, mov eax, strict dword 0x6f30ac ; VA=006EEE61
c3_at 0xde47, 5, call near 0x6ed1e0 ; VA=006EEE66
c3_at 0xde4c, 5, mov dword [dword 0x9050c4], eax ; VA=006EEE6B
c3_at 0xde51, 5, mov eax, strict dword 0x6f30d0 ; VA=006EEE70
c3_at 0xde56, 5, call near 0x6ed1e0 ; VA=006EEE75
c3_at 0xde5b, 5, mov dword [dword 0x9050c8], eax ; VA=006EEE7A
c3_at 0xde60, 5, mov eax, strict dword 0x6f30f4 ; VA=006EEE7F
c3_at 0xde65, 5, call near 0x6ed1e0 ; VA=006EEE84
c3_at 0xde6a, 5, mov dword [dword 0x9050cc], eax ; VA=006EEE89
c3_at 0xde6f, 5, mov eax, strict dword 0x6f3110 ; VA=006EEE8E
c3_at 0xde74, 5, call near 0x6ed1e0 ; VA=006EEE93
c3_at 0xde79, 5, mov dword [dword 0x9050d0], eax ; VA=006EEE98
c3_at 0xde7e, 5, mov eax, strict dword 0x6f312c ; VA=006EEE9D
c3_at 0xde83, 5, call near 0x6ed1e0 ; VA=006EEEA2
c3_at 0xde88, 5, mov dword [dword 0x9050d4], eax ; VA=006EEEA7
c3_at 0xde8d, 5, mov eax, strict dword 0x6f3154 ; VA=006EEEAC
c3_at 0xde92, 5, call near 0x6ed1e0 ; VA=006EEEB1
c3_at 0xde97, 5, mov dword [dword 0x9050d8], eax ; VA=006EEEB6
c3_at 0xde9c, 5, mov eax, strict dword 0x6f317c ; VA=006EEEBB
c3_at 0xdea1, 5, call near 0x6ed1e0 ; VA=006EEEC0
c3_at 0xdea6, 5, mov dword [dword 0x9050dc], eax ; VA=006EEEC5
c3_at 0xdeab, 5, mov eax, strict dword 0x6f3194 ; VA=006EEECA
c3_at 0xdeb0, 5, call near 0x6ed1e0 ; VA=006EEECF
c3_at 0xdeb5, 5, mov dword [dword 0x9050e0], eax ; VA=006EEED4
c3_at 0xdeba, 5, mov eax, strict dword 0x6f31b0 ; VA=006EEED9
c3_at 0xdebf, 5, call near 0x6ed1e0 ; VA=006EEEDE
c3_at 0xdec4, 5, mov dword [dword 0x9050e4], eax ; VA=006EEEE3
c3_at 0xdec9, 5, mov eax, strict dword 0x6f31c8 ; VA=006EEEE8
c3_at 0xdece, 5, call near 0x6ed1e0 ; VA=006EEEED
c3_at 0xded3, 5, mov dword [dword 0x9050e8], eax ; VA=006EEEF2
c3_at 0xded8, 5, mov eax, strict dword 0x6f31e0 ; VA=006EEEF7
c3_at 0xdedd, 5, call near 0x6ed1e0 ; VA=006EEEFC
c3_at 0xdee2, 5, mov dword [dword 0x9050ec], eax ; VA=006EEF01
c3_at 0xdee7, 5, mov eax, strict dword 0x6f3208 ; VA=006EEF06
c3_at 0xdeec, 5, call near 0x6ed1e0 ; VA=006EEF0B
c3_at 0xdef1, 5, mov dword [dword 0x9050f0], eax ; VA=006EEF10
c3_at 0xdef6, 5, mov eax, strict dword 0x6f3228 ; VA=006EEF15
c3_at 0xdefb, 5, call near 0x6ed1e0 ; VA=006EEF1A
c3_at 0xdf00, 5, mov dword [dword 0x9050f4], eax ; VA=006EEF1F
c3_at 0xdf05, 5, mov eax, strict dword 0x6f3248 ; VA=006EEF24
c3_at 0xdf0a, 5, call near 0x6ed1e0 ; VA=006EEF29
c3_at 0xdf0f, 5, mov dword [dword 0x9050f8], eax ; VA=006EEF2E
c3_at 0xdf14, 5, mov eax, strict dword 0x6f3268 ; VA=006EEF33
c3_at 0xdf19, 5, call near 0x6ed1e0 ; VA=006EEF38
c3_at 0xdf1e, 5, mov dword [dword 0x9050fc], eax ; VA=006EEF3D
c3_at 0xdf23, 5, mov eax, strict dword 0x6f3284 ; VA=006EEF42
c3_at 0xdf28, 5, call near 0x6ed1e0 ; VA=006EEF47
c3_at 0xdf2d, 5, mov dword [dword 0x905100], eax ; VA=006EEF4C
c3_at 0xdf32, 5, mov eax, strict dword 0x6f32a0 ; VA=006EEF51
c3_at 0xdf37, 5, call near 0x6ed1e0 ; VA=006EEF56
c3_at 0xdf3c, 5, mov dword [dword 0x905104], eax ; VA=006EEF5B
c3_at 0xdf41, 5, mov eax, strict dword 0x6f32b8 ; VA=006EEF60
c3_at 0xdf46, 5, call near 0x6ed1e0 ; VA=006EEF65
c3_at 0xdf4b, 5, mov dword [dword 0x905108], eax ; VA=006EEF6A
c3_at 0xdf50, 5, mov eax, strict dword 0x6f32d8 ; VA=006EEF6F
c3_at 0xdf55, 5, call near 0x6ed1e0 ; VA=006EEF74
c3_at 0xdf5a, 5, mov dword [dword 0x90510c], eax ; VA=006EEF79
c3_at 0xdf5f, 5, mov eax, strict dword 0x6f32fc ; VA=006EEF7E
c3_at 0xdf64, 5, call near 0x6ed1e0 ; VA=006EEF83
c3_at 0xdf69, 5, mov dword [dword 0x905110], eax ; VA=006EEF88
c3_at 0xdf6e, 5, mov eax, strict dword 0x6f331c ; VA=006EEF8D
c3_at 0xdf73, 5, call near 0x6ed1e0 ; VA=006EEF92
c3_at 0xdf78, 5, mov dword [dword 0x905114], eax ; VA=006EEF97
c3_at 0xdf7d, 5, mov eax, strict dword 0x6f3334 ; VA=006EEF9C
c3_at 0xdf82, 5, call near 0x6ed1e0 ; VA=006EEFA1
c3_at 0xdf87, 5, mov dword [dword 0x905118], eax ; VA=006EEFA6
c3_at 0xdf8c, 5, mov eax, strict dword 0x6f3354 ; VA=006EEFAB
c3_at 0xdf91, 5, call near 0x6ed1e0 ; VA=006EEFB0
c3_at 0xdf96, 5, mov dword [dword 0x90511c], eax ; VA=006EEFB5
c3_at 0xdf9b, 4, mov byte [byte ebp - 5], strict byte 1 ; VA=006EEFBA
c3_at 0xdf9f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EEFBE
c3_at 0xdfa1, 1, pop edx ; VA=006EEFC0
c3_at 0xdfa2, 1, pop ecx ; VA=006EEFC1
c3_at 0xdfa3, 1, pop ecx ; VA=006EEFC2
c3_at 0xdfa4, 3, mov dword fs:[eax], edx ; VA=006EEFC3
c3_at 0xdfa7, 2, jmp short 0x6eefd7 ; VA=006EEFC6
opaque 0xdfa9, 0x2ee3c8, 0xf
c3_at 0xdfb8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006EEFD7
c3_at 0xdfba, 1, pop edx ; VA=006EEFD9
c3_at 0xdfbb, 1, pop ecx ; VA=006EEFDA
c3_at 0xdfbc, 1, pop ecx ; VA=006EEFDB
c3_at 0xdfbd, 3, mov dword fs:[eax], edx ; VA=006EEFDC
c3_at 0xdfc0, 5, push strict dword 0x6eeff4 ; VA=006EEFDF
c3_at 0xdfc5, 3, lea eax, [byte ebp - 4] ; VA=006EEFE4
c3_at 0xdfc8, 5, call near 0x405400 ; VA=006EEFE7
c3_at 0xdfcd, 1, ret ; VA=006EEFEC
opaque 0xdfce, 0x2ee3ed, 0x11
    dw C3AlignZero27 ; zero alignment before AnsiString passed to system.@LStrLAsg by 0x6ed1f0 at 0x6ed23d (typed-static-string-layout-20261126)
    dd -1 ; AnsiString passed to system.@LStrLAsg by 0x6ed1f0 at 0x6ed23d
    dd 0x6ef015 - 0x6ef008 ; payload extent ; AnsiString passed to system.@LStrLAsg by 0x6ed1f0 at 0x6ed23d
    db 0x73, 0x74, 0x65, 0x61, 0x6d, 0x77, 0x72, 0x61, 0x70, 0x2e, 0x64, 0x6c, 0x6c ; DirectLiterals[339].payload
    db 0 ; AnsiString passed to system.@LStrLAsg by 0x6ed1f0 at 0x6ed23d
    dw C3AlignZero27 ; zero alignment before System_InitWrapper (steamwrap-export-storage-20261124)
    db 'System_InitWrapper', 0 ; steamwrap ordinal 493
    db C3AlignZero27 ; zero alignment before System_ShutdownWrapper (steamwrap-export-storage-20261124)
    db 'System_ShutdownWrapper', 0 ; steamwrap ordinal 499
    db C3AlignZero27 ; zero alignment before System_IsSteamRunning (steamwrap-export-storage-20261124)
    db 'System_IsSteamRunning', 0 ; steamwrap ordinal 494
    dw C3AlignZero27 ; zero alignment before System_RestartAppIfNecessary (steamwrap-export-storage-20261124)
    db 'System_RestartAppIfNecessary', 0 ; steamwrap ordinal 496
    dw C3AlignZero27 ; zero alignment before System_WriteMiniDump (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before System_WriteMiniDump (steamwrap-export-storage-20261124)
    db 'System_WriteMiniDump', 0 ; steamwrap ordinal 500
    dw C3AlignZero27 ; zero alignment before System_SetMiniDumpComment (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before System_SetMiniDumpComment (steamwrap-export-storage-20261124)
    db 'System_SetMiniDumpComment', 0 ; steamwrap ordinal 498
    dw C3AlignZero27 ; zero alignment before System_RunCallbacks (steamwrap-export-storage-20261124)
    db 'System_RunCallbacks', 0 ; steamwrap ordinal 497
    db 'System_RegisterCallbacks', 0 ; steamwrap ordinal 495
    dw C3AlignZero27 ; zero alignment before SteamMusic_IsEnabled (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_IsEnabled (steamwrap-export-storage-20261124)
    db 'SteamMusic_IsEnabled', 0 ; steamwrap ordinal 236
    dw C3AlignZero27 ; zero alignment before SteamMusic_IsPlaying (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_IsPlaying (steamwrap-export-storage-20261124)
    db 'SteamMusic_IsPlaying', 0 ; steamwrap ordinal 237
    dw C3AlignZero27 ; zero alignment before SteamMusic_GetPlaybackStatus (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_GetPlaybackStatus (steamwrap-export-storage-20261124)
    db 'SteamMusic_GetPlaybackStatus', 0 ; steamwrap ordinal 234
    dw C3AlignZero27 ; zero alignment before SteamMusic_Play (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_Play (steamwrap-export-storage-20261124)
    db 'SteamMusic_Play', 0 ; steamwrap ordinal 239
    db 'SteamMusic_Pause', 0 ; steamwrap ordinal 238
    dw C3AlignZero27 ; zero alignment before SteamMusic_PlayPrevious (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_PlayPrevious (steamwrap-export-storage-20261124)
    db 'SteamMusic_PlayPrevious', 0 ; steamwrap ordinal 241
    db 'SteamMusic_PlayNext', 0 ; steamwrap ordinal 240
    db 'SteamMusic_SetVolume', 0 ; steamwrap ordinal 242
    dw C3AlignZero27 ; zero alignment before SteamMusic_GetVolume (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusic_GetVolume (steamwrap-export-storage-20261124)
    db 'SteamMusic_GetVolume', 0 ; steamwrap ordinal 235
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_RegisterSteamMusicRemote (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_RegisterSteamMusicRemote (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_RegisterSteamMusicRemote', 0 ; steamwrap ordinal 218
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_DeregisterSteamMusicRemote (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_DeregisterSteamMusicRemote', 0 ; steamwrap ordinal 206
    db 'SteamMusicRemote_IsCurrentMusicRemote', 0 ; steamwrap ordinal 213
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_ActivationSuccess (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_ActivationSuccess', 0 ; steamwrap ordinal 202
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_SetDisplayName (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_SetDisplayName', 0 ; steamwrap ordinal 223
    db 'SteamMusicRemote_SetPNGIcon_64x64', 0 ; steamwrap ordinal 224
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_EnablePlayPrevious (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_EnablePlayPrevious', 0 ; steamwrap ordinal 209
    db 'SteamMusicRemote_EnablePlayNext', 0 ; steamwrap ordinal 208
    db 'SteamMusicRemote_EnableShuffled', 0 ; steamwrap ordinal 212
    db 'SteamMusicRemote_EnableLooped', 0 ; steamwrap ordinal 207
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_EnableQueue (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_EnableQueue', 0 ; steamwrap ordinal 211
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_EnablePlaylists (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_EnablePlaylists (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_EnablePlaylists', 0 ; steamwrap ordinal 210
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdatePlaybackStatus (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdatePlaybackStatus (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_UpdatePlaybackStatus', 0 ; steamwrap ordinal 231
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdateShuffled (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_UpdateShuffled', 0 ; steamwrap ordinal 232
    db 'SteamMusicRemote_UpdateLooped', 0 ; steamwrap ordinal 230
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdateVolume (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_UpdateVolume', 0 ; steamwrap ordinal 233
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_CurrentEntryWillChange (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_CurrentEntryWillChange', 0 ; steamwrap ordinal 205
    db 'SteamMusicRemote_CurrentEntryIsAvailable', 0 ; steamwrap ordinal 204
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdateCurrentEntryText (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdateCurrentEntryText (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_UpdateCurrentEntryText', 0 ; steamwrap ordinal 229
    db 'SteamMusicRemote_UpdateCurrentEntryElapsedSeconds', 0 ; steamwrap ordinal 228
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_UpdateCurrentEntryCoverArt (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_UpdateCurrentEntryCoverArt', 0 ; steamwrap ordinal 227
    db 'SteamMusicRemote_CurrentEntryDidChange', 0 ; steamwrap ordinal 203
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_QueueWillChange (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_QueueWillChange', 0 ; steamwrap ordinal 217
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_ResetQueueEntries (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_ResetQueueEntries (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_ResetQueueEntries', 0 ; steamwrap ordinal 220
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_SetQueueEntry (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_SetQueueEntry', 0 ; steamwrap ordinal 226
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_SetCurrentQueueEntry (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_SetCurrentQueueEntry', 0 ; steamwrap ordinal 222
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_QueueDidChange (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_QueueDidChange', 0 ; steamwrap ordinal 216
    db 'SteamMusicRemote_PlaylistWillChange', 0 ; steamwrap ordinal 215
    db 'SteamMusicRemote_ResetPlaylistEntries', 0 ; steamwrap ordinal 219
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_SetPlaylistEntry (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_SetPlaylistEntry', 0 ; steamwrap ordinal 225
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_SetCurrentPlaylistEntry (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_SetCurrentPlaylistEntry', 0 ; steamwrap ordinal 221
    dw C3AlignZero27 ; zero alignment before SteamMusicRemote_PlaylistDidChange (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMusicRemote_PlaylistDidChange (steamwrap-export-storage-20261124)
    db 'SteamMusicRemote_PlaylistDidChange', 0 ; steamwrap ordinal 214
    db C3AlignZero27 ; zero alignment before SteamUtils_GetSecondsSinceAppActive (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetSecondsSinceAppActive', 0 ; steamwrap ordinal 482
    db 'SteamUtils_GetSecondsSinceComputerActive', 0 ; steamwrap ordinal 483
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetConnectedUniverse (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUtils_GetConnectedUniverse (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetConnectedUniverse', 0 ; steamwrap ordinal 474
    db 'SteamUtils_GetServerRealTime', 0 ; steamwrap ordinal 484
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetIPCountry (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUtils_GetIPCountry (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetIPCountry', 0 ; steamwrap ordinal 479
    db 'SteamUtils_GetImageSize', 0 ; steamwrap ordinal 481
    db 'SteamUtils_GetImageRGBA', 0 ; steamwrap ordinal 480
    db 'SteamUtils_GetCSERIPPort', 0 ; steamwrap ordinal 473
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetCurrentBatteryPower (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUtils_GetCurrentBatteryPower (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetCurrentBatteryPower', 0 ; steamwrap ordinal 475
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetAppID (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetAppID', 0 ; steamwrap ordinal 472
    db 'SteamUtils_SetOverlayNotificationPosition', 0 ; steamwrap ordinal 490
    dw C3AlignZero27 ; zero alignment before SteamUtils_IsAPICallCompleted (steamwrap-export-storage-20261124)
    db 'SteamUtils_IsAPICallCompleted', 0 ; steamwrap ordinal 486
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetAPICallFailureReason (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetAPICallFailureReason', 0 ; steamwrap ordinal 470
    db C3AlignZero27 ; zero alignment before SteamUtils_GetAPICallResult (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetAPICallResult', 0 ; steamwrap ordinal 471
    db 'SteamUtils_GetIPCCallCount', 0 ; steamwrap ordinal 478
    db C3AlignZero27 ; zero alignment before SteamUtils_SetWarningMessageHook (steamwrap-export-storage-20261124)
    db 'SteamUtils_SetWarningMessageHook', 0 ; steamwrap ordinal 491
    dw C3AlignZero27 ; zero alignment before SteamUtils_IsOverlayEnabled (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUtils_IsOverlayEnabled (steamwrap-export-storage-20261124)
    db 'SteamUtils_IsOverlayEnabled', 0 ; steamwrap ordinal 487
    db 'SteamUtils_OverlayNeedsPresent', 0 ; steamwrap ordinal 489
    db C3AlignZero27 ; zero alignment before SteamUtils_ShowGamepadTextInput (steamwrap-export-storage-20261124)
    db 'SteamUtils_ShowGamepadTextInput', 0 ; steamwrap ordinal 492
    db 'SteamUtils_GetEnteredGamepadTextLength', 0 ; steamwrap ordinal 477
    db C3AlignZero27 ; zero alignment before SteamUtils_GetEnteredGamepadTextInput (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetEnteredGamepadTextInput', 0 ; steamwrap ordinal 476
    dw C3AlignZero27 ; zero alignment before SteamUtils_GetSteamUILanguage (steamwrap-export-storage-20261124)
    db 'SteamUtils_GetSteamUILanguage', 0 ; steamwrap ordinal 485
    dw C3AlignZero27 ; zero alignment before SteamUtils_IsSteamRunningInVR (steamwrap-export-storage-20261124)
    db 'SteamUtils_IsSteamRunningInVR', 0 ; steamwrap ordinal 488
    dw C3AlignZero27 ; zero alignment before SteamUser_GetSteamUser (steamwrap-export-storage-20261124)
    db 'SteamUser_GetSteamUser', 0 ; steamwrap ordinal 457
    db C3AlignZero27 ; zero alignment before SteamUser_IsLoggedOn (steamwrap-export-storage-20261124)
    db 'SteamUser_IsLoggedOn', 0 ; steamwrap ordinal 463
    dw C3AlignZero27 ; zero alignment before SteamUser_GetSteamID (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_GetSteamID (steamwrap-export-storage-20261124)
    db 'SteamUser_GetSteamID', 0 ; steamwrap ordinal 456
    dw C3AlignZero27 ; zero alignment before SteamUser_InitiateGameConnection (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_InitiateGameConnection (steamwrap-export-storage-20261124)
    db 'SteamUser_InitiateGameConnection', 0 ; steamwrap ordinal 461
    dw C3AlignZero27 ; zero alignment before SteamUser_TerminateGameConnection (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_TerminateGameConnection (steamwrap-export-storage-20261124)
    db 'SteamUser_TerminateGameConnection', 0 ; steamwrap ordinal 467
    dw C3AlignZero27 ; zero alignment before SteamUser_TrackAppUsageEvent (steamwrap-export-storage-20261124)
    db 'SteamUser_TrackAppUsageEvent', 0 ; steamwrap ordinal 468
    dw C3AlignZero27 ; zero alignment before SteamUser_GetUserDataFolder (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_GetUserDataFolder (steamwrap-export-storage-20261124)
    db 'SteamUser_GetUserDataFolder', 0 ; steamwrap ordinal 458
    db 'SteamUser_StartVoiceRecording', 0 ; steamwrap ordinal 465
    dw C3AlignZero27 ; zero alignment before SteamUser_StopVoiceRecording (steamwrap-export-storage-20261124)
    db 'SteamUser_StopVoiceRecording', 0 ; steamwrap ordinal 466
    dw C3AlignZero27 ; zero alignment before SteamUser_GetAvailableVoice (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_GetAvailableVoice (steamwrap-export-storage-20261124)
    db 'SteamUser_GetAvailableVoice', 0 ; steamwrap ordinal 452
    db 'SteamUser_GetVoice', 0 ; steamwrap ordinal 459
    db C3AlignZero27 ; zero alignment before SteamUser_DecompressVoice (steamwrap-export-storage-20261124)
    db 'SteamUser_DecompressVoice', 0 ; steamwrap ordinal 449
    dw C3AlignZero27 ; zero alignment before SteamUser_GetVoiceOptimalSampleRate (steamwrap-export-storage-20261124)
    db 'SteamUser_GetVoiceOptimalSampleRate', 0 ; steamwrap ordinal 460
    db 'SteamUser_GetAuthSessionTicket', 0 ; steamwrap ordinal 451
    db C3AlignZero27 ; zero alignment before SteamUser_BeginAuthSession (steamwrap-export-storage-20261124)
    db 'SteamUser_BeginAuthSession', 0 ; steamwrap ordinal 447
    db C3AlignZero27 ; zero alignment before SteamUser_EndAuthSession (steamwrap-export-storage-20261124)
    db 'SteamUser_EndAuthSession', 0 ; steamwrap ordinal 450
    dw C3AlignZero27 ; zero alignment before SteamUser_CancelAuthTicket (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUser_CancelAuthTicket (steamwrap-export-storage-20261124)
    db 'SteamUser_CancelAuthTicket', 0 ; steamwrap ordinal 448
    db C3AlignZero27 ; zero alignment before SteamUser_UserHasLicenseForApp (steamwrap-export-storage-20261124)
    db 'SteamUser_UserHasLicenseForApp', 0 ; steamwrap ordinal 469
    db C3AlignZero27 ; zero alignment before SteamUser_IsBehindNAT (steamwrap-export-storage-20261124)
    db 'SteamUser_IsBehindNAT', 0 ; steamwrap ordinal 462
    dw C3AlignZero27 ; zero alignment before SteamUser_AdvertiseGame (steamwrap-export-storage-20261124)
    db 'SteamUser_AdvertiseGame', 0 ; steamwrap ordinal 446
    db 'SteamUser_RequestEncryptedAppTicket', 0 ; steamwrap ordinal 464
    db 'SteamUser_GetEncryptedAppTicket', 0 ; steamwrap ordinal 453
    db 'SteamUser_GetGameBadgeLevel', 0 ; steamwrap ordinal 454
    db 'SteamUser_GetPlayerSteamLevel', 0 ; steamwrap ordinal 455
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_Init (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_Init', 0 ; steamwrap ordinal 105
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_Shutdown (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_Shutdown', 0 ; steamwrap ordinal 125
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_CreateBrowser (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_CreateBrowser', 0 ; steamwrap ordinal 98
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_LoadURL (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_LoadURL', 0 ; steamwrap ordinal 110
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_Resize (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_Resize (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_Resize', 0 ; steamwrap ordinal 119
    db 'SteamHTMLSurface_RemoveBrowser', 0 ; steamwrap ordinal 118
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseUp (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_MouseUp', 0 ; steamwrap ordinal 114
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseDown (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseDown (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_MouseDown', 0 ; steamwrap ordinal 112
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseDoubleClick (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_MouseDoubleClick', 0 ; steamwrap ordinal 111
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseMove (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_MouseMove', 0 ; steamwrap ordinal 113
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_MouseWheel (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_MouseWheel', 0 ; steamwrap ordinal 115
    db 'SteamHTMLSurface_KeyDown', 0 ; steamwrap ordinal 108
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_KeyUp (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_KeyUp (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_KeyUp', 0 ; steamwrap ordinal 109
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_KeyChar (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_KeyChar', 0 ; steamwrap ordinal 107
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_AllowStartRequest (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_AllowStartRequest (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_AllowStartRequest', 0 ; steamwrap ordinal 96
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_JSDialogResponse (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_JSDialogResponse', 0 ; steamwrap ordinal 106
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_FileLoadDialogResponse (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_FileLoadDialogResponse', 0 ; steamwrap ordinal 100
    db 'SteamHTMLSurface_StopLoad', 0 ; steamwrap ordinal 127
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_Reload (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_Reload', 0 ; steamwrap ordinal 117
    db 'SteamHTMLSurface_GoBack', 0 ; steamwrap ordinal 103
    db 'SteamHTMLSurface_GoForward', 0 ; steamwrap ordinal 104
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_AddHeader (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_AddHeader', 0 ; steamwrap ordinal 95
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_ExecuteJavascript (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_ExecuteJavascript', 0 ; steamwrap ordinal 99
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetHorizontalScroll (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_SetHorizontalScroll', 0 ; steamwrap ordinal 121
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetVerticalScroll (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetVerticalScroll (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_SetVerticalScroll', 0 ; steamwrap ordinal 124
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetKeyFocus (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_SetKeyFocus', 0 ; steamwrap ordinal 122
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_ViewSource (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_ViewSource (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_ViewSource', 0 ; steamwrap ordinal 128
    db 'SteamHTMLSurface_CopyToClipboard', 0 ; steamwrap ordinal 97
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_PasteFromClipboard (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_PasteFromClipboard (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_PasteFromClipboard', 0 ; steamwrap ordinal 116
    db 'SteamHTMLSurface_Find', 0 ; steamwrap ordinal 101
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_StopFind (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_StopFind', 0 ; steamwrap ordinal 126
    dw C3AlignZero27 ; zero alignment before SteamHTMLSurface_GetLinkAtPosition (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_GetLinkAtPosition', 0 ; steamwrap ordinal 102
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetCookie (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_SetCookie', 0 ; steamwrap ordinal 120
    db C3AlignZero27 ; zero alignment before SteamHTMLSurface_SetPageScaleFactor (steamwrap-export-storage-20261124)
    db 'SteamHTMLSurface_SetPageScaleFactor', 0 ; steamwrap ordinal 123
    db 'SteamUserStats_RequestCurrentStats', 0 ; steamwrap ordinal 435
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetStatInt32 (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetStatInt32', 0 ; steamwrap ordinal 429
    db 'SteamUserStats_GetStatFloat', 0 ; steamwrap ordinal 428
    db 'SteamUserStats_SetStatInt32', 0 ; steamwrap ordinal 442
    db 'SteamUserStats_SetStatFloat', 0 ; steamwrap ordinal 441
    db 'SteamUserStats_UpdateAvgRateStat', 0 ; steamwrap ordinal 444
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievement (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievement (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetAchievement', 0 ; steamwrap ordinal 409
    dw C3AlignZero27 ; zero alignment before SteamUserStats_SetAchievement (steamwrap-export-storage-20261124)
    db 'SteamUserStats_SetAchievement', 0 ; steamwrap ordinal 440
    dw C3AlignZero27 ; zero alignment before SteamUserStats_ClearAchievement (steamwrap-export-storage-20261124)
    db 'SteamUserStats_ClearAchievement', 0 ; steamwrap ordinal 404
    db 'SteamUserStats_GetAchievementAndUnlockTime', 0 ; steamwrap ordinal 411
    db C3AlignZero27 ; zero alignment before SteamUserStats_StoreStats (steamwrap-export-storage-20261124)
    db 'SteamUserStats_StoreStats', 0 ; steamwrap ordinal 443
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievementIcon (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetAchievementIcon', 0 ; steamwrap ordinal 413
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievementDisplayAttribute (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetAchievementDisplayAttribute', 0 ; steamwrap ordinal 412
    dw C3AlignZero27 ; zero alignment before SteamUserStats_IndicateAchievementProgress (steamwrap-export-storage-20261124)
    db 'SteamUserStats_IndicateAchievementProgress', 0 ; steamwrap ordinal 434
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetNumAchievements (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetNumAchievements', 0 ; steamwrap ordinal 426
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievementName (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetAchievementName', 0 ; steamwrap ordinal 414
    dw C3AlignZero27 ; zero alignment before SteamUserStats_RequestUserStats (steamwrap-export-storage-20261124)
    db 'SteamUserStats_RequestUserStats', 0 ; steamwrap ordinal 438
    db 'SteamUserStats_GetUserStatInt32', 0 ; steamwrap ordinal 433
    db 'SteamUserStats_GetUserStatFloat', 0 ; steamwrap ordinal 432
    db 'SteamUserStats_GetUserAchievement', 0 ; steamwrap ordinal 430
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetUserAchievementAndUnlockTime (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetUserAchievementAndUnlockTime', 0 ; steamwrap ordinal 431
    db C3AlignZero27 ; zero alignment before SteamUserStats_ResetAllStats (steamwrap-export-storage-20261124)
    db 'SteamUserStats_ResetAllStats', 0 ; steamwrap ordinal 439
    dw C3AlignZero27 ; zero alignment before SteamUserStats_FindOrCreateLeaderboard (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_FindOrCreateLeaderboard (steamwrap-export-storage-20261124)
    db 'SteamUserStats_FindOrCreateLeaderboard', 0 ; steamwrap ordinal 408
    db C3AlignZero27 ; zero alignment before SteamUserStats_FindLeaderboard (steamwrap-export-storage-20261124)
    db 'SteamUserStats_FindLeaderboard', 0 ; steamwrap ordinal 407
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetLeaderboardName (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetLeaderboardName', 0 ; steamwrap ordinal 422
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetLeaderboardEntryCount (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetLeaderboardEntryCount', 0 ; steamwrap ordinal 421
    db 'SteamUserStats_GetLeaderboardSortMethod', 0 ; steamwrap ordinal 423
    db 'SteamUserStats_GetLeaderboardDisplayType', 0 ; steamwrap ordinal 420
    dw C3AlignZero27 ; zero alignment before SteamUserStats_DownloadLeaderboardEntries (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_DownloadLeaderboardEntries (steamwrap-export-storage-20261124)
    db 'SteamUserStats_DownloadLeaderboardEntries', 0 ; steamwrap ordinal 405
    dw C3AlignZero27 ; zero alignment before SteamUserStats_DownloadLeaderboardEntriesForUsers (steamwrap-export-storage-20261124)
    db 'SteamUserStats_DownloadLeaderboardEntriesForUsers', 0 ; steamwrap ordinal 406
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetDownloadedLeaderboardEntry (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetDownloadedLeaderboardEntry', 0 ; steamwrap ordinal 415
    dw C3AlignZero27 ; zero alignment before SteamUserStats_UploadLeaderboardScore (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_UploadLeaderboardScore (steamwrap-export-storage-20261124)
    db 'SteamUserStats_UploadLeaderboardScore', 0 ; steamwrap ordinal 445
    dw C3AlignZero27 ; zero alignment before SteamUserStats_AttachLeaderboardUGC (steamwrap-export-storage-20261124)
    db 'SteamUserStats_AttachLeaderboardUGC', 0 ; steamwrap ordinal 403
    db 'SteamUserStats_GetNumberOfCurrentPlayers', 0 ; steamwrap ordinal 427
    dw C3AlignZero27 ; zero alignment before SteamUserStats_RequestGlobalAchievementPercentages (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_RequestGlobalAchievementPercentages (steamwrap-export-storage-20261124)
    db 'SteamUserStats_RequestGlobalAchievementPercentages', 0 ; steamwrap ordinal 436
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetMostAchievedAchievementInfo (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetMostAchievedAchievementInfo', 0 ; steamwrap ordinal 424
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetNextMostAchievedAchievementInfo (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetNextMostAchievedAchievementInfo', 0 ; steamwrap ordinal 425
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetAchievementAchievedPercent (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetAchievementAchievedPercent', 0 ; steamwrap ordinal 410
    dw C3AlignZero27 ; zero alignment before SteamUserStats_RequestGlobalStats (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_RequestGlobalStats (steamwrap-export-storage-20261124)
    db 'SteamUserStats_RequestGlobalStats', 0 ; steamwrap ordinal 437
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetGlobalStatInt64 (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetGlobalStatInt64', 0 ; steamwrap ordinal 419
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetGlobalStatDouble (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetGlobalStatDouble', 0 ; steamwrap ordinal 416
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetGlobalStatHistoryInt64 (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetGlobalStatHistoryInt64', 0 ; steamwrap ordinal 418
    dw C3AlignZero27 ; zero alignment before SteamUserStats_GetGlobalStatHistoryDouble (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUserStats_GetGlobalStatHistoryDouble (steamwrap-export-storage-20261124)
    db 'SteamUserStats_GetGlobalStatHistoryDouble', 0 ; steamwrap ordinal 417
    dw C3AlignZero27 ; zero alignment before SteamUnifiedMessages_SendMethod (steamwrap-export-storage-20261124)
    db 'SteamUnifiedMessages_SendMethod', 0 ; steamwrap ordinal 401
    db 'SteamUnifiedMessages_GetMethodResponseInfo', 0 ; steamwrap ordinal 399
    db C3AlignZero27 ; zero alignment before SteamUnifiedMessages_GetMethodResponseData (steamwrap-export-storage-20261124)
    db 'SteamUnifiedMessages_GetMethodResponseData', 0 ; steamwrap ordinal 398
    db C3AlignZero27 ; zero alignment before SteamUnifiedMessages_ReleaseMethod (steamwrap-export-storage-20261124)
    db 'SteamUnifiedMessages_ReleaseMethod', 0 ; steamwrap ordinal 400
    db C3AlignZero27 ; zero alignment before SteamUnifiedMessages_SendNotification (steamwrap-export-storage-20261124)
    db 'SteamUnifiedMessages_SendNotification', 0 ; steamwrap ordinal 402
    dw C3AlignZero27 ; zero alignment before SteamUGC_CreateQueryUserUGCRequest (steamwrap-export-storage-20261124)
    db 'SteamUGC_CreateQueryUserUGCRequest', 0 ; steamwrap ordinal 371
    db C3AlignZero27 ; zero alignment before SteamUGC_CreateQueryAllUGCRequest (steamwrap-export-storage-20261124)
    db 'SteamUGC_CreateQueryAllUGCRequest', 0 ; steamwrap ordinal 370
    dw C3AlignZero27 ; zero alignment before SteamUGC_SendQueryUGCRequest (steamwrap-export-storage-20261124)
    db 'SteamUGC_SendQueryUGCRequest', 0 ; steamwrap ordinal 380
    dw C3AlignZero27 ; zero alignment before SteamUGC_GetQueryUGCResult (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUGC_GetQueryUGCResult (steamwrap-export-storage-20261124)
    db 'SteamUGC_GetQueryUGCResult', 0 ; steamwrap ordinal 376
    db C3AlignZero27 ; zero alignment before SteamUGC_ReleaseQueryUGCRequest (steamwrap-export-storage-20261124)
    db 'SteamUGC_ReleaseQueryUGCRequest', 0 ; steamwrap ordinal 378
    db 'SteamUGC_AddRequiredTag', 0 ; steamwrap ordinal 368
    db 'SteamUGC_AddExcludedTag', 0 ; steamwrap ordinal 367
    db 'SteamUGC_SetReturnLongDescription', 0 ; steamwrap ordinal 391
    dw C3AlignZero27 ; zero alignment before SteamUGC_SetReturnTotalOnly (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetReturnTotalOnly', 0 ; steamwrap ordinal 392
    db 'SteamUGC_SetAllowCachedResponse', 0 ; steamwrap ordinal 381
    db 'SteamUGC_SetCloudFileNameFilter', 0 ; steamwrap ordinal 382
    db 'SteamUGC_SetMatchAnyTag', 0 ; steamwrap ordinal 389
    db 'SteamUGC_SetSearchText', 0 ; steamwrap ordinal 393
    db C3AlignZero27 ; zero alignment before SteamUGC_SetRankedByTrendDays (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetRankedByTrendDays', 0 ; steamwrap ordinal 390
    dw C3AlignZero27 ; zero alignment before SteamUGC_RequestUGCDetails (steamwrap-export-storage-20261124)
    db 'SteamUGC_RequestUGCDetails', 0 ; steamwrap ordinal 379
    db C3AlignZero27 ; zero alignment before SteamUGC_CreateItem (steamwrap-export-storage-20261124)
    db 'SteamUGC_CreateItem', 0 ; steamwrap ordinal 369
    db 'SteamUGC_StartItemUpdate', 0 ; steamwrap ordinal 394
    dw C3AlignZero27 ; zero alignment before SteamUGC_SetItemTitle (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUGC_SetItemTitle (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetItemTitle', 0 ; steamwrap ordinal 387
    dw C3AlignZero27 ; zero alignment before SteamUGC_SetItemDescription (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetItemDescription', 0 ; steamwrap ordinal 384
    db 'SteamUGC_SetItemVisibility', 0 ; steamwrap ordinal 388
    db C3AlignZero27 ; zero alignment before SteamUGC_SetItemTags (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetItemTags', 0 ; steamwrap ordinal 386
    dw C3AlignZero27 ; zero alignment before SteamUGC_SetItemContent (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUGC_SetItemContent (steamwrap-export-storage-20261124)
    db 'SteamUGC_SetItemContent', 0 ; steamwrap ordinal 383
    db 'SteamUGC_SetItemPreview', 0 ; steamwrap ordinal 385
    db 'SteamUGC_SubmitItemUpdate', 0 ; steamwrap ordinal 395
    dw C3AlignZero27 ; zero alignment before SteamUGC_GetItemUpdateProgress (steamwrap-export-storage-20261124)
    db 'SteamUGC_GetItemUpdateProgress', 0 ; steamwrap ordinal 374
    db C3AlignZero27 ; zero alignment before SteamUGC_SubscribeItem (steamwrap-export-storage-20261124)
    db 'SteamUGC_SubscribeItem', 0 ; steamwrap ordinal 396
    db C3AlignZero27 ; zero alignment before SteamUGC_UnsubscribeItem (steamwrap-export-storage-20261124)
    db 'SteamUGC_UnsubscribeItem', 0 ; steamwrap ordinal 397
    dw C3AlignZero27 ; zero alignment before SteamUGC_GetNumSubscribedItems (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamUGC_GetNumSubscribedItems (steamwrap-export-storage-20261124)
    db 'SteamUGC_GetNumSubscribedItems', 0 ; steamwrap ordinal 375
    db C3AlignZero27 ; zero alignment before SteamUGC_GetSubscribedItems (steamwrap-export-storage-20261124)
    db 'SteamUGC_GetSubscribedItems', 0 ; steamwrap ordinal 377
    db 'SteamUGC_GetItemState', 0 ; steamwrap ordinal 373
    dw C3AlignZero27 ; zero alignment before SteamUGC_GetItemInstallInfo (steamwrap-export-storage-20261124)
    db 'SteamUGC_GetItemInstallInfo', 0 ; steamwrap ordinal 372
    db 'SteamScreenshots_WriteScreenshot', 0 ; steamwrap ordinal 323
    dw C3AlignZero27 ; zero alignment before SteamScreenshots_AddScreenshotToLibrary (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamScreenshots_AddScreenshotToLibrary (steamwrap-export-storage-20261124)
    db 'SteamScreenshots_AddScreenshotToLibrary', 0 ; steamwrap ordinal 317
    db 'SteamScreenshots_TriggerScreenshot', 0 ; steamwrap ordinal 322
    db C3AlignZero27 ; zero alignment before SteamScreenshots_HookScreenshots (steamwrap-export-storage-20261124)
    db 'SteamScreenshots_HookScreenshots', 0 ; steamwrap ordinal 318
    dw C3AlignZero27 ; zero alignment before SteamScreenshots_SetLocation (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamScreenshots_SetLocation (steamwrap-export-storage-20261124)
    db 'SteamScreenshots_SetLocation', 0 ; steamwrap ordinal 319
    dw C3AlignZero27 ; zero alignment before SteamScreenshots_TagUser (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamScreenshots_TagUser (steamwrap-export-storage-20261124)
    db 'SteamScreenshots_TagUser', 0 ; steamwrap ordinal 321
    dw C3AlignZero27 ; zero alignment before SteamScreenshots_TagPublishedFile (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamScreenshots_TagPublishedFile (steamwrap-export-storage-20261124)
    db 'SteamScreenshots_TagPublishedFile', 0 ; steamwrap ordinal 320
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileWrite (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileWrite', 0 ; steamwrap ordinal 279
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileRead (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileRead (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileRead', 0 ; steamwrap ordinal 277
    db 'SteamRemoteStorage_FileForget', 0 ; steamwrap ordinal 275
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileDelete (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileDelete', 0 ; steamwrap ordinal 273
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileShare (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileShare', 0 ; steamwrap ordinal 278
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_SetSyncPlatforms (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_SetSyncPlatforms (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_SetSyncPlatforms', 0 ; steamwrap ordinal 302
    db 'SteamRemoteStorage_FileWriteStreamOpen', 0 ; steamwrap ordinal 282
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileWriteStreamWriteChunk (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileWriteStreamWriteChunk', 0 ; steamwrap ordinal 283
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileWriteStreamClose (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileWriteStreamClose (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileWriteStreamClose', 0 ; steamwrap ordinal 281
    db 'SteamRemoteStorage_FileWriteStreamCancel', 0 ; steamwrap ordinal 280
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileExists (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_FileExists (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FileExists', 0 ; steamwrap ordinal 274
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_FilePersisted (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_FilePersisted', 0 ; steamwrap ordinal 276
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetFileSize (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetFileSize (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetFileSize', 0 ; steamwrap ordinal 288
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetFileTimestamp (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetFileTimestamp', 0 ; steamwrap ordinal 289
    db 'SteamRemoteStorage_GetSyncPlatforms', 0 ; steamwrap ordinal 293
    db 'SteamRemoteStorage_GetFileCount', 0 ; steamwrap ordinal 286
    db 'SteamRemoteStorage_GetFileNameAndSize', 0 ; steamwrap ordinal 287
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetQuota (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetQuota', 0 ; steamwrap ordinal 292
    db 'SteamRemoteStorage_IsCloudEnabledForAccount', 0 ; steamwrap ordinal 297
    db 'SteamRemoteStorage_IsCloudEnabledForApp', 0 ; steamwrap ordinal 298
    db 'SteamRemoteStorage_SetCloudEnabledForApp', 0 ; steamwrap ordinal 301
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_UGCDownload (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UGCDownload (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UGCDownload', 0 ; steamwrap ordinal 305
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetUGCDownloadProgress (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetUGCDownloadProgress', 0 ; steamwrap ordinal 295
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetUGCDetails (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetUGCDetails', 0 ; steamwrap ordinal 294
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_UGCRead (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UGCRead (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UGCRead', 0 ; steamwrap ordinal 307
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetCachedUGCCount (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetCachedUGCCount', 0 ; steamwrap ordinal 284
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetCachedUGCHandle (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetCachedUGCHandle (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetCachedUGCHandle', 0 ; steamwrap ordinal 285
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_PublishWorkshopFile (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_PublishWorkshopFile', 0 ; steamwrap ordinal 300
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_CreatePublishedFileUpdateRequest (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_CreatePublishedFileUpdateRequest', 0 ; steamwrap ordinal 266
    db 'SteamRemoteStorage_UpdatePublishedFileFile', 0 ; steamwrap ordinal 310
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdatePublishedFilePreviewFile (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UpdatePu' ; steamwrap ordinal 311

C3AlignZero30 equ 0x0
C3Slot28d_GB0042EB5C_TX_M_ac4eb203 equ 0x42eb5c
C3Hdr28_260c81d38f80 equ 0x6f42a8
C3AlignZero27 equ 0x0
C3Declared27_GB0070440C_TV0070440C_sub_0070440C_f42b5594 equ 0x70440c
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
D7_reflect_TSteamCallbacksManager_2e_init_5b_0_5d__2e_field_2d_offset_6f4224 equ 720
D7_reflect_TSteamCallbacksManager_2e_init_5b_0_5d__2e_type_2d_cell_6f4224 equ D7_reflect_cell_String
D7_reflect_TSteamCallbacksManager_2e_init_5b_1_5d__2e_field_2d_offset_6f4224 equ 724
D7_reflect_TSteamCallbacksManager_2e_init_5b_1_5d__2e_type_2d_cell_6f4224 equ D7_reflect_cell_String
D7_reflect_TSteamCallbacksManager_2e_init_5b_2_5d__2e_field_2d_offset_6f4224 equ 728
D7_reflect_TSteamCallbacksManager_2e_init_5b_2_5d__2e_type_2d_cell_6f4224 equ D7_reflect_cell_String
D7_reflect_TSteamCallbacksManager_2e_init_5b_3_5d__2e_field_2d_offset_6f4224 equ 732
D7_reflect_TSteamCallbacksManager_2e_init_5b_3_5d__2e_type_2d_cell_6f4224 equ D7_reflect_cell_String
D7_reflect_TSteamCallbacksManager_2e_init_5b_4_5d__2e_field_2d_offset_6f4224 equ 736
D7_reflect_TSteamCallbacksManager_2e_init_5b_4_5d__2e_type_2d_cell_6f4224 equ D7_reflect_cell_String
D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_count_6f4224 equ 5
D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_6f4224 equ 14
D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_6f4224 equ 0
; Delphi class ABI and separately linked native/Pascal method addresses.
C3accepted_classes_2e_tpersistent_2e_assignto equ 0x42577c
C3v_TComponent_4233f4_slot0 equ C3accepted_classes_2e_tpersistent_2e_assignto
C3v_TOSWCadenceAbleComponent_8901c0_slot0 equ C3v_TComponent_4233f4_slot0
C3v_TSteamCallbacksManager_6f4224_slot0 equ C3v_TOSWCadenceAbleComponent_8901c0_slot0
C3accepted_classes_2e_tcomponent_2e_defineproperties equ 0x42e738
C3v_TComponent_4233f4_slot1 equ C3accepted_classes_2e_tcomponent_2e_defineproperties
C3v_TOSWCadenceAbleComponent_8901c0_slot1 equ C3v_TComponent_4233f4_slot1
C3v_TSteamCallbacksManager_6f4224_slot1 equ C3v_TOSWCadenceAbleComponent_8901c0_slot1
C3accepted_classes_2e_tcomponent_2e_queryinterface equ 0x42eb64
C3v_TComponent_4233f4_slot10 equ C3accepted_classes_2e_tcomponent_2e_queryinterface
C3v_TOSWCadenceAbleComponent_8901c0_slot10 equ C3v_TComponent_4233f4_slot10
C3v_TSteamCallbacksManager_6f4224_slot10 equ C3v_TOSWCadenceAbleComponent_8901c0_slot10
C3native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Create equ 0x703d54
C3v_TSteamCallbacksManager_6f4224_slot11 equ C3native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Create
C3accepted_classes_2e_tpersistent_2e_assign equ 0x425698
C3v_TComponent_4233f4_slot2 equ C3accepted_classes_2e_tpersistent_2e_assign
C3v_TOSWCadenceAbleComponent_8901c0_slot2 equ C3v_TComponent_4233f4_slot2
C3v_TSteamCallbacksManager_6f4224_slot2 equ C3v_TOSWCadenceAbleComponent_8901c0_slot2
C3accepted_classes_2e_tcomponent_2e_loaded equ 0x42e810
C3v_TComponent_4233f4_slot3 equ C3accepted_classes_2e_tcomponent_2e_loaded
C3v_TOSWCadenceAbleComponent_8901c0_slot3 equ C3v_TComponent_4233f4_slot3
C3v_TSteamCallbacksManager_6f4224_slot3 equ C3v_TOSWCadenceAbleComponent_8901c0_slot3
C3native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Notification equ 0x703d28
C3v_TSteamCallbacksManager_6f4224_slot4 equ C3native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Notification
C3accepted_classes_2e_tcomponent_2e_readstate equ 0x42e820
C3v_TComponent_4233f4_slot5 equ C3accepted_classes_2e_tcomponent_2e_readstate
C3v_TOSWCadenceAbleComponent_8901c0_slot5 equ C3v_TComponent_4233f4_slot5
C3v_TSteamCallbacksManager_6f4224_slot5 equ C3v_TOSWCadenceAbleComponent_8901c0_slot5
C3accepted_classes_2e_tcomponent_2e_setname equ 0x42e918
C3v_TComponent_4233f4_slot6 equ C3accepted_classes_2e_tcomponent_2e_setname
C3v_TOSWCadenceAbleComponent_8901c0_slot6 equ C3v_TComponent_4233f4_slot6
C3v_TSteamCallbacksManager_6f4224_slot6 equ C3v_TOSWCadenceAbleComponent_8901c0_slot6
C3accepted_classes_2e_tcomponent_2e_validaterename equ 0x42e830
C3v_TComponent_4233f4_slot8 equ C3accepted_classes_2e_tcomponent_2e_validaterename
C3v_TOSWCadenceAbleComponent_8901c0_slot8 equ C3v_TComponent_4233f4_slot8
C3v_TSteamCallbacksManager_6f4224_slot8 equ C3v_TOSWCadenceAbleComponent_8901c0_slot8
; Delphi class ABI and separately linked native/Pascal method addresses.
C3_native_system_2e_TObject_2e_AfterConstruction equ 0x4047dc
C3_class_TObject_4011a0_vmtAfterConstruction equ C3_native_system_2e_TObject_2e_AfterConstruction
C3_class_TPersistent_4224d0_vmtAfterConstruction equ C3_class_TObject_4011a0_vmtAfterConstruction
C3_class_TComponent_4233f4_vmtAfterConstruction equ C3_class_TPersistent_4224d0_vmtAfterConstruction
C3_class_TOSWCadenceAbleComponent_8901c0_vmtAfterConstruction equ C3_class_TComponent_4233f4_vmtAfterConstruction
C3_class_TSteamCallbacksManager_6f4224_vmtAfterConstruction equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtAfterConstruction
D7_no_table equ 0
C3_class_TSteamCallbacksManager_6f4224_vmtAutoTable equ D7_no_table
C3_native_Classes_2e_TComponent_2e_BeforeDestruction equ 0x42e484
C3_class_TComponent_4233f4_vmtBeforeDestruction equ C3_native_Classes_2e_TComponent_2e_BeforeDestruction
C3_class_TOSWCadenceAbleComponent_8901c0_vmtBeforeDestruction equ C3_class_TComponent_4233f4_vmtBeforeDestruction
C3_class_TSteamCallbacksManager_6f4224_vmtBeforeDestruction equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtBeforeDestruction
C3_class_TSteamCallbacksManager_6f4224 equ 0x6f4224
D7_pointer_bytes equ 4
D7_init_header_bytes equ 10
D7_managed_field_bytes equ 8
C3_class_TSteamCallbacksManager_6f4224_vmtClassName equ C3_class_TSteamCallbacksManager_6f4224 + 13 * D7_pointer_bytes + D7_init_header_bytes + 5 * D7_managed_field_bytes
C3_native_system_2e_TObject_2e_DefaultHandler equ 0x4047d8
C3_class_TObject_4011a0_vmtDefaultHandler equ C3_native_system_2e_TObject_2e_DefaultHandler
C3_class_TPersistent_4224d0_vmtDefaultHandler equ C3_class_TObject_4011a0_vmtDefaultHandler
C3_class_TComponent_4233f4_vmtDefaultHandler equ C3_class_TPersistent_4224d0_vmtDefaultHandler
C3_class_TOSWCadenceAbleComponent_8901c0_vmtDefaultHandler equ C3_class_TComponent_4233f4_vmtDefaultHandler
C3_class_TSteamCallbacksManager_6f4224_vmtDefaultHandler equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtDefaultHandler
C3_native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Destroy equ 0x7043c8
C3_class_TSteamCallbacksManager_6f4224_vmtDestroy equ C3_native_XDScriptSteamAPP_2e_TSteamCallbacksManager_2e_Destroy
C3_native_system_2e_TObject_2e_Dispatch equ 0x4047e4
C3_class_TObject_4011a0_vmtDispatch equ C3_native_system_2e_TObject_2e_Dispatch
C3_class_TPersistent_4224d0_vmtDispatch equ C3_class_TObject_4011a0_vmtDispatch
C3_class_TComponent_4233f4_vmtDispatch equ C3_class_TPersistent_4224d0_vmtDispatch
C3_class_TOSWCadenceAbleComponent_8901c0_vmtDispatch equ C3_class_TComponent_4233f4_vmtDispatch
C3_class_TSteamCallbacksManager_6f4224_vmtDispatch equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtDispatch
C3_class_TSteamCallbacksManager_6f4224_vmtDynamicTable equ D7_no_table
C3_class_TSteamCallbacksManager_6f4224_vmtFieldTable equ D7_no_table
C3_native_system_2e_TObject_2e_FreeInstance equ 0x404528
C3_class_TObject_4011a0_vmtFreeInstance equ C3_native_system_2e_TObject_2e_FreeInstance
C3_class_TPersistent_4224d0_vmtFreeInstance equ C3_class_TObject_4011a0_vmtFreeInstance
C3_class_TComponent_4233f4_vmtFreeInstance equ C3_class_TPersistent_4224d0_vmtFreeInstance
C3_class_TOSWCadenceAbleComponent_8901c0_vmtFreeInstance equ C3_class_TComponent_4233f4_vmtFreeInstance
C3_class_TSteamCallbacksManager_6f4224_vmtFreeInstance equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtFreeInstance
C3_class_TSteamCallbacksManager_6f4224_vmtInitTable equ C3_class_TSteamCallbacksManager_6f4224 + 13 * D7_pointer_bytes
C3_class_TSteamCallbacksManager_6f4224_vmtIntfTable equ D7_no_table
C3_class_TSteamCallbacksManager_6f4224_vmtMethodTable equ D7_no_table
C3_native_system_2e_TObject_2e_NewInstance equ 0x40450c
C3_class_TObject_4011a0_vmtNewInstance equ C3_native_system_2e_TObject_2e_NewInstance
C3_class_TPersistent_4224d0_vmtNewInstance equ C3_class_TObject_4011a0_vmtNewInstance
C3_class_TComponent_4233f4_vmtNewInstance equ C3_class_TPersistent_4224d0_vmtNewInstance
C3_class_TOSWCadenceAbleComponent_8901c0_vmtNewInstance equ C3_class_TComponent_4233f4_vmtNewInstance
C3_class_TSteamCallbacksManager_6f4224_vmtNewInstance equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtNewInstance
C3_class_TOSWCadenceAbleComponent_8901c0 equ 0x8901c0
D7_vmtSelfPtr equ -76
C3_class_TSteamCallbacksManager_6f4224_vmtParent equ C3_class_TOSWCadenceAbleComponent_8901c0 + D7_vmtSelfPtr
C3_native_Classes_2e_TComponent_2e_SafeCallException equ 0x42eb44
C3_class_TComponent_4233f4_vmtSafeCallException equ C3_native_Classes_2e_TComponent_2e_SafeCallException
C3_class_TOSWCadenceAbleComponent_8901c0_vmtSafeCallException equ C3_class_TComponent_4233f4_vmtSafeCallException
C3_class_TSteamCallbacksManager_6f4224_vmtSafeCallException equ C3_class_TOSWCadenceAbleComponent_8901c0_vmtSafeCallException
C3_class_TSteamCallbacksManager_6f4224_vmtSelfPtr equ C3_class_TSteamCallbacksManager_6f4224
; Generated fixed-address x86-32 source. Edit with --allow-changes.
bits 32
org 0x006f101f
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
    db 'blishedFilePreviewFile', 0 ; steamwrap ordinal 311
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdatePublishedFileTitle (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UpdatePublishedFileTitle', 0 ; steamwrap ordinal 314
    db 'SteamRemoteStorage_UpdatePublishedFileDescription', 0 ; steamwrap ordinal 309
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdatePublishedFileVisibility (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UpdatePublishedFileVisibility', 0 ; steamwrap ordinal 315
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdatePublishedFileTags (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdatePublishedFileTags (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UpdatePublishedFileTags', 0 ; steamwrap ordinal 313
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_CommitPublishedFileUpdate (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_CommitPublishedFileUpdate', 0 ; steamwrap ordinal 265
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetPublishedFileDetails (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetPublishedFileDetails (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetPublishedFileDetails', 0 ; steamwrap ordinal 290
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_DeletePublishedFile (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_DeletePublishedFile', 0 ; steamwrap ordinal 267
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_EnumerateUserPublishedFiles (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_EnumerateUserPublishedFiles', 0 ; steamwrap ordinal 270
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_SubscribePublishedFile (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_SubscribePublishedFile', 0 ; steamwrap ordinal 304
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_EnumerateUserSubscribedFiles (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_EnumerateUserSubscribedFiles', 0 ; steamwrap ordinal 272
    db 'SteamRemoteStorage_UnsubscribePublishedFile', 0 ; steamwrap ordinal 308
    db 'SteamRemoteStorage_UpdatePublishedFileSetChangeDescription', 0 ; steamwrap ordinal 312
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetPublishedItemVoteDetails (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetPublishedItemVoteDetails', 0 ; steamwrap ordinal 291
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UpdateUserPublishedItemVote (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UpdateUserPublishedItemVote', 0 ; steamwrap ordinal 316
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_GetUserPublishedItemVoteDetails (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_GetUserPublishedItemVoteDetails', 0 ; steamwrap ordinal 296
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_EnumerateUserSharedWorkshopFiles (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_EnumerateUserSharedWorkshopFiles', 0 ; steamwrap ordinal 271
    db 'SteamRemoteStorage_PublishVideo', 0 ; steamwrap ordinal 299
    db 'SteamRemoteStorage_SetUserPublishedFileAction', 0 ; steamwrap ordinal 303
    dw C3AlignZero27 ; zero alignment before SteamRemoteStorage_EnumeratePublishedFilesByUserAction (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_EnumeratePublishedFilesByUserAction', 0 ; steamwrap ordinal 268
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_EnumeratePublishedWorkshopFiles (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_EnumeratePublishedWorkshopFiles', 0 ; steamwrap ordinal 269
    db C3AlignZero27 ; zero alignment before SteamRemoteStorage_UGCDownloadToLocation (steamwrap-export-storage-20261124)
    db 'SteamRemoteStorage_UGCDownloadToLocation', 0 ; steamwrap ordinal 306
    dw C3AlignZero27 ; zero alignment before SteamNetworking_SendP2PPacket (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamNetworking_SendP2PPacket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_SendP2PPacket', 0 ; steamwrap ordinal 264
    dw C3AlignZero27 ; zero alignment before SteamNetworking_IsP2PPacketAvailable (steamwrap-export-storage-20261124)
    db 'SteamNetworking_IsP2PPacketAvailable', 0 ; steamwrap ordinal 259
    dw C3AlignZero27 ; zero alignment before SteamNetworking_ReadP2PPacket (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamNetworking_ReadP2PPacket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_ReadP2PPacket', 0 ; steamwrap ordinal 260
    dw C3AlignZero27 ; zero alignment before SteamNetworking_AcceptP2PSessionWithUser (steamwrap-export-storage-20261124)
    db 'SteamNetworking_AcceptP2PSessionWithUser', 0 ; steamwrap ordinal 243
    dw C3AlignZero27 ; zero alignment before SteamNetworking_CloseP2PSessionWithUser (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamNetworking_CloseP2PSessionWithUser (steamwrap-export-storage-20261124)
    db 'SteamNetworking_CloseP2PSessionWithUser', 0 ; steamwrap ordinal 246
    db 'SteamNetworking_CloseP2PChannelWithUser', 0 ; steamwrap ordinal 245
    db 'SteamNetworking_GetP2PSessionState', 0 ; steamwrap ordinal 254
    db C3AlignZero27 ; zero alignment before SteamNetworking_AllowP2PPacketRelay (steamwrap-export-storage-20261124)
    db 'SteamNetworking_AllowP2PPacketRelay', 0 ; steamwrap ordinal 244
    db 'SteamNetworking_CreateListenSocket', 0 ; steamwrap ordinal 248
    db C3AlignZero27 ; zero alignment before SteamNetworking_CreateP2PConnectionSocket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_CreateP2PConnectionSocket', 0 ; steamwrap ordinal 249
    dw C3AlignZero27 ; zero alignment before SteamNetworking_CreateConnectionSocket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_CreateConnectionSocket', 0 ; steamwrap ordinal 247
    db C3AlignZero27 ; zero alignment before SteamNetworking_DestroySocket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_DestroySocket', 0 ; steamwrap ordinal 251
    dw C3AlignZero27 ; zero alignment before SteamNetworking_DestroyListenSocket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_DestroyListenSocket', 0 ; steamwrap ordinal 250
    db 'SteamNetworking_SendDataOnSocket', 0 ; steamwrap ordinal 263
    dw C3AlignZero27 ; zero alignment before SteamNetworking_IsDataAvailableOnSocket (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamNetworking_IsDataAvailableOnSocket (steamwrap-export-storage-20261124)
    db 'SteamNetworking_IsDataAvailableOnSocket', 0 ; steamwrap ordinal 258
    db 'SteamNetworking_RetrieveDataFromSocket', 0 ; steamwrap ordinal 262
    db C3AlignZero27 ; zero alignment before SteamNetworking_IsDataAvailable (steamwrap-export-storage-20261124)
    db 'SteamNetworking_IsDataAvailable', 0 ; steamwrap ordinal 257
    db 'SteamNetworking_RetrieveData', 0 ; steamwrap ordinal 261
    dw C3AlignZero27 ; zero alignment before SteamNetworking_GetSocketInfo (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamNetworking_GetSocketInfo (steamwrap-export-storage-20261124)
    db 'SteamNetworking_GetSocketInfo', 0 ; steamwrap ordinal 256
    dw C3AlignZero27 ; zero alignment before SteamNetworking_GetListenSocketInfo (steamwrap-export-storage-20261124)
    db 'SteamNetworking_GetListenSocketInfo', 0 ; steamwrap ordinal 252
    db 'SteamNetworking_GetSocketConnectionType', 0 ; steamwrap ordinal 255
    db 'SteamNetworking_GetMaxPacketSize', 0 ; steamwrap ordinal 253
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetFavoriteGameCount (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetFavoriteGameCount (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetFavoriteGameCount', 0 ; steamwrap ordinal 164
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetFavoriteGame (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetFavoriteGame', 0 ; steamwrap ordinal 163
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_AddFavoriteGame (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_AddFavoriteGame (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddFavoriteGame', 0 ; steamwrap ordinal 151
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_RemoveFavoriteGame (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_RemoveFavoriteGame (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_RemoveFavoriteGame', 0 ; steamwrap ordinal 188
    db 'SteamMatchmaking_RequestLobbyList', 0 ; steamwrap ordinal 191
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListStringFilter (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddRequestLobbyListStringFilter', 0 ; steamwrap ordinal 158
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListNumericalFilter (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListNumericalFilter (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddRequestLobbyListNumericalFilter', 0 ; steamwrap ordinal 156
    db 'SteamMatchmaking_AddRequestLobbyListNearValueFilter', 0 ; steamwrap ordinal 155
    db 'SteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable', 0 ; steamwrap ordinal 154
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListDistanceFilter (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListDistanceFilter (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddRequestLobbyListDistanceFilter', 0 ; steamwrap ordinal 153
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListResultCountFilter (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddRequestLobbyListResultCountFilter', 0 ; steamwrap ordinal 157
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter', 0 ; steamwrap ordinal 152
    db 'SteamMatchmaking_GetLobbyByIndex', 0 ; steamwrap ordinal 165
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_CreateLobby (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_CreateLobby (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_CreateLobby', 0 ; steamwrap ordinal 161
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_JoinLobby (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_JoinLobby (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_JoinLobby', 0 ; steamwrap ordinal 183
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_LeaveLobby (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_LeaveLobby', 0 ; steamwrap ordinal 184
    db 'SteamMatchmaking_InviteUserToLobby', 0 ; steamwrap ordinal 181
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetNumLobbyMembers (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetNumLobbyMembers', 0 ; steamwrap ordinal 175
    db 'SteamMatchmaking_GetLobbyMemberByIndex', 0 ; steamwrap ordinal 171
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyData (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyData', 0 ; steamwrap ordinal 167
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyData (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLobbyData', 0 ; steamwrap ordinal 194
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyDataCount (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyDataCount', 0 ; steamwrap ordinal 169
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyDataByIndex (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyDataByIndex', 0 ; steamwrap ordinal 168
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_DeleteLobbyData (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_DeleteLobbyData (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_DeleteLobbyData', 0 ; steamwrap ordinal 162
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyMemberData (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyMemberData (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyMemberData', 0 ; steamwrap ordinal 172
    db 'SteamMatchmaking_SetLobbyMemberData', 0 ; steamwrap ordinal 197
    db 'SteamMatchmaking_SendLobbyChatMsg', 0 ; steamwrap ordinal 192
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyChatEntry (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyChatEntry', 0 ; steamwrap ordinal 166
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_RequestLobbyData (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_RequestLobbyData', 0 ; steamwrap ordinal 190
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyGameServer (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLobbyGameServer', 0 ; steamwrap ordinal 195
    db 'SteamMatchmaking_GetLobbyGameServer', 0 ; steamwrap ordinal 170
    db 'SteamMatchmaking_SetLobbyMemberLimit', 0 ; steamwrap ordinal 198
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyMemberLimit (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyMemberLimit (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyMemberLimit', 0 ; steamwrap ordinal 173
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyType (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyType (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLobbyType', 0 ; steamwrap ordinal 200
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyJoinable (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLobbyJoinable', 0 ; steamwrap ordinal 196
    dw C3AlignZero27 ; zero alignment before SteamMatchmaking_GetLobbyOwner (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_GetLobbyOwner', 0 ; steamwrap ordinal 174
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLobbyOwner (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLobbyOwner', 0 ; steamwrap ordinal 199
    db C3AlignZero27 ; zero alignment before SteamMatchmaking_SetLinkedLobby (steamwrap-export-storage-20261124)
    db 'SteamMatchmaking_SetLinkedLobby', 0 ; steamwrap ordinal 193
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x63, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x73, 0x5f, 0x52, 0x65, 0x71, 0x75, 0x65, 0x73, 0x74, 0x49, 0x6e, 0x74, 0x65, 0x72, 0x6e, 0x65, 0x74, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x4c, 0x69, 0x73, 0x74, 0x0, 0x0, 0x0 ; literal@006f1d10.LoadWrapper
    db 'SteamMatchmakingServers_RequestLANServerList', 0 ; steamwrap ordinal 149
    dw C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestFriendsServerList (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestFriendsServerList (steamwrap-export-storage-20261124)
    db 'SteamMatchmakingServers_RequestFriendsServerList', 0 ; steamwrap ordinal 147
    dw C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestFavoritesServerList (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestFavoritesServerList (steamwrap-export-storage-20261124)
    db 'SteamMatchmakingServers_RequestFavoritesServerList', 0 ; steamwrap ordinal 146
    db C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestHistoryServerList (steamwrap-export-storage-20261124)
    db 'SteamMatchmakingServers_RequestHistoryServerList', 0 ; steamwrap ordinal 148
    dw C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestSpectatorServerList (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamMatchmakingServers_RequestSpectatorServerList (steamwrap-export-storage-20261124)
    db 'SteamMatchmakingServers_RequestSpectatorServerList', 0 ; steamwrap ordinal 150
    db 0x0, 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x52, 0x65, 0x6c, 0x65, 0x61, 0x73, 0x65, 0x52, 0x65, 0x71, 0x75, 0x65, 0x73, 0x74, 0x0, 0x0 ; literal@006f1e43.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x47, 0x65, 0x74, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x44, 0x65, 0x74, 0x61, 0x69, 0x6c, 0x73, 0x0, 0x0, 0x0, 0x0 ; literal@006f1e64.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x53, 0x65, 0x74, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x44, 0x65, 0x74, 0x61, 0x69, 0x6c, 0x73, 0x0, 0x0, 0x0, 0x0 ; literal@006f1e88.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x43, 0x61, 0x6e, 0x63, 0x65, 0x6c, 0x51, 0x75, 0x65, 0x72, 0x79, 0x0 ; literal@006f1eac.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x52, 0x65, 0x66, 0x72, 0x65, 0x73, 0x68, 0x51, 0x75, 0x65, 0x72, 0x79, 0x0, 0x0, 0x0, 0x0 ; literal@006f1ec8.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x49, 0x73, 0x52, 0x65, 0x66, 0x72, 0x65, 0x73, 0x68, 0x69, 0x6e, 0x67, 0x0, 0x0, 0x0, 0x0 ; literal@006f1ee8.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x47, 0x65, 0x74, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x43, 0x6f, 0x75, 0x6e, 0x74, 0x0, 0x0 ; literal@006f1f08.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x52, 0x65, 0x66, 0x72, 0x65, 0x73, 0x68, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x0, 0x0, 0x0 ; literal@006f1f28.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x47, 0x65, 0x74, 0x50, 0x69, 0x6e, 0x67, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x0, 0x0, 0x0 ; literal@006f1f48.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x47, 0x65, 0x74, 0x50, 0x6c, 0x61, 0x79, 0x65, 0x72, 0x44, 0x65, 0x74, 0x61, 0x69, 0x6c, 0x73, 0x0, 0x0, 0x0, 0x0 ; literal@006f1f68.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x47, 0x65, 0x74, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x52, 0x75, 0x6c, 0x65, 0x73, 0x0, 0x0 ; literal@006f1f8c.LoadWrapper
    db 0x53, 0x74, 0x65, 0x61, 0x6d, 0x4d, 0x61, 0x74, 0x68, 0x6d, 0x61, 0x6b, 0x69, 0x6e, 0x67, 0x5f, 0x43, 0x61, 0x6e, 0x63, 0x65, 0x6c, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x51, 0x75, 0x65, 0x72, 0x79, 0x0, 0x0, 0x0 ; literal@006f1fac.LoadWrapper
    db 'SteamHTTP_CreateHTTPRequest', 0 ; steamwrap ordinal 129
    db 'SteamHTTP_SetHTTPRequestContextValue', 0 ; steamwrap ordinal 141
    dw C3AlignZero27 ; zero alignment before SteamHTTP_SetHTTPRequestNetworkActivityTimeout (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTTP_SetHTTPRequestNetworkActivityTimeout (steamwrap-export-storage-20261124)
    db 'SteamHTTP_SetHTTPRequestNetworkActivityTimeout', 0 ; steamwrap ordinal 144
    db C3AlignZero27 ; zero alignment before SteamHTTP_SetHTTPRequestHeaderValue (steamwrap-export-storage-20261124)
    db 'SteamHTTP_SetHTTPRequestHeaderValue', 0 ; steamwrap ordinal 143
    db 'SteamHTTP_SetHTTPRequestGetOrPostParameter', 0 ; steamwrap ordinal 142
    db C3AlignZero27 ; zero alignment before SteamHTTP_SendHTTPRequest (steamwrap-export-storage-20261124)
    db 'SteamHTTP_SendHTTPRequest', 0 ; steamwrap ordinal 139
    dw C3AlignZero27 ; zero alignment before SteamHTTP_SendHTTPRequestAndStreamResponse (steamwrap-export-storage-20261124)
    db 'SteamHTTP_SendHTTPRequestAndStreamResponse', 0 ; steamwrap ordinal 140
    db C3AlignZero27 ; zero alignment before SteamHTTP_DeferHTTPRequest (steamwrap-export-storage-20261124)
    db 'SteamHTTP_DeferHTTPRequest', 0 ; steamwrap ordinal 130
    db C3AlignZero27 ; zero alignment before SteamHTTP_PrioritizeHTTPRequest (steamwrap-export-storage-20261124)
    db 'SteamHTTP_PrioritizeHTTPRequest', 0 ; steamwrap ordinal 137
    db 'SteamHTTP_GetHTTPResponseHeaderSize', 0 ; steamwrap ordinal 134
    db 'SteamHTTP_GetHTTPResponseHeaderValue', 0 ; steamwrap ordinal 135
    dw C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPResponseBodySize (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPResponseBodySize (steamwrap-export-storage-20261124)
    db 'SteamHTTP_GetHTTPResponseBodySize', 0 ; steamwrap ordinal 133
    dw C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPResponseBodyData (steamwrap-export-storage-20261124)
    db 'SteamHTTP_GetHTTPResponseBodyData', 0 ; steamwrap ordinal 132
    dw C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPStreamingResponseBodyData (steamwrap-export-storage-20261124)
    db 'SteamHTTP_GetHTTPStreamingResponseBodyData', 0 ; steamwrap ordinal 136
    db C3AlignZero27 ; zero alignment before SteamHTTP_ReleaseHTTPRequest (steamwrap-export-storage-20261124)
    db 'SteamHTTP_ReleaseHTTPRequest', 0 ; steamwrap ordinal 138
    dw C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPDownloadProgressPct (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTTP_GetHTTPDownloadProgressPct (steamwrap-export-storage-20261124)
    db 'SteamHTTP_GetHTTPDownloadProgressPct', 0 ; steamwrap ordinal 131
    dw C3AlignZero27 ; zero alignment before SteamHTTP_SetHTTPRequestRawPostBody (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamHTTP_SetHTTPRequestRawPostBody (steamwrap-export-storage-20261124)
    db 'SteamHTTP_SetHTTPRequestRawPostBody', 0 ; steamwrap ordinal 145
    db 'SteamServer_Init', 0 ; steamwrap ordinal 338
    dw C3AlignZero27 ; zero alignment before SteamServer_SetProduct (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_SetProduct (steamwrap-export-storage-20261124)
    db 'SteamServer_SetProduct', 0 ; steamwrap ordinal 358
    db C3AlignZero27 ; zero alignment before SteamServer_SetGameDescription (steamwrap-export-storage-20261124)
    db 'SteamServer_SetGameDescription', 0 ; steamwrap ordinal 350
    db C3AlignZero27 ; zero alignment before SteamServer_SetModDir (steamwrap-export-storage-20261124)
    db 'SteamServer_SetModDir', 0 ; steamwrap ordinal 356
    db 0x0, 0x0, 0x53, 0x65, 0x74, 0x44, 0x65, 0x64, 0x69, 0x63, 0x61, 0x74, 0x65, 0x64, 0x53, 0x65, 0x72, 0x76, 0x65, 0x72, 0x0, 0x0 ; literal@006f22a6.LoadWrapper
    db 'SteamServer_LogOn', 0 ; steamwrap ordinal 342
    dw C3AlignZero27 ; zero alignment before SteamServer_LogOnAnonymous (steamwrap-export-storage-20261124)
    db 'SteamServer_LogOnAnonymous', 0 ; steamwrap ordinal 343
    db C3AlignZero27 ; zero alignment before SteamServer_LogOff (steamwrap-export-storage-20261124)
    db 'SteamServer_LogOff', 0 ; steamwrap ordinal 341
    db C3AlignZero27 ; zero alignment before SteamServer_IsLoggedOn (steamwrap-export-storage-20261124)
    db 'SteamServer_IsLoggedOn', 0 ; steamwrap ordinal 339
    db C3AlignZero27 ; zero alignment before SteamServer_IsSecure (steamwrap-export-storage-20261124)
    db 'SteamServer_IsSecure', 0 ; steamwrap ordinal 340
    dw C3AlignZero27 ; zero alignment before SteamServer_GetSteamID (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_GetSteamID (steamwrap-export-storage-20261124)
    db 'SteamServer_GetSteamID', 0 ; steamwrap ordinal 336
    db C3AlignZero27 ; zero alignment before SteamServer_WasRestartRequested (steamwrap-export-storage-20261124)
    db 'SteamServer_WasRestartRequested', 0 ; steamwrap ordinal 366
    db 'SteamServer_SetMaxPlayerCount', 0 ; steamwrap ordinal 355
    dw C3AlignZero27 ; zero alignment before SteamServer_SetBotPlayerCount (steamwrap-export-storage-20261124)
    db 'SteamServer_SetBotPlayerCount', 0 ; steamwrap ordinal 347
    dw C3AlignZero27 ; zero alignment before SteamServer_SetServerName (steamwrap-export-storage-20261124)
    db 'SteamServer_SetServerName', 0 ; steamwrap ordinal 360
    dw C3AlignZero27 ; zero alignment before SteamServer_SetMapName (steamwrap-export-storage-20261124)
    db 'SteamServer_SetMapName', 0 ; steamwrap ordinal 354
    db C3AlignZero27 ; zero alignment before SteamServer_SetPasswordProtected (steamwrap-export-storage-20261124)
    db 'SteamServer_SetPasswordProtected', 0 ; steamwrap ordinal 357
    dw C3AlignZero27 ; zero alignment before SteamServer_SetSpectatorPort (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_SetSpectatorPort (steamwrap-export-storage-20261124)
    db 'SteamServer_SetSpectatorPort', 0 ; steamwrap ordinal 361
    dw C3AlignZero27 ; zero alignment before SteamServer_SetSpectatorServerName (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_SetSpectatorServerName (steamwrap-export-storage-20261124)
    db 'SteamServer_SetSpectatorServerName', 0 ; steamwrap ordinal 362
    db C3AlignZero27 ; zero alignment before SteamServer_ClearAllKeyValues (steamwrap-export-storage-20261124)
    db 'SteamServer_ClearAllKeyValues', 0 ; steamwrap ordinal 327
    dw C3AlignZero27 ; zero alignment before SteamServer_SetKeyValue (steamwrap-export-storage-20261124)
    db 'SteamServer_SetKeyValue', 0 ; steamwrap ordinal 353
    db 'SteamServer_SetGameTags', 0 ; steamwrap ordinal 351
    db 'SteamServer_SetGameData', 0 ; steamwrap ordinal 349
    db 'SteamServer_SetRegion', 0 ; steamwrap ordinal 359
    dw C3AlignZero27 ; zero alignment before SteamServer_SendUserConnectAndAuthenticate (steamwrap-export-storage-20261124)
    db 'SteamServer_SendUserConnectAndAuthenticate', 0 ; steamwrap ordinal 345
    db C3AlignZero27 ; zero alignment before SteamServer_CreateUnauthenticatedUserConnection (steamwrap-export-storage-20261124)
    db 'SteamServer_CreateUnauthenticatedUserConnection', 0 ; steamwrap ordinal 329
    db 'SteamServer_SendUserDisconnect', 0 ; steamwrap ordinal 346
    db C3AlignZero27 ; zero alignment before SteamServer_UpdateUserData (steamwrap-export-storage-20261124)
    db 'SteamServer_UpdateUserData', 0 ; steamwrap ordinal 364
    db C3AlignZero27 ; zero alignment before SteamServer_GetAuthSessionTicket (steamwrap-export-storage-20261124)
    db 'SteamServer_GetAuthSessionTicket', 0 ; steamwrap ordinal 333
    dw C3AlignZero27 ; zero alignment before SteamServer_BeginAuthSession (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_BeginAuthSession (steamwrap-export-storage-20261124)
    db 'SteamServer_BeginAuthSession', 0 ; steamwrap ordinal 325
    dw C3AlignZero27 ; zero alignment before SteamServer_EndAuthSession (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_EndAuthSession (steamwrap-export-storage-20261124)
    db 'SteamServer_EndAuthSession', 0 ; steamwrap ordinal 331
    db C3AlignZero27 ; zero alignment before SteamServer_CancelAuthTicket (steamwrap-export-storage-20261124)
    db 'SteamServer_CancelAuthTicket', 0 ; steamwrap ordinal 326
    dw C3AlignZero27 ; zero alignment before SteamServer_UserHasLicenseForApp (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_UserHasLicenseForApp (steamwrap-export-storage-20261124)
    db 'SteamServer_UserHasLicenseForApp', 0 ; steamwrap ordinal 365
    dw C3AlignZero27 ; zero alignment before SteamServer_RequestUserGroupStatus (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_RequestUserGroupStatus (steamwrap-export-storage-20261124)
    db 'SteamServer_RequestUserGroupStatus', 0 ; steamwrap ordinal 344
    db C3AlignZero27 ; zero alignment before SteamServer_GetPublicIP (steamwrap-export-storage-20261124)
    db 'SteamServer_GetPublicIP', 0 ; steamwrap ordinal 335
    db 'SteamServer_HandleIncomingPacket', 0 ; steamwrap ordinal 337
    dw C3AlignZero27 ; zero alignment before SteamServer_GetNextOutgoingPacket (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_GetNextOutgoingPacket (steamwrap-export-storage-20261124)
    db 'SteamServer_GetNextOutgoingPacket', 0 ; steamwrap ordinal 334
    dw C3AlignZero27 ; zero alignment before SteamServer_EnableHeartbeats (steamwrap-export-storage-20261124)
    db 'SteamServer_EnableHeartbeats', 0 ; steamwrap ordinal 330
    dw C3AlignZero27 ; zero alignment before SteamServer_SetHeartbeatInterval (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_SetHeartbeatInterval (steamwrap-export-storage-20261124)
    db 'SteamServer_SetHeartbeatInterval', 0 ; steamwrap ordinal 352
    dw C3AlignZero27 ; zero alignment before SteamServer_ForceHeartbeat (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamServer_ForceHeartbeat (steamwrap-export-storage-20261124)
    db 'SteamServer_ForceHeartbeat', 0 ; steamwrap ordinal 332
    db C3AlignZero27 ; zero alignment before SteamServer_AssociateWithClan (steamwrap-export-storage-20261124)
    db 'SteamServer_AssociateWithClan', 0 ; steamwrap ordinal 324
    dw C3AlignZero27 ; zero alignment before SteamServer_ComputeNewPlayerCompatibility (steamwrap-export-storage-20261124)
    db 'SteamServer_ComputeNewPlayerCompatibility', 0 ; steamwrap ordinal 328
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetPersonaName (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetPersonaName', 0 ; steamwrap ordinal 71
    db 'SteamFriends_SetPersonaName', 0 ; steamwrap ordinal 92
    db 'SteamFriends_GetPersonaState', 0 ; steamwrap ordinal 72
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCount (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendCount', 0 ; steamwrap ordinal 57
    db 'SteamFriends_GetFriendByIndex', 0 ; steamwrap ordinal 54
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendRelationship (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendRelationship', 0 ; steamwrap ordinal 65
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendPersonaState (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendPersonaState', 0 ; steamwrap ordinal 64
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendPersonaName (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendPersonaName', 0 ; steamwrap ordinal 62
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendGamePlayed (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendGamePlayed', 0 ; steamwrap ordinal 60
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendPersonaNameHistory (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendPersonaNameHistory (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendPersonaNameHistory', 0 ; steamwrap ordinal 63
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetPlayerNickname (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetPlayerNickname (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetPlayerNickname', 0 ; steamwrap ordinal 73
    db C3AlignZero27 ; zero alignment before SteamFriends_HasFriend (steamwrap-export-storage-20261124)
    db 'SteamFriends_HasFriend', 0 ; steamwrap ordinal 76
    db C3AlignZero27 ; zero alignment before SteamFriends_GetClanCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanCount', 0 ; steamwrap ordinal 45
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetClanByIndex (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanByIndex', 0 ; steamwrap ordinal 42
    db 'SteamFriends_GetClanName', 0 ; steamwrap ordinal 46
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetClanTag (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetClanTag (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanTag', 0 ; steamwrap ordinal 50
    db 'SteamFriends_GetClanActivityCounts', 0 ; steamwrap ordinal 41
    db C3AlignZero27 ; zero alignment before SteamFriends_DownloadClanActivityCounts (steamwrap-export-storage-20261124)
    db 'SteamFriends_DownloadClanActivityCounts', 0 ; steamwrap ordinal 38
    db 'SteamFriends_GetFriendCountFromSource', 0 ; steamwrap ordinal 58
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendFromSourceByIndex (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendFromSourceByIndex', 0 ; steamwrap ordinal 59
    db 'SteamFriends_IsUserInSource', 0 ; steamwrap ordinal 81
    db 'SteamFriends_SetInGameVoiceSpeaking', 0 ; steamwrap ordinal 90
    db 'SteamFriends_ActivateGameOverlay', 0 ; steamwrap ordinal 31
    dw C3AlignZero27 ; zero alignment before SteamFriends_ActivateGameOverlayToUser (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_ActivateGameOverlayToUser (steamwrap-export-storage-20261124)
    db 'SteamFriends_ActivateGameOverlayToUser', 0 ; steamwrap ordinal 34
    db C3AlignZero27 ; zero alignment before SteamFriends_ActivateGameOverlayToWebPage (steamwrap-export-storage-20261124)
    db 'SteamFriends_ActivateGameOverlayToWebPage', 0 ; steamwrap ordinal 35
    dw C3AlignZero27 ; zero alignment before SteamFriends_ActivateGameOverlayToStore (steamwrap-export-storage-20261124)
    db 'SteamFriends_ActivateGameOverlayToStore', 0 ; steamwrap ordinal 33
    db 'SteamFriends_SetPlayedWith', 0 ; steamwrap ordinal 93
    db C3AlignZero27 ; zero alignment before SteamFriends_ActivateGameOverlayInviteDialog (steamwrap-export-storage-20261124)
    db 'SteamFriends_ActivateGameOverlayInviteDialog', 0 ; steamwrap ordinal 32
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetSmallFriendAvatar (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetSmallFriendAvatar (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetSmallFriendAvatar', 0 ; steamwrap ordinal 74
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetMediumFriendAvatar (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetMediumFriendAvatar', 0 ; steamwrap ordinal 70
    db C3AlignZero27 ; zero alignment before SteamFriends_GetLargeFriendAvatar (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetLargeFriendAvatar', 0 ; steamwrap ordinal 69
    dw C3AlignZero27 ; zero alignment before SteamFriends_RequestUserInformation (steamwrap-export-storage-20261124)
    db 'SteamFriends_RequestUserInformation', 0 ; steamwrap ordinal 88
    db 'SteamFriends_RequestClanOfficerList', 0 ; steamwrap ordinal 86
    db 'SteamFriends_GetClanOwner', 0 ; steamwrap ordinal 49
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetClanOfficerCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanOfficerCount', 0 ; steamwrap ordinal 48
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetClanOfficerByIndex (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetClanOfficerByIndex (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanOfficerByIndex', 0 ; steamwrap ordinal 47
    db C3AlignZero27 ; zero alignment before SteamFriends_GetUserRestrictions (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetUserRestrictions', 0 ; steamwrap ordinal 75
    dw C3AlignZero27 ; zero alignment before SteamFriends_SetRichPresence (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_SetRichPresence (steamwrap-export-storage-20261124)
    db 'SteamFriends_SetRichPresence', 0 ; steamwrap ordinal 94
    dw C3AlignZero27 ; zero alignment before SteamFriends_ClearRichPresence (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_ClearRichPresence (steamwrap-export-storage-20261124)
    db 'SteamFriends_ClearRichPresence', 0 ; steamwrap ordinal 36
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendRichPresence (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendRichPresence', 0 ; steamwrap ordinal 66
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendRichPresenceKeyCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendRichPresenceKeyCount', 0 ; steamwrap ordinal 68
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendRichPresenceKeyByIndex (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendRichPresenceKeyByIndex', 0 ; steamwrap ordinal 67
    dw C3AlignZero27 ; zero alignment before SteamFriends_RequestFriendRichPresence (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_RequestFriendRichPresence (steamwrap-export-storage-20261124)
    db 'SteamFriends_RequestFriendRichPresence', 0 ; steamwrap ordinal 87
    db C3AlignZero27 ; zero alignment before SteamFriends_InviteUserToGame (steamwrap-export-storage-20261124)
    db 'SteamFriends_InviteUserToGame', 0 ; steamwrap ordinal 77
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetCoplayFriendCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetCoplayFriendCount', 0 ; steamwrap ordinal 52
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetCoplayFriend (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetCoplayFriend', 0 ; steamwrap ordinal 51
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCoplayTime (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCoplayTime (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendCoplayTime', 0 ; steamwrap ordinal 56
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCoplayGame (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetFriendCoplayGame (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendCoplayGame', 0 ; steamwrap ordinal 55
    dw C3AlignZero27 ; zero alignment before SteamFriends_JoinClanChatRoom (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_JoinClanChatRoom (steamwrap-export-storage-20261124)
    db 'SteamFriends_JoinClanChatRoom', 0 ; steamwrap ordinal 82
    dw C3AlignZero27 ; zero alignment before SteamFriends_LeaveClanChatRoom (steamwrap-export-storage-20261124)
    db 'SteamFriends_LeaveClanChatRoom', 0 ; steamwrap ordinal 83
    db C3AlignZero27 ; zero alignment before SteamFriends_GetClanChatMemberCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanChatMemberCount', 0 ; steamwrap ordinal 43
    db 'SteamFriends_GetChatMemberByIndex', 0 ; steamwrap ordinal 40
    dw C3AlignZero27 ; zero alignment before SteamFriends_SendClanChatMessage (steamwrap-export-storage-20261124)
    db 'SteamFriends_SendClanChatMessage', 0 ; steamwrap ordinal 89
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetClanChatMessage (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_GetClanChatMessage (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetClanChatMessage', 0 ; steamwrap ordinal 44
    db 'SteamFriends_IsClanChatAdmin', 0 ; steamwrap ordinal 78
    dw C3AlignZero27 ; zero alignment before SteamFriends_IsClanChatWindowOpenInSteam (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_IsClanChatWindowOpenInSteam (steamwrap-export-storage-20261124)
    db 'SteamFriends_IsClanChatWindowOpenInSteam', 0 ; steamwrap ordinal 79
    dw C3AlignZero27 ; zero alignment before SteamFriends_OpenClanChatWindowInSteam (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_OpenClanChatWindowInSteam (steamwrap-export-storage-20261124)
    db 'SteamFriends_OpenClanChatWindowInSteam', 0 ; steamwrap ordinal 84
    db C3AlignZero27 ; zero alignment before SteamFriends_CloseClanChatWindowInSteam (steamwrap-export-storage-20261124)
    db 'SteamFriends_CloseClanChatWindowInSteam', 0 ; steamwrap ordinal 37
    db 'SteamFriends_SetListenForFriendsMessages', 0 ; steamwrap ordinal 91
    dw C3AlignZero27 ; zero alignment before SteamFriends_ReplyToFriendMessage (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_ReplyToFriendMessage (steamwrap-export-storage-20261124)
    db 'SteamFriends_ReplyToFriendMessage', 0 ; steamwrap ordinal 85
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFriendMessage (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFriendMessage', 0 ; steamwrap ordinal 61
    dw C3AlignZero27 ; zero alignment before SteamFriends_GetFollowerCount (steamwrap-export-storage-20261124)
    db 'SteamFriends_GetFollowerCount', 0 ; steamwrap ordinal 53
    dw C3AlignZero27 ; zero alignment before SteamFriends_IsFollowing (steamwrap-export-storage-20261124)
    db 'SteamFriends_IsFollowing', 0 ; steamwrap ordinal 80
    dw C3AlignZero27 ; zero alignment before SteamFriends_EnumerateFollowingList (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamFriends_EnumerateFollowingList (steamwrap-export-storage-20261124)
    db 'SteamFriends_EnumerateFollowingList', 0 ; steamwrap ordinal 39
    db 'SteamController_Init', 0 ; steamwrap ordinal 28
    dw C3AlignZero27 ; zero alignment before SteamController_Shutdown (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamController_Shutdown (steamwrap-export-storage-20261124)
    db 'SteamController_Shutdown', 0 ; steamwrap ordinal 29
    dw C3AlignZero27 ; zero alignment before SteamController_TriggerHapticPulse (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamController_TriggerHapticPulse (steamwrap-export-storage-20261124)
    db 'SteamController_TriggerHapticPulse', 0 ; steamwrap ordinal 30
    db C3AlignZero27 ; zero alignment before SteamApps_IsSubscribed (steamwrap-export-storage-20261124)
    db 'SteamApps_IsSubscribed', 0 ; steamwrap ordinal 21
    db C3AlignZero27 ; zero alignment before SteamApps_IsLowViolence (steamwrap-export-storage-20261124)
    db 'SteamApps_IsLowViolence', 0 ; steamwrap ordinal 20
    db 'SteamApps_IsCybercafe', 0 ; steamwrap ordinal 18
    dw C3AlignZero27 ; zero alignment before SteamApps_IsVACBanned (steamwrap-export-storage-20261124)
    db 'SteamApps_IsVACBanned', 0 ; steamwrap ordinal 24
    dw C3AlignZero27 ; zero alignment before SteamApps_GetCurrentGameLanguage (steamwrap-export-storage-20261124)
    db 'SteamApps_GetCurrentGameLanguage', 0 ; steamwrap ordinal 10
    dw C3AlignZero27 ; zero alignment before SteamApps_GetAvailableGameLanguages (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_GetAvailableGameLanguages (steamwrap-export-storage-20261124)
    db 'SteamApps_GetAvailableGameLanguages', 0 ; steamwrap ordinal 8
    db 'SteamApps_IsSubscribedApp', 0 ; steamwrap ordinal 22
    dw C3AlignZero27 ; zero alignment before SteamApps_IsDlcInstalled (steamwrap-export-storage-20261124)
    db 'SteamApps_IsDlcInstalled', 0 ; steamwrap ordinal 19
    dw C3AlignZero27 ; zero alignment before SteamApps_GetEarliestPurchaseUnixTime (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_GetEarliestPurchaseUnixTime (steamwrap-export-storage-20261124)
    db 'SteamApps_GetEarliestPurchaseUnixTime', 0 ; steamwrap ordinal 13
    dw C3AlignZero27 ; zero alignment before SteamApps_IsSubscribedFromFreeWeekend (steamwrap-export-storage-20261124)
    db 'SteamApps_IsSubscribedFromFreeWeekend', 0 ; steamwrap ordinal 23
    dw C3AlignZero27 ; zero alignment before SteamApps_GetDLCCount (steamwrap-export-storage-20261124)
    db 'SteamApps_GetDLCCount', 0 ; steamwrap ordinal 11
    dw C3AlignZero27 ; zero alignment before SteamApps_GetDLCDataByIndex (steamwrap-export-storage-20261124)
    db 'SteamApps_GetDLCDataByIndex', 0 ; steamwrap ordinal 12
    db 'SteamApps_InstallDLC', 0 ; steamwrap ordinal 16
    dw C3AlignZero27 ; zero alignment before SteamApps_UninstallDLC (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_UninstallDLC (steamwrap-export-storage-20261124)
    db 'SteamApps_UninstallDLC', 0 ; steamwrap ordinal 27
    db C3AlignZero27 ; zero alignment before SteamApps_RequestAppProofOfPurchaseKey (steamwrap-export-storage-20261124)
    db 'SteamApps_RequestAppProofOfPurchaseKey', 0 ; steamwrap ordinal 26
    db C3AlignZero27 ; zero alignment before SteamApps_GetCurrentBetaName (steamwrap-export-storage-20261124)
    db 'SteamApps_GetCurrentBetaName', 0 ; steamwrap ordinal 9
    dw C3AlignZero27 ; zero alignment before SteamApps_MarkContentCorrupt (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_MarkContentCorrupt (steamwrap-export-storage-20261124)
    db 'SteamApps_MarkContentCorrupt', 0 ; steamwrap ordinal 25
    dw C3AlignZero27 ; zero alignment before SteamApps_GetInstalledDepots (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_GetInstalledDepots (steamwrap-export-storage-20261124)
    db 'SteamApps_GetInstalledDepots', 0 ; steamwrap ordinal 14
    dw C3AlignZero27 ; zero alignment before SteamApps_GetAppInstallDir (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_GetAppInstallDir (steamwrap-export-storage-20261124)
    db 'SteamApps_GetAppInstallDir', 0 ; steamwrap ordinal 6
    db C3AlignZero27 ; zero alignment before SteamApps_IsAppInstalled (steamwrap-export-storage-20261124)
    db 'SteamApps_IsAppInstalled', 0 ; steamwrap ordinal 17
    dw C3AlignZero27 ; zero alignment before SteamApps_GetAppOwner (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamApps_GetAppOwner (steamwrap-export-storage-20261124)
    db 'SteamApps_GetAppOwner', 0 ; steamwrap ordinal 7
    dw C3AlignZero27 ; zero alignment before SteamApps_GetLaunchQueryParam (steamwrap-export-storage-20261124)
    db 'SteamApps_GetLaunchQueryParam', 0 ; steamwrap ordinal 15
    dw C3AlignZero27 ; zero alignment before SteamAppList_GetNumInstalledApps (steamwrap-export-storage-20261124)
    db 'SteamAppList_GetNumInstalledApps', 0 ; steamwrap ordinal 5
    dw C3AlignZero27 ; zero alignment before SteamAppList_GetInstalledApps (steamwrap-export-storage-20261124)
    db C3AlignZero27 ; zero alignment before SteamAppList_GetInstalledApps (steamwrap-export-storage-20261124)
    db 'SteamAppList_GetInstalledApps', 0 ; steamwrap ordinal 4
    dw C3AlignZero27 ; zero alignment before SteamAppList_GetAppName (steamwrap-export-storage-20261124)
    db 'SteamAppList_GetAppName', 0 ; steamwrap ordinal 3
    db 'SteamAppList_GetAppInstallDir', 0 ; steamwrap ordinal 2
    dw C3AlignZero27 ; zero alignment before SteamAppList_GetAppBuildId (steamwrap-export-storage-20261124)
    db 'SteamAppList_GetAppBuildId', 0 ; steamwrap ordinal 1
    db 0x00 ; Delphi literal-pool tail fill after the pool of 006ED1F0 before sub_006F3370
c3_at 0x2351, 1, push ebp ; VA=006F3370
c3_at 0x2352, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F3371
c3_at 0x2354, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3373
c3_at 0x2356, 1, push ebp ; VA=006F3375
c3_at 0x2357, 5, push strict dword 0x6f414f ; VA=006F3376
c3_at 0x235c, 3, push dword fs:[eax] ; VA=006F337B
c3_at 0x235f, 3, mov dword fs:[eax], esp ; VA=006F337E
c3_at 0x2362, 7, cmp dword [dword 0x8fa4f0], strict byte 0 ; VA=006F3381
c3_at 0x2369, 2, je short 0x6f3395 ; VA=006F3388
c3_at 0x236b, 5, mov eax, dword [dword 0x8fa4f0] ; VA=006F338A
c3_at 0x2370, 1, push eax ; VA=006F338F
c3_at 0x2371, 5, call near 0x4081ec ; VA=006F3390
c3_at 0x2376, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3395
c3_at 0x2378, 1, pop edx ; VA=006F3397
c3_at 0x2379, 1, pop ecx ; VA=006F3398
c3_at 0x237a, 1, pop ecx ; VA=006F3399
c3_at 0x237b, 3, mov dword fs:[eax], edx ; VA=006F339A
c3_at 0x237e, 5, push strict dword 0x6f4159 ; VA=006F339D
c3_at 0x2383, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33A2
c3_at 0x2385, 5, mov dword [dword 0x8fa4f0], eax ; VA=006F33A4
c3_at 0x238a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33A9
c3_at 0x238c, 5, mov dword [dword 0x904954], eax ; VA=006F33AB
c3_at 0x2391, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33B0
c3_at 0x2393, 5, mov dword [dword 0x904958], eax ; VA=006F33B2
c3_at 0x2398, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33B7
c3_at 0x239a, 5, mov dword [dword 0x90495c], eax ; VA=006F33B9
c3_at 0x239f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33BE
c3_at 0x23a1, 5, mov dword [dword 0x904960], eax ; VA=006F33C0
c3_at 0x23a6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33C5
c3_at 0x23a8, 5, mov dword [dword 0x904964], eax ; VA=006F33C7
c3_at 0x23ad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33CC
c3_at 0x23af, 5, mov dword [dword 0x904968], eax ; VA=006F33CE
c3_at 0x23b4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33D3
c3_at 0x23b6, 5, mov dword [dword 0x90496c], eax ; VA=006F33D5
c3_at 0x23bb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33DA
c3_at 0x23bd, 5, mov dword [dword 0x904970], eax ; VA=006F33DC
c3_at 0x23c2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33E1
c3_at 0x23c4, 5, mov dword [dword 0x904974], eax ; VA=006F33E3
c3_at 0x23c9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33E8
c3_at 0x23cb, 5, mov dword [dword 0x904978], eax ; VA=006F33EA
c3_at 0x23d0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33EF
c3_at 0x23d2, 5, mov dword [dword 0x90497c], eax ; VA=006F33F1
c3_at 0x23d7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33F6
c3_at 0x23d9, 5, mov dword [dword 0x904980], eax ; VA=006F33F8
c3_at 0x23de, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F33FD
c3_at 0x23e0, 5, mov dword [dword 0x904984], eax ; VA=006F33FF
c3_at 0x23e5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3404
c3_at 0x23e7, 5, mov dword [dword 0x904988], eax ; VA=006F3406
c3_at 0x23ec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F340B
c3_at 0x23ee, 5, mov dword [dword 0x90498c], eax ; VA=006F340D
c3_at 0x23f3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3412
c3_at 0x23f5, 5, mov dword [dword 0x904990], eax ; VA=006F3414
c3_at 0x23fa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3419
c3_at 0x23fc, 5, mov dword [dword 0x904994], eax ; VA=006F341B
c3_at 0x2401, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3420
c3_at 0x2403, 5, mov dword [dword 0x904998], eax ; VA=006F3422
c3_at 0x2408, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3427
c3_at 0x240a, 5, mov dword [dword 0x90499c], eax ; VA=006F3429
c3_at 0x240f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F342E
c3_at 0x2411, 5, mov dword [dword 0x9049a0], eax ; VA=006F3430
c3_at 0x2416, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3435
c3_at 0x2418, 5, mov dword [dword 0x9049a4], eax ; VA=006F3437
c3_at 0x241d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F343C
c3_at 0x241f, 5, mov dword [dword 0x9049a8], eax ; VA=006F343E
c3_at 0x2424, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3443
c3_at 0x2426, 5, mov dword [dword 0x9049ac], eax ; VA=006F3445
c3_at 0x242b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F344A
c3_at 0x242d, 5, mov dword [dword 0x9049b0], eax ; VA=006F344C
c3_at 0x2432, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3451
c3_at 0x2434, 5, mov dword [dword 0x9049b4], eax ; VA=006F3453
c3_at 0x2439, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3458
c3_at 0x243b, 5, mov dword [dword 0x9049b8], eax ; VA=006F345A
c3_at 0x2440, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F345F
c3_at 0x2442, 5, mov dword [dword 0x9049bc], eax ; VA=006F3461
c3_at 0x2447, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3466
c3_at 0x2449, 5, mov dword [dword 0x9049c0], eax ; VA=006F3468
c3_at 0x244e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F346D
c3_at 0x2450, 5, mov dword [dword 0x9049c4], eax ; VA=006F346F
c3_at 0x2455, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3474
c3_at 0x2457, 5, mov dword [dword 0x9049c8], eax ; VA=006F3476
c3_at 0x245c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F347B
c3_at 0x245e, 5, mov dword [dword 0x9049cc], eax ; VA=006F347D
c3_at 0x2463, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3482
c3_at 0x2465, 5, mov dword [dword 0x9049d0], eax ; VA=006F3484
c3_at 0x246a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3489
c3_at 0x246c, 5, mov dword [dword 0x9049d4], eax ; VA=006F348B
c3_at 0x2471, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3490
c3_at 0x2473, 5, mov dword [dword 0x9049d8], eax ; VA=006F3492
c3_at 0x2478, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3497
c3_at 0x247a, 5, mov dword [dword 0x9049dc], eax ; VA=006F3499
c3_at 0x247f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F349E
c3_at 0x2481, 5, mov dword [dword 0x9049e0], eax ; VA=006F34A0
c3_at 0x2486, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34A5
c3_at 0x2488, 5, mov dword [dword 0x9049e4], eax ; VA=006F34A7
c3_at 0x248d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34AC
c3_at 0x248f, 5, mov dword [dword 0x9049e8], eax ; VA=006F34AE
c3_at 0x2494, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34B3
c3_at 0x2496, 5, mov dword [dword 0x9049ec], eax ; VA=006F34B5
c3_at 0x249b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34BA
c3_at 0x249d, 5, mov dword [dword 0x9049f0], eax ; VA=006F34BC
c3_at 0x24a2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34C1
c3_at 0x24a4, 5, mov dword [dword 0x9049f4], eax ; VA=006F34C3
c3_at 0x24a9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34C8
c3_at 0x24ab, 5, mov dword [dword 0x9049f8], eax ; VA=006F34CA
c3_at 0x24b0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34CF
c3_at 0x24b2, 5, mov dword [dword 0x9049fc], eax ; VA=006F34D1
c3_at 0x24b7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34D6
c3_at 0x24b9, 5, mov dword [dword 0x904a00], eax ; VA=006F34D8
c3_at 0x24be, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34DD
c3_at 0x24c0, 5, mov dword [dword 0x904a04], eax ; VA=006F34DF
c3_at 0x24c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34E4
c3_at 0x24c7, 5, mov dword [dword 0x904a08], eax ; VA=006F34E6
c3_at 0x24cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34EB
c3_at 0x24ce, 5, mov dword [dword 0x904a0c], eax ; VA=006F34ED
c3_at 0x24d3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34F2
c3_at 0x24d5, 5, mov dword [dword 0x904a10], eax ; VA=006F34F4
c3_at 0x24da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F34F9
c3_at 0x24dc, 5, mov dword [dword 0x904a14], eax ; VA=006F34FB
c3_at 0x24e1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3500
c3_at 0x24e3, 5, mov dword [dword 0x904a18], eax ; VA=006F3502
c3_at 0x24e8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3507
c3_at 0x24ea, 5, mov dword [dword 0x904a1c], eax ; VA=006F3509
c3_at 0x24ef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F350E
c3_at 0x24f1, 5, mov dword [dword 0x904a20], eax ; VA=006F3510
c3_at 0x24f6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3515
c3_at 0x24f8, 5, mov dword [dword 0x904a24], eax ; VA=006F3517
c3_at 0x24fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F351C
c3_at 0x24ff, 5, mov dword [dword 0x904a28], eax ; VA=006F351E
c3_at 0x2504, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3523
c3_at 0x2506, 5, mov dword [dword 0x904a2c], eax ; VA=006F3525
c3_at 0x250b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F352A
c3_at 0x250d, 5, mov dword [dword 0x904a30], eax ; VA=006F352C
c3_at 0x2512, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3531
c3_at 0x2514, 5, mov dword [dword 0x904a34], eax ; VA=006F3533
c3_at 0x2519, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3538
c3_at 0x251b, 5, mov dword [dword 0x904a38], eax ; VA=006F353A
c3_at 0x2520, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F353F
c3_at 0x2522, 5, mov dword [dword 0x904a3c], eax ; VA=006F3541
c3_at 0x2527, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3546
c3_at 0x2529, 5, mov dword [dword 0x904a40], eax ; VA=006F3548
c3_at 0x252e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F354D
c3_at 0x2530, 5, mov dword [dword 0x904a44], eax ; VA=006F354F
c3_at 0x2535, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3554
c3_at 0x2537, 5, mov dword [dword 0x904a48], eax ; VA=006F3556
c3_at 0x253c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F355B
c3_at 0x253e, 5, mov dword [dword 0x904a4c], eax ; VA=006F355D
c3_at 0x2543, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3562
c3_at 0x2545, 5, mov dword [dword 0x904a50], eax ; VA=006F3564
c3_at 0x254a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3569
c3_at 0x254c, 5, mov dword [dword 0x904a54], eax ; VA=006F356B
c3_at 0x2551, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3570
c3_at 0x2553, 5, mov dword [dword 0x904a58], eax ; VA=006F3572
c3_at 0x2558, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3577
c3_at 0x255a, 5, mov dword [dword 0x904a5c], eax ; VA=006F3579
c3_at 0x255f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F357E
c3_at 0x2561, 5, mov dword [dword 0x904a60], eax ; VA=006F3580
c3_at 0x2566, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3585
c3_at 0x2568, 5, mov dword [dword 0x904a64], eax ; VA=006F3587
c3_at 0x256d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F358C
c3_at 0x256f, 5, mov dword [dword 0x904a68], eax ; VA=006F358E
c3_at 0x2574, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3593
c3_at 0x2576, 5, mov dword [dword 0x904a6c], eax ; VA=006F3595
c3_at 0x257b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F359A
c3_at 0x257d, 5, mov dword [dword 0x904a70], eax ; VA=006F359C
c3_at 0x2582, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35A1
c3_at 0x2584, 5, mov dword [dword 0x904a74], eax ; VA=006F35A3
c3_at 0x2589, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35A8
c3_at 0x258b, 5, mov dword [dword 0x904a78], eax ; VA=006F35AA
c3_at 0x2590, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35AF
c3_at 0x2592, 5, mov dword [dword 0x904a7c], eax ; VA=006F35B1
c3_at 0x2597, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35B6
c3_at 0x2599, 5, mov dword [dword 0x904a80], eax ; VA=006F35B8
c3_at 0x259e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35BD
c3_at 0x25a0, 5, mov dword [dword 0x904a84], eax ; VA=006F35BF
c3_at 0x25a5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35C4
c3_at 0x25a7, 5, mov dword [dword 0x904a88], eax ; VA=006F35C6
c3_at 0x25ac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35CB
c3_at 0x25ae, 5, mov dword [dword 0x904a8c], eax ; VA=006F35CD
c3_at 0x25b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35D2
c3_at 0x25b5, 5, mov dword [dword 0x904a90], eax ; VA=006F35D4
c3_at 0x25ba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35D9
c3_at 0x25bc, 5, mov dword [dword 0x904a94], eax ; VA=006F35DB
c3_at 0x25c1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35E0
c3_at 0x25c3, 5, mov dword [dword 0x904a98], eax ; VA=006F35E2
c3_at 0x25c8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35E7
c3_at 0x25ca, 5, mov dword [dword 0x904a9c], eax ; VA=006F35E9
c3_at 0x25cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35EE
c3_at 0x25d1, 5, mov dword [dword 0x904aa0], eax ; VA=006F35F0
c3_at 0x25d6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35F5
c3_at 0x25d8, 5, mov dword [dword 0x904aa4], eax ; VA=006F35F7
c3_at 0x25dd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F35FC
c3_at 0x25df, 5, mov dword [dword 0x904aa8], eax ; VA=006F35FE
c3_at 0x25e4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3603
c3_at 0x25e6, 5, mov dword [dword 0x904aac], eax ; VA=006F3605
c3_at 0x25eb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F360A
c3_at 0x25ed, 5, mov dword [dword 0x904ab0], eax ; VA=006F360C
c3_at 0x25f2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3611
c3_at 0x25f4, 5, mov dword [dword 0x904ab4], eax ; VA=006F3613
c3_at 0x25f9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3618
c3_at 0x25fb, 5, mov dword [dword 0x904ab8], eax ; VA=006F361A
c3_at 0x2600, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F361F
c3_at 0x2602, 5, mov dword [dword 0x904abc], eax ; VA=006F3621
c3_at 0x2607, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3626
c3_at 0x2609, 5, mov dword [dword 0x904ac0], eax ; VA=006F3628
c3_at 0x260e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F362D
c3_at 0x2610, 5, mov dword [dword 0x904ac4], eax ; VA=006F362F
c3_at 0x2615, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3634
c3_at 0x2617, 5, mov dword [dword 0x904ac8], eax ; VA=006F3636
c3_at 0x261c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F363B
c3_at 0x261e, 5, mov dword [dword 0x904acc], eax ; VA=006F363D
c3_at 0x2623, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3642
c3_at 0x2625, 5, mov dword [dword 0x904ad0], eax ; VA=006F3644
c3_at 0x262a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3649
c3_at 0x262c, 5, mov dword [dword 0x904ad4], eax ; VA=006F364B
c3_at 0x2631, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3650
c3_at 0x2633, 5, mov dword [dword 0x904ad8], eax ; VA=006F3652
c3_at 0x2638, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3657
c3_at 0x263a, 5, mov dword [dword 0x904adc], eax ; VA=006F3659
c3_at 0x263f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F365E
c3_at 0x2641, 5, mov dword [dword 0x904ae0], eax ; VA=006F3660
c3_at 0x2646, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3665
c3_at 0x2648, 5, mov dword [dword 0x904ae4], eax ; VA=006F3667
c3_at 0x264d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F366C
c3_at 0x264f, 5, mov dword [dword 0x904ae8], eax ; VA=006F366E
c3_at 0x2654, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3673
c3_at 0x2656, 5, mov dword [dword 0x904aec], eax ; VA=006F3675
c3_at 0x265b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F367A
c3_at 0x265d, 5, mov dword [dword 0x904af0], eax ; VA=006F367C
c3_at 0x2662, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3681
c3_at 0x2664, 5, mov dword [dword 0x904af4], eax ; VA=006F3683
c3_at 0x2669, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3688
c3_at 0x266b, 5, mov dword [dword 0x904af8], eax ; VA=006F368A
c3_at 0x2670, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F368F
c3_at 0x2672, 5, mov dword [dword 0x904afc], eax ; VA=006F3691
c3_at 0x2677, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3696
c3_at 0x2679, 5, mov dword [dword 0x904b00], eax ; VA=006F3698
c3_at 0x267e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F369D
c3_at 0x2680, 5, mov dword [dword 0x904b04], eax ; VA=006F369F
c3_at 0x2685, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36A4
c3_at 0x2687, 5, mov dword [dword 0x904b08], eax ; VA=006F36A6
c3_at 0x268c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36AB
c3_at 0x268e, 5, mov dword [dword 0x904b0c], eax ; VA=006F36AD
c3_at 0x2693, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36B2
c3_at 0x2695, 5, mov dword [dword 0x904b10], eax ; VA=006F36B4
c3_at 0x269a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36B9
c3_at 0x269c, 5, mov dword [dword 0x904b14], eax ; VA=006F36BB
c3_at 0x26a1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36C0
c3_at 0x26a3, 5, mov dword [dword 0x904b18], eax ; VA=006F36C2
c3_at 0x26a8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36C7
c3_at 0x26aa, 5, mov dword [dword 0x904b1c], eax ; VA=006F36C9
c3_at 0x26af, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36CE
c3_at 0x26b1, 5, mov dword [dword 0x904b20], eax ; VA=006F36D0
c3_at 0x26b6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36D5
c3_at 0x26b8, 5, mov dword [dword 0x904b24], eax ; VA=006F36D7
c3_at 0x26bd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36DC
c3_at 0x26bf, 5, mov dword [dword 0x904b28], eax ; VA=006F36DE
c3_at 0x26c4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36E3
c3_at 0x26c6, 5, mov dword [dword 0x904b2c], eax ; VA=006F36E5
c3_at 0x26cb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36EA
c3_at 0x26cd, 5, mov dword [dword 0x904b30], eax ; VA=006F36EC
c3_at 0x26d2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36F1
c3_at 0x26d4, 5, mov dword [dword 0x904b34], eax ; VA=006F36F3
c3_at 0x26d9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36F8
c3_at 0x26db, 5, mov dword [dword 0x904b38], eax ; VA=006F36FA
c3_at 0x26e0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F36FF
c3_at 0x26e2, 5, mov dword [dword 0x904b3c], eax ; VA=006F3701
c3_at 0x26e7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3706
c3_at 0x26e9, 5, mov dword [dword 0x904b40], eax ; VA=006F3708
c3_at 0x26ee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F370D
c3_at 0x26f0, 5, mov dword [dword 0x904b44], eax ; VA=006F370F
c3_at 0x26f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3714
c3_at 0x26f7, 5, mov dword [dword 0x904b48], eax ; VA=006F3716
c3_at 0x26fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F371B
c3_at 0x26fe, 5, mov dword [dword 0x904b4c], eax ; VA=006F371D
c3_at 0x2703, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3722
c3_at 0x2705, 5, mov dword [dword 0x904b50], eax ; VA=006F3724
c3_at 0x270a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3729
c3_at 0x270c, 5, mov dword [dword 0x904b54], eax ; VA=006F372B
c3_at 0x2711, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3730
c3_at 0x2713, 5, mov dword [dword 0x904b58], eax ; VA=006F3732
c3_at 0x2718, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3737
c3_at 0x271a, 5, mov dword [dword 0x904b5c], eax ; VA=006F3739
c3_at 0x271f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F373E
c3_at 0x2721, 5, mov dword [dword 0x904b60], eax ; VA=006F3740
c3_at 0x2726, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3745
c3_at 0x2728, 5, mov dword [dword 0x904b64], eax ; VA=006F3747
c3_at 0x272d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F374C
c3_at 0x272f, 5, mov dword [dword 0x904b68], eax ; VA=006F374E
c3_at 0x2734, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3753
c3_at 0x2736, 5, mov dword [dword 0x904b6c], eax ; VA=006F3755
c3_at 0x273b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F375A
c3_at 0x273d, 5, mov dword [dword 0x904b70], eax ; VA=006F375C
c3_at 0x2742, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3761
c3_at 0x2744, 5, mov dword [dword 0x904b74], eax ; VA=006F3763
c3_at 0x2749, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3768
c3_at 0x274b, 5, mov dword [dword 0x904b78], eax ; VA=006F376A
c3_at 0x2750, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F376F
c3_at 0x2752, 5, mov dword [dword 0x904b7c], eax ; VA=006F3771
c3_at 0x2757, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3776
c3_at 0x2759, 5, mov dword [dword 0x904b80], eax ; VA=006F3778
c3_at 0x275e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F377D
c3_at 0x2760, 5, mov dword [dword 0x904b84], eax ; VA=006F377F
c3_at 0x2765, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3784
c3_at 0x2767, 5, mov dword [dword 0x904b88], eax ; VA=006F3786
c3_at 0x276c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F378B
c3_at 0x276e, 5, mov dword [dword 0x904b8c], eax ; VA=006F378D
c3_at 0x2773, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3792
c3_at 0x2775, 5, mov dword [dword 0x904b90], eax ; VA=006F3794
c3_at 0x277a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3799
c3_at 0x277c, 5, mov dword [dword 0x904b94], eax ; VA=006F379B
c3_at 0x2781, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37A0
c3_at 0x2783, 5, mov dword [dword 0x904b98], eax ; VA=006F37A2
c3_at 0x2788, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37A7
c3_at 0x278a, 5, mov dword [dword 0x904b9c], eax ; VA=006F37A9
c3_at 0x278f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37AE
c3_at 0x2791, 5, mov dword [dword 0x904ba0], eax ; VA=006F37B0
c3_at 0x2796, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37B5
c3_at 0x2798, 5, mov dword [dword 0x904ba4], eax ; VA=006F37B7
c3_at 0x279d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37BC
c3_at 0x279f, 5, mov dword [dword 0x904ba8], eax ; VA=006F37BE
c3_at 0x27a4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37C3
c3_at 0x27a6, 5, mov dword [dword 0x904bac], eax ; VA=006F37C5
c3_at 0x27ab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37CA
c3_at 0x27ad, 5, mov dword [dword 0x904bb0], eax ; VA=006F37CC
c3_at 0x27b2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37D1
c3_at 0x27b4, 5, mov dword [dword 0x904bb4], eax ; VA=006F37D3
c3_at 0x27b9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37D8
c3_at 0x27bb, 5, mov dword [dword 0x904bb8], eax ; VA=006F37DA
c3_at 0x27c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37DF
c3_at 0x27c2, 5, mov dword [dword 0x904bbc], eax ; VA=006F37E1
c3_at 0x27c7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37E6
c3_at 0x27c9, 5, mov dword [dword 0x904bc0], eax ; VA=006F37E8
c3_at 0x27ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37ED
c3_at 0x27d0, 5, mov dword [dword 0x904bc4], eax ; VA=006F37EF
c3_at 0x27d5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37F4
c3_at 0x27d7, 5, mov dword [dword 0x904bc8], eax ; VA=006F37F6
c3_at 0x27dc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F37FB
c3_at 0x27de, 5, mov dword [dword 0x904bcc], eax ; VA=006F37FD
c3_at 0x27e3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3802
c3_at 0x27e5, 5, mov dword [dword 0x904bd0], eax ; VA=006F3804
c3_at 0x27ea, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3809
c3_at 0x27ec, 5, mov dword [dword 0x904bd4], eax ; VA=006F380B
c3_at 0x27f1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3810
c3_at 0x27f3, 5, mov dword [dword 0x904bd8], eax ; VA=006F3812
c3_at 0x27f8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3817
c3_at 0x27fa, 5, mov dword [dword 0x904bdc], eax ; VA=006F3819
c3_at 0x27ff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F381E
c3_at 0x2801, 5, mov dword [dword 0x904be0], eax ; VA=006F3820
c3_at 0x2806, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3825
c3_at 0x2808, 5, mov dword [dword 0x904be4], eax ; VA=006F3827
c3_at 0x280d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F382C
c3_at 0x280f, 5, mov dword [dword 0x904be8], eax ; VA=006F382E
c3_at 0x2814, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3833
c3_at 0x2816, 5, mov dword [dword 0x904bec], eax ; VA=006F3835
c3_at 0x281b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F383A
c3_at 0x281d, 5, mov dword [dword 0x904bf0], eax ; VA=006F383C
c3_at 0x2822, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3841
c3_at 0x2824, 5, mov dword [dword 0x904bf4], eax ; VA=006F3843
c3_at 0x2829, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3848
c3_at 0x282b, 5, mov dword [dword 0x904bf8], eax ; VA=006F384A
c3_at 0x2830, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F384F
c3_at 0x2832, 5, mov dword [dword 0x904bfc], eax ; VA=006F3851
c3_at 0x2837, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3856
c3_at 0x2839, 5, mov dword [dword 0x904c00], eax ; VA=006F3858
c3_at 0x283e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F385D
c3_at 0x2840, 5, mov dword [dword 0x904c04], eax ; VA=006F385F
c3_at 0x2845, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3864
c3_at 0x2847, 5, mov dword [dword 0x904c08], eax ; VA=006F3866
c3_at 0x284c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F386B
c3_at 0x284e, 5, mov dword [dword 0x904c0c], eax ; VA=006F386D
c3_at 0x2853, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3872
c3_at 0x2855, 5, mov dword [dword 0x904c10], eax ; VA=006F3874
c3_at 0x285a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3879
c3_at 0x285c, 5, mov dword [dword 0x904c14], eax ; VA=006F387B
c3_at 0x2861, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3880
c3_at 0x2863, 5, mov dword [dword 0x904c18], eax ; VA=006F3882
c3_at 0x2868, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3887
c3_at 0x286a, 5, mov dword [dword 0x904c1c], eax ; VA=006F3889
c3_at 0x286f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F388E
c3_at 0x2871, 5, mov dword [dword 0x904c20], eax ; VA=006F3890
c3_at 0x2876, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3895
c3_at 0x2878, 5, mov dword [dword 0x904c24], eax ; VA=006F3897
c3_at 0x287d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F389C
c3_at 0x287f, 5, mov dword [dword 0x904c28], eax ; VA=006F389E
c3_at 0x2884, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38A3
c3_at 0x2886, 5, mov dword [dword 0x904c2c], eax ; VA=006F38A5
c3_at 0x288b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38AA
c3_at 0x288d, 5, mov dword [dword 0x904c30], eax ; VA=006F38AC
c3_at 0x2892, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38B1
c3_at 0x2894, 5, mov dword [dword 0x904c34], eax ; VA=006F38B3
c3_at 0x2899, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38B8
c3_at 0x289b, 5, mov dword [dword 0x904c38], eax ; VA=006F38BA
c3_at 0x28a0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38BF
c3_at 0x28a2, 5, mov dword [dword 0x904c3c], eax ; VA=006F38C1
c3_at 0x28a7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38C6
c3_at 0x28a9, 5, mov dword [dword 0x904c40], eax ; VA=006F38C8
c3_at 0x28ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38CD
c3_at 0x28b0, 5, mov dword [dword 0x904c44], eax ; VA=006F38CF
c3_at 0x28b5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38D4
c3_at 0x28b7, 5, mov dword [dword 0x904c48], eax ; VA=006F38D6
c3_at 0x28bc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38DB
c3_at 0x28be, 5, mov dword [dword 0x904c4c], eax ; VA=006F38DD
c3_at 0x28c3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38E2
c3_at 0x28c5, 5, mov dword [dword 0x904c50], eax ; VA=006F38E4
c3_at 0x28ca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38E9
c3_at 0x28cc, 5, mov dword [dword 0x904c54], eax ; VA=006F38EB
c3_at 0x28d1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38F0
c3_at 0x28d3, 5, mov dword [dword 0x904c58], eax ; VA=006F38F2
c3_at 0x28d8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38F7
c3_at 0x28da, 5, mov dword [dword 0x904c5c], eax ; VA=006F38F9
c3_at 0x28df, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F38FE
c3_at 0x28e1, 5, mov dword [dword 0x904c60], eax ; VA=006F3900
c3_at 0x28e6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3905
c3_at 0x28e8, 5, mov dword [dword 0x904c64], eax ; VA=006F3907
c3_at 0x28ed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F390C
c3_at 0x28ef, 5, mov dword [dword 0x904c68], eax ; VA=006F390E
c3_at 0x28f4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3913
c3_at 0x28f6, 5, mov dword [dword 0x904c6c], eax ; VA=006F3915
c3_at 0x28fb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F391A
c3_at 0x28fd, 5, mov dword [dword 0x904c70], eax ; VA=006F391C
c3_at 0x2902, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3921
c3_at 0x2904, 5, mov dword [dword 0x904c74], eax ; VA=006F3923
c3_at 0x2909, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3928
c3_at 0x290b, 5, mov dword [dword 0x904c78], eax ; VA=006F392A
c3_at 0x2910, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F392F
c3_at 0x2912, 5, mov dword [dword 0x904c7c], eax ; VA=006F3931
c3_at 0x2917, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3936
c3_at 0x2919, 5, mov dword [dword 0x904c80], eax ; VA=006F3938
c3_at 0x291e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F393D
c3_at 0x2920, 5, mov dword [dword 0x904c84], eax ; VA=006F393F
c3_at 0x2925, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3944
c3_at 0x2927, 5, mov dword [dword 0x904c88], eax ; VA=006F3946
c3_at 0x292c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F394B
c3_at 0x292e, 5, mov dword [dword 0x904c8c], eax ; VA=006F394D
c3_at 0x2933, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3952
c3_at 0x2935, 5, mov dword [dword 0x904c90], eax ; VA=006F3954
c3_at 0x293a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3959
c3_at 0x293c, 5, mov dword [dword 0x904c94], eax ; VA=006F395B
c3_at 0x2941, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3960
c3_at 0x2943, 5, mov dword [dword 0x904c98], eax ; VA=006F3962
c3_at 0x2948, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3967
c3_at 0x294a, 5, mov dword [dword 0x904c9c], eax ; VA=006F3969
c3_at 0x294f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F396E
c3_at 0x2951, 5, mov dword [dword 0x904ca0], eax ; VA=006F3970
c3_at 0x2956, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3975
c3_at 0x2958, 5, mov dword [dword 0x904ca4], eax ; VA=006F3977
c3_at 0x295d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F397C
c3_at 0x295f, 5, mov dword [dword 0x904ca8], eax ; VA=006F397E
c3_at 0x2964, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3983
c3_at 0x2966, 5, mov dword [dword 0x904cac], eax ; VA=006F3985
c3_at 0x296b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F398A
c3_at 0x296d, 5, mov dword [dword 0x904cb0], eax ; VA=006F398C
c3_at 0x2972, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3991
c3_at 0x2974, 5, mov dword [dword 0x904cb4], eax ; VA=006F3993
c3_at 0x2979, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3998
c3_at 0x297b, 5, mov dword [dword 0x904cb8], eax ; VA=006F399A
c3_at 0x2980, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F399F
c3_at 0x2982, 5, mov dword [dword 0x904cbc], eax ; VA=006F39A1
c3_at 0x2987, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39A6
c3_at 0x2989, 5, mov dword [dword 0x904cc0], eax ; VA=006F39A8
c3_at 0x298e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39AD
c3_at 0x2990, 5, mov dword [dword 0x904cc4], eax ; VA=006F39AF
c3_at 0x2995, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39B4
c3_at 0x2997, 5, mov dword [dword 0x904cc8], eax ; VA=006F39B6
c3_at 0x299c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39BB
c3_at 0x299e, 5, mov dword [dword 0x904ccc], eax ; VA=006F39BD
c3_at 0x29a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39C2
c3_at 0x29a5, 5, mov dword [dword 0x904cd0], eax ; VA=006F39C4
c3_at 0x29aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39C9
c3_at 0x29ac, 5, mov dword [dword 0x904cd4], eax ; VA=006F39CB
c3_at 0x29b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39D0
c3_at 0x29b3, 5, mov dword [dword 0x904cd8], eax ; VA=006F39D2
c3_at 0x29b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39D7
c3_at 0x29ba, 5, mov dword [dword 0x904cdc], eax ; VA=006F39D9
c3_at 0x29bf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39DE
c3_at 0x29c1, 5, mov dword [dword 0x904ce0], eax ; VA=006F39E0
c3_at 0x29c6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39E5
c3_at 0x29c8, 5, mov dword [dword 0x904ce4], eax ; VA=006F39E7
c3_at 0x29cd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39EC
c3_at 0x29cf, 5, mov dword [dword 0x904ce8], eax ; VA=006F39EE
c3_at 0x29d4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39F3
c3_at 0x29d6, 5, mov dword [dword 0x904cec], eax ; VA=006F39F5
c3_at 0x29db, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F39FA
c3_at 0x29dd, 5, mov dword [dword 0x904cf0], eax ; VA=006F39FC
c3_at 0x29e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A01
c3_at 0x29e4, 5, mov dword [dword 0x904cf4], eax ; VA=006F3A03
c3_at 0x29e9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A08
c3_at 0x29eb, 5, mov dword [dword 0x904cf8], eax ; VA=006F3A0A
c3_at 0x29f0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A0F
c3_at 0x29f2, 5, mov dword [dword 0x904cfc], eax ; VA=006F3A11
c3_at 0x29f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A16
c3_at 0x29f9, 5, mov dword [dword 0x904d00], eax ; VA=006F3A18
c3_at 0x29fe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A1D
c3_at 0x2a00, 5, mov dword [dword 0x904d04], eax ; VA=006F3A1F
c3_at 0x2a05, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A24
c3_at 0x2a07, 5, mov dword [dword 0x904d08], eax ; VA=006F3A26
c3_at 0x2a0c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A2B
c3_at 0x2a0e, 5, mov dword [dword 0x904d0c], eax ; VA=006F3A2D
c3_at 0x2a13, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A32
c3_at 0x2a15, 5, mov dword [dword 0x904d10], eax ; VA=006F3A34
c3_at 0x2a1a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A39
c3_at 0x2a1c, 5, mov dword [dword 0x904d14], eax ; VA=006F3A3B
c3_at 0x2a21, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A40
c3_at 0x2a23, 5, mov dword [dword 0x904d18], eax ; VA=006F3A42
c3_at 0x2a28, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A47
c3_at 0x2a2a, 5, mov dword [dword 0x904d1c], eax ; VA=006F3A49
c3_at 0x2a2f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A4E
c3_at 0x2a31, 5, mov dword [dword 0x904d20], eax ; VA=006F3A50
c3_at 0x2a36, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A55
c3_at 0x2a38, 5, mov dword [dword 0x904d24], eax ; VA=006F3A57
c3_at 0x2a3d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A5C
c3_at 0x2a3f, 5, mov dword [dword 0x904d28], eax ; VA=006F3A5E
c3_at 0x2a44, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A63
c3_at 0x2a46, 5, mov dword [dword 0x904d2c], eax ; VA=006F3A65
c3_at 0x2a4b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A6A
c3_at 0x2a4d, 5, mov dword [dword 0x904d30], eax ; VA=006F3A6C
c3_at 0x2a52, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A71
c3_at 0x2a54, 5, mov dword [dword 0x904d34], eax ; VA=006F3A73
c3_at 0x2a59, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A78
c3_at 0x2a5b, 5, mov dword [dword 0x904d38], eax ; VA=006F3A7A
c3_at 0x2a60, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A7F
c3_at 0x2a62, 5, mov dword [dword 0x904d3c], eax ; VA=006F3A81
c3_at 0x2a67, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A86
c3_at 0x2a69, 5, mov dword [dword 0x904d40], eax ; VA=006F3A88
c3_at 0x2a6e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A8D
c3_at 0x2a70, 5, mov dword [dword 0x904d44], eax ; VA=006F3A8F
c3_at 0x2a75, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A94
c3_at 0x2a77, 5, mov dword [dword 0x904d48], eax ; VA=006F3A96
c3_at 0x2a7c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3A9B
c3_at 0x2a7e, 5, mov dword [dword 0x904d4c], eax ; VA=006F3A9D
c3_at 0x2a83, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AA2
c3_at 0x2a85, 5, mov dword [dword 0x904d50], eax ; VA=006F3AA4
c3_at 0x2a8a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AA9
c3_at 0x2a8c, 5, mov dword [dword 0x904d54], eax ; VA=006F3AAB
c3_at 0x2a91, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AB0
c3_at 0x2a93, 5, mov dword [dword 0x904d58], eax ; VA=006F3AB2
c3_at 0x2a98, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AB7
c3_at 0x2a9a, 5, mov dword [dword 0x904d5c], eax ; VA=006F3AB9
c3_at 0x2a9f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ABE
c3_at 0x2aa1, 5, mov dword [dword 0x904d60], eax ; VA=006F3AC0
c3_at 0x2aa6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AC5
c3_at 0x2aa8, 5, mov dword [dword 0x904d64], eax ; VA=006F3AC7
c3_at 0x2aad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ACC
c3_at 0x2aaf, 5, mov dword [dword 0x904d68], eax ; VA=006F3ACE
c3_at 0x2ab4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AD3
c3_at 0x2ab6, 5, mov dword [dword 0x904d6c], eax ; VA=006F3AD5
c3_at 0x2abb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ADA
c3_at 0x2abd, 5, mov dword [dword 0x904d70], eax ; VA=006F3ADC
c3_at 0x2ac2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AE1
c3_at 0x2ac4, 5, mov dword [dword 0x904d74], eax ; VA=006F3AE3
c3_at 0x2ac9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AE8
c3_at 0x2acb, 5, mov dword [dword 0x904d78], eax ; VA=006F3AEA
c3_at 0x2ad0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AEF
c3_at 0x2ad2, 5, mov dword [dword 0x904d7c], eax ; VA=006F3AF1
c3_at 0x2ad7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AF6
c3_at 0x2ad9, 5, mov dword [dword 0x904d80], eax ; VA=006F3AF8
c3_at 0x2ade, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3AFD
c3_at 0x2ae0, 5, mov dword [dword 0x904d84], eax ; VA=006F3AFF
c3_at 0x2ae5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B04
c3_at 0x2ae7, 5, mov dword [dword 0x904d88], eax ; VA=006F3B06
c3_at 0x2aec, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B0B
c3_at 0x2aee, 5, mov dword [dword 0x904d8c], eax ; VA=006F3B0D
c3_at 0x2af3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B12
c3_at 0x2af5, 5, mov dword [dword 0x904d90], eax ; VA=006F3B14
c3_at 0x2afa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B19
c3_at 0x2afc, 5, mov dword [dword 0x904d94], eax ; VA=006F3B1B
c3_at 0x2b01, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B20
c3_at 0x2b03, 5, mov dword [dword 0x904d98], eax ; VA=006F3B22
c3_at 0x2b08, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B27
c3_at 0x2b0a, 5, mov dword [dword 0x904d9c], eax ; VA=006F3B29
c3_at 0x2b0f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B2E
c3_at 0x2b11, 5, mov dword [dword 0x904da0], eax ; VA=006F3B30
c3_at 0x2b16, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B35
c3_at 0x2b18, 5, mov dword [dword 0x904da4], eax ; VA=006F3B37
c3_at 0x2b1d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B3C
c3_at 0x2b1f, 5, mov dword [dword 0x904da8], eax ; VA=006F3B3E
c3_at 0x2b24, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B43
c3_at 0x2b26, 5, mov dword [dword 0x904dac], eax ; VA=006F3B45
c3_at 0x2b2b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B4A
c3_at 0x2b2d, 5, mov dword [dword 0x904db0], eax ; VA=006F3B4C
c3_at 0x2b32, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B51
c3_at 0x2b34, 5, mov dword [dword 0x904db4], eax ; VA=006F3B53
c3_at 0x2b39, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B58
c3_at 0x2b3b, 5, mov dword [dword 0x904db8], eax ; VA=006F3B5A
c3_at 0x2b40, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B5F
c3_at 0x2b42, 5, mov dword [dword 0x904dbc], eax ; VA=006F3B61
c3_at 0x2b47, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B66
c3_at 0x2b49, 5, mov dword [dword 0x904dc0], eax ; VA=006F3B68
c3_at 0x2b4e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B6D
c3_at 0x2b50, 5, mov dword [dword 0x904dc4], eax ; VA=006F3B6F
c3_at 0x2b55, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B74
c3_at 0x2b57, 5, mov dword [dword 0x904dc8], eax ; VA=006F3B76
c3_at 0x2b5c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B7B
c3_at 0x2b5e, 5, mov dword [dword 0x904dcc], eax ; VA=006F3B7D
c3_at 0x2b63, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B82
c3_at 0x2b65, 5, mov dword [dword 0x904dd0], eax ; VA=006F3B84
c3_at 0x2b6a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B89
c3_at 0x2b6c, 5, mov dword [dword 0x904dd4], eax ; VA=006F3B8B
c3_at 0x2b71, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B90
c3_at 0x2b73, 5, mov dword [dword 0x904dd8], eax ; VA=006F3B92
c3_at 0x2b78, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B97
c3_at 0x2b7a, 5, mov dword [dword 0x904ddc], eax ; VA=006F3B99
c3_at 0x2b7f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3B9E
c3_at 0x2b81, 5, mov dword [dword 0x904de0], eax ; VA=006F3BA0
c3_at 0x2b86, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BA5
c3_at 0x2b88, 5, mov dword [dword 0x904de4], eax ; VA=006F3BA7
c3_at 0x2b8d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BAC
c3_at 0x2b8f, 5, mov dword [dword 0x904de8], eax ; VA=006F3BAE
c3_at 0x2b94, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BB3
c3_at 0x2b96, 5, mov dword [dword 0x904dec], eax ; VA=006F3BB5
c3_at 0x2b9b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BBA
c3_at 0x2b9d, 5, mov dword [dword 0x904df0], eax ; VA=006F3BBC
c3_at 0x2ba2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BC1
c3_at 0x2ba4, 5, mov dword [dword 0x904df4], eax ; VA=006F3BC3
c3_at 0x2ba9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BC8
c3_at 0x2bab, 5, mov dword [dword 0x904df8], eax ; VA=006F3BCA
c3_at 0x2bb0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BCF
c3_at 0x2bb2, 5, mov dword [dword 0x904dfc], eax ; VA=006F3BD1
c3_at 0x2bb7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BD6
c3_at 0x2bb9, 5, mov dword [dword 0x904e00], eax ; VA=006F3BD8
c3_at 0x2bbe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BDD
c3_at 0x2bc0, 5, mov dword [dword 0x904e04], eax ; VA=006F3BDF
c3_at 0x2bc5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BE4
c3_at 0x2bc7, 5, mov dword [dword 0x904e08], eax ; VA=006F3BE6
c3_at 0x2bcc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BEB
c3_at 0x2bce, 5, mov dword [dword 0x904e0c], eax ; VA=006F3BED
c3_at 0x2bd3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BF2
c3_at 0x2bd5, 5, mov dword [dword 0x904e10], eax ; VA=006F3BF4
c3_at 0x2bda, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3BF9
c3_at 0x2bdc, 5, mov dword [dword 0x904e14], eax ; VA=006F3BFB
c3_at 0x2be1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C00
c3_at 0x2be3, 5, mov dword [dword 0x904e18], eax ; VA=006F3C02
c3_at 0x2be8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C07
c3_at 0x2bea, 5, mov dword [dword 0x904e1c], eax ; VA=006F3C09
c3_at 0x2bef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C0E
c3_at 0x2bf1, 5, mov dword [dword 0x904e20], eax ; VA=006F3C10
c3_at 0x2bf6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C15
c3_at 0x2bf8, 5, mov dword [dword 0x904e24], eax ; VA=006F3C17
c3_at 0x2bfd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C1C
c3_at 0x2bff, 5, mov dword [dword 0x904e28], eax ; VA=006F3C1E
c3_at 0x2c04, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C23
c3_at 0x2c06, 5, mov dword [dword 0x904e2c], eax ; VA=006F3C25
c3_at 0x2c0b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C2A
c3_at 0x2c0d, 5, mov dword [dword 0x904e30], eax ; VA=006F3C2C
c3_at 0x2c12, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C31
c3_at 0x2c14, 5, mov dword [dword 0x904e34], eax ; VA=006F3C33
c3_at 0x2c19, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C38
c3_at 0x2c1b, 5, mov dword [dword 0x904e38], eax ; VA=006F3C3A
c3_at 0x2c20, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C3F
c3_at 0x2c22, 5, mov dword [dword 0x904e3c], eax ; VA=006F3C41
c3_at 0x2c27, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C46
c3_at 0x2c29, 5, mov dword [dword 0x904e40], eax ; VA=006F3C48
c3_at 0x2c2e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C4D
c3_at 0x2c30, 5, mov dword [dword 0x904e44], eax ; VA=006F3C4F
c3_at 0x2c35, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C54
c3_at 0x2c37, 5, mov dword [dword 0x904e48], eax ; VA=006F3C56
c3_at 0x2c3c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C5B
c3_at 0x2c3e, 5, mov dword [dword 0x904e4c], eax ; VA=006F3C5D
c3_at 0x2c43, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C62
c3_at 0x2c45, 5, mov dword [dword 0x904e50], eax ; VA=006F3C64
c3_at 0x2c4a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C69
c3_at 0x2c4c, 5, mov dword [dword 0x904e54], eax ; VA=006F3C6B
c3_at 0x2c51, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C70
c3_at 0x2c53, 5, mov dword [dword 0x904e58], eax ; VA=006F3C72
c3_at 0x2c58, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C77
c3_at 0x2c5a, 5, mov dword [dword 0x904e5c], eax ; VA=006F3C79
c3_at 0x2c5f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C7E
c3_at 0x2c61, 5, mov dword [dword 0x904e60], eax ; VA=006F3C80
c3_at 0x2c66, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C85
c3_at 0x2c68, 5, mov dword [dword 0x904e64], eax ; VA=006F3C87
c3_at 0x2c6d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C8C
c3_at 0x2c6f, 5, mov dword [dword 0x904e68], eax ; VA=006F3C8E
c3_at 0x2c74, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C93
c3_at 0x2c76, 5, mov dword [dword 0x904e6c], eax ; VA=006F3C95
c3_at 0x2c7b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3C9A
c3_at 0x2c7d, 5, mov dword [dword 0x904e70], eax ; VA=006F3C9C
c3_at 0x2c82, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CA1
c3_at 0x2c84, 5, mov dword [dword 0x904e74], eax ; VA=006F3CA3
c3_at 0x2c89, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CA8
c3_at 0x2c8b, 5, mov dword [dword 0x904e78], eax ; VA=006F3CAA
c3_at 0x2c90, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CAF
c3_at 0x2c92, 5, mov dword [dword 0x904e7c], eax ; VA=006F3CB1
c3_at 0x2c97, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CB6
c3_at 0x2c99, 5, mov dword [dword 0x904e80], eax ; VA=006F3CB8
c3_at 0x2c9e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CBD
c3_at 0x2ca0, 5, mov dword [dword 0x904e84], eax ; VA=006F3CBF
c3_at 0x2ca5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CC4
c3_at 0x2ca7, 5, mov dword [dword 0x904e88], eax ; VA=006F3CC6
c3_at 0x2cac, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CCB
c3_at 0x2cae, 5, mov dword [dword 0x904e8c], eax ; VA=006F3CCD
c3_at 0x2cb3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CD2
c3_at 0x2cb5, 5, mov dword [dword 0x904e90], eax ; VA=006F3CD4
c3_at 0x2cba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CD9
c3_at 0x2cbc, 5, mov dword [dword 0x904e94], eax ; VA=006F3CDB
c3_at 0x2cc1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CE0
c3_at 0x2cc3, 5, mov dword [dword 0x904e98], eax ; VA=006F3CE2
c3_at 0x2cc8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CE7
c3_at 0x2cca, 5, mov dword [dword 0x904e9c], eax ; VA=006F3CE9
c3_at 0x2ccf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CEE
c3_at 0x2cd1, 5, mov dword [dword 0x904ea0], eax ; VA=006F3CF0
c3_at 0x2cd6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CF5
c3_at 0x2cd8, 5, mov dword [dword 0x904ea4], eax ; VA=006F3CF7
c3_at 0x2cdd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3CFC
c3_at 0x2cdf, 5, mov dword [dword 0x904ea8], eax ; VA=006F3CFE
c3_at 0x2ce4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D03
c3_at 0x2ce6, 5, mov dword [dword 0x904eac], eax ; VA=006F3D05
c3_at 0x2ceb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D0A
c3_at 0x2ced, 5, mov dword [dword 0x904eb0], eax ; VA=006F3D0C
c3_at 0x2cf2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D11
c3_at 0x2cf4, 5, mov dword [dword 0x904eb4], eax ; VA=006F3D13
c3_at 0x2cf9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D18
c3_at 0x2cfb, 5, mov dword [dword 0x904eb8], eax ; VA=006F3D1A
c3_at 0x2d00, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D1F
c3_at 0x2d02, 5, mov dword [dword 0x904ebc], eax ; VA=006F3D21
c3_at 0x2d07, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D26
c3_at 0x2d09, 5, mov dword [dword 0x904ec0], eax ; VA=006F3D28
c3_at 0x2d0e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D2D
c3_at 0x2d10, 5, mov dword [dword 0x904ec4], eax ; VA=006F3D2F
c3_at 0x2d15, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D34
c3_at 0x2d17, 5, mov dword [dword 0x904ec8], eax ; VA=006F3D36
c3_at 0x2d1c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D3B
c3_at 0x2d1e, 5, mov dword [dword 0x904ecc], eax ; VA=006F3D3D
c3_at 0x2d23, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D42
c3_at 0x2d25, 5, mov dword [dword 0x904ed0], eax ; VA=006F3D44
c3_at 0x2d2a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D49
c3_at 0x2d2c, 5, mov dword [dword 0x904ed4], eax ; VA=006F3D4B
c3_at 0x2d31, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D50
c3_at 0x2d33, 5, mov dword [dword 0x904ed8], eax ; VA=006F3D52
c3_at 0x2d38, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D57
c3_at 0x2d3a, 5, mov dword [dword 0x904edc], eax ; VA=006F3D59
c3_at 0x2d3f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D5E
c3_at 0x2d41, 5, mov dword [dword 0x904ee0], eax ; VA=006F3D60
c3_at 0x2d46, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D65
c3_at 0x2d48, 5, mov dword [dword 0x904ee4], eax ; VA=006F3D67
c3_at 0x2d4d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D6C
c3_at 0x2d4f, 5, mov dword [dword 0x904ee8], eax ; VA=006F3D6E
c3_at 0x2d54, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D73
c3_at 0x2d56, 5, mov dword [dword 0x904eec], eax ; VA=006F3D75
c3_at 0x2d5b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D7A
c3_at 0x2d5d, 5, mov dword [dword 0x904ef0], eax ; VA=006F3D7C
c3_at 0x2d62, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D81
c3_at 0x2d64, 5, mov dword [dword 0x904ef4], eax ; VA=006F3D83
c3_at 0x2d69, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D88
c3_at 0x2d6b, 5, mov dword [dword 0x904ef8], eax ; VA=006F3D8A
c3_at 0x2d70, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D8F
c3_at 0x2d72, 5, mov dword [dword 0x904efc], eax ; VA=006F3D91
c3_at 0x2d77, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D96
c3_at 0x2d79, 5, mov dword [dword 0x904f00], eax ; VA=006F3D98
c3_at 0x2d7e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3D9D
c3_at 0x2d80, 5, mov dword [dword 0x904f04], eax ; VA=006F3D9F
c3_at 0x2d85, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DA4
c3_at 0x2d87, 5, mov dword [dword 0x904f08], eax ; VA=006F3DA6
c3_at 0x2d8c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DAB
c3_at 0x2d8e, 5, mov dword [dword 0x904f0c], eax ; VA=006F3DAD
c3_at 0x2d93, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DB2
c3_at 0x2d95, 5, mov dword [dword 0x904f10], eax ; VA=006F3DB4
c3_at 0x2d9a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DB9
c3_at 0x2d9c, 5, mov dword [dword 0x904f14], eax ; VA=006F3DBB
c3_at 0x2da1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DC0
c3_at 0x2da3, 5, mov dword [dword 0x904f18], eax ; VA=006F3DC2
c3_at 0x2da8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DC7
c3_at 0x2daa, 5, mov dword [dword 0x904f1c], eax ; VA=006F3DC9
c3_at 0x2daf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DCE
c3_at 0x2db1, 5, mov dword [dword 0x904f20], eax ; VA=006F3DD0
c3_at 0x2db6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DD5
c3_at 0x2db8, 5, mov dword [dword 0x904f24], eax ; VA=006F3DD7
c3_at 0x2dbd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DDC
c3_at 0x2dbf, 5, mov dword [dword 0x904f28], eax ; VA=006F3DDE
c3_at 0x2dc4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DE3
c3_at 0x2dc6, 5, mov dword [dword 0x904f2c], eax ; VA=006F3DE5
c3_at 0x2dcb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DEA
c3_at 0x2dcd, 5, mov dword [dword 0x904f30], eax ; VA=006F3DEC
c3_at 0x2dd2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DF1
c3_at 0x2dd4, 5, mov dword [dword 0x904f34], eax ; VA=006F3DF3
c3_at 0x2dd9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DF8
c3_at 0x2ddb, 5, mov dword [dword 0x904f38], eax ; VA=006F3DFA
c3_at 0x2de0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3DFF
c3_at 0x2de2, 5, mov dword [dword 0x904f3c], eax ; VA=006F3E01
c3_at 0x2de7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E06
c3_at 0x2de9, 5, mov dword [dword 0x904f40], eax ; VA=006F3E08
c3_at 0x2dee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E0D
c3_at 0x2df0, 5, mov dword [dword 0x904f44], eax ; VA=006F3E0F
c3_at 0x2df5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E14
c3_at 0x2df7, 5, mov dword [dword 0x904f48], eax ; VA=006F3E16
c3_at 0x2dfc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E1B
c3_at 0x2dfe, 5, mov dword [dword 0x904f4c], eax ; VA=006F3E1D
c3_at 0x2e03, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E22
c3_at 0x2e05, 5, mov dword [dword 0x904f50], eax ; VA=006F3E24
c3_at 0x2e0a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E29
c3_at 0x2e0c, 5, mov dword [dword 0x904f54], eax ; VA=006F3E2B
c3_at 0x2e11, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E30
c3_at 0x2e13, 5, mov dword [dword 0x904f58], eax ; VA=006F3E32
c3_at 0x2e18, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E37
c3_at 0x2e1a, 5, mov dword [dword 0x904f5c], eax ; VA=006F3E39
c3_at 0x2e1f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E3E
c3_at 0x2e21, 5, mov dword [dword 0x904f60], eax ; VA=006F3E40
c3_at 0x2e26, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E45
c3_at 0x2e28, 5, mov dword [dword 0x904f64], eax ; VA=006F3E47
c3_at 0x2e2d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E4C
c3_at 0x2e2f, 5, mov dword [dword 0x904f68], eax ; VA=006F3E4E
c3_at 0x2e34, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E53
c3_at 0x2e36, 5, mov dword [dword 0x904f6c], eax ; VA=006F3E55
c3_at 0x2e3b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E5A
c3_at 0x2e3d, 5, mov dword [dword 0x904f70], eax ; VA=006F3E5C
c3_at 0x2e42, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E61
c3_at 0x2e44, 5, mov dword [dword 0x904f74], eax ; VA=006F3E63
c3_at 0x2e49, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E68
c3_at 0x2e4b, 5, mov dword [dword 0x904f78], eax ; VA=006F3E6A
c3_at 0x2e50, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E6F
c3_at 0x2e52, 5, mov dword [dword 0x904f7c], eax ; VA=006F3E71
c3_at 0x2e57, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E76
c3_at 0x2e59, 5, mov dword [dword 0x904f80], eax ; VA=006F3E78
c3_at 0x2e5e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E7D
c3_at 0x2e60, 5, mov dword [dword 0x904f84], eax ; VA=006F3E7F
c3_at 0x2e65, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E84
c3_at 0x2e67, 5, mov dword [dword 0x904f88], eax ; VA=006F3E86
c3_at 0x2e6c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E8B
c3_at 0x2e6e, 5, mov dword [dword 0x904f8c], eax ; VA=006F3E8D
c3_at 0x2e73, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E92
c3_at 0x2e75, 5, mov dword [dword 0x904f90], eax ; VA=006F3E94
c3_at 0x2e7a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3E99
c3_at 0x2e7c, 5, mov dword [dword 0x904f94], eax ; VA=006F3E9B
c3_at 0x2e81, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EA0
c3_at 0x2e83, 5, mov dword [dword 0x904f98], eax ; VA=006F3EA2
c3_at 0x2e88, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EA7
c3_at 0x2e8a, 5, mov dword [dword 0x904f9c], eax ; VA=006F3EA9
c3_at 0x2e8f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EAE
c3_at 0x2e91, 5, mov dword [dword 0x904fa0], eax ; VA=006F3EB0
c3_at 0x2e96, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EB5
c3_at 0x2e98, 5, mov dword [dword 0x904fa4], eax ; VA=006F3EB7
c3_at 0x2e9d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EBC
c3_at 0x2e9f, 5, mov dword [dword 0x904fa8], eax ; VA=006F3EBE
c3_at 0x2ea4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EC3
c3_at 0x2ea6, 5, mov dword [dword 0x904fac], eax ; VA=006F3EC5
c3_at 0x2eab, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ECA
c3_at 0x2ead, 5, mov dword [dword 0x904fb0], eax ; VA=006F3ECC
c3_at 0x2eb2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ED1
c3_at 0x2eb4, 5, mov dword [dword 0x904fb4], eax ; VA=006F3ED3
c3_at 0x2eb9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3ED8
c3_at 0x2ebb, 5, mov dword [dword 0x904fb8], eax ; VA=006F3EDA
c3_at 0x2ec0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EDF
c3_at 0x2ec2, 5, mov dword [dword 0x904fbc], eax ; VA=006F3EE1
c3_at 0x2ec7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EE6
c3_at 0x2ec9, 5, mov dword [dword 0x904fc0], eax ; VA=006F3EE8
c3_at 0x2ece, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EED
c3_at 0x2ed0, 5, mov dword [dword 0x904fc4], eax ; VA=006F3EEF
c3_at 0x2ed5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EF4
c3_at 0x2ed7, 5, mov dword [dword 0x904fc8], eax ; VA=006F3EF6
c3_at 0x2edc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3EFB
c3_at 0x2ede, 5, mov dword [dword 0x904fcc], eax ; VA=006F3EFD
c3_at 0x2ee3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F02
c3_at 0x2ee5, 5, mov dword [dword 0x904fd0], eax ; VA=006F3F04
c3_at 0x2eea, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F09
c3_at 0x2eec, 5, mov dword [dword 0x904fd4], eax ; VA=006F3F0B
c3_at 0x2ef1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F10
c3_at 0x2ef3, 5, mov dword [dword 0x904fd8], eax ; VA=006F3F12
c3_at 0x2ef8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F17
c3_at 0x2efa, 5, mov dword [dword 0x904fdc], eax ; VA=006F3F19
c3_at 0x2eff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F1E
c3_at 0x2f01, 5, mov dword [dword 0x904fe0], eax ; VA=006F3F20
c3_at 0x2f06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F25
c3_at 0x2f08, 5, mov dword [dword 0x904fe4], eax ; VA=006F3F27
c3_at 0x2f0d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F2C
c3_at 0x2f0f, 5, mov dword [dword 0x904fe8], eax ; VA=006F3F2E
c3_at 0x2f14, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F33
c3_at 0x2f16, 5, mov dword [dword 0x904fec], eax ; VA=006F3F35
c3_at 0x2f1b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F3A
c3_at 0x2f1d, 5, mov dword [dword 0x904ff0], eax ; VA=006F3F3C
c3_at 0x2f22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F41
c3_at 0x2f24, 5, mov dword [dword 0x904ff4], eax ; VA=006F3F43
c3_at 0x2f29, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F48
c3_at 0x2f2b, 5, mov dword [dword 0x904ff8], eax ; VA=006F3F4A
c3_at 0x2f30, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F4F
c3_at 0x2f32, 5, mov dword [dword 0x904ffc], eax ; VA=006F3F51
c3_at 0x2f37, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F56
c3_at 0x2f39, 5, mov dword [dword 0x905000], eax ; VA=006F3F58
c3_at 0x2f3e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F5D
c3_at 0x2f40, 5, mov dword [dword 0x905004], eax ; VA=006F3F5F
c3_at 0x2f45, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F64
c3_at 0x2f47, 5, mov dword [dword 0x905008], eax ; VA=006F3F66
c3_at 0x2f4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F6B
c3_at 0x2f4e, 5, mov dword [dword 0x90500c], eax ; VA=006F3F6D
c3_at 0x2f53, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F72
c3_at 0x2f55, 5, mov dword [dword 0x905010], eax ; VA=006F3F74
c3_at 0x2f5a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F79
c3_at 0x2f5c, 5, mov dword [dword 0x905014], eax ; VA=006F3F7B
c3_at 0x2f61, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F80
c3_at 0x2f63, 5, mov dword [dword 0x905018], eax ; VA=006F3F82
c3_at 0x2f68, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F87
c3_at 0x2f6a, 5, mov dword [dword 0x90501c], eax ; VA=006F3F89
c3_at 0x2f6f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F8E
c3_at 0x2f71, 5, mov dword [dword 0x905020], eax ; VA=006F3F90
c3_at 0x2f76, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F95
c3_at 0x2f78, 5, mov dword [dword 0x905024], eax ; VA=006F3F97
c3_at 0x2f7d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3F9C
c3_at 0x2f7f, 5, mov dword [dword 0x905028], eax ; VA=006F3F9E
c3_at 0x2f84, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FA3
c3_at 0x2f86, 5, mov dword [dword 0x90502c], eax ; VA=006F3FA5
c3_at 0x2f8b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FAA
c3_at 0x2f8d, 5, mov dword [dword 0x905030], eax ; VA=006F3FAC
c3_at 0x2f92, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FB1
c3_at 0x2f94, 5, mov dword [dword 0x905034], eax ; VA=006F3FB3
c3_at 0x2f99, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FB8
c3_at 0x2f9b, 5, mov dword [dword 0x905038], eax ; VA=006F3FBA
c3_at 0x2fa0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FBF
c3_at 0x2fa2, 5, mov dword [dword 0x90503c], eax ; VA=006F3FC1
c3_at 0x2fa7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FC6
c3_at 0x2fa9, 5, mov dword [dword 0x905040], eax ; VA=006F3FC8
c3_at 0x2fae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FCD
c3_at 0x2fb0, 5, mov dword [dword 0x905044], eax ; VA=006F3FCF
c3_at 0x2fb5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FD4
c3_at 0x2fb7, 5, mov dword [dword 0x905048], eax ; VA=006F3FD6
c3_at 0x2fbc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FDB
c3_at 0x2fbe, 5, mov dword [dword 0x90504c], eax ; VA=006F3FDD
c3_at 0x2fc3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FE2
c3_at 0x2fc5, 5, mov dword [dword 0x905050], eax ; VA=006F3FE4
c3_at 0x2fca, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FE9
c3_at 0x2fcc, 5, mov dword [dword 0x905054], eax ; VA=006F3FEB
c3_at 0x2fd1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FF0
c3_at 0x2fd3, 5, mov dword [dword 0x905058], eax ; VA=006F3FF2
c3_at 0x2fd8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FF7
c3_at 0x2fda, 5, mov dword [dword 0x90505c], eax ; VA=006F3FF9
c3_at 0x2fdf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F3FFE
c3_at 0x2fe1, 5, mov dword [dword 0x905060], eax ; VA=006F4000
c3_at 0x2fe6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4005
c3_at 0x2fe8, 5, mov dword [dword 0x905064], eax ; VA=006F4007
c3_at 0x2fed, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F400C
c3_at 0x2fef, 5, mov dword [dword 0x905068], eax ; VA=006F400E
c3_at 0x2ff4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4013
c3_at 0x2ff6, 5, mov dword [dword 0x90506c], eax ; VA=006F4015
c3_at 0x2ffb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F401A
c3_at 0x2ffd, 5, mov dword [dword 0x905070], eax ; VA=006F401C
c3_at 0x3002, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4021
c3_at 0x3004, 5, mov dword [dword 0x905074], eax ; VA=006F4023
c3_at 0x3009, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4028
c3_at 0x300b, 5, mov dword [dword 0x905078], eax ; VA=006F402A
c3_at 0x3010, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F402F
c3_at 0x3012, 5, mov dword [dword 0x90507c], eax ; VA=006F4031
c3_at 0x3017, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4036
c3_at 0x3019, 5, mov dword [dword 0x905080], eax ; VA=006F4038
c3_at 0x301e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F403D
c3_at 0x3020, 5, mov dword [dword 0x905084], eax ; VA=006F403F
c3_at 0x3025, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4044
c3_at 0x3027, 5, mov dword [dword 0x905088], eax ; VA=006F4046
c3_at 0x302c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F404B
c3_at 0x302e, 5, mov dword [dword 0x90508c], eax ; VA=006F404D
c3_at 0x3033, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4052
c3_at 0x3035, 5, mov dword [dword 0x905090], eax ; VA=006F4054
c3_at 0x303a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4059
c3_at 0x303c, 5, mov dword [dword 0x905094], eax ; VA=006F405B
c3_at 0x3041, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4060
c3_at 0x3043, 5, mov dword [dword 0x905098], eax ; VA=006F4062
c3_at 0x3048, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4067
c3_at 0x304a, 5, mov dword [dword 0x90509c], eax ; VA=006F4069
c3_at 0x304f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F406E
c3_at 0x3051, 5, mov dword [dword 0x9050a0], eax ; VA=006F4070
c3_at 0x3056, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4075
c3_at 0x3058, 5, mov dword [dword 0x9050a4], eax ; VA=006F4077
c3_at 0x305d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F407C
c3_at 0x305f, 5, mov dword [dword 0x9050a8], eax ; VA=006F407E
c3_at 0x3064, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4083
c3_at 0x3066, 5, mov dword [dword 0x9050ac], eax ; VA=006F4085
c3_at 0x306b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F408A
c3_at 0x306d, 5, mov dword [dword 0x9050b0], eax ; VA=006F408C
c3_at 0x3072, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4091
c3_at 0x3074, 5, mov dword [dword 0x9050b4], eax ; VA=006F4093
c3_at 0x3079, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4098
c3_at 0x307b, 5, mov dword [dword 0x9050b8], eax ; VA=006F409A
c3_at 0x3080, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F409F
c3_at 0x3082, 5, mov dword [dword 0x9050bc], eax ; VA=006F40A1
c3_at 0x3087, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40A6
c3_at 0x3089, 5, mov dword [dword 0x9050c0], eax ; VA=006F40A8
c3_at 0x308e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40AD
c3_at 0x3090, 5, mov dword [dword 0x9050c4], eax ; VA=006F40AF
c3_at 0x3095, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40B4
c3_at 0x3097, 5, mov dword [dword 0x9050c8], eax ; VA=006F40B6
c3_at 0x309c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40BB
c3_at 0x309e, 5, mov dword [dword 0x9050cc], eax ; VA=006F40BD
c3_at 0x30a3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40C2
c3_at 0x30a5, 5, mov dword [dword 0x9050d0], eax ; VA=006F40C4
c3_at 0x30aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40C9
c3_at 0x30ac, 5, mov dword [dword 0x9050d4], eax ; VA=006F40CB
c3_at 0x30b1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40D0
c3_at 0x30b3, 5, mov dword [dword 0x9050d8], eax ; VA=006F40D2
c3_at 0x30b8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40D7
c3_at 0x30ba, 5, mov dword [dword 0x9050dc], eax ; VA=006F40D9
c3_at 0x30bf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40DE
c3_at 0x30c1, 5, mov dword [dword 0x9050e0], eax ; VA=006F40E0
c3_at 0x30c6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40E5
c3_at 0x30c8, 5, mov dword [dword 0x9050e4], eax ; VA=006F40E7
c3_at 0x30cd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40EC
c3_at 0x30cf, 5, mov dword [dword 0x9050e8], eax ; VA=006F40EE
c3_at 0x30d4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40F3
c3_at 0x30d6, 5, mov dword [dword 0x9050ec], eax ; VA=006F40F5
c3_at 0x30db, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F40FA
c3_at 0x30dd, 5, mov dword [dword 0x9050f0], eax ; VA=006F40FC
c3_at 0x30e2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4101
c3_at 0x30e4, 5, mov dword [dword 0x9050f4], eax ; VA=006F4103
c3_at 0x30e9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4108
c3_at 0x30eb, 5, mov dword [dword 0x9050f8], eax ; VA=006F410A
c3_at 0x30f0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F410F
c3_at 0x30f2, 5, mov dword [dword 0x9050fc], eax ; VA=006F4111
c3_at 0x30f7, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4116
c3_at 0x30f9, 5, mov dword [dword 0x905100], eax ; VA=006F4118
c3_at 0x30fe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F411D
c3_at 0x3100, 5, mov dword [dword 0x905104], eax ; VA=006F411F
c3_at 0x3105, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4124
c3_at 0x3107, 5, mov dword [dword 0x905108], eax ; VA=006F4126
c3_at 0x310c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F412B
c3_at 0x310e, 5, mov dword [dword 0x90510c], eax ; VA=006F412D
c3_at 0x3113, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4132
c3_at 0x3115, 5, mov dword [dword 0x905110], eax ; VA=006F4134
c3_at 0x311a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4139
c3_at 0x311c, 5, mov dword [dword 0x905114], eax ; VA=006F413B
c3_at 0x3121, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4140
c3_at 0x3123, 5, mov dword [dword 0x905118], eax ; VA=006F4142
c3_at 0x3128, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F4147
c3_at 0x312a, 5, mov dword [dword 0x90511c], eax ; VA=006F4149
c3_at 0x312f, 1, ret ; VA=006F414E
opaque 0x3130, 0x2f354f, 0xd
c3_at 0x313d, 7, cmp dword [dword 0x8fa4f0], strict byte 0 ; VA=006F415C
c3_at 0x3144, 3, setne al ; VA=006F4163
c3_at 0x3147, 1, ret ; VA=006F4166
opaque 0x3148, 0x2f3567, 0x1
c3_at 0x3149, 1, push ebp ; VA=006F4168
c3_at 0x314a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F4169
c3_at 0x314c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F416B
c3_at 0x314e, 1, push ebp ; VA=006F416D
c3_at 0x314f, 5, push strict dword 0x6f41a9 ; VA=006F416E
c3_at 0x3154, 3, push dword fs:[eax] ; VA=006F4173
c3_at 0x3157, 3, mov dword fs:[eax], esp ; VA=006F4176
c3_at 0x315a, 6, inc dword [dword 0x905120] ; VA=006F4179
c3_at 0x3160, 2, jne short 0x6f419b ; VA=006F417F
c3_at 0x3162, 5, call near 0x6f3370 ; VA=006F4181
c3_at 0x3167, 6, mov ax, word [dword 0x905124] ; VA=006F4186
c3_at 0x316d, 5, call near 0x4033ec ; VA=006F418C
c3_at 0x3172, 5, mov eax, strict dword 0x8fa4ec ; VA=006F4191
c3_at 0x3177, 5, call near 0x405400 ; VA=006F4196
c3_at 0x317c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F419B
c3_at 0x317e, 1, pop edx ; VA=006F419D
c3_at 0x317f, 1, pop ecx ; VA=006F419E
c3_at 0x3180, 1, pop ecx ; VA=006F419F
c3_at 0x3181, 3, mov dword fs:[eax], edx ; VA=006F41A0
c3_at 0x3184, 5, push strict dword 0x6f41b0 ; VA=006F41A3
c3_at 0x3189, 1, ret ; VA=006F41A8
c3_at 0x318a, 5, jmp near 0x404d1c ; VA=006F41A9
c3_at 0x318f, 2, jmp short 0x6f41a8 ; VA=006F41AE
c3_at 0x3191, 1, pop ebp ; VA=006F41B0
c3_at 0x3192, 1, ret ; VA=006F41B1
opaque 0x3193, 0x2f35b2, 0x26
    dd C3_class_TSteamCallbacksManager_6f4224_vmtSelfPtr
    dd C3_class_TSteamCallbacksManager_6f4224_vmtIntfTable
    dd C3_class_TSteamCallbacksManager_6f4224_vmtAutoTable
    dd C3_class_TSteamCallbacksManager_6f4224_vmtInitTable
    dd C3Hdr28_260c81d38f80 ; TSteamCallbacksManager.vmtTypeInfo = tkClass.TSteamCallbacksManager.kind
    dd C3_class_TSteamCallbacksManager_6f4224_vmtFieldTable
    dd C3_class_TSteamCallbacksManager_6f4224_vmtMethodTable
    dd C3_class_TSteamCallbacksManager_6f4224_vmtDynamicTable
    dd C3_class_TSteamCallbacksManager_6f4224_vmtClassName
    dd 740 ; XDScriptSteamAPP.TSteamCallbacksManager.instance_size
    dd C3_class_TSteamCallbacksManager_6f4224_vmtParent
    dd C3_class_TSteamCallbacksManager_6f4224_vmtSafeCallException
    dd C3_class_TSteamCallbacksManager_6f4224_vmtAfterConstruction
    dd C3_class_TSteamCallbacksManager_6f4224_vmtBeforeDestruction
    dd C3_class_TSteamCallbacksManager_6f4224_vmtDispatch
    dd C3_class_TSteamCallbacksManager_6f4224_vmtDefaultHandler
    dd C3_class_TSteamCallbacksManager_6f4224_vmtNewInstance
    dd C3_class_TSteamCallbacksManager_6f4224_vmtFreeInstance
    dd C3_class_TSteamCallbacksManager_6f4224_vmtDestroy
    dd C3v_TSteamCallbacksManager_6f4224_slot0
    dd C3v_TSteamCallbacksManager_6f4224_slot1
    dd C3v_TSteamCallbacksManager_6f4224_slot2
    dd C3v_TSteamCallbacksManager_6f4224_slot3
    dd C3v_TSteamCallbacksManager_6f4224_slot4
    dd C3v_TSteamCallbacksManager_6f4224_slot5
    dd C3v_TSteamCallbacksManager_6f4224_slot6
    dd C3Slot28d_GB0042EB5C_TX_M_ac4eb203 ; TSteamCallbacksManager.slot7 = GB0042EB5C.TX.M (inherited from TComponent)
    dd C3v_TSteamCallbacksManager_6f4224_slot8
    dd C3Method_Classes_TComponent_WriteState_59e911e0 ; TSteamCallbacksManager.slot9 inherits TComponent.slot9 (Classes.TComponent.WriteState)
    dd C3v_TSteamCallbacksManager_6f4224_slot10
    dd C3v_TSteamCallbacksManager_6f4224_slot11
    dd C3Declared27_GB0070440C_TV0070440C_sub_0070440C_f42b5594 ; TSteamCallbacksManager.slot12 = GB0070440C.TV0070440C.sub_0070440C
    dw D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_kind_2d_and_2d_empty_2d_name_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_unused_2d_record_2d_size_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b__2d_1_5d__2e_count_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_0_5d__2e_type_2d_cell_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_0_5d__2e_field_2d_offset_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_1_5d__2e_type_2d_cell_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_1_5d__2e_field_2d_offset_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_2_5d__2e_type_2d_cell_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_2_5d__2e_field_2d_offset_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_3_5d__2e_type_2d_cell_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_3_5d__2e_field_2d_offset_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_4_5d__2e_type_2d_cell_6f4224
    dd D7_reflect_TSteamCallbacksManager_2e_init_5b_4_5d__2e_field_2d_offset_6f4224
    db 22, "TSteamCallbacksManager" ; D7_reflect_TSteamCallbacksManager_2e_class_5b__2d_1_5d__2e_name_6f4224
opaque 0x3282, 0x2f36a1, 0x3
    dd 0x6f42a4+4 ; tkClass.TSteamCallbacksManager.self
    db 7 ; tkClass ; tkClass.TSteamCallbacksManager.kind
    db 22, "TSteamCallbacksManager" ; tkClass.TSteamCallbacksManager.name
    dd 0x6f4224 ; tkClass.TSteamCallbacksManager.vmt
    dd 0x890210 ; tkClass.TSteamCallbacksManager.parent
    dw 2 ; published property count ; tkClass.TSteamCallbacksManager.total_count
    db 16, "XDScriptSteamAPP" ; tkClass.TSteamCallbacksManager.unit
    dw 0 ; published property count ; tkClass.TSteamCallbacksManager.own_count
opaque 0x32be, 0x2f36dd, 0x3
c3_at 0x32c1, 1, push ebx ; VA=006F42E0
c3_at 0x32c2, 1, push esi ; VA=006F42E1
c3_at 0x32c3, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F42E2
c3_at 0x32c5, 5, mov ecx, strict dword 0x6f896c ; VA=006F42E4
c3_at 0x32ca, 5, mov edx, strict dword 0x6f4e90 ; VA=006F42E9
c3_at 0x32cf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F42EE
c3_at 0x32d1, 2, mov esi, dword [eax] ; VA=006F42F0
c3_at 0x32d3, 3, call dword [byte esi + 0x30] ; VA=006F42F2
c3_at 0x32d6, 5, mov ecx, strict dword 0x6f89bc ; VA=006F42F5
c3_at 0x32db, 5, mov edx, strict dword 0x6f4ecc ; VA=006F42FA
c3_at 0x32e0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F42FF
c3_at 0x32e2, 2, mov esi, dword [eax] ; VA=006F4301
c3_at 0x32e4, 3, call dword [byte esi + 0x30] ; VA=006F4303
c3_at 0x32e7, 5, mov ecx, strict dword 0x6f89c4 ; VA=006F4306
c3_at 0x32ec, 5, mov edx, strict dword 0x6f4ef0 ; VA=006F430B
c3_at 0x32f1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4310
c3_at 0x32f3, 2, mov esi, dword [eax] ; VA=006F4312
c3_at 0x32f5, 3, call dword [byte esi + 0x30] ; VA=006F4314
c3_at 0x32f8, 5, mov ecx, strict dword 0x6f89cc ; VA=006F4317
c3_at 0x32fd, 5, mov edx, strict dword 0x6f4f1c ; VA=006F431C
c3_at 0x3302, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4321
c3_at 0x3304, 2, mov esi, dword [eax] ; VA=006F4323
c3_at 0x3306, 3, call dword [byte esi + 0x30] ; VA=006F4325
c3_at 0x3309, 5, mov ecx, strict dword 0x6f89d4 ; VA=006F4328
c3_at 0x330e, 5, mov edx, strict dword 0x6f4f44 ; VA=006F432D
c3_at 0x3313, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4332
c3_at 0x3315, 2, mov esi, dword [eax] ; VA=006F4334
c3_at 0x3317, 3, call dword [byte esi + 0x30] ; VA=006F4336
c3_at 0x331a, 5, mov ecx, strict dword 0x6f89ec ; VA=006F4339
c3_at 0x331f, 5, mov edx, strict dword 0x6f4fb0 ; VA=006F433E
c3_at 0x3324, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4343
c3_at 0x3326, 2, mov esi, dword [eax] ; VA=006F4345
c3_at 0x3328, 3, call dword [byte esi + 0x30] ; VA=006F4347
c3_at 0x332b, 5, mov ecx, strict dword 0x6f8a04 ; VA=006F434A
c3_at 0x3330, 5, mov edx, strict dword 0x6f5018 ; VA=006F434F
c3_at 0x3335, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4354
c3_at 0x3337, 2, mov esi, dword [eax] ; VA=006F4356
c3_at 0x3339, 3, call dword [byte esi + 0x30] ; VA=006F4358
c3_at 0x333c, 5, mov ecx, strict dword 0x6f8a94 ; VA=006F435B
c3_at 0x3341, 5, mov edx, strict dword 0x6f5054 ; VA=006F4360
c3_at 0x3346, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4365
c3_at 0x3348, 2, mov esi, dword [eax] ; VA=006F4367
c3_at 0x334a, 3, call dword [byte esi + 0x30] ; VA=006F4369
c3_at 0x334d, 5, mov ecx, strict dword 0x6f8b88 ; VA=006F436C
c3_at 0x3352, 5, mov edx, strict dword 0x6f50a8 ; VA=006F4371
c3_at 0x3357, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4376
c3_at 0x3359, 2, mov esi, dword [eax] ; VA=006F4378
c3_at 0x335b, 3, call dword [byte esi + 0x30] ; VA=006F437A
c3_at 0x335e, 5, mov ecx, strict dword 0x6f8bb0 ; VA=006F437D
c3_at 0x3363, 5, mov edx, strict dword 0x6f50c8 ; VA=006F4382
c3_at 0x3368, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4387
c3_at 0x336a, 2, mov esi, dword [eax] ; VA=006F4389
c3_at 0x336c, 3, call dword [byte esi + 0x30] ; VA=006F438B
c3_at 0x336f, 5, mov ecx, strict dword 0x6f8bb8 ; VA=006F438E
c3_at 0x3374, 5, mov edx, strict dword 0x6f50f8 ; VA=006F4393
c3_at 0x3379, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4398
c3_at 0x337b, 2, mov esi, dword [eax] ; VA=006F439A
c3_at 0x337d, 3, call dword [byte esi + 0x30] ; VA=006F439C
c3_at 0x3380, 5, mov ecx, strict dword 0x6f8bcc ; VA=006F439F
c3_at 0x3385, 5, mov edx, strict dword 0x6f512c ; VA=006F43A4
c3_at 0x338a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43A9
c3_at 0x338c, 2, mov esi, dword [eax] ; VA=006F43AB
c3_at 0x338e, 3, call dword [byte esi + 0x30] ; VA=006F43AD
c3_at 0x3391, 5, mov ecx, strict dword 0x6f8be0 ; VA=006F43B0
c3_at 0x3396, 5, mov edx, strict dword 0x6f5168 ; VA=006F43B5
c3_at 0x339b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43BA
c3_at 0x339d, 2, mov esi, dword [eax] ; VA=006F43BC
c3_at 0x339f, 3, call dword [byte esi + 0x30] ; VA=006F43BE
c3_at 0x33a2, 5, mov ecx, strict dword 0x6f8c04 ; VA=006F43C1
c3_at 0x33a7, 5, mov edx, strict dword 0x6f51b8 ; VA=006F43C6
c3_at 0x33ac, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43CB
c3_at 0x33ae, 2, mov esi, dword [eax] ; VA=006F43CD
c3_at 0x33b0, 3, call dword [byte esi + 0x30] ; VA=006F43CF
c3_at 0x33b3, 5, mov ecx, strict dword 0x6f8c30 ; VA=006F43D2
c3_at 0x33b8, 5, mov edx, strict dword 0x6f5234 ; VA=006F43D7
c3_at 0x33bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43DC
c3_at 0x33bf, 2, mov esi, dword [eax] ; VA=006F43DE
c3_at 0x33c1, 3, call dword [byte esi + 0x30] ; VA=006F43E0
c3_at 0x33c4, 5, mov ecx, strict dword 0x6f8c54 ; VA=006F43E3
c3_at 0x33c9, 5, mov edx, strict dword 0x6f5278 ; VA=006F43E8
c3_at 0x33ce, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43ED
c3_at 0x33d0, 2, mov esi, dword [eax] ; VA=006F43EF
c3_at 0x33d2, 3, call dword [byte esi + 0x30] ; VA=006F43F1
c3_at 0x33d5, 5, mov ecx, strict dword 0x6f8c88 ; VA=006F43F4
c3_at 0x33da, 5, mov edx, strict dword 0x6f52bc ; VA=006F43F9
c3_at 0x33df, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F43FE
c3_at 0x33e1, 2, mov esi, dword [eax] ; VA=006F4400
c3_at 0x33e3, 3, call dword [byte esi + 0x30] ; VA=006F4402
c3_at 0x33e6, 5, mov ecx, strict dword 0x6f8ccc ; VA=006F4405
c3_at 0x33eb, 5, mov edx, strict dword 0x6f52fc ; VA=006F440A
c3_at 0x33f0, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F440F
c3_at 0x33f2, 2, mov esi, dword [eax] ; VA=006F4411
c3_at 0x33f4, 3, call dword [byte esi + 0x30] ; VA=006F4413
c3_at 0x33f7, 5, mov ecx, strict dword 0x6f8cec ; VA=006F4416
c3_at 0x33fc, 5, mov edx, strict dword 0x6f532c ; VA=006F441B
c3_at 0x3401, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4420
c3_at 0x3403, 2, mov esi, dword [eax] ; VA=006F4422
c3_at 0x3405, 3, call dword [byte esi + 0x30] ; VA=006F4424
c3_at 0x3408, 5, mov ecx, strict dword 0x6f8d18 ; VA=006F4427
c3_at 0x340d, 5, mov edx, strict dword 0x6f537c ; VA=006F442C
c3_at 0x3412, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4431
c3_at 0x3414, 2, mov esi, dword [eax] ; VA=006F4433
c3_at 0x3416, 3, call dword [byte esi + 0x30] ; VA=006F4435
c3_at 0x3419, 5, mov ecx, strict dword 0x6f8d44 ; VA=006F4438
c3_at 0x341e, 5, mov edx, strict dword 0x6f53c0 ; VA=006F443D
c3_at 0x3423, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4442
c3_at 0x3425, 2, mov esi, dword [eax] ; VA=006F4444
c3_at 0x3427, 3, call dword [byte esi + 0x30] ; VA=006F4446
c3_at 0x342a, 5, mov ecx, strict dword 0x6f8d74 ; VA=006F4449
c3_at 0x342f, 5, mov edx, strict dword 0x6f541c ; VA=006F444E
c3_at 0x3434, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4453
c3_at 0x3436, 2, mov esi, dword [eax] ; VA=006F4455
c3_at 0x3438, 3, call dword [byte esi + 0x30] ; VA=006F4457
c3_at 0x343b, 5, mov ecx, strict dword 0x6f8da0 ; VA=006F445A
c3_at 0x3440, 5, mov edx, strict dword 0x6f5464 ; VA=006F445F
c3_at 0x3445, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4464
c3_at 0x3447, 2, mov esi, dword [eax] ; VA=006F4466
c3_at 0x3449, 3, call dword [byte esi + 0x30] ; VA=006F4468
c3_at 0x344c, 5, mov ecx, strict dword 0x6f8dcc ; VA=006F446B
c3_at 0x3451, 5, mov edx, strict dword 0x6f54a8 ; VA=006F4470
c3_at 0x3456, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4475
c3_at 0x3458, 2, mov esi, dword [eax] ; VA=006F4477
c3_at 0x345a, 3, call dword [byte esi + 0x30] ; VA=006F4479
c3_at 0x345d, 5, mov ecx, strict dword 0x6f8dec ; VA=006F447C
c3_at 0x3462, 5, mov edx, strict dword 0x6f54d4 ; VA=006F4481
c3_at 0x3467, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4486
c3_at 0x3469, 2, mov esi, dword [eax] ; VA=006F4488
c3_at 0x346b, 3, call dword [byte esi + 0x30] ; VA=006F448A
c3_at 0x346e, 5, mov ecx, strict dword 0x6f8e20 ; VA=006F448D
c3_at 0x3473, 5, mov edx, strict dword 0x6f550c ; VA=006F4492
c3_at 0x3478, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4497
c3_at 0x347a, 2, mov esi, dword [eax] ; VA=006F4499
c3_at 0x347c, 3, call dword [byte esi + 0x30] ; VA=006F449B
c3_at 0x347f, 5, mov ecx, strict dword 0x6f8e48 ; VA=006F449E
c3_at 0x3484, 5, mov edx, strict dword 0x6f5550 ; VA=006F44A3
c3_at 0x3489, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44A8
c3_at 0x348b, 2, mov esi, dword [eax] ; VA=006F44AA
c3_at 0x348d, 3, call dword [byte esi + 0x30] ; VA=006F44AC
c3_at 0x3490, 5, mov ecx, strict dword 0x6f8e60 ; VA=006F44AF
c3_at 0x3495, 5, mov edx, strict dword 0x6f5590 ; VA=006F44B4
c3_at 0x349a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44B9
c3_at 0x349c, 2, mov esi, dword [eax] ; VA=006F44BB
c3_at 0x349e, 3, call dword [byte esi + 0x30] ; VA=006F44BD
c3_at 0x34a1, 5, mov ecx, strict dword 0x6f8f84 ; VA=006F44C0
c3_at 0x34a6, 5, mov edx, strict dword 0x6f55d4 ; VA=006F44C5
c3_at 0x34ab, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44CA
c3_at 0x34ad, 2, mov esi, dword [eax] ; VA=006F44CC
c3_at 0x34af, 3, call dword [byte esi + 0x30] ; VA=006F44CE
c3_at 0x34b2, 5, mov ecx, strict dword 0x6f8fb8 ; VA=006F44D1
c3_at 0x34b7, 5, mov edx, strict dword 0x6f560c ; VA=006F44D6
c3_at 0x34bc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44DB
c3_at 0x34be, 2, mov esi, dword [eax] ; VA=006F44DD
c3_at 0x34c0, 3, call dword [byte esi + 0x30] ; VA=006F44DF
c3_at 0x34c3, 5, mov ecx, strict dword 0x6f8fd0 ; VA=006F44E2
c3_at 0x34c8, 5, mov edx, strict dword 0x6f5644 ; VA=006F44E7
c3_at 0x34cd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44EC
c3_at 0x34cf, 2, mov esi, dword [eax] ; VA=006F44EE
c3_at 0x34d1, 3, call dword [byte esi + 0x30] ; VA=006F44F0
c3_at 0x34d4, 5, mov ecx, strict dword 0x6f9004 ; VA=006F44F3
c3_at 0x34d9, 5, mov edx, strict dword 0x6f5674 ; VA=006F44F8
c3_at 0x34de, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F44FD
c3_at 0x34e0, 2, mov esi, dword [eax] ; VA=006F44FF
c3_at 0x34e2, 3, call dword [byte esi + 0x30] ; VA=006F4501
c3_at 0x34e5, 5, mov ecx, strict dword 0x6f9034 ; VA=006F4504
c3_at 0x34ea, 5, mov edx, strict dword 0x6f56d4 ; VA=006F4509
c3_at 0x34ef, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F450E
c3_at 0x34f1, 2, mov esi, dword [eax] ; VA=006F4510
c3_at 0x34f3, 3, call dword [byte esi + 0x30] ; VA=006F4512
c3_at 0x34f6, 5, mov ecx, strict dword 0x6f9064 ; VA=006F4515
c3_at 0x34fb, 5, mov edx, strict dword 0x6f5744 ; VA=006F451A
c3_at 0x3500, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F451F
c3_at 0x3502, 2, mov esi, dword [eax] ; VA=006F4521
c3_at 0x3504, 3, call dword [byte esi + 0x30] ; VA=006F4523
c3_at 0x3507, 5, mov ecx, strict dword 0x6f9080 ; VA=006F4526
c3_at 0x350c, 5, mov edx, strict dword 0x6f5780 ; VA=006F452B
c3_at 0x3511, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4530
c3_at 0x3513, 2, mov esi, dword [eax] ; VA=006F4532
c3_at 0x3515, 3, call dword [byte esi + 0x30] ; VA=006F4534
c3_at 0x3518, 5, mov ecx, strict dword 0x6f9098 ; VA=006F4537
c3_at 0x351d, 5, mov edx, strict dword 0x6f57b0 ; VA=006F453C
c3_at 0x3522, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4541
c3_at 0x3524, 2, mov esi, dword [eax] ; VA=006F4543
c3_at 0x3526, 3, call dword [byte esi + 0x30] ; VA=006F4545
c3_at 0x3529, 5, mov ecx, strict dword 0x6f90b8 ; VA=006F4548
c3_at 0x352e, 5, mov edx, strict dword 0x6f580c ; VA=006F454D
c3_at 0x3533, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4552
c3_at 0x3535, 2, mov esi, dword [eax] ; VA=006F4554
c3_at 0x3537, 3, call dword [byte esi + 0x30] ; VA=006F4556
c3_at 0x353a, 5, mov ecx, strict dword 0x6f90e8 ; VA=006F4559
c3_at 0x353f, 5, mov edx, strict dword 0x6f5878 ; VA=006F455E
c3_at 0x3544, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4563
c3_at 0x3546, 2, mov esi, dword [eax] ; VA=006F4565
c3_at 0x3548, 3, call dword [byte esi + 0x30] ; VA=006F4567
c3_at 0x354b, 5, mov ecx, strict dword 0x6f9114 ; VA=006F456A
c3_at 0x3550, 5, mov edx, strict dword 0x6f58d4 ; VA=006F456F
c3_at 0x3555, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4574
c3_at 0x3557, 2, mov esi, dword [eax] ; VA=006F4576
c3_at 0x3559, 3, call dword [byte esi + 0x30] ; VA=006F4578
c3_at 0x355c, 5, mov ecx, strict dword 0x6f9150 ; VA=006F457B
c3_at 0x3561, 5, mov edx, strict dword 0x6f5978 ; VA=006F4580
c3_at 0x3566, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4585
c3_at 0x3568, 2, mov esi, dword [eax] ; VA=006F4587
c3_at 0x356a, 3, call dword [byte esi + 0x30] ; VA=006F4589
c3_at 0x356d, 5, mov ecx, strict dword 0x6f9168 ; VA=006F458C
c3_at 0x3572, 5, mov edx, strict dword 0x6f59ac ; VA=006F4591
c3_at 0x3577, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4596
c3_at 0x3579, 2, mov esi, dword [eax] ; VA=006F4598
c3_at 0x357b, 3, call dword [byte esi + 0x30] ; VA=006F459A
c3_at 0x357e, 5, mov ecx, strict dword 0x6f9188 ; VA=006F459D
c3_at 0x3583, 5, mov edx, strict dword 0x6f59ec ; VA=006F45A2
c3_at 0x3588, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45A7
c3_at 0x358a, 2, mov esi, dword [eax] ; VA=006F45A9
c3_at 0x358c, 3, call dword [byte esi + 0x30] ; VA=006F45AB
c3_at 0x358f, 5, mov ecx, strict dword 0x6f91a0 ; VA=006F45AE
c3_at 0x3594, 5, mov edx, strict dword 0x6f5a24 ; VA=006F45B3
c3_at 0x3599, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45B8
c3_at 0x359b, 2, mov esi, dword [eax] ; VA=006F45BA
c3_at 0x359d, 3, call dword [byte esi + 0x30] ; VA=006F45BC
c3_at 0x35a0, 5, mov ecx, strict dword 0x6f91b8 ; VA=006F45BF
c3_at 0x35a5, 5, mov edx, strict dword 0x6f5a5c ; VA=006F45C4
c3_at 0x35aa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45C9
c3_at 0x35ac, 2, mov esi, dword [eax] ; VA=006F45CB
c3_at 0x35ae, 3, call dword [byte esi + 0x30] ; VA=006F45CD
c3_at 0x35b1, 5, mov ecx, strict dword 0x6f9240 ; VA=006F45D0
c3_at 0x35b6, 5, mov edx, strict dword 0x6f5af8 ; VA=006F45D5
c3_at 0x35bb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45DA
c3_at 0x35bd, 2, mov esi, dword [eax] ; VA=006F45DC
c3_at 0x35bf, 3, call dword [byte esi + 0x30] ; VA=006F45DE
c3_at 0x35c2, 5, mov ecx, strict dword 0x6f9258 ; VA=006F45E1
c3_at 0x35c7, 5, mov edx, strict dword 0x6f5b38 ; VA=006F45E6
c3_at 0x35cc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45EB
c3_at 0x35ce, 2, mov esi, dword [eax] ; VA=006F45ED
c3_at 0x35d0, 3, call dword [byte esi + 0x30] ; VA=006F45EF
c3_at 0x35d3, 5, mov ecx, strict dword 0x6f92c0 ; VA=006F45F2
c3_at 0x35d8, 5, mov edx, strict dword 0x6f5b98 ; VA=006F45F7
c3_at 0x35dd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F45FC
c3_at 0x35df, 2, mov esi, dword [eax] ; VA=006F45FE
c3_at 0x35e1, 3, call dword [byte esi + 0x30] ; VA=006F4600
c3_at 0x35e4, 5, mov ecx, strict dword 0x6f92f4 ; VA=006F4603
c3_at 0x35e9, 5, mov edx, strict dword 0x6f5bd0 ; VA=006F4608
c3_at 0x35ee, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F460D
c3_at 0x35f0, 2, mov esi, dword [eax] ; VA=006F460F
c3_at 0x35f2, 3, call dword [byte esi + 0x30] ; VA=006F4611
c3_at 0x35f5, 5, mov ecx, strict dword 0x6f930c ; VA=006F4614
c3_at 0x35fa, 5, mov edx, strict dword 0x6f5c08 ; VA=006F4619
c3_at 0x35ff, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F461E
c3_at 0x3601, 2, mov esi, dword [eax] ; VA=006F4620
c3_at 0x3603, 3, call dword [byte esi + 0x30] ; VA=006F4622
c3_at 0x3606, 5, mov ecx, strict dword 0x6f9324 ; VA=006F4625
c3_at 0x360b, 5, mov edx, strict dword 0x6f5c3c ; VA=006F462A
c3_at 0x3610, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F462F
c3_at 0x3612, 2, mov esi, dword [eax] ; VA=006F4631
c3_at 0x3614, 3, call dword [byte esi + 0x30] ; VA=006F4633
c3_at 0x3617, 5, mov ecx, strict dword 0x6f933c ; VA=006F4636
c3_at 0x361c, 5, mov edx, strict dword 0x6f5c6c ; VA=006F463B
c3_at 0x3621, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4640
c3_at 0x3623, 2, mov esi, dword [eax] ; VA=006F4642
c3_at 0x3625, 3, call dword [byte esi + 0x30] ; VA=006F4644
c3_at 0x3628, 5, mov ecx, strict dword 0x6f93b8 ; VA=006F4647
c3_at 0x362d, 5, mov edx, strict dword 0x6f5cd8 ; VA=006F464C
c3_at 0x3632, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4651
c3_at 0x3634, 2, mov esi, dword [eax] ; VA=006F4653
c3_at 0x3636, 3, call dword [byte esi + 0x30] ; VA=006F4655
c3_at 0x3639, 5, mov ecx, strict dword 0x6f9400 ; VA=006F4658
c3_at 0x363e, 5, mov edx, strict dword 0x6f5d14 ; VA=006F465D
c3_at 0x3643, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4662
c3_at 0x3645, 2, mov esi, dword [eax] ; VA=006F4664
c3_at 0x3647, 3, call dword [byte esi + 0x30] ; VA=006F4666
c3_at 0x364a, 5, mov ecx, strict dword 0x6f9418 ; VA=006F4669
c3_at 0x364f, 5, mov edx, strict dword 0x6f5d68 ; VA=006F466E
c3_at 0x3654, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4673
c3_at 0x3656, 2, mov esi, dword [eax] ; VA=006F4675
c3_at 0x3658, 3, call dword [byte esi + 0x30] ; VA=006F4677
c3_at 0x365b, 5, mov ecx, strict dword 0x6f9430 ; VA=006F467A
c3_at 0x3660, 5, mov edx, strict dword 0x6f5dc4 ; VA=006F467F
c3_at 0x3665, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4684
c3_at 0x3667, 2, mov esi, dword [eax] ; VA=006F4686
c3_at 0x3669, 3, call dword [byte esi + 0x30] ; VA=006F4688
c3_at 0x366c, 5, mov ecx, strict dword 0x6f9450 ; VA=006F468B
c3_at 0x3671, 5, mov edx, strict dword 0x6f5e1c ; VA=006F4690
c3_at 0x3676, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4695
c3_at 0x3678, 2, mov esi, dword [eax] ; VA=006F4697
c3_at 0x367a, 3, call dword [byte esi + 0x30] ; VA=006F4699
c3_at 0x367d, 5, mov ecx, strict dword 0x6f9470 ; VA=006F469C
c3_at 0x3682, 5, mov edx, strict dword 0x6f5e70 ; VA=006F46A1
c3_at 0x3687, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46A6
c3_at 0x3689, 2, mov esi, dword [eax] ; VA=006F46A8
c3_at 0x368b, 3, call dword [byte esi + 0x30] ; VA=006F46AA
c3_at 0x368e, 5, mov ecx, strict dword 0x6f94b0 ; VA=006F46AD
c3_at 0x3693, 5, mov edx, strict dword 0x6f5f2c ; VA=006F46B2
c3_at 0x3698, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46B7
c3_at 0x369a, 2, mov esi, dword [eax] ; VA=006F46B9
c3_at 0x369c, 3, call dword [byte esi + 0x30] ; VA=006F46BB
c3_at 0x369f, 5, mov ecx, strict dword 0x6f94d8 ; VA=006F46BE
c3_at 0x36a4, 5, mov edx, strict dword 0x6f5f80 ; VA=006F46C3
c3_at 0x36a9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46C8
c3_at 0x36ab, 2, mov esi, dword [eax] ; VA=006F46CA
c3_at 0x36ad, 3, call dword [byte esi + 0x30] ; VA=006F46CC
c3_at 0x36b0, 5, mov ecx, strict dword 0x6f9540 ; VA=006F46CF
c3_at 0x36b5, 5, mov edx, strict dword 0x6f5ff0 ; VA=006F46D4
c3_at 0x36ba, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46D9
c3_at 0x36bc, 2, mov esi, dword [eax] ; VA=006F46DB
c3_at 0x36be, 3, call dword [byte esi + 0x30] ; VA=006F46DD
c3_at 0x36c1, 5, mov ecx, strict dword 0x6f9580 ; VA=006F46E0
c3_at 0x36c6, 5, mov edx, strict dword 0x6f604c ; VA=006F46E5
c3_at 0x36cb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46EA
c3_at 0x36cd, 2, mov esi, dword [eax] ; VA=006F46EC
c3_at 0x36cf, 3, call dword [byte esi + 0x30] ; VA=006F46EE
c3_at 0x36d2, 5, mov ecx, strict dword 0x6f9594 ; VA=006F46F1
c3_at 0x36d7, 5, mov edx, strict dword 0x6f607c ; VA=006F46F6
c3_at 0x36dc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F46FB
c3_at 0x36de, 2, mov esi, dword [eax] ; VA=006F46FD
c3_at 0x36e0, 3, call dword [byte esi + 0x30] ; VA=006F46FF
c3_at 0x36e3, 5, mov ecx, strict dword 0x6f95a8 ; VA=006F4702
c3_at 0x36e8, 5, mov edx, strict dword 0x6f60ac ; VA=006F4707
c3_at 0x36ed, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F470C
c3_at 0x36ef, 2, mov esi, dword [eax] ; VA=006F470E
c3_at 0x36f1, 3, call dword [byte esi + 0x30] ; VA=006F4710
c3_at 0x36f4, 5, mov ecx, strict dword 0x6f95d8 ; VA=006F4713
c3_at 0x36f9, 5, mov edx, strict dword 0x6f6138 ; VA=006F4718
c3_at 0x36fe, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F471D
c3_at 0x3700, 2, mov esi, dword [eax] ; VA=006F471F
c3_at 0x3702, 3, call dword [byte esi + 0x30] ; VA=006F4721
c3_at 0x3705, 5, mov ecx, strict dword 0x6f9624 ; VA=006F4724
c3_at 0x370a, 5, mov edx, strict dword 0x6f6238 ; VA=006F4729
c3_at 0x370f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F472E
c3_at 0x3711, 2, mov esi, dword [eax] ; VA=006F4730
c3_at 0x3713, 3, call dword [byte esi + 0x30] ; VA=006F4732
c3_at 0x3716, 5, mov ecx, strict dword 0x6f9664 ; VA=006F4735
c3_at 0x371b, 5, mov edx, strict dword 0x6f6308 ; VA=006F473A
c3_at 0x3720, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F473F
c3_at 0x3722, 2, mov esi, dword [eax] ; VA=006F4741
c3_at 0x3724, 3, call dword [byte esi + 0x30] ; VA=006F4743
c3_at 0x3727, 5, mov ecx, strict dword 0x6f967c ; VA=006F4746
c3_at 0x372c, 5, mov edx, strict dword 0x6f6348 ; VA=006F474B
c3_at 0x3731, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4750
c3_at 0x3733, 2, mov esi, dword [eax] ; VA=006F4752
c3_at 0x3735, 3, call dword [byte esi + 0x30] ; VA=006F4754
c3_at 0x3738, 5, mov ecx, strict dword 0x6f96ac ; VA=006F4757
c3_at 0x373d, 5, mov edx, strict dword 0x6f63c0 ; VA=006F475C
c3_at 0x3742, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4761
c3_at 0x3744, 2, mov esi, dword [eax] ; VA=006F4763
c3_at 0x3746, 3, call dword [byte esi + 0x30] ; VA=006F4765
c3_at 0x3749, 5, mov ecx, strict dword 0x6f96e0 ; VA=006F4768
c3_at 0x374e, 5, mov edx, strict dword 0x6f6440 ; VA=006F476D
c3_at 0x3753, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4772
c3_at 0x3755, 2, mov esi, dword [eax] ; VA=006F4774
c3_at 0x3757, 3, call dword [byte esi + 0x30] ; VA=006F4776
c3_at 0x375a, 5, mov ecx, strict dword 0x6f9708 ; VA=006F4779
c3_at 0x375f, 5, mov edx, strict dword 0x6f6484 ; VA=006F477E
c3_at 0x3764, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4783
c3_at 0x3766, 2, mov esi, dword [eax] ; VA=006F4785
c3_at 0x3768, 3, call dword [byte esi + 0x30] ; VA=006F4787
c3_at 0x376b, 5, mov ecx, strict dword 0x6f9728 ; VA=006F478A
c3_at 0x3770, 5, mov edx, strict dword 0x6f64c8 ; VA=006F478F
c3_at 0x3775, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4794
c3_at 0x3777, 2, mov esi, dword [eax] ; VA=006F4796
c3_at 0x3779, 3, call dword [byte esi + 0x30] ; VA=006F4798
c3_at 0x377c, 5, mov ecx, strict dword 0x6f9758 ; VA=006F479B
c3_at 0x3781, 5, mov edx, strict dword 0x6f652c ; VA=006F47A0
c3_at 0x3786, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47A5
c3_at 0x3788, 2, mov esi, dword [eax] ; VA=006F47A7
c3_at 0x378a, 3, call dword [byte esi + 0x30] ; VA=006F47A9
c3_at 0x378d, 5, mov ecx, strict dword 0x6f9770 ; VA=006F47AC
c3_at 0x3792, 5, mov edx, strict dword 0x6f655c ; VA=006F47B1
c3_at 0x3797, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47B6
c3_at 0x3799, 2, mov esi, dword [eax] ; VA=006F47B8
c3_at 0x379b, 3, call dword [byte esi + 0x30] ; VA=006F47BA
c3_at 0x379e, 5, mov ecx, strict dword 0x6f97a0 ; VA=006F47BD
c3_at 0x37a3, 5, mov edx, strict dword 0x6f65cc ; VA=006F47C2
c3_at 0x37a8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47C7
c3_at 0x37aa, 2, mov esi, dword [eax] ; VA=006F47C9
c3_at 0x37ac, 3, call dword [byte esi + 0x30] ; VA=006F47CB
c3_at 0x37af, 5, mov ecx, strict dword 0x6f97e4 ; VA=006F47CE
c3_at 0x37b4, 5, mov edx, strict dword 0x6f6654 ; VA=006F47D3
c3_at 0x37b9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47D8
c3_at 0x37bb, 2, mov esi, dword [eax] ; VA=006F47DA
c3_at 0x37bd, 3, call dword [byte esi + 0x30] ; VA=006F47DC
c3_at 0x37c0, 5, mov ecx, strict dword 0x6f9814 ; VA=006F47DF
c3_at 0x37c5, 5, mov edx, strict dword 0x6f66d0 ; VA=006F47E4
c3_at 0x37ca, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47E9
c3_at 0x37cc, 2, mov esi, dword [eax] ; VA=006F47EB
c3_at 0x37ce, 3, call dword [byte esi + 0x30] ; VA=006F47ED
c3_at 0x37d1, 5, mov ecx, strict dword 0x6f9840 ; VA=006F47F0
c3_at 0x37d6, 5, mov edx, strict dword 0x6f6728 ; VA=006F47F5
c3_at 0x37db, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F47FA
c3_at 0x37dd, 2, mov esi, dword [eax] ; VA=006F47FC
c3_at 0x37df, 3, call dword [byte esi + 0x30] ; VA=006F47FE
c3_at 0x37e2, 5, mov ecx, strict dword 0x6f9858 ; VA=006F4801
c3_at 0x37e7, 5, mov edx, strict dword 0x6f6760 ; VA=006F4806
c3_at 0x37ec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F480B
c3_at 0x37ee, 2, mov esi, dword [eax] ; VA=006F480D
c3_at 0x37f0, 3, call dword [byte esi + 0x30] ; VA=006F480F
c3_at 0x37f3, 5, mov ecx, strict dword 0x6f9870 ; VA=006F4812
c3_at 0x37f8, 5, mov edx, strict dword 0x6f6798 ; VA=006F4817
c3_at 0x37fd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F481C
c3_at 0x37ff, 2, mov esi, dword [eax] ; VA=006F481E
c3_at 0x3801, 3, call dword [byte esi + 0x30] ; VA=006F4820
c3_at 0x3804, 5, mov ecx, strict dword 0x6f98d8 ; VA=006F4823
c3_at 0x3809, 5, mov edx, strict dword 0x6f67ec ; VA=006F4828
c3_at 0x380e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F482D
c3_at 0x3810, 2, mov esi, dword [eax] ; VA=006F482F
c3_at 0x3812, 3, call dword [byte esi + 0x30] ; VA=006F4831
c3_at 0x3815, 5, mov ecx, strict dword 0x6f9940 ; VA=006F4834
c3_at 0x381a, 5, mov edx, strict dword 0x6f683c ; VA=006F4839
c3_at 0x381f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F483E
c3_at 0x3821, 2, mov esi, dword [eax] ; VA=006F4840
c3_at 0x3823, 3, call dword [byte esi + 0x30] ; VA=006F4842
c3_at 0x3826, 5, mov ecx, strict dword 0x6f99a8 ; VA=006F4845
c3_at 0x382b, 5, mov edx, strict dword 0x6f688c ; VA=006F484A
c3_at 0x3830, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F484F
c3_at 0x3832, 2, mov esi, dword [eax] ; VA=006F4851
c3_at 0x3834, 3, call dword [byte esi + 0x30] ; VA=006F4853
c3_at 0x3837, 5, mov ecx, strict dword 0x6f9a10 ; VA=006F4856
c3_at 0x383c, 5, mov edx, strict dword 0x6f68d8 ; VA=006F485B
c3_at 0x3841, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4860
c3_at 0x3843, 2, mov esi, dword [eax] ; VA=006F4862
c3_at 0x3845, 3, call dword [byte esi + 0x30] ; VA=006F4864
c3_at 0x3848, 5, mov ecx, strict dword 0x6f9a80 ; VA=006F4867
c3_at 0x384d, 5, mov edx, strict dword 0x6f6944 ; VA=006F486C
c3_at 0x3852, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4871
c3_at 0x3854, 2, mov esi, dword [eax] ; VA=006F4873
c3_at 0x3856, 3, call dword [byte esi + 0x30] ; VA=006F4875
c3_at 0x3859, 5, mov ecx, strict dword 0x6f9ae8 ; VA=006F4878
c3_at 0x385e, 5, mov edx, strict dword 0x6f699c ; VA=006F487D
c3_at 0x3863, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4882
c3_at 0x3865, 2, mov esi, dword [eax] ; VA=006F4884
c3_at 0x3867, 3, call dword [byte esi + 0x30] ; VA=006F4886
c3_at 0x386a, 5, mov ecx, strict dword 0x6f9b4c ; VA=006F4889
c3_at 0x386f, 5, mov edx, strict dword 0x6f69e0 ; VA=006F488E
c3_at 0x3874, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4893
c3_at 0x3876, 2, mov esi, dword [eax] ; VA=006F4895
c3_at 0x3878, 3, call dword [byte esi + 0x30] ; VA=006F4897
c3_at 0x387b, 5, mov ecx, strict dword 0x6f9bb0 ; VA=006F489A
c3_at 0x3880, 5, mov edx, strict dword 0x6f6a24 ; VA=006F489F
c3_at 0x3885, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48A4
c3_at 0x3887, 2, mov esi, dword [eax] ; VA=006F48A6
c3_at 0x3889, 3, call dword [byte esi + 0x30] ; VA=006F48A8
c3_at 0x388c, 5, mov ecx, strict dword 0x6f9c1c ; VA=006F48AB
c3_at 0x3891, 5, mov edx, strict dword 0x6f6aa4 ; VA=006F48B0
c3_at 0x3896, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48B5
c3_at 0x3898, 2, mov esi, dword [eax] ; VA=006F48B7
c3_at 0x389a, 3, call dword [byte esi + 0x30] ; VA=006F48B9
c3_at 0x389d, 5, mov ecx, strict dword 0x6f9c34 ; VA=006F48BC
c3_at 0x38a2, 5, mov edx, strict dword 0x6f6ad4 ; VA=006F48C1
c3_at 0x38a7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48C6
c3_at 0x38a9, 2, mov esi, dword [eax] ; VA=006F48C8
c3_at 0x38ab, 3, call dword [byte esi + 0x30] ; VA=006F48CA
c3_at 0x38ae, 5, mov ecx, strict dword 0x6f9c98 ; VA=006F48CD
c3_at 0x38b3, 5, mov edx, strict dword 0x6f6b1c ; VA=006F48D2
c3_at 0x38b8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48D7
c3_at 0x38ba, 2, mov esi, dword [eax] ; VA=006F48D9
c3_at 0x38bc, 3, call dword [byte esi + 0x30] ; VA=006F48DB
c3_at 0x38bf, 5, mov ecx, strict dword 0x6f9d20 ; VA=006F48DE
c3_at 0x38c4, 5, mov edx, strict dword 0x6f6b74 ; VA=006F48E3
c3_at 0x38c9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48E8
c3_at 0x38cb, 2, mov esi, dword [eax] ; VA=006F48EA
c3_at 0x38cd, 3, call dword [byte esi + 0x30] ; VA=006F48EC
c3_at 0x38d0, 5, mov ecx, strict dword 0x6f9d8c ; VA=006F48EF
c3_at 0x38d5, 5, mov edx, strict dword 0x6f6be8 ; VA=006F48F4
c3_at 0x38da, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F48F9
c3_at 0x38dc, 2, mov esi, dword [eax] ; VA=006F48FB
c3_at 0x38de, 3, call dword [byte esi + 0x30] ; VA=006F48FD
c3_at 0x38e1, 5, mov ecx, strict dword 0x6f9da4 ; VA=006F4900
c3_at 0x38e6, 5, mov edx, strict dword 0x6f6c20 ; VA=006F4905
c3_at 0x38eb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F490A
c3_at 0x38ed, 2, mov esi, dword [eax] ; VA=006F490C
c3_at 0x38ef, 3, call dword [byte esi + 0x30] ; VA=006F490E
c3_at 0x38f2, 5, mov ecx, strict dword 0x6f9ddc ; VA=006F4911
c3_at 0x38f7, 5, mov edx, strict dword 0x6f6c6c ; VA=006F4916
c3_at 0x38fc, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F491B
c3_at 0x38fe, 2, mov esi, dword [eax] ; VA=006F491D
c3_at 0x3900, 3, call dword [byte esi + 0x30] ; VA=006F491F
c3_at 0x3903, 5, mov ecx, strict dword 0x6f9e24 ; VA=006F4922
c3_at 0x3908, 5, mov edx, strict dword 0x6f6cd0 ; VA=006F4927
c3_at 0x390d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F492C
c3_at 0x390f, 2, mov esi, dword [eax] ; VA=006F492E
c3_at 0x3911, 3, call dword [byte esi + 0x30] ; VA=006F4930
c3_at 0x3914, 5, mov ecx, strict dword 0x6f9e9c ; VA=006F4933
c3_at 0x3919, 5, mov edx, strict dword 0x6f6d44 ; VA=006F4938
c3_at 0x391e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F493D
c3_at 0x3920, 2, mov esi, dword [eax] ; VA=006F493F
c3_at 0x3922, 3, call dword [byte esi + 0x30] ; VA=006F4941
c3_at 0x3925, 5, mov ecx, strict dword 0x6f9f14 ; VA=006F4944
c3_at 0x392a, 5, mov edx, strict dword 0x6f6db4 ; VA=006F4949
c3_at 0x392f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F494E
c3_at 0x3931, 2, mov esi, dword [eax] ; VA=006F4950
c3_at 0x3933, 3, call dword [byte esi + 0x30] ; VA=006F4952
c3_at 0x3936, 5, mov ecx, strict dword 0x6f9f8c ; VA=006F4955
c3_at 0x393b, 5, mov edx, strict dword 0x6f6e2c ; VA=006F495A
c3_at 0x3940, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F495F
c3_at 0x3942, 2, mov esi, dword [eax] ; VA=006F4961
c3_at 0x3944, 3, call dword [byte esi + 0x30] ; VA=006F4963
c3_at 0x3947, 5, mov ecx, strict dword 0x6fa008 ; VA=006F4966
c3_at 0x394c, 5, mov edx, strict dword 0x6f6ecc ; VA=006F496B
c3_at 0x3951, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4970
c3_at 0x3953, 2, mov esi, dword [eax] ; VA=006F4972
c3_at 0x3955, 3, call dword [byte esi + 0x30] ; VA=006F4974
c3_at 0x3958, 5, mov ecx, strict dword 0x6fa02c ; VA=006F4977
c3_at 0x395d, 5, mov edx, strict dword 0x6f6f18 ; VA=006F497C
c3_at 0x3962, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4981
c3_at 0x3964, 2, mov esi, dword [eax] ; VA=006F4983
c3_at 0x3966, 3, call dword [byte esi + 0x30] ; VA=006F4985
c3_at 0x3969, 5, mov ecx, strict dword 0x6fa0ac ; VA=006F4988
c3_at 0x396e, 5, mov edx, strict dword 0x6f6fc0 ; VA=006F498D
c3_at 0x3973, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4992
c3_at 0x3975, 2, mov esi, dword [eax] ; VA=006F4994
c3_at 0x3977, 3, call dword [byte esi + 0x30] ; VA=006F4996
c3_at 0x397a, 5, mov ecx, strict dword 0x6fa120 ; VA=006F4999
c3_at 0x397f, 5, mov edx, strict dword 0x6f7020 ; VA=006F499E
c3_at 0x3984, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49A3
c3_at 0x3986, 2, mov esi, dword [eax] ; VA=006F49A5
c3_at 0x3988, 3, call dword [byte esi + 0x30] ; VA=006F49A7
c3_at 0x398b, 5, mov ecx, strict dword 0x6fa16c ; VA=006F49AA
c3_at 0x3990, 5, mov edx, strict dword 0x6f7078 ; VA=006F49AF
c3_at 0x3995, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49B4
c3_at 0x3997, 2, mov esi, dword [eax] ; VA=006F49B6
c3_at 0x3999, 3, call dword [byte esi + 0x30] ; VA=006F49B8
c3_at 0x399c, 5, mov ecx, strict dword 0x6fa1a0 ; VA=006F49BB
c3_at 0x39a1, 5, mov edx, strict dword 0x6f70d8 ; VA=006F49C0
c3_at 0x39a6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49C5
c3_at 0x39a8, 2, mov esi, dword [eax] ; VA=006F49C7
c3_at 0x39aa, 3, call dword [byte esi + 0x30] ; VA=006F49C9
c3_at 0x39ad, 5, mov ecx, strict dword 0x6fa1d8 ; VA=006F49CC
c3_at 0x39b2, 5, mov edx, strict dword 0x6f7138 ; VA=006F49D1
c3_at 0x39b7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49D6
c3_at 0x39b9, 2, mov esi, dword [eax] ; VA=006F49D8
c3_at 0x39bb, 3, call dword [byte esi + 0x30] ; VA=006F49DA
c3_at 0x39be, 5, mov ecx, strict dword 0x6fa210 ; VA=006F49DD
c3_at 0x39c3, 5, mov edx, strict dword 0x6f7198 ; VA=006F49E2
c3_at 0x39c8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49E7
c3_at 0x39ca, 2, mov esi, dword [eax] ; VA=006F49E9
c3_at 0x39cc, 3, call dword [byte esi + 0x30] ; VA=006F49EB
c3_at 0x39cf, 5, mov ecx, strict dword 0x6fa264 ; VA=006F49EE
c3_at 0x39d4, 5, mov edx, strict dword 0x6f7244 ; VA=006F49F3
c3_at 0x39d9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F49F8
c3_at 0x39db, 2, mov esi, dword [eax] ; VA=006F49FA
c3_at 0x39dd, 3, call dword [byte esi + 0x30] ; VA=006F49FC
c3_at 0x39e0, 5, mov ecx, strict dword 0x6fa2b8 ; VA=006F49FF
c3_at 0x39e5, 5, mov edx, strict dword 0x6f72e4 ; VA=006F4A04
c3_at 0x39ea, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A09
c3_at 0x39ec, 2, mov esi, dword [eax] ; VA=006F4A0B
c3_at 0x39ee, 3, call dword [byte esi + 0x30] ; VA=006F4A0D
c3_at 0x39f1, 5, mov ecx, strict dword 0x6fa310 ; VA=006F4A10
c3_at 0x39f6, 5, mov edx, strict dword 0x6f73a8 ; VA=006F4A15
c3_at 0x39fb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A1A
c3_at 0x39fd, 2, mov esi, dword [eax] ; VA=006F4A1C
c3_at 0x39ff, 3, call dword [byte esi + 0x30] ; VA=006F4A1E
c3_at 0x3a02, 5, mov ecx, strict dword 0x6fa368 ; VA=006F4A21
c3_at 0x3a07, 5, mov edx, strict dword 0x6f7484 ; VA=006F4A26
c3_at 0x3a0c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A2B
c3_at 0x3a0e, 2, mov esi, dword [eax] ; VA=006F4A2D
c3_at 0x3a10, 3, call dword [byte esi + 0x30] ; VA=006F4A2F
c3_at 0x3a13, 5, mov ecx, strict dword 0x6fa3c0 ; VA=006F4A32
c3_at 0x3a18, 5, mov edx, strict dword 0x6f7504 ; VA=006F4A37
c3_at 0x3a1d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A3C
c3_at 0x3a1f, 2, mov esi, dword [eax] ; VA=006F4A3E
c3_at 0x3a21, 3, call dword [byte esi + 0x30] ; VA=006F4A40
c3_at 0x3a24, 5, mov ecx, strict dword 0x6fa3f8 ; VA=006F4A43
c3_at 0x3a29, 5, mov edx, strict dword 0x6f7554 ; VA=006F4A48
c3_at 0x3a2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A4D
c3_at 0x3a30, 2, mov esi, dword [eax] ; VA=006F4A4F
c3_at 0x3a32, 3, call dword [byte esi + 0x30] ; VA=006F4A51
c3_at 0x3a35, 5, mov ecx, strict dword 0x6fa430 ; VA=006F4A54
c3_at 0x3a3a, 5, mov edx, strict dword 0x6f75b0 ; VA=006F4A59
c3_at 0x3a3f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A5E
c3_at 0x3a41, 2, mov esi, dword [eax] ; VA=006F4A60
c3_at 0x3a43, 3, call dword [byte esi + 0x30] ; VA=006F4A62
c3_at 0x3a46, 5, mov ecx, strict dword 0x6fa478 ; VA=006F4A65
c3_at 0x3a4b, 5, mov edx, strict dword 0x6f7648 ; VA=006F4A6A
c3_at 0x3a50, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A6F
c3_at 0x3a52, 2, mov esi, dword [eax] ; VA=006F4A71
c3_at 0x3a54, 3, call dword [byte esi + 0x30] ; VA=006F4A73
c3_at 0x3a57, 5, mov ecx, strict dword 0x6fa4e0 ; VA=006F4A76
c3_at 0x3a5c, 5, mov edx, strict dword 0x6f76ac ; VA=006F4A7B
c3_at 0x3a61, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A80
c3_at 0x3a63, 2, mov esi, dword [eax] ; VA=006F4A82
c3_at 0x3a65, 3, call dword [byte esi + 0x30] ; VA=006F4A84
c3_at 0x3a68, 5, mov ecx, strict dword 0x6fa51c ; VA=006F4A87
c3_at 0x3a6d, 5, mov edx, strict dword 0x6f770c ; VA=006F4A8C
c3_at 0x3a72, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4A91
c3_at 0x3a74, 2, mov esi, dword [eax] ; VA=006F4A93
c3_at 0x3a76, 3, call dword [byte esi + 0x30] ; VA=006F4A95
c3_at 0x3a79, 5, mov ecx, strict dword 0x6fa598 ; VA=006F4A98
c3_at 0x3a7e, 5, mov edx, strict dword 0x6f7768 ; VA=006F4A9D
c3_at 0x3a83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AA2
c3_at 0x3a85, 2, mov esi, dword [eax] ; VA=006F4AA4
c3_at 0x3a87, 3, call dword [byte esi + 0x30] ; VA=006F4AA6
c3_at 0x3a8a, 5, mov ecx, strict dword 0x6fa614 ; VA=006F4AA9
c3_at 0x3a8f, 5, mov edx, strict dword 0x6f77c8 ; VA=006F4AAE
c3_at 0x3a94, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AB3
c3_at 0x3a96, 2, mov esi, dword [eax] ; VA=006F4AB5
c3_at 0x3a98, 3, call dword [byte esi + 0x30] ; VA=006F4AB7
c3_at 0x3a9b, 5, mov ecx, strict dword 0x6fa694 ; VA=006F4ABA
c3_at 0x3aa0, 5, mov edx, strict dword 0x6f783c ; VA=006F4ABF
c3_at 0x3aa5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AC4
c3_at 0x3aa7, 2, mov esi, dword [eax] ; VA=006F4AC6
c3_at 0x3aa9, 3, call dword [byte esi + 0x30] ; VA=006F4AC8
c3_at 0x3aac, 5, mov ecx, strict dword 0x6fa714 ; VA=006F4ACB
c3_at 0x3ab1, 5, mov edx, strict dword 0x6f78b0 ; VA=006F4AD0
c3_at 0x3ab6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AD5
c3_at 0x3ab8, 2, mov esi, dword [eax] ; VA=006F4AD7
c3_at 0x3aba, 3, call dword [byte esi + 0x30] ; VA=006F4AD9
c3_at 0x3abd, 5, mov ecx, strict dword 0x6fa748 ; VA=006F4ADC
c3_at 0x3ac2, 5, mov edx, strict dword 0x6f78ec ; VA=006F4AE1
c3_at 0x3ac7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AE6
c3_at 0x3ac9, 2, mov esi, dword [eax] ; VA=006F4AE8
c3_at 0x3acb, 3, call dword [byte esi + 0x30] ; VA=006F4AEA
c3_at 0x3ace, 5, mov ecx, strict dword 0x6fa770 ; VA=006F4AED
c3_at 0x3ad3, 5, mov edx, strict dword 0x6f7938 ; VA=006F4AF2
c3_at 0x3ad8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4AF7
c3_at 0x3ada, 2, mov esi, dword [eax] ; VA=006F4AF9
c3_at 0x3adc, 3, call dword [byte esi + 0x30] ; VA=006F4AFB
c3_at 0x3adf, 5, mov ecx, strict dword 0x6fa788 ; VA=006F4AFE
c3_at 0x3ae4, 5, mov edx, strict dword 0x6f7974 ; VA=006F4B03
c3_at 0x3ae9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B08
c3_at 0x3aeb, 2, mov esi, dword [eax] ; VA=006F4B0A
c3_at 0x3aed, 3, call dword [byte esi + 0x30] ; VA=006F4B0C
c3_at 0x3af0, 5, mov ecx, strict dword 0x6fa7ac ; VA=006F4B0F
c3_at 0x3af5, 5, mov edx, strict dword 0x6f79c4 ; VA=006F4B14
c3_at 0x3afa, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B19
c3_at 0x3afc, 2, mov esi, dword [eax] ; VA=006F4B1B
c3_at 0x3afe, 3, call dword [byte esi + 0x30] ; VA=006F4B1D
c3_at 0x3b01, 5, mov ecx, strict dword 0x6fa800 ; VA=006F4B20
c3_at 0x3b06, 5, mov edx, strict dword 0x6f7a30 ; VA=006F4B25
c3_at 0x3b0b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B2A
c3_at 0x3b0d, 2, mov esi, dword [eax] ; VA=006F4B2C
c3_at 0x3b0f, 3, call dword [byte esi + 0x30] ; VA=006F4B2E
c3_at 0x3b12, 5, mov ecx, strict dword 0x6fa834 ; VA=006F4B31
c3_at 0x3b17, 5, mov edx, strict dword 0x6f7a8c ; VA=006F4B36
c3_at 0x3b1c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B3B
c3_at 0x3b1e, 2, mov esi, dword [eax] ; VA=006F4B3D
c3_at 0x3b20, 3, call dword [byte esi + 0x30] ; VA=006F4B3F
c3_at 0x3b23, 5, mov ecx, strict dword 0x6fa868 ; VA=006F4B42
c3_at 0x3b28, 5, mov edx, strict dword 0x6f7ae8 ; VA=006F4B47
c3_at 0x3b2d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B4C
c3_at 0x3b2f, 2, mov esi, dword [eax] ; VA=006F4B4E
c3_at 0x3b31, 3, call dword [byte esi + 0x30] ; VA=006F4B50
c3_at 0x3b34, 5, mov ecx, strict dword 0x6fa8b4 ; VA=006F4B53
c3_at 0x3b39, 5, mov edx, strict dword 0x6f7b40 ; VA=006F4B58
c3_at 0x3b3e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B5D
c3_at 0x3b40, 2, mov esi, dword [eax] ; VA=006F4B5F
c3_at 0x3b42, 3, call dword [byte esi + 0x30] ; VA=006F4B61
c3_at 0x3b45, 5, mov ecx, strict dword 0x6fa900 ; VA=006F4B64
c3_at 0x3b4a, 5, mov edx, strict dword 0x6f7bb8 ; VA=006F4B69
c3_at 0x3b4f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B6E
c3_at 0x3b51, 2, mov esi, dword [eax] ; VA=006F4B70
c3_at 0x3b53, 3, call dword [byte esi + 0x30] ; VA=006F4B72
c3_at 0x3b56, 5, mov ecx, strict dword 0x6fa950 ; VA=006F4B75
c3_at 0x3b5b, 5, mov edx, strict dword 0x6f7c30 ; VA=006F4B7A
c3_at 0x3b60, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B7F
c3_at 0x3b62, 2, mov esi, dword [eax] ; VA=006F4B81
c3_at 0x3b64, 3, call dword [byte esi + 0x30] ; VA=006F4B83
c3_at 0x3b67, 5, mov ecx, strict dword 0x6fa99c ; VA=006F4B86
c3_at 0x3b6c, 5, mov edx, strict dword 0x6f7c88 ; VA=006F4B8B
c3_at 0x3b71, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4B90
c3_at 0x3b73, 2, mov esi, dword [eax] ; VA=006F4B92
c3_at 0x3b75, 3, call dword [byte esi + 0x30] ; VA=006F4B94
c3_at 0x3b78, 5, mov ecx, strict dword 0x6fa9d4 ; VA=006F4B97
c3_at 0x3b7d, 5, mov edx, strict dword 0x6f7cec ; VA=006F4B9C
c3_at 0x3b82, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BA1
c3_at 0x3b84, 2, mov esi, dword [eax] ; VA=006F4BA3
c3_at 0x3b86, 3, call dword [byte esi + 0x30] ; VA=006F4BA5
c3_at 0x3b89, 5, mov ecx, strict dword 0x6fa9ec ; VA=006F4BA8
c3_at 0x3b8e, 5, mov edx, strict dword 0x6f7d20 ; VA=006F4BAD
c3_at 0x3b93, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BB2
c3_at 0x3b95, 2, mov esi, dword [eax] ; VA=006F4BB4
c3_at 0x3b97, 3, call dword [byte esi + 0x30] ; VA=006F4BB6
c3_at 0x3b9a, 5, mov ecx, strict dword 0x6faa04 ; VA=006F4BB9
c3_at 0x3b9f, 5, mov edx, strict dword 0x6f7d54 ; VA=006F4BBE
c3_at 0x3ba4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BC3
c3_at 0x3ba6, 2, mov esi, dword [eax] ; VA=006F4BC5
c3_at 0x3ba8, 3, call dword [byte esi + 0x30] ; VA=006F4BC7
c3_at 0x3bab, 5, mov ecx, strict dword 0x6faa1c ; VA=006F4BCA
c3_at 0x3bb0, 5, mov edx, strict dword 0x6f7d84 ; VA=006F4BCF
c3_at 0x3bb5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BD4
c3_at 0x3bb7, 2, mov esi, dword [eax] ; VA=006F4BD6
c3_at 0x3bb9, 3, call dword [byte esi + 0x30] ; VA=006F4BD8
c3_at 0x3bbc, 5, mov ecx, strict dword 0x6faa34 ; VA=006F4BDB
c3_at 0x3bc1, 5, mov edx, strict dword 0x6f7db4 ; VA=006F4BE0
c3_at 0x3bc6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BE5
c3_at 0x3bc8, 2, mov esi, dword [eax] ; VA=006F4BE7
c3_at 0x3bca, 3, call dword [byte esi + 0x30] ; VA=006F4BE9
c3_at 0x3bcd, 5, mov ecx, strict dword 0x6faa68 ; VA=006F4BEC
c3_at 0x3bd2, 5, mov edx, strict dword 0x6f7df0 ; VA=006F4BF1
c3_at 0x3bd7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4BF6
c3_at 0x3bd9, 2, mov esi, dword [eax] ; VA=006F4BF8
c3_at 0x3bdb, 3, call dword [byte esi + 0x30] ; VA=006F4BFA
c3_at 0x3bde, 5, mov ecx, strict dword 0x6faa9c ; VA=006F4BFD
c3_at 0x3be3, 5, mov edx, strict dword 0x6f7e30 ; VA=006F4C02
c3_at 0x3be8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C07
c3_at 0x3bea, 2, mov esi, dword [eax] ; VA=006F4C09
c3_at 0x3bec, 3, call dword [byte esi + 0x30] ; VA=006F4C0B
c3_at 0x3bef, 5, mov ecx, strict dword 0x6faac0 ; VA=006F4C0E
c3_at 0x3bf4, 5, mov edx, strict dword 0x6f7e74 ; VA=006F4C13
c3_at 0x3bf9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C18
c3_at 0x3bfb, 2, mov esi, dword [eax] ; VA=006F4C1A
c3_at 0x3bfd, 3, call dword [byte esi + 0x30] ; VA=006F4C1C
c3_at 0x3c00, 5, mov ecx, strict dword 0x6faae4 ; VA=006F4C1F
c3_at 0x3c05, 5, mov edx, strict dword 0x6f7eb8 ; VA=006F4C24
c3_at 0x3c0a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C29
c3_at 0x3c0c, 2, mov esi, dword [eax] ; VA=006F4C2B
c3_at 0x3c0e, 3, call dword [byte esi + 0x30] ; VA=006F4C2D
c3_at 0x3c11, 5, mov ecx, strict dword 0x6fab08 ; VA=006F4C30
c3_at 0x3c16, 5, mov edx, strict dword 0x6f7f08 ; VA=006F4C35
c3_at 0x3c1b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C3A
c3_at 0x3c1d, 2, mov esi, dword [eax] ; VA=006F4C3C
c3_at 0x3c1f, 3, call dword [byte esi + 0x30] ; VA=006F4C3E
c3_at 0x3c22, 5, mov ecx, strict dword 0x6fab20 ; VA=006F4C41
c3_at 0x3c27, 5, mov edx, strict dword 0x6f7f48 ; VA=006F4C46
c3_at 0x3c2c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C4B
c3_at 0x3c2e, 2, mov esi, dword [eax] ; VA=006F4C4D
c3_at 0x3c30, 3, call dword [byte esi + 0x30] ; VA=006F4C4F
c3_at 0x3c33, 5, mov ecx, strict dword 0x6fab38 ; VA=006F4C52
c3_at 0x3c38, 5, mov edx, strict dword 0x6f7f78 ; VA=006F4C57
c3_at 0x3c3d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C5C
c3_at 0x3c3f, 2, mov esi, dword [eax] ; VA=006F4C5E
c3_at 0x3c41, 3, call dword [byte esi + 0x30] ; VA=006F4C60
c3_at 0x3c44, 5, mov ecx, strict dword 0x6fab84 ; VA=006F4C63
c3_at 0x3c49, 5, mov edx, strict dword 0x6f8018 ; VA=006F4C68
c3_at 0x3c4e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C6D
c3_at 0x3c50, 2, mov esi, dword [eax] ; VA=006F4C6F
c3_at 0x3c52, 3, call dword [byte esi + 0x30] ; VA=006F4C71
c3_at 0x3c55, 5, mov ecx, strict dword 0x6faba4 ; VA=006F4C74
c3_at 0x3c5a, 5, mov edx, strict dword 0x6f8050 ; VA=006F4C79
c3_at 0x3c5f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C7E
c3_at 0x3c61, 2, mov esi, dword [eax] ; VA=006F4C80
c3_at 0x3c63, 3, call dword [byte esi + 0x30] ; VA=006F4C82
c3_at 0x3c66, 5, mov ecx, strict dword 0x6fabc4 ; VA=006F4C85
c3_at 0x3c6b, 5, mov edx, strict dword 0x6f8088 ; VA=006F4C8A
c3_at 0x3c70, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4C8F
c3_at 0x3c72, 2, mov esi, dword [eax] ; VA=006F4C91
c3_at 0x3c74, 3, call dword [byte esi + 0x30] ; VA=006F4C93
c3_at 0x3c77, 5, mov ecx, strict dword 0x6fabe4 ; VA=006F4C96
c3_at 0x3c7c, 5, mov edx, strict dword 0x6f80d0 ; VA=006F4C9B
c3_at 0x3c81, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CA0
c3_at 0x3c83, 2, mov esi, dword [eax] ; VA=006F4CA2
c3_at 0x3c85, 3, call dword [byte esi + 0x30] ; VA=006F4CA4
c3_at 0x3c88, 5, mov ecx, strict dword 0x6fac24 ; VA=006F4CA7
c3_at 0x3c8d, 5, mov edx, strict dword 0x6f8134 ; VA=006F4CAC
c3_at 0x3c92, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CB1
c3_at 0x3c94, 2, mov esi, dword [eax] ; VA=006F4CB3
c3_at 0x3c96, 3, call dword [byte esi + 0x30] ; VA=006F4CB5
c3_at 0x3c99, 5, mov ecx, strict dword 0x6fac48 ; VA=006F4CB8
c3_at 0x3c9e, 5, mov edx, strict dword 0x6f8188 ; VA=006F4CBD
c3_at 0x3ca3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CC2
c3_at 0x3ca5, 2, mov esi, dword [eax] ; VA=006F4CC4
c3_at 0x3ca7, 3, call dword [byte esi + 0x30] ; VA=006F4CC6
c3_at 0x3caa, 5, mov ecx, strict dword 0x6fac78 ; VA=006F4CC9
c3_at 0x3caf, 5, mov edx, strict dword 0x6f81f8 ; VA=006F4CCE
c3_at 0x3cb4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CD3
c3_at 0x3cb6, 2, mov esi, dword [eax] ; VA=006F4CD5
c3_at 0x3cb8, 3, call dword [byte esi + 0x30] ; VA=006F4CD7
c3_at 0x3cbb, 5, mov ecx, strict dword 0x6facbc ; VA=006F4CDA
c3_at 0x3cc0, 5, mov edx, strict dword 0x6f8270 ; VA=006F4CDF
c3_at 0x3cc5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CE4
c3_at 0x3cc7, 2, mov esi, dword [eax] ; VA=006F4CE6
c3_at 0x3cc9, 3, call dword [byte esi + 0x30] ; VA=006F4CE8
c3_at 0x3ccc, 5, mov ecx, strict dword 0x6face0 ; VA=006F4CEB
c3_at 0x3cd1, 5, mov edx, strict dword 0x6f82b4 ; VA=006F4CF0
c3_at 0x3cd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4CF5
c3_at 0x3cd8, 2, mov esi, dword [eax] ; VA=006F4CF7
c3_at 0x3cda, 3, call dword [byte esi + 0x30] ; VA=006F4CF9
c3_at 0x3cdd, 5, mov ecx, strict dword 0x6fad28 ; VA=006F4CFC
c3_at 0x3ce2, 5, mov edx, strict dword 0x6f82f4 ; VA=006F4D01
c3_at 0x3ce7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D06
c3_at 0x3ce9, 2, mov esi, dword [eax] ; VA=006F4D08
c3_at 0x3ceb, 3, call dword [byte esi + 0x30] ; VA=006F4D0A
c3_at 0x3cee, 5, mov ecx, strict dword 0x6fad64 ; VA=006F4D0D
c3_at 0x3cf3, 5, mov edx, strict dword 0x6f833c ; VA=006F4D12
c3_at 0x3cf8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D17
c3_at 0x3cfa, 2, mov esi, dword [eax] ; VA=006F4D19
c3_at 0x3cfc, 3, call dword [byte esi + 0x30] ; VA=006F4D1B
c3_at 0x3cff, 5, mov ecx, strict dword 0x6fad7c ; VA=006F4D1E
c3_at 0x3d04, 5, mov edx, strict dword 0x6f837c ; VA=006F4D23
c3_at 0x3d09, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D28
c3_at 0x3d0b, 2, mov esi, dword [eax] ; VA=006F4D2A
c3_at 0x3d0d, 3, call dword [byte esi + 0x30] ; VA=006F4D2C
c3_at 0x3d10, 5, mov ecx, strict dword 0x6fada8 ; VA=006F4D2F
c3_at 0x3d15, 5, mov edx, strict dword 0x6f83e4 ; VA=006F4D34
c3_at 0x3d1a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D39
c3_at 0x3d1c, 2, mov esi, dword [eax] ; VA=006F4D3B
c3_at 0x3d1e, 3, call dword [byte esi + 0x30] ; VA=006F4D3D
c3_at 0x3d21, 5, mov ecx, strict dword 0x6fadec ; VA=006F4D40
c3_at 0x3d26, 5, mov edx, strict dword 0x6f8450 ; VA=006F4D45
c3_at 0x3d2b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D4A
c3_at 0x3d2d, 2, mov esi, dword [eax] ; VA=006F4D4C
c3_at 0x3d2f, 3, call dword [byte esi + 0x30] ; VA=006F4D4E
c3_at 0x3d32, 5, mov ecx, strict dword 0x6fae30 ; VA=006F4D51
c3_at 0x3d37, 5, mov edx, strict dword 0x6f84c8 ; VA=006F4D56
c3_at 0x3d3c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D5B
c3_at 0x3d3e, 2, mov esi, dword [eax] ; VA=006F4D5D
c3_at 0x3d40, 3, call dword [byte esi + 0x30] ; VA=006F4D5F
c3_at 0x3d43, 5, mov ecx, strict dword 0x6fae54 ; VA=006F4D62
c3_at 0x3d48, 5, mov edx, strict dword 0x6f8514 ; VA=006F4D67
c3_at 0x3d4d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D6C
c3_at 0x3d4f, 2, mov esi, dword [eax] ; VA=006F4D6E
c3_at 0x3d51, 3, call dword [byte esi + 0x30] ; VA=006F4D70
c3_at 0x3d54, 5, mov ecx, strict dword 0x6fae74 ; VA=006F4D73
c3_at 0x3d59, 5, mov edx, strict dword 0x6f8548 ; VA=006F4D78
c3_at 0x3d5e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D7D
c3_at 0x3d60, 2, mov esi, dword [eax] ; VA=006F4D7F
c3_at 0x3d62, 3, call dword [byte esi + 0x30] ; VA=006F4D81
c3_at 0x3d65, 5, mov ecx, strict dword 0x6fae94 ; VA=006F4D84
c3_at 0x3d6a, 5, mov edx, strict dword 0x6f8580 ; VA=006F4D89
c3_at 0x3d6f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D8E
c3_at 0x3d71, 2, mov esi, dword [eax] ; VA=006F4D90
c3_at 0x3d73, 3, call dword [byte esi + 0x30] ; VA=006F4D92
c3_at 0x3d76, 5, mov ecx, strict dword 0x6faeb4 ; VA=006F4D95
c3_at 0x3d7b, 5, mov edx, strict dword 0x6f85b4 ; VA=006F4D9A
c3_at 0x3d80, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4D9F
c3_at 0x3d82, 2, mov esi, dword [eax] ; VA=006F4DA1
c3_at 0x3d84, 3, call dword [byte esi + 0x30] ; VA=006F4DA3
c3_at 0x3d87, 5, mov ecx, strict dword 0x6faf48 ; VA=006F4DA6
c3_at 0x3d8c, 5, mov edx, strict dword 0x6f8608 ; VA=006F4DAB
c3_at 0x3d91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4DB0
c3_at 0x3d93, 2, mov esi, dword [eax] ; VA=006F4DB2
c3_at 0x3d95, 3, call dword [byte esi + 0x30] ; VA=006F4DB4
c3_at 0x3d98, 5, mov ecx, strict dword 0x6faf78 ; VA=006F4DB7
c3_at 0x3d9d, 5, mov edx, strict dword 0x6f863c ; VA=006F4DBC
c3_at 0x3da2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4DC1
c3_at 0x3da4, 2, mov esi, dword [eax] ; VA=006F4DC3
c3_at 0x3da6, 3, call dword [byte esi + 0x30] ; VA=006F4DC5
c3_at 0x3da9, 5, mov ecx, strict dword 0x6fb008 ; VA=006F4DC8
c3_at 0x3dae, 5, mov edx, strict dword 0x6f86f0 ; VA=006F4DCD
c3_at 0x3db3, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4DD2
c3_at 0x3db5, 2, mov esi, dword [eax] ; VA=006F4DD4
c3_at 0x3db7, 3, call dword [byte esi + 0x30] ; VA=006F4DD6
c3_at 0x3dba, 5, mov ecx, strict dword 0x6fb040 ; VA=006F4DD9
c3_at 0x3dbf, 5, mov edx, strict dword 0x6f873c ; VA=006F4DDE
c3_at 0x3dc4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4DE3
c3_at 0x3dc6, 2, mov esi, dword [eax] ; VA=006F4DE5
c3_at 0x3dc8, 3, call dword [byte esi + 0x30] ; VA=006F4DE7
c3_at 0x3dcb, 5, mov ecx, strict dword 0x6fb060 ; VA=006F4DEA
c3_at 0x3dd0, 5, mov edx, strict dword 0x6f8774 ; VA=006F4DEF
c3_at 0x3dd5, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4DF4
c3_at 0x3dd7, 2, mov esi, dword [eax] ; VA=006F4DF6
c3_at 0x3dd9, 3, call dword [byte esi + 0x30] ; VA=006F4DF8
c3_at 0x3ddc, 5, mov ecx, strict dword 0x6fb080 ; VA=006F4DFB
c3_at 0x3de1, 5, mov edx, strict dword 0x6f87b8 ; VA=006F4E00
c3_at 0x3de6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E05
c3_at 0x3de8, 2, mov esi, dword [eax] ; VA=006F4E07
c3_at 0x3dea, 3, call dword [byte esi + 0x30] ; VA=006F4E09
c3_at 0x3ded, 5, mov ecx, strict dword 0x6fb098 ; VA=006F4E0C
c3_at 0x3df2, 5, mov edx, strict dword 0x6f87f0 ; VA=006F4E11
c3_at 0x3df7, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E16
c3_at 0x3df9, 2, mov esi, dword [eax] ; VA=006F4E18
c3_at 0x3dfb, 3, call dword [byte esi + 0x30] ; VA=006F4E1A
c3_at 0x3dfe, 5, mov ecx, strict dword 0x6fb0b0 ; VA=006F4E1D
c3_at 0x3e03, 5, mov edx, strict dword 0x6f882c ; VA=006F4E22
c3_at 0x3e08, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E27
c3_at 0x3e0a, 2, mov esi, dword [eax] ; VA=006F4E29
c3_at 0x3e0c, 3, call dword [byte esi + 0x30] ; VA=006F4E2B
c3_at 0x3e0f, 5, mov ecx, strict dword 0x6fb0dc ; VA=006F4E2E
c3_at 0x3e14, 5, mov edx, strict dword 0x6f8860 ; VA=006F4E33
c3_at 0x3e19, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E38
c3_at 0x3e1b, 2, mov esi, dword [eax] ; VA=006F4E3A
c3_at 0x3e1d, 3, call dword [byte esi + 0x30] ; VA=006F4E3C
c3_at 0x3e20, 5, mov ecx, strict dword 0x6fb108 ; VA=006F4E3F
c3_at 0x3e25, 5, mov edx, strict dword 0x6f8894 ; VA=006F4E44
c3_at 0x3e2a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E49
c3_at 0x3e2c, 2, mov esi, dword [eax] ; VA=006F4E4B
c3_at 0x3e2e, 3, call dword [byte esi + 0x30] ; VA=006F4E4D
c3_at 0x3e31, 5, mov ecx, strict dword 0x6fb120 ; VA=006F4E50
c3_at 0x3e36, 5, mov edx, strict dword 0x6f88c8 ; VA=006F4E55
c3_at 0x3e3b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E5A
c3_at 0x3e3d, 2, mov esi, dword [eax] ; VA=006F4E5C
c3_at 0x3e3f, 3, call dword [byte esi + 0x30] ; VA=006F4E5E
c3_at 0x3e42, 5, mov ecx, strict dword 0x6fb138 ; VA=006F4E61
c3_at 0x3e47, 5, mov edx, strict dword 0x6f8900 ; VA=006F4E66
c3_at 0x3e4c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E6B
c3_at 0x3e4e, 2, mov esi, dword [eax] ; VA=006F4E6D
c3_at 0x3e50, 3, call dword [byte esi + 0x30] ; VA=006F4E6F
c3_at 0x3e53, 5, mov ecx, strict dword 0x6fb198 ; VA=006F4E72
c3_at 0x3e58, 5, mov edx, strict dword 0x6f8938 ; VA=006F4E77
c3_at 0x3e5d, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F4E7C
c3_at 0x3e5f, 2, mov ebx, dword [eax] ; VA=006F4E7E
c3_at 0x3e61, 3, call dword [byte ebx + 0x30] ; VA=006F4E80
c3_at 0x3e64, 2, mov al, strict byte 1 ; VA=006F4E83
c3_at 0x3e66, 1, pop esi ; VA=006F4E85
c3_at 0x3e67, 1, pop ebx ; VA=006F4E86
c3_at 0x3e68, 1, ret ; VA=006F4E87
; Script API declaration C3ScriptAdditional.Register_006F42E0[0], VA 006F4E88..006F4EC1
    dd -1, 48
    db ` function SteamAPPLoad(libname: string): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamAPPUnload (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamAPPUnload (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[1], VA 006F4EC4..006F4EE5
    dd -1, 24
    db `procedure SteamAPPUnload`
    db 0
    dw C3AlignZero27 ; zero alignment before function IsSteamAPPLoaded: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function IsSteamAPPLoaded: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[2], VA 006F4EE8..006F4F14
    dd -1, 35
    db ` function IsSteamAPPLoaded: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[3], VA 006F4F14..006F4F3C
    dd -1, 31
    db ` function SteamAPPInit: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[4], VA 006F4F3C..006F4FA5
    dd -1, 96
    db ` function SteamAPPTriggerAchievements(const list: string; const delimiter, quote: char): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[5], VA 006F4FA8..006F500F
    dd -1, 94
    db ` function SteamAPPClearAchievements(const list: string; const delimiter, quote: char): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapInit(libname: string): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[6], VA 006F5010..006F504A
    dd -1, 49
    db ` function SteamwrapInit(libname: string): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapInitSafe(libname: string; var error: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[7], VA 006F504C..006F509E
    dd -1, 73
    db ` function SteamwrapInitSafe(libname: string; var error: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapFree (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[8], VA 006F50A0..006F50C0
    dd -1, 23
    db `procedure SteamwrapFree`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[9], VA 006F50C0..006F50ED
    dd -1, 36
    db ` function SteamwrapIsLoaded: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsSteamRunning: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsSteamRunning: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[10], VA 006F50F0..006F5123
    dd -1, 42
    db ` function SteamwrapIsSteamRunning: boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapInitCallbacksManager: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[11], VA 006F5124..006F515D
    dd -1, 48
    db ` function SteamwrapInitCallbacksManager: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[12], VA 006F5160..006F51AD
    dd -1, 68
    db ` function SteamwrapRestartAppIfNecessary(ownappid: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[13], VA 006F51B0..006F5229
    dd -1, 112
    db `procedure SteamwrapWriteMiniDump(structuredexceptioncode: integer; var exceptioninfo: pointer; buildid: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapSetMiniDumpComment(const msg: string) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapSetMiniDumpComment(const msg: string) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[14], VA 006F522C..006F526D
    dd -1, 56
    db `procedure SteamwrapSetMiniDumpComment(const msg: string)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapWarningMessageHookToLog(val: boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapWarningMessageHookToLog(val: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[15], VA 006F5270..006F52B1
    dd -1, 56
    db `procedure SteamwrapWarningMessageHookToLog(val: boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapSubscribeCallbacks(enabled: boolean) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapSubscribeCallbacks(enabled: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[16], VA 006F52B4..006F52F4
    dd -1, 55
    db `procedure SteamwrapSubscribeCallbacks(enabled: boolean)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[17], VA 006F52F4..006F5321
    dd -1, 36
    db `procedure SteamwrapProgressCallbacks`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[18], VA 006F5324..006F5373
    dd -1, 70
    db `procedure SteamwrapSetupCallbacks(index: integer; const addr: pointer)`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapSetCallbacksAddr(index, addr: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[19], VA 006F5374..006F53B6
    dd -1, 57
    db `procedure SteamwrapSetCallbacksAddr(index, addr: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[20], VA 006F53B8..006F5411
    dd -1, 80
    db ` function SteamwrapSetCallbacksFunc(index: integer; const func: string): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetCallbacksAddr(index: integer): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetCallbacksAddr(index: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[21], VA 006F5414..006F5459
    dd -1, 60
    db ` function SteamwrapGetCallbacksAddr(index: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetCallbacksPtr(index: integer): pointer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetCallbacksPtr(index: integer): pointer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[22], VA 006F545C..006F54A0
    dd -1, 59
    db ` function SteamwrapGetCallbacksPtr(index: integer): pointer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[23], VA 006F54A0..006F54CA
    dd -1, 33
    db `procedure SteamwrapClearCallbacks`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetProgressCallbacks: string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[24], VA 006F54CC..006F5504
    dd -1, 47
    db ` function SteamwrapGetProgressCallbacks: string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[25], VA 006F5504..006F5547
    dd -1, 58
    db `procedure SteamwrapSetProgressCallbacks(const val: string)`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetSecondsSinceAppActive: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[26], VA 006F5548..006F5585
    dd -1, 52
    db ` function SteamwrapGetSecondsSinceAppActive: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetSecondsSinceComputerActive: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetSecondsSinceComputerActive: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[27], VA 006F5588..006F55CA
    dd -1, 57
    db ` function SteamwrapGetSecondsSinceComputerActive: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetConnectedUniverse: string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[28], VA 006F55CC..006F5604
    dd -1, 47
    db ` function SteamwrapGetConnectedUniverse: string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[29], VA 006F5604..006F563A
    dd -1, 45
    db ` function SteamwrapGetServerRealTime: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetIPCountry: string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[30], VA 006F563C..006F566C
    dd -1, 39
    db ` function SteamwrapGetIPCountry: string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[31], VA 006F566C..006F56C9
    dd -1, 84
    db ` function SteamwrapGetImageSize(image: integer; var width, height: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[32], VA 006F56CC..006F5739
    dd -1, 100
    db ` function SteamwrapGetImageRGBA(image: integer; var dest: pointer; destbuffersize: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetCurrentBatteryPower: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetCurrentBatteryPower: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[33], VA 006F573C..006F5777
    dd -1, 50
    db ` function SteamwrapGetCurrentBatteryPower: integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAppID: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[34], VA 006F5778..006F57A5
    dd -1, 36
    db ` function SteamwrapGetAppID: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[35], VA 006F57A8..006F5801
    dd -1, 80
    db `procedure SteamwrapSetOverlayNotificationPosition(notificationposition: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[36], VA 006F5804..006F586D
    dd -1, 96
    db ` function SteamwrapIsAPICallCompleted(const steamapicall: pointer; var failed: boolean): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[37], VA 006F5870..006F58C9
    dd -1, 80
    db ` function SteamwrapGetAPICallFailureReason(const steamapicall: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean (scri
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean (scri
; Script API declaration C3ScriptAdditional.Register_006F42E0[38], VA 006F58CC..006F5970
    dd -1, 155
    db ` function SteamwrapGetAPICallResult(const steamapicall: pointer; var callback: pointer; ccallback, callbackexpected: integer; var failed: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[39], VA 006F5970..006F59A4
    dd -1, 43
    db ` function SteamwrapGetIPCCallCount: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[40], VA 006F59A4..006F59E2
    dd -1, 53
    db `procedure SteamwrapSetWarningMessageHook(fn: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsOverlayEnabled: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[41], VA 006F59E4..006F5A19
    dd -1, 44
    db ` function SteamwrapIsOverlayEnabled: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapOverlayNeedsPresent: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapOverlayNeedsPresent: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[42], VA 006F5A1C..006F5A54
    dd -1, 47
    db ` function SteamwrapOverlayNeedsPresent: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[43], VA 006F5A54..006F5AED
    dd -1, 144
    db ` function SteamwrapShowGamepadTextInput(inputmode, lineinputmode: integer; description: string; charmax: integer; existingtext: string): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetEnteredGamepadTextLength: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetEnteredGamepadTextLength: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[44], VA 006F5AF0..006F5B30
    dd -1, 55
    db ` function SteamwrapGetEnteredGamepadTextLength: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[45], VA 006F5B30..006F5B8D
    dd -1, 84
    db ` function SteamwrapGetEnteredGamepadTextInput(text: string; ctext: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetSteamUILanguage: string (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetSteamUILanguage: string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[46], VA 006F5B90..006F5BC6
    dd -1, 45
    db ` function SteamwrapGetSteamUILanguage: string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsSteamRunningInVR: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[47], VA 006F5BC8..006F5BFF
    dd -1, 46
    db ` function SteamwrapIsSteamRunningInVR: boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetSteamUser: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[48], VA 006F5C00..006F5C31
    dd -1, 40
    db ` function SteamwrapGetSteamUser: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsLoggedOn: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsLoggedOn: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[49], VA 006F5C34..006F5C63
    dd -1, 38
    db ` function SteamwrapIsLoggedOn: boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[50], VA 006F5C64..006F5CCD
    dd -1, 96
    db `procedure SteamwrapGetSteamIDAcc(var accountid, accountinstance, accounttype, universe: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapGetSteamID(var steamid: pointer) (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before procedure SteamwrapGetSteamID(var steamid: pointer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[51], VA 006F5CD0..006F5D0C
    dd -1, 51
    db `procedure SteamwrapGetSteamID(var steamid: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[52], VA 006F5D0C..006F5D60
    dd -1, 75
    db ` function SteamwrapGetAccountIDFromSteamID(const steamid: pointer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[53], VA 006F5D60..006F5DBA
    dd -1, 81
    db ` function SteamwrapGetAccountInstanceFromSteamID(const steamid: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[54], VA 006F5DBC..006F5E12
    dd -1, 77
    db ` function SteamwrapGetAccountTypeFromSteamID(const steamid: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[55], VA 006F5E14..006F5E67
    dd -1, 74
    db ` function SteamwrapGetUniverseFromSteamID(const steamid: pointer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: b
; Script API declaration C3ScriptAdditional.Register_006F42E0[56], VA 006F5E68..006F5F22
    dd -1, 177
    db ` function SteamwrapInitiateGameConnection(var authblob: pointer; maxauthblob: integer; const steamidgameserver: pointer; ipserver, portserver: integer; secure: boolean): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[57], VA 006F5F24..006F5F76
    dd -1, 73
    db `procedure SteamwrapTerminateGameConnection(ipserver, portserver: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[58], VA 006F5F78..006F5FE8
    dd -1, 103
    db `procedure SteamwrapTrackAppUsageEvent(const gameid: pointer; appusageevent: integer; extrainfo: string)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[59], VA 006F5FE8..006F6044
    dd -1, 83
    db ` function SteamwrapGetUserDataFolder(var buffer: string; cbuffer: integer): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[60], VA 006F6044..006F6073
    dd -1, 38
    db `procedure SteamwrapStartVoiceRecording`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapStopVoiceRecording (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[61], VA 006F6074..006F60A2
    dd -1, 37
    db `procedure SteamwrapStopVoiceRecording`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer (script-declaration-storage-20
; Script API declaration C3ScriptAdditional.Register_006F42E0[62], VA 006F60A4..006F612F
    dd -1, 130
    db ` function SteamwrapGetAvailableVoice(var compressed, cuncompressed: integer; uncompressedvoicedesiredsamplerate: integer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cunco
; Script API declaration C3ScriptAdditional.Register_006F42E0[63], VA 006F6130..006F622F
    dd -1, 246
    db ` function SteamwrapGetVoice(wantcomp: boolean; var dstbuf: pointer; cdstbufsiz: integer; var bwrt: integer; wantuncomp: boolean; var uncompdstbuf: pointer; cuncompdstbufsiz: integer; var nuncompbwrt: integer; uncompvcedessmprat: integer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; 
; Script API declaration C3ScriptAdditional.Register_006F42E0[64], VA 006F6230..006F62FE
    dd -1, 197
    db ` function SteamwrapDecompressVoice(const compressed: pointer; ccompressed: integer; var destbuffer: pointer; destbuffersize: integer; var byteswritten: integer; desiredsamplerate: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetVoiceOptimalSampleRate: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[65], VA 006F6300..006F633E
    dd -1, 53
    db ` function SteamwrapGetVoiceOptimalSampleRate: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[66], VA 006F6340..006F63B8
    dd -1, 111
    db ` function SteamwrapGetAuthSessionTicket(var ticket: pointer; maxticket: integer; var cticket: integer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[67], VA 006F63B8..006F6436
    dd -1, 117
    db ` function SteamwrapBeginAuthSession(const authticket: pointer; cauthticket: integer; const steamid: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapEndAuthSession(const steamid: pointer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[68], VA 006F6438..006F647A
    dd -1, 57
    db `procedure SteamwrapEndAuthSession(const steamid: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapCancelAuthTicket(authticket: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[69], VA 006F647C..006F64BD
    dd -1, 56
    db `procedure SteamwrapCancelAuthTicket(authticket: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[70], VA 006F64C0..006F6521
    dd -1, 88
    db ` function SteamwrapUserHasLicenseForApp(const steamid: pointer; appid: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsBehindNAT: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsBehindNAT: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[71], VA 006F6524..006F6554
    dd -1, 39
    db ` function SteamwrapIsBehindNAT: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[72], VA 006F6554..006F65C1
    dd -1, 100
    db `procedure SteamwrapAdvertiseGame(steamidgameserver: pointer; ipserver: integer; portserver: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer) (script-declaration-storage-2026112
    db C3AlignZero27 ; zero alignment before procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer) (script-declaration-storage-2026112
; Script API declaration C3ScriptAdditional.Register_006F42E0[73], VA 006F65C4..006F6649
    dd -1, 124
    db `procedure SteamwrapRequestEncryptedAppTicket(var datatoinclude: pointer; cdatatoinclude: integer; var steamapicall: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[74], VA 006F664C..006F66C5
    dd -1, 112
    db ` function SteamwrapGetEncryptedAppTicket(var ticket: pointer; maxticket: integer; var cticket: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[75], VA 006F66C8..006F671E
    dd -1, 77
    db ` function SteamwrapGetGameBadgeLevel(series: integer; foil: boolean): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetPlayerSteamLevel: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[76], VA 006F6720..006F6758
    dd -1, 47
    db ` function SteamwrapGetPlayerSteamLevel: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[77], VA 006F6758..006F6790
    dd -1, 47
    db ` function SteamwrapRequestCurrentStats: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[78], VA 006F6790..006F67E2
    dd -1, 73
    db ` function SteamwrapGetStatInt32(name: string; var data: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetStatFloat(name: string; var data: float): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[79], VA 006F67E4..006F6834
    dd -1, 71
    db ` function SteamwrapGetStatFloat(name: string; var data: float): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[80], VA 006F6834..006F6882
    dd -1, 69
    db ` function SteamwrapSetStatInt32(name: string; data: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapSetStatFloat(name: string; data: float): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[81], VA 006F6884..006F68D0
    dd -1, 67
    db ` function SteamwrapSetStatFloat(name: string; data: float): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[82], VA 006F68D0..006F693C
    dd -1, 99
    db ` function SteamwrapUpdateAvgRateStat(name: string; countthissession, sessionlength: float): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[83], VA 006F693C..006F6994
    dd -1, 79
    db ` function SteamwrapGetAchievement(name: string; var achieved: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[84], VA 006F6994..006F69D5
    dd -1, 56
    db ` function SteamwrapSetAchievement(name: string): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapClearAchievement(name: string): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapClearAchievement(name: string): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[85], VA 006F69D8..006F6A1B
    dd -1, 58
    db ` function SteamwrapClearAchievement(name: string): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[86], VA 006F6A1C..006F6A9A
    dd -1, 117
    db ` function SteamwrapGetAchievementAndUnlockTime(name: string; var achieved: boolean; var unlocktime: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapStoreStats: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[87], VA 006F6A9C..006F6ACB
    dd -1, 38
    db ` function SteamwrapStoreStats: boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementIcon(name: string): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[88], VA 006F6ACC..006F6B11
    dd -1, 60
    db ` function SteamwrapGetAchievementIcon(name: string): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementDisplayAttribute(name, key: string): string (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementDisplayAttribute(name, key: string): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[89], VA 006F6B14..006F6B69
    dd -1, 76
    db ` function SteamwrapGetAchievementDisplayAttribute(name, key: string): string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[90], VA 006F6B6C..006F6BDD
    dd -1, 104
    db ` function SteamwrapIndicateAchievementProgress(name: string; curprogress, maxprogress: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetNumAchievements: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetNumAchievements: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[91], VA 006F6BE0..006F6C17
    dd -1, 46
    db ` function SteamwrapGetNumAchievements: integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementName(achievement: integer): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[92], VA 006F6C18..006F6C64
    dd -1, 67
    db ` function SteamwrapGetAchievementName(achievement: integer): string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[93], VA 006F6C64..006F6CC7
    dd -1, 90
    db `procedure SteamwrapRequestUserStats(const steamiduser: pointer; var steamapicall: pointer)`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[94], VA 006F6CC8..006F6D3A
    dd -1, 105
    db ` function SteamwrapGetUserStatInt32(const steamiduser: pointer; name: string; var data: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[95], VA 006F6D3C..006F6DAC
    dd -1, 103
    db ` function SteamwrapGetUserStatFloat(const steamiduser: pointer; name: string; var data: float): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[96], VA 006F6DAC..006F6E24
    dd -1, 111
    db ` function SteamwrapGetUserAchievement(const steamiduser: pointer; name: string; var achieved: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[97], VA 006F6E24..006F6EC2
    dd -1, 149
    db ` function SteamwrapGetUserAchievementAndUnlockTime(const steamiduser: pointer; name: string; var achieved: boolean; var unlocktime: integer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapResetAllStats(achievementstoo: boolean): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[98], VA 006F6EC4..006F6F10
    dd -1, 67
    db ` function SteamwrapResetAllStats(achievementstoo: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[99], VA 006F6F10..006F6FB8
    dd -1, 159
    db `procedure SteamwrapFindOrCreateLeaderboard(leaderboardname: string; leaderboardsortmethod: integer; leaderboarddisplaytype: integer; var steamapicall: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[100], VA 006F6FB8..006F7017
    dd -1, 86
    db `procedure SteamwrapFindLeaderboard(leaderboardname: string; var steamapicall: pointer)`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[101], VA 006F7018..006F706F
    dd -1, 78
    db ` function SteamwrapGetLeaderboardName(const steamleaderboard: pointer): string`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[102], VA 006F7070..006F70CE
    dd -1, 85
    db ` function SteamwrapGetLeaderboardEntryCount(const steamleaderboard: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[103], VA 006F70D0..006F712E
    dd -1, 85
    db ` function SteamwrapGetLeaderboardSortMethod(const steamleaderboard: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[104], VA 006F7130..006F718F
    dd -1, 86
    db ` function SteamwrapGetLeaderboardDisplayType(const steamleaderboard: pointer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)
; Script API declaration C3ScriptAdditional.Register_006F42E0[105], VA 006F7190..006F7239
    dd -1, 160
    db `procedure SteamwrapDownloadLeaderboardEntries(const steamleaderboard: pointer; leaderboarddatarequest, rangestart, rangeend: integer; var steamapicall: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer) (script-d
    db C3AlignZero27 ; zero alignment before procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer) (script-d
; Script API declaration C3ScriptAdditional.Register_006F42E0[106], VA 006F723C..006F72DB
    dd -1, 150
    db `procedure SteamwrapDownloadLeaderboardEntriesForUsers(const steamleaderboard: pointer; var users: pointer; cusers: integer; var steamapicall: pointer)`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; det
; Script API declaration C3ScriptAdditional.Register_006F42E0[107], VA 006F72DC..006F73A0
    dd -1, 187
    db ` function SteamwrapGetDownloadedLeaderboardEntry(const steamleaderboardentries: pointer; index: integer; var leaderboardentry: pointer; var details: integer; detailsmax: integer): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[108], VA 006F73A0..006F747C
    dd -1, 211
    db `procedure SteamwrapUploadLeaderboardScore(const steamleaderboard: pointer; leaderboarduploadscoremethod: integer; score: integer; var scoredetails: integer; scoredetailscount: integer; var steamapicall: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[109], VA 006F747C..006F74FC
    dd -1, 119
    db `procedure SteamwrapAttachLeaderboardUGC(const steamleaderboard: pointer; const ugc: pointer; var steamapicall: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[110], VA 006F74FC..006F754C
    dd -1, 71
    db `procedure SteamwrapGetNumberOfCurrentPlayers(var steamapicall: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[111], VA 006F754C..006F75A6
    dd -1, 81
    db `procedure SteamwrapRequestGlobalAchievementPercentages(var steamapicall: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer (script-declaration-
; Script API declaration C3ScriptAdditional.Register_006F42E0[112], VA 006F75A8..006F763D
    dd -1, 140
    db ` function SteamwrapGetMostAchievedAchievementInfo(var name: string; namebuflen: integer; var percent: float; var achieved: boolean): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[113], VA 006F7640..006F76A4
    dd -1, 91
    db ` function SteamwrapGetAchievementAchievedPercent(name: string; var percent: float): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[114], VA 006F76A4..006F7703
    dd -1, 86
    db `procedure SteamwrapRequestGlobalStats(historydays: integer; var steamapicall: pointer)`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[115], VA 006F7704..006F7760
    dd -1, 83
    db ` function SteamwrapGetGlobalStatInt64(statname: string; var data: pointer): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[116], VA 006F7760..006F77BD
    dd -1, 84
    db ` function SteamwrapGetGlobalStatDouble(statname: string; var data: pointer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[117], VA 006F77C0..006F7833
    dd -1, 106
    db ` function SteamwrapGetGlobalStatHistoryInt64(statname: string; var data: pointer; cdata: integer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[118], VA 006F7834..006F78A8
    dd -1, 107
    db ` function SteamwrapGetGlobalStatHistoryDouble(statname: string; var data: pointer; cdata: integer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[119], VA 006F78A8..006F78E1
    dd -1, 48
    db ` function SteamwrapFriendsGetPersonaName: string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapFriendsSetPersonaName(var name: string): integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapFriendsSetPersonaName(var name: string): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[120], VA 006F78E4..006F7930
    dd -1, 67
    db ` function SteamwrapFriendsSetPersonaName(var name: string): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[121], VA 006F7930..006F796B
    dd -1, 50
    db ` function SteamwrapFriendsGetPersonaState: integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapFriendsGetFriendCount(friendflags: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[122], VA 006F796C..006F79BC
    dd -1, 71
    db ` function SteamwrapFriendsGetFriendCount(friendflags: integer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[123], VA 006F79BC..006F7A28
    dd -1, 99
    db `procedure SteamwrapFriendsGetFriendByIndex(friendindex, friendflags: integer; var steamid: pointer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[124], VA 006F7A28..006F7A82
    dd -1, 81
    db ` function SteamwrapFriendsGetFriendRelationship(const friendid: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[125], VA 006F7A84..006F7ADE
    dd -1, 81
    db ` function SteamwrapFriendsGetFriendPersonaState(const friendid: pointer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[126], VA 006F7AE0..006F7B38
    dd -1, 79
    db ` function SteamwrapFriendsGetFriendPersonaName(const friendid: pointer): string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[127], VA 006F7B38..006F7BAD
    dd -1, 108
    db ` function SteamwrapFriendsGetFriendGamePlayed(const friendid: pointer; var friendgameinfo: pointer): boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[128], VA 006F7BB0..006F7C28
    dd -1, 111
    db ` function SteamwrapFriendsGetFriendPersonaNameHistory(const friendid: pointer; personanamenum: integer): string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[129], VA 006F7C28..006F7C7D
    dd -1, 76
    db ` function SteamwrapFriendsGetPlayerNickname(const playerid: pointer): string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[130], VA 006F7C80..006F7CE4
    dd -1, 91
    db ` function SteamwrapFriendsHasFriend(const friendid: pointer; friendflags: integer): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[131], VA 006F7CE4..006F7D15
    dd -1, 40
    db ` function SteamwrapIsSubscribed: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsLowViolence: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsLowViolence: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[132], VA 006F7D18..006F7D4A
    dd -1, 41
    db ` function SteamwrapIsLowViolence: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsCybercafe: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[133], VA 006F7D4C..006F7D7C
    dd -1, 39
    db ` function SteamwrapIsCybercafe: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[134], VA 006F7D7C..006F7DAC
    dd -1, 39
    db ` function SteamwrapIsVACBanned: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[135], VA 006F7DAC..006F7DE6
    dd -1, 49
    db ` function SteamwrapGetCurrentGameLanguage: string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetAvailableGameLanguages: string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[136], VA 006F7DE8..006F7E25
    dd -1, 52
    db ` function SteamwrapGetAvailableGameLanguages: string`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsSubscribedApp(appid: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsSubscribedApp(appid: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[137], VA 006F7E28..006F7E6C
    dd -1, 59
    db ` function SteamwrapIsSubscribedApp(appid: integer): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[138], VA 006F7E6C..006F7EAF
    dd -1, 58
    db ` function SteamwrapIsDlcInstalled(appid: integer): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[139], VA 006F7EB0..006F7F00
    dd -1, 71
    db ` function SteamwrapGetEarliestPurchaseUnixTime(appid: integer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[140], VA 006F7F00..006F7F40
    dd -1, 55
    db ` function SteamwrapIsSubscribedFromFreeWeekend: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[141], VA 006F7F40..006F7F70
    dd -1, 39
    db ` function SteamwrapGetDLCCount: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[142], VA 006F7F70..006F800F
    dd -1, 150
    db ` function SteamwrapGetDLCDataByIndex(idlc: integer; var appid: integer; var isavailable: boolean; var name: string; namepbuffersize: integer): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapInstallDLC(appid: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[143], VA 006F8010..006F8046
    dd -1, 45
    db `procedure SteamwrapInstallDLC(appid: integer)`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamwrapUninstallDLC(appid: integer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[144], VA 006F8048..006F8080
    dd -1, 47
    db `procedure SteamwrapUninstallDLC(appid: integer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[145], VA 006F8080..006F80C8
    dd -1, 63
    db `procedure SteamwrapRequestAppProofOfPurchaseKey(appid: integer)`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[146], VA 006F80C8..006F812B
    dd -1, 90
    db ` function SteamwrapGetCurrentBetaName(var name: string; namepbuffersize: integer): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[147], VA 006F812C..006F8180
    dd -1, 75
    db ` function SteamwrapMarkContentCorrupt(ismissingfilesonly: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[148], VA 006F8180..006F81F0
    dd -1, 103
    db ` function SteamwrapGetInstalledDepots(appid: integer; var depots: integer; maxdepots: integer): integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[149], VA 006F81F0..006F8265
    dd -1, 108
    db ` function SteamwrapGetAppInstallDir(appid: integer; var folder: string; folderpbuffersize: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapIsAppInstalled(appid: integer): boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapIsAppInstalled(appid: integer): boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[150], VA 006F8268..006F82AB
    dd -1, 58
    db ` function SteamwrapIsAppInstalled(appid: integer): boolean`
    db 0
    db C3AlignZero27 ; zero alignment before procedure SteamwrapGetAppOwner(var steamid: pointer) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[151], VA 006F82AC..006F82E9
    dd -1, 52
    db `procedure SteamwrapGetAppOwner(var steamid: pointer)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapGetLaunchQueryParam(var key: string): string (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamwrapGetLaunchQueryParam(var key: string): string (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[152], VA 006F82EC..006F8334
    dd -1, 63
    db ` function SteamwrapGetLaunchQueryParam(var key: string): string`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[153], VA 006F8334..006F8373
    dd -1, 54
    db ` function SteamwrapAppListGetNumInstalledApps: integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[154], VA 006F8374..006F83DA
    dd -1, 93
    db ` function SteamwrapAppListGetInstalledApps(var appid: integer; unmaxappids: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[155], VA 006F83DC..006F8447
    dd -1, 98
    db ` function SteamwrapAppListGetAppName(nappid: integer; var name: string; namemax: integer): integer`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[156], VA 006F8448..006F84BE
    dd -1, 109
    db ` function SteamwrapAppListGetAppInstallDir(nappid: integer; var directory: string; namemax: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamwrapAppListGetAppBuildId(nappid: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[157], VA 006F84C0..006F850A
    dd -1, 65
    db ` function SteamwrapAppListGetAppBuildId(nappid: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamIsWorkshopPrepared: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[158], VA 006F850C..006F853F
    dd -1, 42
    db ` function SteamIsWorkshopPrepared: boolean`
    db 0
    db C3AlignZero27 ; zero alignment before function SteamIsWorkshopDownloading: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[159], VA 006F8540..006F8576
    dd -1, 45
    db ` function SteamIsWorkshopDownloading: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamIsWorkshopUploading: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[160], VA 006F8578..006F85AC
    dd -1, 43
    db ` function SteamIsWorkshopUploading: boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[161], VA 006F85AC..006F8600
    dd -1, 75
    db ` function SteamPrepareWorkshop(const loading, autoupdate: boolean): boolean`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[162], VA 006F8600..006F8632
    dd -1, 41
    db ` function SteamLoadWorkshopItems: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate
; Script API declaration C3ScriptAdditional.Register_006F42E0[163], VA 006F8634..006F86E6
    dd -1, 169
    db `procedure SteamWorkshopCallback(const smhnd: integer; const onrequestugcdetails, oncreateitem, onsubmititemupdate, ongetitemupdateprogress, onworkshopautoupdate: string)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamSyncWorkshopItems(const parser: integer): integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[164], VA 006F86E8..006F8731
    dd -1, 64
    db ` function SteamSyncWorkshopItems(const parser: integer): integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopAutoupdate: boolean (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamGetWorkshopAutoupdate: boolean (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[165], VA 006F8734..006F876A
    dd -1, 45
    db ` function SteamGetWorkshopAutoupdate: boolean`
    db 0
    dw C3AlignZero27 ; zero alignment before procedure SteamSetWorkshopAutoupdate(const val: boolean) (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[166], VA 006F876C..006F87AD
    dd -1, 56
    db `procedure SteamSetWorkshopAutoupdate(const val: boolean)`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopNumsloaded: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamGetWorkshopNumsloaded: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[167], VA 006F87B0..006F87E6
    dd -1, 45
    db ` function SteamGetWorkshopNumsloaded: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopNumsubscribed: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[168], VA 006F87E8..006F8821
    dd -1, 48
    db ` function SteamGetWorkshopNumsubscribed: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopCreate: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamGetWorkshopCreate: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[169], VA 006F8824..006F8856
    dd -1, 41
    db ` function SteamGetWorkshopCreate: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopUpload: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[170], VA 006F8858..006F888A
    dd -1, 41
    db ` function SteamGetWorkshopUpload: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopHandle: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[171], VA 006F888C..006F88BE
    dd -1, 41
    db ` function SteamGetWorkshopHandle: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopUpdStatus: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[172], VA 006F88C0..006F88F5
    dd -1, 44
    db ` function SteamGetWorkshopUpdStatus: integer`
    db 0
    dw C3AlignZero27 ; zero alignment before function SteamGetWorkshopUpdBytesDone: integer (script-declaration-storage-20261121)
    db C3AlignZero27 ; zero alignment before function SteamGetWorkshopUpdBytesDone: integer (script-declaration-storage-20261121)
; Script API declaration C3ScriptAdditional.Register_006F42E0[173], VA 006F88F8..006F8930
    dd -1, 47
    db ` function SteamGetWorkshopUpdBytesDone: integer`
    db 0
; Script API declaration C3ScriptAdditional.Register_006F42E0[174], VA 006F8930..006F8969
    dd -1, 48
    db ` function SteamGetWorkshopUpdBytesTotal: integer`
    db 0
    db 0x00, 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006F42E0 before sub_006F896C
c3_at 0x794d, 1, push ebp ; VA=006F896C
c3_at 0x794e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F896D
c3_at 0x7950, 1, push ebx ; VA=006F896F
c3_at 0x7951, 3, mov eax, dword [byte ebp + 8] ; VA=006F8970
c3_at 0x7954, 5, call near 0x4058b0 ; VA=006F8973
c3_at 0x7959, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8978
c3_at 0x795b, 1, push ebp ; VA=006F897A
c3_at 0x795c, 5, push strict dword 0x6f89ab ; VA=006F897B
c3_at 0x7961, 3, push dword fs:[eax] ; VA=006F8980
c3_at 0x7964, 3, mov dword fs:[eax], esp ; VA=006F8983
c3_at 0x7967, 3, mov eax, dword [byte ebp + 8] ; VA=006F8986
c3_at 0x796a, 5, call near 0x4058c0 ; VA=006F8989
c3_at 0x796f, 5, call near 0x6ecca0 ; VA=006F898E
c3_at 0x7974, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F8993
c3_at 0x7976, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8995
c3_at 0x7978, 1, pop edx ; VA=006F8997
c3_at 0x7979, 1, pop ecx ; VA=006F8998
c3_at 0x797a, 1, pop ecx ; VA=006F8999
c3_at 0x797b, 3, mov dword fs:[eax], edx ; VA=006F899A
c3_at 0x797e, 5, push strict dword 0x6f89b2 ; VA=006F899D
c3_at 0x7983, 3, lea eax, [byte ebp + 8] ; VA=006F89A2
c3_at 0x7986, 5, call near 0x405400 ; VA=006F89A5
c3_at 0x798b, 1, ret ; VA=006F89AA
opaque 0x798c, 0x2f7dab, 0x11
c3_at 0x799d, 5, call near 0x6ece00 ; VA=006F89BC
c3_at 0x79a2, 1, ret ; VA=006F89C1
    D7_linker_align 2
c3_at 0x79a5, 5, call near 0x6ece58 ; VA=006F89C4
c3_at 0x79aa, 1, ret ; VA=006F89C9
    D7_linker_align 2
c3_at 0x79ad, 5, call near 0x6ece64 ; VA=006F89CC
c3_at 0x79b2, 1, ret ; VA=006F89D1
    D7_linker_align 2
c3_at 0x79b5, 1, push ebp ; VA=006F89D4
c3_at 0x79b6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F89D5
c3_at 0x79b8, 3, mov cl, byte [byte ebp + 0x10] ; VA=006F89D7
c3_at 0x79bb, 3, mov dl, byte [byte ebp + 0xc] ; VA=006F89DA
c3_at 0x79be, 3, mov eax, dword [byte ebp + 8] ; VA=006F89DD
c3_at 0x79c1, 5, call near 0x6eceb8 ; VA=006F89E0
c3_at 0x79c6, 1, pop ebp ; VA=006F89E5
c3_at 0x79c7, 3, ret 0xc ; VA=006F89E6
    D7_linker_align 3
c3_at 0x79cd, 1, push ebp ; VA=006F89EC
c3_at 0x79ce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F89ED
c3_at 0x79d0, 3, mov cl, byte [byte ebp + 0x10] ; VA=006F89EF
c3_at 0x79d3, 3, mov dl, byte [byte ebp + 0xc] ; VA=006F89F2
c3_at 0x79d6, 3, mov eax, dword [byte ebp + 8] ; VA=006F89F5
c3_at 0x79d9, 5, call near 0x6ecff8 ; VA=006F89F8
c3_at 0x79de, 1, pop ebp ; VA=006F89FD
c3_at 0x79df, 3, ret 0xc ; VA=006F89FE
opaque 0x79e2, 0x2f7e01, 0x3
c3_at 0x79e5, 1, push ebp ; VA=006F8A04
c3_at 0x79e6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8A05
c3_at 0x79e8, 1, push ebx ; VA=006F8A07
c3_at 0x79e9, 3, mov eax, dword [byte ebp + 8] ; VA=006F8A08
c3_at 0x79ec, 5, call near 0x4058b0 ; VA=006F8A0B
c3_at 0x79f1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8A10
c3_at 0x79f3, 1, push ebp ; VA=006F8A12
c3_at 0x79f4, 5, push strict dword 0x6f8a84 ; VA=006F8A13
c3_at 0x79f9, 3, push dword fs:[eax] ; VA=006F8A18
c3_at 0x79fc, 3, mov dword fs:[eax], esp ; VA=006F8A1B
c3_at 0x79ff, 7, mov byte [dword 0x8fa4f4], strict byte 0 ; VA=006F8A1E
c3_at 0x7a06, 5, call near 0x703c60 ; VA=006F8A25
c3_at 0x7a0b, 5, call near 0x6f415c ; VA=006F8A2A
c3_at 0x7a10, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8A2F
c3_at 0x7a12, 2, jne short 0x6f8a3f ; VA=006F8A31
c3_at 0x7a14, 3, mov eax, dword [byte ebp + 8] ; VA=006F8A33
c3_at 0x7a17, 5, call near 0x6ed1f0 ; VA=006F8A36
c3_at 0x7a1c, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8A3B
c3_at 0x7a1e, 2, je short 0x6f8a56 ; VA=006F8A3D
c3_at 0x7a20, 5, mov eax, dword [dword 0x8fc698] ; VA=006F8A3F
c3_at 0x7a25, 3, cmp dword [eax], strict byte 0 ; VA=006F8A44
c3_at 0x7a28, 2, je short 0x6f8a56 ; VA=006F8A47
c3_at 0x7a2a, 5, mov eax, dword [dword 0x8fc698] ; VA=006F8A49
c3_at 0x7a2f, 2, mov eax, dword [eax] ; VA=006F8A4E
c3_at 0x7a31, 2, call eax ; VA=006F8A50
c3_at 0x7a33, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8A52
c3_at 0x7a35, 2, jne short 0x6f8a5a ; VA=006F8A54
c3_at 0x7a37, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F8A56
c3_at 0x7a39, 2, jmp short 0x6f8a5c ; VA=006F8A58
c3_at 0x7a3b, 2, mov bl, strict byte 1 ; VA=006F8A5A
c3_at 0x7a3d, 2, c3rr 0x84, bl, bl ; test bl, bl ; VA=006F8A5C
c3_at 0x7a3f, 2, je short 0x6f8a6e ; VA=006F8A5E
c3_at 0x7a41, 7, mov byte [dword 0x8fa4f4], strict byte 1 ; VA=006F8A60
c3_at 0x7a48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8A67
c3_at 0x7a4a, 5, call near 0x703c04 ; VA=006F8A69
c3_at 0x7a4f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8A6E
c3_at 0x7a51, 1, pop edx ; VA=006F8A70
c3_at 0x7a52, 1, pop ecx ; VA=006F8A71
c3_at 0x7a53, 1, pop ecx ; VA=006F8A72
c3_at 0x7a54, 3, mov dword fs:[eax], edx ; VA=006F8A73
c3_at 0x7a57, 5, push strict dword 0x6f8a8b ; VA=006F8A76
c3_at 0x7a5c, 3, lea eax, [byte ebp + 8] ; VA=006F8A7B
c3_at 0x7a5f, 5, call near 0x405400 ; VA=006F8A7E
c3_at 0x7a64, 1, ret ; VA=006F8A83
opaque 0x7a65, 0x2f7e84, 0x10
c3_at 0x7a75, 1, push ebp ; VA=006F8A94
c3_at 0x7a76, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8A95
c3_at 0x7a78, 1, push ebx ; VA=006F8A97
c3_at 0x7a79, 1, push esi ; VA=006F8A98
c3_at 0x7a7a, 1, push edi ; VA=006F8A99
c3_at 0x7a7b, 3, mov esi, dword [byte ebp + 0xc] ; VA=006F8A9A
c3_at 0x7a7e, 3, mov eax, dword [byte ebp + 8] ; VA=006F8A9D
c3_at 0x7a81, 5, call near 0x4058b0 ; VA=006F8AA0
c3_at 0x7a86, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8AA5
c3_at 0x7a88, 1, push ebp ; VA=006F8AA7
c3_at 0x7a89, 5, push strict dword 0x6f8b77 ; VA=006F8AA8
c3_at 0x7a8e, 3, push dword fs:[eax] ; VA=006F8AAD
c3_at 0x7a91, 3, mov dword fs:[eax], esp ; VA=006F8AB0
c3_at 0x7a94, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8AB3
c3_at 0x7a96, 1, push ebp ; VA=006F8AB5
c3_at 0x7a97, 5, push strict dword 0x6f8b55 ; VA=006F8AB6
c3_at 0x7a9c, 3, push dword fs:[eax] ; VA=006F8ABB
c3_at 0x7a9f, 3, mov dword fs:[eax], esp ; VA=006F8ABE
c3_at 0x7aa2, 6, mov dword [esi], strict dword 1 ; VA=006F8AC1
c3_at 0x7aa8, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F8AC7
c3_at 0x7aaa, 7, mov byte [dword 0x8fa4f4], strict byte 0 ; VA=006F8AC9
c3_at 0x7ab1, 5, call near 0x703c60 ; VA=006F8AD0
c3_at 0x7ab6, 6, mov dword [esi], strict dword 2 ; VA=006F8AD5
c3_at 0x7abc, 5, call near 0x6f415c ; VA=006F8ADB
c3_at 0x7ac1, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8AE0
c3_at 0x7ac3, 2, jne short 0x6f8afa ; VA=006F8AE2
c3_at 0x7ac5, 3, mov eax, dword [byte ebp + 8] ; VA=006F8AE4
c3_at 0x7ac8, 5, call near 0x6ed1f0 ; VA=006F8AE7
c3_at 0x7acd, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8AEC
c3_at 0x7acf, 2, jne short 0x6f8afa ; VA=006F8AEE
c3_at 0x7ad1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8AF0
c3_at 0x7ad3, 1, pop edx ; VA=006F8AF2
c3_at 0x7ad4, 1, pop ecx ; VA=006F8AF3
c3_at 0x7ad5, 1, pop ecx ; VA=006F8AF4
c3_at 0x7ad6, 3, mov dword fs:[eax], edx ; VA=006F8AF5
c3_at 0x7ad9, 2, jmp short 0x6f8b61 ; VA=006F8AF8
c3_at 0x7adb, 6, mov dword [esi], strict dword 3 ; VA=006F8AFA
c3_at 0x7ae1, 5, mov eax, dword [dword 0x8fc698] ; VA=006F8B00
c3_at 0x7ae6, 3, cmp dword [eax], strict byte 0 ; VA=006F8B05
c3_at 0x7ae9, 2, jne short 0x6f8b14 ; VA=006F8B08
c3_at 0x7aeb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B0A
c3_at 0x7aed, 1, pop edx ; VA=006F8B0C
c3_at 0x7aee, 1, pop ecx ; VA=006F8B0D
c3_at 0x7aef, 1, pop ecx ; VA=006F8B0E
c3_at 0x7af0, 3, mov dword fs:[eax], edx ; VA=006F8B0F
c3_at 0x7af3, 2, jmp short 0x6f8b61 ; VA=006F8B12
c3_at 0x7af5, 6, mov dword [esi], strict dword 4 ; VA=006F8B14
c3_at 0x7afb, 5, mov eax, dword [dword 0x8fc698] ; VA=006F8B1A
c3_at 0x7b00, 2, mov eax, dword [eax] ; VA=006F8B1F
c3_at 0x7b02, 2, call eax ; VA=006F8B21
c3_at 0x7b04, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8B23
c3_at 0x7b06, 2, jne short 0x6f8b31 ; VA=006F8B25
c3_at 0x7b08, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B27
c3_at 0x7b0a, 1, pop edx ; VA=006F8B29
c3_at 0x7b0b, 1, pop ecx ; VA=006F8B2A
c3_at 0x7b0c, 1, pop ecx ; VA=006F8B2B
c3_at 0x7b0d, 3, mov dword fs:[eax], edx ; VA=006F8B2C
c3_at 0x7b10, 2, jmp short 0x6f8b61 ; VA=006F8B2F
c3_at 0x7b12, 6, mov dword [esi], strict dword 5 ; VA=006F8B31
c3_at 0x7b18, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B37
c3_at 0x7b1a, 5, call near 0x703c04 ; VA=006F8B39
c3_at 0x7b1f, 7, mov byte [dword 0x8fa4f4], strict byte 1 ; VA=006F8B3E
c3_at 0x7b26, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B45
c3_at 0x7b28, 2, mov dword [esi], eax ; VA=006F8B47
c3_at 0x7b2a, 2, mov bl, strict byte 1 ; VA=006F8B49
c3_at 0x7b2c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B4B
c3_at 0x7b2e, 1, pop edx ; VA=006F8B4D
c3_at 0x7b2f, 1, pop ecx ; VA=006F8B4E
c3_at 0x7b30, 1, pop ecx ; VA=006F8B4F
c3_at 0x7b31, 3, mov dword fs:[eax], edx ; VA=006F8B50
c3_at 0x7b34, 2, jmp short 0x6f8b61 ; VA=006F8B53
opaque 0x7b36, 0x2f7f55, 0xc
c3_at 0x7b42, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8B61
c3_at 0x7b44, 1, pop edx ; VA=006F8B63
c3_at 0x7b45, 1, pop ecx ; VA=006F8B64
c3_at 0x7b46, 1, pop ecx ; VA=006F8B65
c3_at 0x7b47, 3, mov dword fs:[eax], edx ; VA=006F8B66
c3_at 0x7b4a, 5, push strict dword 0x6f8b7e ; VA=006F8B69
c3_at 0x7b4f, 3, lea eax, [byte ebp + 8] ; VA=006F8B6E
c3_at 0x7b52, 5, call near 0x405400 ; VA=006F8B71
c3_at 0x7b57, 1, ret ; VA=006F8B76
opaque 0x7b58, 0x2f7f77, 0x11
c3_at 0x7b69, 7, mov byte [dword 0x8fa4f4], strict byte 0 ; VA=006F8B88
c3_at 0x7b70, 5, call near 0x703c60 ; VA=006F8B8F
c3_at 0x7b75, 5, mov eax, dword [dword 0x8fc5dc] ; VA=006F8B94
c3_at 0x7b7a, 3, cmp dword [eax], strict byte 0 ; VA=006F8B99
c3_at 0x7b7d, 2, je short 0x6f8ba7 ; VA=006F8B9C
c3_at 0x7b7f, 5, mov eax, dword [dword 0x8fc5dc] ; VA=006F8B9E
c3_at 0x7b84, 2, mov eax, dword [eax] ; VA=006F8BA3
c3_at 0x7b86, 2, call eax ; VA=006F8BA5
c3_at 0x7b88, 5, call near 0x6f3370 ; VA=006F8BA7
c3_at 0x7b8d, 1, ret ; VA=006F8BAC
opaque 0x7b8e, 0x2f7fad, 0x3
c3_at 0x7b91, 5, call near 0x6f415c ; VA=006F8BB0
c3_at 0x7b96, 1, ret ; VA=006F8BB5
opaque 0x7b97, 0x2f7fb6, 0x2
c3_at 0x7b99, 5, mov eax, dword [dword 0x8fc454] ; VA=006F8BB8
c3_at 0x7b9e, 3, cmp dword [eax], strict byte 0 ; VA=006F8BBD
c3_at 0x7ba1, 2, je short 0x6f8bc8 ; VA=006F8BC0
c3_at 0x7ba3, 5, mov al, byte [dword 0x8fa4f4] ; VA=006F8BC2
c3_at 0x7ba8, 1, ret ; VA=006F8BC7
c3_at 0x7ba9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8BC8
c3_at 0x7bab, 1, ret ; VA=006F8BCA
opaque 0x7bac, 0x2f7fcb, 0x1
c3_at 0x7bad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8BCC
c3_at 0x7baf, 5, call near 0x703c04 ; VA=006F8BCE
c3_at 0x7bb4, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8BD3
c3_at 0x7bbb, 3, setne al ; VA=006F8BDA
c3_at 0x7bbe, 1, ret ; VA=006F8BDD
    D7_linker_align 2
c3_at 0x7bc1, 1, push ebp ; VA=006F8BE0
c3_at 0x7bc2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8BE1
c3_at 0x7bc4, 5, mov eax, dword [dword 0x8fbf74] ; VA=006F8BE3
c3_at 0x7bc9, 3, cmp dword [eax], strict byte 0 ; VA=006F8BE8
c3_at 0x7bcc, 2, je short 0x6f8bfd ; VA=006F8BEB
c3_at 0x7bce, 3, mov eax, dword [byte ebp + 8] ; VA=006F8BED
c3_at 0x7bd1, 1, push eax ; VA=006F8BF0
c3_at 0x7bd2, 5, mov eax, dword [dword 0x8fbf74] ; VA=006F8BF1
c3_at 0x7bd7, 2, mov eax, dword [eax] ; VA=006F8BF6
c3_at 0x7bd9, 2, call eax ; VA=006F8BF8
c3_at 0x7bdb, 1, pop ecx ; VA=006F8BFA
c3_at 0x7bdc, 2, jmp short 0x6f8bff ; VA=006F8BFB
c3_at 0x7bde, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8BFD
c3_at 0x7be0, 1, pop ebp ; VA=006F8BFF
c3_at 0x7be1, 3, ret 4 ; VA=006F8C00
    D7_linker_align 1
c3_at 0x7be5, 1, push ebp ; VA=006F8C04
c3_at 0x7be6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8C05
c3_at 0x7be8, 5, mov eax, dword [dword 0x8fc37c] ; VA=006F8C07
c3_at 0x7bed, 3, cmp dword [eax], strict byte 0 ; VA=006F8C0C
c3_at 0x7bf0, 2, je short 0x6f8c2b ; VA=006F8C0F
c3_at 0x7bf2, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F8C11
c3_at 0x7bf5, 1, push eax ; VA=006F8C14
c3_at 0x7bf6, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F8C15
c3_at 0x7bf9, 2, mov eax, dword [eax] ; VA=006F8C18
c3_at 0x7bfb, 1, push eax ; VA=006F8C1A
c3_at 0x7bfc, 3, mov eax, dword [byte ebp + 8] ; VA=006F8C1B
c3_at 0x7bff, 1, push eax ; VA=006F8C1E
c3_at 0x7c00, 5, mov eax, dword [dword 0x8fc37c] ; VA=006F8C1F
c3_at 0x7c05, 2, mov eax, dword [eax] ; VA=006F8C24
c3_at 0x7c07, 2, call eax ; VA=006F8C26
c3_at 0x7c09, 3, add esp, strict byte 0xc ; VA=006F8C28
c3_at 0x7c0c, 1, pop ebp ; VA=006F8C2B
c3_at 0x7c0d, 3, ret 0xc ; VA=006F8C2C
opaque 0x7c10, 0x2f802f, 0x1
c3_at 0x7c11, 1, push ebp ; VA=006F8C30
c3_at 0x7c12, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8C31
c3_at 0x7c14, 5, mov eax, dword [dword 0x8fcc80] ; VA=006F8C33
c3_at 0x7c19, 3, cmp dword [eax], strict byte 0 ; VA=006F8C38
c3_at 0x7c1c, 2, je short 0x6f8c50 ; VA=006F8C3B
c3_at 0x7c1e, 3, mov eax, dword [byte ebp + 8] ; VA=006F8C3D
c3_at 0x7c21, 5, call near 0x4058c0 ; VA=006F8C40
c3_at 0x7c26, 1, push eax ; VA=006F8C45
c3_at 0x7c27, 5, mov eax, dword [dword 0x8fcc80] ; VA=006F8C46
c3_at 0x7c2c, 2, mov eax, dword [eax] ; VA=006F8C4B
c3_at 0x7c2e, 2, call eax ; VA=006F8C4D
c3_at 0x7c30, 1, pop ecx ; VA=006F8C4F
c3_at 0x7c31, 1, pop ebp ; VA=006F8C50
c3_at 0x7c32, 3, ret 4 ; VA=006F8C51
c3_at 0x7c35, 1, push ebp ; VA=006F8C54
c3_at 0x7c36, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8C55
c3_at 0x7c38, 5, mov eax, dword [dword 0x8fc858] ; VA=006F8C57
c3_at 0x7c3d, 3, cmp dword [eax], strict byte 0 ; VA=006F8C5C
c3_at 0x7c40, 2, jne short 0x6f8c84 ; VA=006F8C5F
c3_at 0x7c42, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=006F8C61
c3_at 0x7c46, 2, je short 0x6f8c78 ; VA=006F8C65
c3_at 0x7c48, 5, push strict dword 0x703b14 ; VA=006F8C67
c3_at 0x7c4d, 5, mov eax, dword [dword 0x8fc858] ; VA=006F8C6C
c3_at 0x7c52, 2, mov eax, dword [eax] ; VA=006F8C71
c3_at 0x7c54, 2, call eax ; VA=006F8C73
c3_at 0x7c56, 1, pop ecx ; VA=006F8C75
c3_at 0x7c57, 2, jmp short 0x6f8c84 ; VA=006F8C76
c3_at 0x7c59, 2, push strict byte 0 ; VA=006F8C78
c3_at 0x7c5b, 5, mov eax, dword [dword 0x8fc858] ; VA=006F8C7A
c3_at 0x7c60, 2, mov eax, dword [eax] ; VA=006F8C7F
c3_at 0x7c62, 2, call eax ; VA=006F8C81
c3_at 0x7c64, 1, pop ecx ; VA=006F8C83
c3_at 0x7c65, 1, pop ebp ; VA=006F8C84
c3_at 0x7c66, 3, ret 4 ; VA=006F8C85
c3_at 0x7c69, 1, push ebp ; VA=006F8C88
c3_at 0x7c6a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8C89
c3_at 0x7c6c, 5, call near 0x6f415c ; VA=006F8C8B
c3_at 0x7c71, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8C90
c3_at 0x7c73, 2, je short 0x6f8cc5 ; VA=006F8C92
c3_at 0x7c75, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8C94
c3_at 0x7c7c, 2, je short 0x6f8cc5 ; VA=006F8C9B
c3_at 0x7c7e, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=006F8C9D
c3_at 0x7c82, 2, je short 0x6f8cb9 ; VA=006F8CA1
c3_at 0x7c84, 5, mov eax, dword [dword 0x8fc414] ; VA=006F8CA3
c3_at 0x7c89, 2, mov eax, dword [eax] ; VA=006F8CA8
c3_at 0x7c8b, 3, mov edx, dword [byte eax + 0x70] ; VA=006F8CAA
c3_at 0x7c8e, 5, mov eax, dword [dword 0x90512c] ; VA=006F8CAD
c3_at 0x7c93, 5, call near 0x703cfc ; VA=006F8CB2
c3_at 0x7c98, 2, jmp short 0x6f8cc5 ; VA=006F8CB7
c3_at 0x7c9a, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006F8CB9
c3_at 0x7c9c, 5, mov eax, dword [dword 0x90512c] ; VA=006F8CBB
c3_at 0x7ca1, 5, call near 0x703cfc ; VA=006F8CC0
c3_at 0x7ca6, 1, pop ebp ; VA=006F8CC5
c3_at 0x7ca7, 3, ret 4 ; VA=006F8CC6
    D7_linker_align 3
c3_at 0x7cad, 5, call near 0x6f415c ; VA=006F8CCC
c3_at 0x7cb2, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8CD1
c3_at 0x7cb4, 2, je short 0x6f8ce8 ; VA=006F8CD3
c3_at 0x7cb6, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8CD5
c3_at 0x7cbd, 2, je short 0x6f8ce8 ; VA=006F8CDC
c3_at 0x7cbf, 5, mov eax, dword [dword 0x90512c] ; VA=006F8CDE
c3_at 0x7cc4, 5, call near 0x704534 ; VA=006F8CE3
c3_at 0x7cc9, 1, ret ; VA=006F8CE8
    D7_linker_align 3
c3_at 0x7ccd, 1, push ebp ; VA=006F8CEC
c3_at 0x7cce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8CED
c3_at 0x7cd0, 5, call near 0x6f415c ; VA=006F8CEF
c3_at 0x7cd5, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8CF4
c3_at 0x7cd7, 2, je short 0x6f8d11 ; VA=006F8CF6
c3_at 0x7cd9, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8CF8
c3_at 0x7ce0, 2, je short 0x6f8d11 ; VA=006F8CFF
c3_at 0x7ce2, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006F8D01
c3_at 0x7ce5, 3, mov edx, dword [byte ebp + 8] ; VA=006F8D04
c3_at 0x7ce8, 5, mov eax, dword [dword 0x90512c] ; VA=006F8D07
c3_at 0x7ced, 5, call near 0x704658 ; VA=006F8D0C
c3_at 0x7cf2, 1, pop ebp ; VA=006F8D11
c3_at 0x7cf3, 3, ret 8 ; VA=006F8D12
    D7_linker_align 3
c3_at 0x7cf9, 1, push ebp ; VA=006F8D18
c3_at 0x7cfa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8D19
c3_at 0x7cfc, 5, call near 0x6f415c ; VA=006F8D1B
c3_at 0x7d01, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8D20
c3_at 0x7d03, 2, je short 0x6f8d3d ; VA=006F8D22
c3_at 0x7d05, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8D24
c3_at 0x7d0c, 2, je short 0x6f8d3d ; VA=006F8D2B
c3_at 0x7d0e, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006F8D2D
c3_at 0x7d11, 3, mov edx, dword [byte ebp + 8] ; VA=006F8D30
c3_at 0x7d14, 5, mov eax, dword [dword 0x90512c] ; VA=006F8D33
c3_at 0x7d19, 5, call near 0x7046a8 ; VA=006F8D38
c3_at 0x7d1e, 1, pop ebp ; VA=006F8D3D
c3_at 0x7d1f, 3, ret 8 ; VA=006F8D3E
    D7_linker_align 3
c3_at 0x7d25, 1, push ebp ; VA=006F8D44
c3_at 0x7d26, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8D45
c3_at 0x7d28, 5, call near 0x6f415c ; VA=006F8D47
c3_at 0x7d2d, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8D4C
c3_at 0x7d2f, 2, je short 0x6f8d6b ; VA=006F8D4E
c3_at 0x7d31, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8D50
c3_at 0x7d38, 2, je short 0x6f8d6b ; VA=006F8D57
c3_at 0x7d3a, 3, mov ecx, dword [byte ebp + 0xc] ; VA=006F8D59
c3_at 0x7d3d, 3, mov edx, dword [byte ebp + 8] ; VA=006F8D5C
c3_at 0x7d40, 5, mov eax, dword [dword 0x90512c] ; VA=006F8D5F
c3_at 0x7d45, 5, call near 0x7046b0 ; VA=006F8D64
c3_at 0x7d4a, 2, jmp short 0x6f8d6d ; VA=006F8D69
c3_at 0x7d4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8D6B
c3_at 0x7d4e, 1, pop ebp ; VA=006F8D6D
c3_at 0x7d4f, 3, ret 8 ; VA=006F8D6E
    D7_linker_align 3
c3_at 0x7d55, 1, push ebp ; VA=006F8D74
c3_at 0x7d56, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8D75
c3_at 0x7d58, 5, call near 0x6f415c ; VA=006F8D77
c3_at 0x7d5d, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8D7C
c3_at 0x7d5f, 2, je short 0x6f8d98 ; VA=006F8D7E
c3_at 0x7d61, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8D80
c3_at 0x7d68, 2, je short 0x6f8d98 ; VA=006F8D87
c3_at 0x7d6a, 3, mov edx, dword [byte ebp + 8] ; VA=006F8D89
c3_at 0x7d6d, 5, mov eax, dword [dword 0x90512c] ; VA=006F8D8C
c3_at 0x7d72, 5, call near 0x704758 ; VA=006F8D91
c3_at 0x7d77, 2, jmp short 0x6f8d9a ; VA=006F8D96
c3_at 0x7d79, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8D98
c3_at 0x7d7b, 1, pop ebp ; VA=006F8D9A
c3_at 0x7d7c, 3, ret 4 ; VA=006F8D9B
    D7_linker_align 2
c3_at 0x7d81, 1, push ebp ; VA=006F8DA0
c3_at 0x7d82, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8DA1
c3_at 0x7d84, 5, call near 0x6f415c ; VA=006F8DA3
c3_at 0x7d89, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8DA8
c3_at 0x7d8b, 2, je short 0x6f8dc4 ; VA=006F8DAA
c3_at 0x7d8d, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8DAC
c3_at 0x7d94, 2, je short 0x6f8dc4 ; VA=006F8DB3
c3_at 0x7d96, 3, mov edx, dword [byte ebp + 8] ; VA=006F8DB5
c3_at 0x7d99, 5, mov eax, dword [dword 0x90512c] ; VA=006F8DB8
c3_at 0x7d9e, 5, call near 0x704738 ; VA=006F8DBD
c3_at 0x7da3, 2, jmp short 0x6f8dc6 ; VA=006F8DC2
c3_at 0x7da5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8DC4
c3_at 0x7da7, 1, pop ebp ; VA=006F8DC6
c3_at 0x7da8, 3, ret 4 ; VA=006F8DC7
    D7_linker_align 2
c3_at 0x7dad, 5, call near 0x6f415c ; VA=006F8DCC
c3_at 0x7db2, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8DD1
c3_at 0x7db4, 2, je short 0x6f8de8 ; VA=006F8DD3
c3_at 0x7db6, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8DD5
c3_at 0x7dbd, 2, je short 0x6f8de8 ; VA=006F8DDC
c3_at 0x7dbf, 5, mov eax, dword [dword 0x90512c] ; VA=006F8DDE
c3_at 0x7dc4, 5, call near 0x704778 ; VA=006F8DE3
c3_at 0x7dc9, 1, ret ; VA=006F8DE8
opaque 0x7dca, 0x2f81e9, 0x3
c3_at 0x7dcd, 1, push ebp ; VA=006F8DEC
c3_at 0x7dce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8DED
c3_at 0x7dd0, 1, push ebx ; VA=006F8DEF
c3_at 0x7dd1, 3, mov ebx, dword [byte ebp + 8] ; VA=006F8DF0
c3_at 0x7dd4, 5, call near 0x6f415c ; VA=006F8DF3
c3_at 0x7dd9, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8DF8
c3_at 0x7ddb, 2, je short 0x6f8e13 ; VA=006F8DFA
c3_at 0x7ddd, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8DFC
c3_at 0x7de4, 2, je short 0x6f8e13 ; VA=006F8E03
c3_at 0x7de6, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006F8E05
c3_at 0x7de8, 5, mov eax, dword [dword 0x90512c] ; VA=006F8E07
c3_at 0x7ded, 5, call near 0x703ca8 ; VA=006F8E0C
c3_at 0x7df2, 2, jmp short 0x6f8e1a ; VA=006F8E11
c3_at 0x7df4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8E13
c3_at 0x7df6, 5, call near 0x405400 ; VA=006F8E15
c3_at 0x7dfb, 1, pop ebx ; VA=006F8E1A
c3_at 0x7dfc, 1, pop ebp ; VA=006F8E1B
c3_at 0x7dfd, 3, ret 4 ; VA=006F8E1C
opaque 0x7e00, 0x2f821f, 0x1
c3_at 0x7e01, 1, push ebp ; VA=006F8E20
c3_at 0x7e02, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8E21
c3_at 0x7e04, 5, call near 0x6f415c ; VA=006F8E23
c3_at 0x7e09, 2, c3rr 0x84, al, al ; test al, al ; VA=006F8E28
c3_at 0x7e0b, 2, je short 0x6f8e42 ; VA=006F8E2A
c3_at 0x7e0d, 7, cmp dword [dword 0x90512c], strict byte 0 ; VA=006F8E2C
c3_at 0x7e14, 2, je short 0x6f8e42 ; VA=006F8E33
c3_at 0x7e16, 3, mov edx, dword [byte ebp + 8] ; VA=006F8E35
c3_at 0x7e19, 5, mov eax, dword [dword 0x90512c] ; VA=006F8E38
c3_at 0x7e1e, 5, call near 0x703cd0 ; VA=006F8E3D
c3_at 0x7e23, 1, pop ebp ; VA=006F8E42
c3_at 0x7e24, 3, ret 4 ; VA=006F8E43
opaque 0x7e27, 0x2f8246, 0x2
c3_at 0x7e29, 5, mov eax, dword [dword 0x8fc068] ; VA=006F8E48
c3_at 0x7e2e, 3, cmp dword [eax], strict byte 0 ; VA=006F8E4D
c3_at 0x7e31, 2, je short 0x6f8e5c ; VA=006F8E50
c3_at 0x7e33, 5, mov eax, dword [dword 0x8fc068] ; VA=006F8E52
c3_at 0x7e38, 2, mov eax, dword [eax] ; VA=006F8E57
c3_at 0x7e3a, 2, call eax ; VA=006F8E59
c3_at 0x7e3c, 1, ret ; VA=006F8E5B
c3_at 0x7e3d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8E5C
c3_at 0x7e3f, 1, ret ; VA=006F8E5E
opaque 0x7e40, 0x2f825f, 0x1
c3_at 0x7e41, 5, mov eax, dword [dword 0x8fc064] ; VA=006F8E60
c3_at 0x7e46, 3, cmp dword [eax], strict byte 0 ; VA=006F8E65
c3_at 0x7e49, 2, je short 0x6f8e74 ; VA=006F8E68
c3_at 0x7e4b, 5, mov eax, dword [dword 0x8fc064] ; VA=006F8E6A
c3_at 0x7e50, 2, mov eax, dword [eax] ; VA=006F8E6F
c3_at 0x7e52, 2, call eax ; VA=006F8E71
c3_at 0x7e54, 1, ret ; VA=006F8E73
c3_at 0x7e55, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8E74
c3_at 0x7e57, 1, ret ; VA=006F8E76
opaque 0x7e58, 0x2f8277, 0x1
c3_at 0x7e59, 1, push ebx ; VA=006F8E78
c3_at 0x7e5a, 2, c3rr 0x8b, ebx, edx ; mov ebx, edx ; VA=006F8E79
c3_at 0x7e5c, 3, and eax, strict byte 0x7f ; VA=006F8E7B
c3_at 0x7e5f, 3, cmp eax, strict byte 5 ; VA=006F8E7E
c3_at 0x7e62, 2, ja short 0x6f8ef4 ; VA=006F8E81
c3_at 0x7e64, 7, jmp dword [dword eax*4 + 0x6f8e8a] ; VA=006F8E83
opaque 0x7e6b, 0x2f828a, 0x18
c3_at 0x7e83, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8EA2
c3_at 0x7e85, 5, mov edx, strict dword 0x6f8f00 ; VA=006F8EA4
c3_at 0x7e8a, 5, call near 0x405454 ; VA=006F8EA9
c3_at 0x7e8f, 1, pop ebx ; VA=006F8EAE
c3_at 0x7e90, 1, ret ; VA=006F8EAF
c3_at 0x7e91, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8EB0
c3_at 0x7e93, 5, mov edx, strict dword 0x6f8f18 ; VA=006F8EB2
c3_at 0x7e98, 5, call near 0x405454 ; VA=006F8EB7
c3_at 0x7e9d, 1, pop ebx ; VA=006F8EBC
c3_at 0x7e9e, 1, ret ; VA=006F8EBD
c3_at 0x7e9f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8EBE
c3_at 0x7ea1, 5, mov edx, strict dword 0x6f8f30 ; VA=006F8EC0
c3_at 0x7ea6, 5, call near 0x405454 ; VA=006F8EC5
c3_at 0x7eab, 1, pop ebx ; VA=006F8ECA
c3_at 0x7eac, 1, ret ; VA=006F8ECB
c3_at 0x7ead, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8ECC
c3_at 0x7eaf, 5, mov edx, strict dword 0x6f8f48 ; VA=006F8ECE
c3_at 0x7eb4, 5, call near 0x405454 ; VA=006F8ED3
c3_at 0x7eb9, 1, pop ebx ; VA=006F8ED8
c3_at 0x7eba, 1, ret ; VA=006F8ED9
c3_at 0x7ebb, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8EDA
c3_at 0x7ebd, 5, mov edx, strict dword 0x6f8f64 ; VA=006F8EDC
c3_at 0x7ec2, 5, call near 0x405454 ; VA=006F8EE1
c3_at 0x7ec7, 1, pop ebx ; VA=006F8EE6
c3_at 0x7ec8, 1, ret ; VA=006F8EE7
c3_at 0x7ec9, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8EE8
c3_at 0x7ecb, 5, mov edx, strict dword 0x6f8f78 ; VA=006F8EEA
c3_at 0x7ed0, 5, call near 0x405454 ; VA=006F8EEF
c3_at 0x7ed5, 1, pop ebx ; VA=006F8EF4
c3_at 0x7ed6, 1, ret ; VA=006F8EF5
opaque 0x7ed7, 0x2f82f6, 0x8c
    db 0x00, 0x00 ; Delphi literal-pool tail fill after the pool of 006F8E78 before sub_006F8F84
c3_at 0x7f65, 1, push ebp ; VA=006F8F84
c3_at 0x7f66, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8F85
c3_at 0x7f68, 1, push ebx ; VA=006F8F87
c3_at 0x7f69, 3, mov ebx, dword [byte ebp + 8] ; VA=006F8F88
c3_at 0x7f6c, 5, mov eax, dword [dword 0x8fcc1c] ; VA=006F8F8B
c3_at 0x7f71, 3, cmp dword [eax], strict byte 0 ; VA=006F8F90
c3_at 0x7f74, 2, je short 0x6f8fa7 ; VA=006F8F93
c3_at 0x7f76, 5, mov eax, dword [dword 0x8fcc1c] ; VA=006F8F95
c3_at 0x7f7b, 2, mov eax, dword [eax] ; VA=006F8F9A
c3_at 0x7f7d, 2, call eax ; VA=006F8F9C
c3_at 0x7f7f, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006F8F9E
c3_at 0x7f81, 5, call near 0x6f8e78 ; VA=006F8FA0
c3_at 0x7f86, 2, jmp short 0x6f8fb0 ; VA=006F8FA5
c3_at 0x7f88, 2, c3rr 0x8b, edx, ebx ; mov edx, ebx ; VA=006F8FA7
c3_at 0x7f8a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8FA9
c3_at 0x7f8c, 5, call near 0x6f8e78 ; VA=006F8FAB
c3_at 0x7f91, 1, pop ebx ; VA=006F8FB0
c3_at 0x7f92, 1, pop ebp ; VA=006F8FB1
c3_at 0x7f93, 3, ret 4 ; VA=006F8FB2
opaque 0x7f96, 0x2f83b5, 0x3
c3_at 0x7f99, 5, mov eax, dword [dword 0x8fc31c] ; VA=006F8FB8
c3_at 0x7f9e, 3, cmp dword [eax], strict byte 0 ; VA=006F8FBD
c3_at 0x7fa1, 2, je short 0x6f8fcc ; VA=006F8FC0
c3_at 0x7fa3, 5, mov eax, dword [dword 0x8fc31c] ; VA=006F8FC2
c3_at 0x7fa8, 2, mov eax, dword [eax] ; VA=006F8FC7
c3_at 0x7faa, 2, call eax ; VA=006F8FC9
c3_at 0x7fac, 1, ret ; VA=006F8FCB
c3_at 0x7fad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F8FCC
c3_at 0x7faf, 1, ret ; VA=006F8FCE
opaque 0x7fb0, 0x2f83cf, 0x1
c3_at 0x7fb1, 1, push ebp ; VA=006F8FD0
c3_at 0x7fb2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F8FD1
c3_at 0x7fb4, 1, push ebx ; VA=006F8FD3
c3_at 0x7fb5, 3, mov ebx, dword [byte ebp + 8] ; VA=006F8FD4
c3_at 0x7fb8, 5, mov eax, dword [dword 0x8fc734] ; VA=006F8FD7
c3_at 0x7fbd, 3, cmp dword [eax], strict byte 0 ; VA=006F8FDC
c3_at 0x7fc0, 2, je short 0x6f8ff5 ; VA=006F8FDF
c3_at 0x7fc2, 5, mov eax, dword [dword 0x8fc734] ; VA=006F8FE1
c3_at 0x7fc7, 2, mov eax, dword [eax] ; VA=006F8FE6
c3_at 0x7fc9, 2, call eax ; VA=006F8FE8
c3_at 0x7fcb, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006F8FEA
c3_at 0x7fcd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8FEC
c3_at 0x7fcf, 5, call near 0x4055f8 ; VA=006F8FEE
c3_at 0x7fd4, 2, jmp short 0x6f8ffc ; VA=006F8FF3
c3_at 0x7fd6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F8FF5
c3_at 0x7fd8, 5, call near 0x405400 ; VA=006F8FF7
c3_at 0x7fdd, 1, pop ebx ; VA=006F8FFC
c3_at 0x7fde, 1, pop ebp ; VA=006F8FFD
c3_at 0x7fdf, 3, ret 4 ; VA=006F8FFE
opaque 0x7fe2, 0x2f8401, 0x3
c3_at 0x7fe5, 1, push ebp ; VA=006F9004
c3_at 0x7fe6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9005
c3_at 0x7fe8, 5, mov eax, dword [dword 0x8fc2c4] ; VA=006F9007
c3_at 0x7fed, 3, cmp dword [eax], strict byte 0 ; VA=006F900C
c3_at 0x7ff0, 2, je short 0x6f902b ; VA=006F900F
c3_at 0x7ff2, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9011
c3_at 0x7ff5, 1, push eax ; VA=006F9014
c3_at 0x7ff6, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9015
c3_at 0x7ff9, 1, push eax ; VA=006F9018
c3_at 0x7ffa, 3, mov eax, dword [byte ebp + 8] ; VA=006F9019
c3_at 0x7ffd, 1, push eax ; VA=006F901C
c3_at 0x7ffe, 5, mov eax, dword [dword 0x8fc2c4] ; VA=006F901D
c3_at 0x8003, 2, mov eax, dword [eax] ; VA=006F9022
c3_at 0x8005, 2, call eax ; VA=006F9024
c3_at 0x8007, 3, add esp, strict byte 0xc ; VA=006F9026
c3_at 0x800a, 2, jmp short 0x6f902d ; VA=006F9029
c3_at 0x800c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F902B
c3_at 0x800e, 1, pop ebp ; VA=006F902D
c3_at 0x800f, 3, ret 0xc ; VA=006F902E
    D7_linker_align 3
c3_at 0x8015, 1, push ebp ; VA=006F9034
c3_at 0x8016, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9035
c3_at 0x8018, 5, mov eax, dword [dword 0x8fbdc0] ; VA=006F9037
c3_at 0x801d, 3, cmp dword [eax], strict byte 0 ; VA=006F903C
c3_at 0x8020, 2, je short 0x6f905d ; VA=006F903F
c3_at 0x8022, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9041
c3_at 0x8025, 1, push eax ; VA=006F9044
c3_at 0x8026, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9045
c3_at 0x8029, 2, mov eax, dword [eax] ; VA=006F9048
c3_at 0x802b, 1, push eax ; VA=006F904A
c3_at 0x802c, 3, mov eax, dword [byte ebp + 8] ; VA=006F904B
c3_at 0x802f, 1, push eax ; VA=006F904E
c3_at 0x8030, 5, mov eax, dword [dword 0x8fbdc0] ; VA=006F904F
c3_at 0x8035, 2, mov eax, dword [eax] ; VA=006F9054
c3_at 0x8037, 2, call eax ; VA=006F9056
c3_at 0x8039, 3, add esp, strict byte 0xc ; VA=006F9058
c3_at 0x803c, 2, jmp short 0x6f905f ; VA=006F905B
c3_at 0x803e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F905D
c3_at 0x8040, 1, pop ebp ; VA=006F905F
c3_at 0x8041, 3, ret 0xc ; VA=006F9060
opaque 0x8044, 0x2f8463, 0x1
c3_at 0x8045, 5, mov eax, dword [dword 0x8fcbc4] ; VA=006F9064
c3_at 0x804a, 3, cmp dword [eax], strict byte 0 ; VA=006F9069
c3_at 0x804d, 2, je short 0x6f907d ; VA=006F906C
c3_at 0x804f, 5, mov eax, dword [dword 0x8fcbc4] ; VA=006F906E
c3_at 0x8054, 2, mov eax, dword [eax] ; VA=006F9073
c3_at 0x8056, 2, call eax ; VA=006F9075
c3_at 0x8058, 5, and eax, strict dword 0xff ; VA=006F9077
c3_at 0x805d, 1, ret ; VA=006F907C
c3_at 0x805e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F907D
c3_at 0x8060, 1, ret ; VA=006F907F
c3_at 0x8061, 5, mov eax, dword [dword 0x8fc6d4] ; VA=006F9080
c3_at 0x8066, 3, cmp dword [eax], strict byte 0 ; VA=006F9085
c3_at 0x8069, 2, je short 0x6f9094 ; VA=006F9088
c3_at 0x806b, 5, mov eax, dword [dword 0x8fc6d4] ; VA=006F908A
c3_at 0x8070, 2, mov eax, dword [eax] ; VA=006F908F
c3_at 0x8072, 2, call eax ; VA=006F9091
c3_at 0x8074, 1, ret ; VA=006F9093
c3_at 0x8075, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9094
c3_at 0x8077, 1, ret ; VA=006F9096
opaque 0x8078, 0x2f8497, 0x1
c3_at 0x8079, 1, push ebp ; VA=006F9098
c3_at 0x807a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9099
c3_at 0x807c, 5, mov eax, dword [dword 0x8fca30] ; VA=006F909B
c3_at 0x8081, 3, cmp dword [eax], strict byte 0 ; VA=006F90A0
c3_at 0x8084, 2, je short 0x6f90b3 ; VA=006F90A3
c3_at 0x8086, 3, mov al, byte [byte ebp + 8] ; VA=006F90A5
c3_at 0x8089, 1, push eax ; VA=006F90A8
c3_at 0x808a, 5, mov eax, dword [dword 0x8fca30] ; VA=006F90A9
c3_at 0x808f, 2, mov eax, dword [eax] ; VA=006F90AE
c3_at 0x8091, 2, call eax ; VA=006F90B0
c3_at 0x8093, 1, pop ecx ; VA=006F90B2
c3_at 0x8094, 1, pop ebp ; VA=006F90B3
c3_at 0x8095, 3, ret 4 ; VA=006F90B4
opaque 0x8098, 0x2f84b7, 0x1
c3_at 0x8099, 1, push ebp ; VA=006F90B8
c3_at 0x809a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F90B9
c3_at 0x809c, 5, mov eax, dword [dword 0x8fc650] ; VA=006F90BB
c3_at 0x80a1, 3, cmp dword [eax], strict byte 0 ; VA=006F90C0
c3_at 0x80a4, 2, je short 0x6f90df ; VA=006F90C3
c3_at 0x80a6, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F90C5
c3_at 0x80a9, 1, push eax ; VA=006F90C8
c3_at 0x80aa, 3, mov eax, dword [byte ebp + 8] ; VA=006F90C9
c3_at 0x80ad, 3, push dword [byte eax + 4] ; VA=006F90CC
c3_at 0x80b0, 2, push dword [eax] ; VA=006F90CF
c3_at 0x80b2, 5, mov eax, dword [dword 0x8fc650] ; VA=006F90D1
c3_at 0x80b7, 2, mov eax, dword [eax] ; VA=006F90D6
c3_at 0x80b9, 2, call eax ; VA=006F90D8
c3_at 0x80bb, 3, add esp, strict byte 0xc ; VA=006F90DA
c3_at 0x80be, 2, jmp short 0x6f90e1 ; VA=006F90DD
c3_at 0x80c0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F90DF
c3_at 0x80c2, 1, pop ebp ; VA=006F90E1
c3_at 0x80c3, 3, ret 8 ; VA=006F90E2
opaque 0x80c6, 0x2f84e5, 0x3
c3_at 0x80c9, 1, push ebp ; VA=006F90E8
c3_at 0x80ca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F90E9
c3_at 0x80cc, 5, mov eax, dword [dword 0x8fc568] ; VA=006F90EB
c3_at 0x80d1, 3, cmp dword [eax], strict byte 0 ; VA=006F90F0
c3_at 0x80d4, 2, je short 0x6f910e ; VA=006F90F3
c3_at 0x80d6, 3, mov eax, dword [byte ebp + 8] ; VA=006F90F5
c3_at 0x80d9, 3, push dword [byte eax + 4] ; VA=006F90F8
c3_at 0x80dc, 2, push dword [eax] ; VA=006F90FB
c3_at 0x80de, 5, mov eax, dword [dword 0x8fc568] ; VA=006F90FD
c3_at 0x80e3, 2, mov eax, dword [eax] ; VA=006F9102
c3_at 0x80e5, 2, call eax ; VA=006F9104
c3_at 0x80e7, 3, add esp, strict byte 8 ; VA=006F9106
c3_at 0x80ea, 3, movsx eax, al ; VA=006F9109
c3_at 0x80ed, 2, jmp short 0x6f9110 ; VA=006F910C
c3_at 0x80ef, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F910E
c3_at 0x80f1, 1, pop ebp ; VA=006F9110
c3_at 0x80f2, 3, ret 4 ; VA=006F9111
c3_at 0x80f5, 1, push ebp ; VA=006F9114
c3_at 0x80f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9115
c3_at 0x80f8, 5, mov eax, dword [dword 0x8fcac8] ; VA=006F9117
c3_at 0x80fd, 3, cmp dword [eax], strict byte 0 ; VA=006F911C
c3_at 0x8100, 2, je short 0x6f9149 ; VA=006F911F
c3_at 0x8102, 3, mov eax, dword [byte ebp + 0x18] ; VA=006F9121
c3_at 0x8105, 1, push eax ; VA=006F9124
c3_at 0x8106, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F9125
c3_at 0x8109, 1, push eax ; VA=006F9128
c3_at 0x810a, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9129
c3_at 0x810d, 1, push eax ; VA=006F912C
c3_at 0x810e, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F912D
c3_at 0x8111, 2, mov eax, dword [eax] ; VA=006F9130
c3_at 0x8113, 1, push eax ; VA=006F9132
c3_at 0x8114, 3, mov eax, dword [byte ebp + 8] ; VA=006F9133
c3_at 0x8117, 3, push dword [byte eax + 4] ; VA=006F9136
c3_at 0x811a, 2, push dword [eax] ; VA=006F9139
c3_at 0x811c, 5, mov eax, dword [dword 0x8fcac8] ; VA=006F913B
c3_at 0x8121, 2, mov eax, dword [eax] ; VA=006F9140
c3_at 0x8123, 2, call eax ; VA=006F9142
c3_at 0x8125, 3, add esp, strict byte 0x18 ; VA=006F9144
c3_at 0x8128, 2, jmp short 0x6f914b ; VA=006F9147
c3_at 0x812a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9149
c3_at 0x812c, 1, pop ebp ; VA=006F914B
c3_at 0x812d, 3, ret 0x14 ; VA=006F914C
opaque 0x8130, 0x2f854f, 0x1
c3_at 0x8131, 5, mov eax, dword [dword 0x8fc378] ; VA=006F9150
c3_at 0x8136, 3, cmp dword [eax], strict byte 0 ; VA=006F9155
c3_at 0x8139, 2, je short 0x6f9164 ; VA=006F9158
c3_at 0x813b, 5, mov eax, dword [dword 0x8fc378] ; VA=006F915A
c3_at 0x8140, 2, mov eax, dword [eax] ; VA=006F915F
c3_at 0x8142, 2, call eax ; VA=006F9161
c3_at 0x8144, 1, ret ; VA=006F9163
c3_at 0x8145, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9164
c3_at 0x8147, 1, ret ; VA=006F9166
opaque 0x8148, 0x2f8567, 0x1
c3_at 0x8149, 1, push ebp ; VA=006F9168
c3_at 0x814a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9169
c3_at 0x814c, 5, mov eax, dword [dword 0x8fc858] ; VA=006F916B
c3_at 0x8151, 3, cmp dword [eax], strict byte 0 ; VA=006F9170
c3_at 0x8154, 2, je short 0x6f9183 ; VA=006F9173
c3_at 0x8156, 3, mov eax, dword [byte ebp + 8] ; VA=006F9175
c3_at 0x8159, 1, push eax ; VA=006F9178
c3_at 0x815a, 5, mov eax, dword [dword 0x8fc858] ; VA=006F9179
c3_at 0x815f, 2, mov eax, dword [eax] ; VA=006F917E
c3_at 0x8161, 2, call eax ; VA=006F9180
c3_at 0x8163, 1, pop ecx ; VA=006F9182
c3_at 0x8164, 1, pop ebp ; VA=006F9183
c3_at 0x8165, 3, ret 4 ; VA=006F9184
opaque 0x8168, 0x2f8587, 0x1
c3_at 0x8169, 5, mov eax, dword [dword 0x8fc520] ; VA=006F9188
c3_at 0x816e, 3, cmp dword [eax], strict byte 0 ; VA=006F918D
c3_at 0x8171, 2, je short 0x6f919c ; VA=006F9190
c3_at 0x8173, 5, mov eax, dword [dword 0x8fc520] ; VA=006F9192
c3_at 0x8178, 2, mov eax, dword [eax] ; VA=006F9197
c3_at 0x817a, 2, call eax ; VA=006F9199
c3_at 0x817c, 1, ret ; VA=006F919B
c3_at 0x817d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F919C
c3_at 0x817f, 1, ret ; VA=006F919E
opaque 0x8180, 0x2f859f, 0x1
c3_at 0x8181, 5, mov eax, dword [dword 0x8fccf8] ; VA=006F91A0
c3_at 0x8186, 3, cmp dword [eax], strict byte 0 ; VA=006F91A5
c3_at 0x8189, 2, je short 0x6f91b4 ; VA=006F91A8
c3_at 0x818b, 5, mov eax, dword [dword 0x8fccf8] ; VA=006F91AA
c3_at 0x8190, 2, mov eax, dword [eax] ; VA=006F91AF
c3_at 0x8192, 2, call eax ; VA=006F91B1
c3_at 0x8194, 1, ret ; VA=006F91B3
c3_at 0x8195, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F91B4
c3_at 0x8197, 1, ret ; VA=006F91B6
opaque 0x8198, 0x2f85b7, 0x1
c3_at 0x8199, 1, push ebp ; VA=006F91B8
c3_at 0x819a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F91B9
c3_at 0x819c, 1, push ebx ; VA=006F91BB
c3_at 0x819d, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F91BC
c3_at 0x81a0, 5, call near 0x4058b0 ; VA=006F91BF
c3_at 0x81a5, 3, mov eax, dword [byte ebp + 0x18] ; VA=006F91C4
c3_at 0x81a8, 5, call near 0x4058b0 ; VA=006F91C7
c3_at 0x81ad, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F91CC
c3_at 0x81af, 1, push ebp ; VA=006F91CE
c3_at 0x81b0, 5, push strict dword 0x6f9232 ; VA=006F91CF
c3_at 0x81b5, 3, push dword fs:[eax] ; VA=006F91D4
c3_at 0x81b8, 3, mov dword fs:[eax], esp ; VA=006F91D7
c3_at 0x81bb, 5, mov eax, dword [dword 0x8fbd24] ; VA=006F91DA
c3_at 0x81c0, 3, cmp dword [eax], strict byte 0 ; VA=006F91DF
c3_at 0x81c3, 2, je short 0x6f9212 ; VA=006F91E2
c3_at 0x81c5, 3, lea eax, [byte ebp + 0x18] ; VA=006F91E4
c3_at 0x81c8, 5, call near 0x405918 ; VA=006F91E7
c3_at 0x81cd, 1, push eax ; VA=006F91EC
c3_at 0x81ce, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F91ED
c3_at 0x81d1, 1, push eax ; VA=006F91F0
c3_at 0x81d2, 3, lea eax, [byte ebp + 0x10] ; VA=006F91F1
c3_at 0x81d5, 5, call near 0x405918 ; VA=006F91F4
c3_at 0x81da, 1, push eax ; VA=006F91F9
c3_at 0x81db, 3, mov al, byte [byte ebp + 0xc] ; VA=006F91FA
c3_at 0x81de, 1, push eax ; VA=006F91FD
c3_at 0x81df, 3, mov al, byte [byte ebp + 8] ; VA=006F91FE
c3_at 0x81e2, 1, push eax ; VA=006F9201
c3_at 0x81e3, 5, mov eax, dword [dword 0x8fbd24] ; VA=006F9202
c3_at 0x81e8, 2, mov eax, dword [eax] ; VA=006F9207
c3_at 0x81ea, 2, call eax ; VA=006F9209
c3_at 0x81ec, 3, add esp, strict byte 0x14 ; VA=006F920B
c3_at 0x81ef, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F920E
c3_at 0x81f1, 2, jmp short 0x6f9214 ; VA=006F9210
c3_at 0x81f3, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9212
c3_at 0x81f5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9214
c3_at 0x81f7, 1, pop edx ; VA=006F9216
c3_at 0x81f8, 1, pop ecx ; VA=006F9217
c3_at 0x81f9, 1, pop ecx ; VA=006F9218
c3_at 0x81fa, 3, mov dword fs:[eax], edx ; VA=006F9219
c3_at 0x81fd, 5, push strict dword 0x6f9239 ; VA=006F921C
c3_at 0x8202, 3, lea eax, [byte ebp + 0x10] ; VA=006F9221
c3_at 0x8205, 5, call near 0x405400 ; VA=006F9224
c3_at 0x820a, 3, lea eax, [byte ebp + 0x18] ; VA=006F9229
c3_at 0x820d, 5, call near 0x405400 ; VA=006F922C
c3_at 0x8212, 1, ret ; VA=006F9231
opaque 0x8213, 0x2f8632, 0xe
c3_at 0x8221, 5, mov eax, dword [dword 0x8fca44] ; VA=006F9240
c3_at 0x8226, 3, cmp dword [eax], strict byte 0 ; VA=006F9245
c3_at 0x8229, 2, je short 0x6f9254 ; VA=006F9248
c3_at 0x822b, 5, mov eax, dword [dword 0x8fca44] ; VA=006F924A
c3_at 0x8230, 2, mov eax, dword [eax] ; VA=006F924F
c3_at 0x8232, 2, call eax ; VA=006F9251
c3_at 0x8234, 1, ret ; VA=006F9253
c3_at 0x8235, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9254
c3_at 0x8237, 1, ret ; VA=006F9256
opaque 0x8238, 0x2f8657, 0x1
c3_at 0x8239, 1, push ebp ; VA=006F9258
c3_at 0x823a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9259
c3_at 0x823c, 1, push ebx ; VA=006F925B
c3_at 0x823d, 3, mov eax, dword [byte ebp + 8] ; VA=006F925C
c3_at 0x8240, 5, call near 0x4058b0 ; VA=006F925F
c3_at 0x8245, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9264
c3_at 0x8247, 1, push ebp ; VA=006F9266
c3_at 0x8248, 5, push strict dword 0x6f92b1 ; VA=006F9267
c3_at 0x824d, 3, push dword fs:[eax] ; VA=006F926C
c3_at 0x8250, 3, mov dword fs:[eax], esp ; VA=006F926F
c3_at 0x8253, 5, mov eax, dword [dword 0x8fbfc0] ; VA=006F9272
c3_at 0x8258, 3, cmp dword [eax], strict byte 0 ; VA=006F9277
c3_at 0x825b, 2, je short 0x6f9299 ; VA=006F927A
c3_at 0x825d, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F927C
c3_at 0x8260, 1, push eax ; VA=006F927F
c3_at 0x8261, 3, lea eax, [byte ebp + 8] ; VA=006F9280
c3_at 0x8264, 5, call near 0x405918 ; VA=006F9283
c3_at 0x8269, 1, push eax ; VA=006F9288
c3_at 0x826a, 5, mov eax, dword [dword 0x8fbfc0] ; VA=006F9289
c3_at 0x826f, 2, mov eax, dword [eax] ; VA=006F928E
c3_at 0x8271, 2, call eax ; VA=006F9290
c3_at 0x8273, 3, add esp, strict byte 8 ; VA=006F9292
c3_at 0x8276, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9295
c3_at 0x8278, 2, jmp short 0x6f929b ; VA=006F9297
c3_at 0x827a, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9299
c3_at 0x827c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F929B
c3_at 0x827e, 1, pop edx ; VA=006F929D
c3_at 0x827f, 1, pop ecx ; VA=006F929E
c3_at 0x8280, 1, pop ecx ; VA=006F929F
c3_at 0x8281, 3, mov dword fs:[eax], edx ; VA=006F92A0
c3_at 0x8284, 5, push strict dword 0x6f92b8 ; VA=006F92A3
c3_at 0x8289, 3, lea eax, [byte ebp + 8] ; VA=006F92A8
c3_at 0x828c, 5, call near 0x405400 ; VA=006F92AB
c3_at 0x8291, 1, ret ; VA=006F92B0
opaque 0x8292, 0x2f86b1, 0xf
c3_at 0x82a1, 1, push ebp ; VA=006F92C0
c3_at 0x82a2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F92C1
c3_at 0x82a4, 1, push ebx ; VA=006F92C3
c3_at 0x82a5, 3, mov ebx, dword [byte ebp + 8] ; VA=006F92C4
c3_at 0x82a8, 5, mov eax, dword [dword 0x8fbd20] ; VA=006F92C7
c3_at 0x82ad, 3, cmp dword [eax], strict byte 0 ; VA=006F92CC
c3_at 0x82b0, 2, je short 0x6f92e5 ; VA=006F92CF
c3_at 0x82b2, 5, mov eax, dword [dword 0x8fbd20] ; VA=006F92D1
c3_at 0x82b7, 2, mov eax, dword [eax] ; VA=006F92D6
c3_at 0x82b9, 2, call eax ; VA=006F92D8
c3_at 0x82bb, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006F92DA
c3_at 0x82bd, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F92DC
c3_at 0x82bf, 5, call near 0x4055f8 ; VA=006F92DE
c3_at 0x82c4, 2, jmp short 0x6f92ec ; VA=006F92E3
c3_at 0x82c6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F92E5
c3_at 0x82c8, 5, call near 0x405400 ; VA=006F92E7
c3_at 0x82cd, 1, pop ebx ; VA=006F92EC
c3_at 0x82ce, 1, pop ebp ; VA=006F92ED
c3_at 0x82cf, 3, ret 4 ; VA=006F92EE
opaque 0x82d2, 0x2f86f1, 0x3
c3_at 0x82d5, 5, mov eax, dword [dword 0x8fc280] ; VA=006F92F4
c3_at 0x82da, 3, cmp dword [eax], strict byte 0 ; VA=006F92F9
c3_at 0x82dd, 2, je short 0x6f9308 ; VA=006F92FC
c3_at 0x82df, 5, mov eax, dword [dword 0x8fc280] ; VA=006F92FE
c3_at 0x82e4, 2, mov eax, dword [eax] ; VA=006F9303
c3_at 0x82e6, 2, call eax ; VA=006F9305
c3_at 0x82e8, 1, ret ; VA=006F9307
c3_at 0x82e9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9308
c3_at 0x82eb, 1, ret ; VA=006F930A
opaque 0x82ec, 0x2f870b, 0x1
c3_at 0x82ed, 5, mov eax, dword [dword 0x8fbd38] ; VA=006F930C
c3_at 0x82f2, 3, cmp dword [eax], strict byte 0 ; VA=006F9311
c3_at 0x82f5, 2, je short 0x6f9320 ; VA=006F9314
c3_at 0x82f7, 5, mov eax, dword [dword 0x8fbd38] ; VA=006F9316
c3_at 0x82fc, 2, mov eax, dword [eax] ; VA=006F931B
c3_at 0x82fe, 2, call eax ; VA=006F931D
c3_at 0x8300, 1, ret ; VA=006F931F
c3_at 0x8301, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9320
c3_at 0x8303, 1, ret ; VA=006F9322
opaque 0x8304, 0x2f8723, 0x1
c3_at 0x8305, 5, mov eax, dword [dword 0x8fc2a0] ; VA=006F9324
c3_at 0x830a, 3, cmp dword [eax], strict byte 0 ; VA=006F9329
c3_at 0x830d, 2, je short 0x6f9338 ; VA=006F932C
c3_at 0x830f, 5, mov eax, dword [dword 0x8fc2a0] ; VA=006F932E
c3_at 0x8314, 2, mov eax, dword [eax] ; VA=006F9333
c3_at 0x8316, 2, call eax ; VA=006F9335
c3_at 0x8318, 1, ret ; VA=006F9337
c3_at 0x8319, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9338
c3_at 0x831b, 1, ret ; VA=006F933A
opaque 0x831c, 0x2f873b, 0x1
c3_at 0x831d, 1, push ebp ; VA=006F933C
c3_at 0x831e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F933D
c3_at 0x8320, 3, add esp, strict byte -8 ; VA=006F933F
c3_at 0x8323, 1, push ebx ; VA=006F9342
c3_at 0x8324, 1, push esi ; VA=006F9343
c3_at 0x8325, 1, push edi ; VA=006F9344
c3_at 0x8326, 3, mov edi, dword [byte ebp + 0x10] ; VA=006F9345
c3_at 0x8329, 3, mov esi, dword [byte ebp + 0xc] ; VA=006F9348
c3_at 0x832c, 3, mov ebx, dword [byte ebp + 8] ; VA=006F934B
c3_at 0x832f, 5, mov eax, dword [dword 0x8fba70] ; VA=006F934E
c3_at 0x8334, 3, cmp dword [eax], strict byte 0 ; VA=006F9353
c3_at 0x8337, 2, je short 0x6f9399 ; VA=006F9356
c3_at 0x8339, 3, lea eax, [byte ebp - 8] ; VA=006F9358
c3_at 0x833c, 1, push eax ; VA=006F935B
c3_at 0x833d, 5, mov eax, dword [dword 0x8fba70] ; VA=006F935C
c3_at 0x8342, 2, mov eax, dword [eax] ; VA=006F9361
c3_at 0x8344, 2, call eax ; VA=006F9363
c3_at 0x8346, 1, pop ecx ; VA=006F9365
c3_at 0x8347, 3, lea eax, [byte ebp - 8] ; VA=006F9366
c3_at 0x834a, 5, call near 0x6ecbe8 ; VA=006F9369
c3_at 0x834f, 2, mov dword [ebx], eax ; VA=006F936E
c3_at 0x8351, 3, lea eax, [byte ebp - 8] ; VA=006F9370
c3_at 0x8354, 5, call near 0x6ecbec ; VA=006F9373
c3_at 0x8359, 2, mov dword [esi], eax ; VA=006F9378
c3_at 0x835b, 3, lea eax, [byte ebp - 8] ; VA=006F937A
c3_at 0x835e, 5, call near 0x6ecc04 ; VA=006F937D
c3_at 0x8363, 3, and eax, strict byte 0x7f ; VA=006F9382
c3_at 0x8366, 2, mov dword [edi], eax ; VA=006F9385
c3_at 0x8368, 3, lea eax, [byte ebp - 8] ; VA=006F9387
c3_at 0x836b, 5, call near 0x6ecc0c ; VA=006F938A
c3_at 0x8370, 3, and eax, strict byte 0x7f ; VA=006F938F
c3_at 0x8373, 3, mov edx, dword [byte ebp + 0x14] ; VA=006F9392
c3_at 0x8376, 2, mov dword [edx], eax ; VA=006F9395
c3_at 0x8378, 2, jmp short 0x6f93ac ; VA=006F9397
c3_at 0x837a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9399
c3_at 0x837c, 2, mov dword [ebx], eax ; VA=006F939B
c3_at 0x837e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F939D
c3_at 0x8380, 2, mov dword [esi], eax ; VA=006F939F
c3_at 0x8382, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F93A1
c3_at 0x8384, 2, mov dword [edi], eax ; VA=006F93A3
c3_at 0x8386, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F93A5
c3_at 0x8389, 2, c3rr 0x33, edx, edx ; xor edx, edx ; VA=006F93A8
c3_at 0x838b, 2, mov dword [eax], edx ; VA=006F93AA
c3_at 0x838d, 1, pop edi ; VA=006F93AC
c3_at 0x838e, 1, pop esi ; VA=006F93AD
c3_at 0x838f, 1, pop ebx ; VA=006F93AE
c3_at 0x8390, 1, pop ecx ; VA=006F93AF
c3_at 0x8391, 1, pop ecx ; VA=006F93B0
c3_at 0x8392, 1, pop ebp ; VA=006F93B1
c3_at 0x8393, 3, ret 0x10 ; VA=006F93B2
opaque 0x8396, 0x2f87b5, 0x3
c3_at 0x8399, 1, push ebp ; VA=006F93B8
c3_at 0x839a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F93B9
c3_at 0x839c, 3, add esp, strict byte -8 ; VA=006F93BB
c3_at 0x839f, 1, push ebx ; VA=006F93BE
c3_at 0x83a0, 3, mov ebx, dword [byte ebp + 8] ; VA=006F93BF
c3_at 0x83a3, 5, mov eax, dword [dword 0x8fba70] ; VA=006F93C2
c3_at 0x83a8, 3, cmp dword [eax], strict byte 0 ; VA=006F93C7
c3_at 0x83ab, 2, je short 0x6f93f8 ; VA=006F93CA
c3_at 0x83ad, 3, cmp dword [ebx], strict byte 0 ; VA=006F93CC
c3_at 0x83b0, 2, jne short 0x6f93dd ; VA=006F93CF
c3_at 0x83b2, 5, mov eax, strict dword 8 ; VA=006F93D1
c3_at 0x83b7, 5, call near 0x402e7c ; VA=006F93D6
c3_at 0x83bc, 2, mov dword [ebx], eax ; VA=006F93DB
c3_at 0x83be, 3, lea eax, [byte ebp - 8] ; VA=006F93DD
c3_at 0x83c1, 1, push eax ; VA=006F93E0
c3_at 0x83c2, 5, mov eax, dword [dword 0x8fba70] ; VA=006F93E1
c3_at 0x83c7, 2, mov eax, dword [eax] ; VA=006F93E6
c3_at 0x83c9, 2, call eax ; VA=006F93E8
c3_at 0x83cb, 1, pop ecx ; VA=006F93EA
c3_at 0x83cc, 2, mov eax, dword [ebx] ; VA=006F93EB
c3_at 0x83ce, 3, mov edx, dword [byte ebp - 8] ; VA=006F93ED
c3_at 0x83d1, 2, mov dword [eax], edx ; VA=006F93F0
c3_at 0x83d3, 3, mov edx, dword [byte ebp - 4] ; VA=006F93F2
c3_at 0x83d6, 3, mov dword [byte eax + 4], edx ; VA=006F93F5
c3_at 0x83d9, 1, pop ebx ; VA=006F93F8
c3_at 0x83da, 1, pop ecx ; VA=006F93F9
c3_at 0x83db, 1, pop ecx ; VA=006F93FA
c3_at 0x83dc, 1, pop ebp ; VA=006F93FB
c3_at 0x83dd, 3, ret 4 ; VA=006F93FC
opaque 0x83e0, 0x2f87ff, 0x1
c3_at 0x83e1, 1, push ebp ; VA=006F9400
c3_at 0x83e2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9401
c3_at 0x83e4, 3, mov eax, dword [byte ebp + 8] ; VA=006F9403
c3_at 0x83e7, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006F9406
c3_at 0x83e9, 2, je short 0x6f9411 ; VA=006F9408
c3_at 0x83eb, 5, call near 0x6ecbe8 ; VA=006F940A
c3_at 0x83f0, 2, jmp short 0x6f9413 ; VA=006F940F
c3_at 0x83f2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9411
c3_at 0x83f4, 1, pop ebp ; VA=006F9413
c3_at 0x83f5, 3, ret 4 ; VA=006F9414
    D7_linker_align 1
c3_at 0x83f9, 1, push ebp ; VA=006F9418
c3_at 0x83fa, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9419
c3_at 0x83fc, 3, mov eax, dword [byte ebp + 8] ; VA=006F941B
c3_at 0x83ff, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006F941E
c3_at 0x8401, 2, je short 0x6f9429 ; VA=006F9420
c3_at 0x8403, 5, call near 0x6ecbec ; VA=006F9422
c3_at 0x8408, 2, jmp short 0x6f942b ; VA=006F9427
c3_at 0x840a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9429
c3_at 0x840c, 1, pop ebp ; VA=006F942B
c3_at 0x840d, 3, ret 4 ; VA=006F942C
    D7_linker_align 1
c3_at 0x8411, 1, push ebp ; VA=006F9430
c3_at 0x8412, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9431
c3_at 0x8414, 1, push ebx ; VA=006F9433
c3_at 0x8415, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9434
c3_at 0x8418, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9437
c3_at 0x841a, 2, je short 0x6f9447 ; VA=006F9439
c3_at 0x841c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F943B
c3_at 0x841e, 5, call near 0x6ecc04 ; VA=006F943D
c3_at 0x8423, 3, and eax, strict byte 0x7f ; VA=006F9442
c3_at 0x8426, 2, jmp short 0x6f9449 ; VA=006F9445
c3_at 0x8428, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9447
c3_at 0x842a, 1, pop ebx ; VA=006F9449
c3_at 0x842b, 1, pop ebp ; VA=006F944A
c3_at 0x842c, 3, ret 4 ; VA=006F944B
    D7_linker_align 2
c3_at 0x8431, 1, push ebp ; VA=006F9450
c3_at 0x8432, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9451
c3_at 0x8434, 1, push ebx ; VA=006F9453
c3_at 0x8435, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9454
c3_at 0x8438, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9457
c3_at 0x843a, 2, je short 0x6f9467 ; VA=006F9459
c3_at 0x843c, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F945B
c3_at 0x843e, 5, call near 0x6ecc0c ; VA=006F945D
c3_at 0x8443, 3, and eax, strict byte 0x7f ; VA=006F9462
c3_at 0x8446, 2, jmp short 0x6f9469 ; VA=006F9465
c3_at 0x8448, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9467
c3_at 0x844a, 1, pop ebx ; VA=006F9469
c3_at 0x844b, 1, pop ebp ; VA=006F946A
c3_at 0x844c, 3, ret 4 ; VA=006F946B
opaque 0x844f, 0x2f886e, 0x2
c3_at 0x8451, 1, push ebp ; VA=006F9470
c3_at 0x8452, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9471
c3_at 0x8454, 5, mov eax, dword [dword 0x8fc66c] ; VA=006F9473
c3_at 0x8459, 3, cmp dword [eax], strict byte 0 ; VA=006F9478
c3_at 0x845c, 2, je short 0x6f94aa ; VA=006F947B
c3_at 0x845e, 3, mov al, byte [byte ebp + 0x1c] ; VA=006F947D
c3_at 0x8461, 1, push eax ; VA=006F9480
c3_at 0x8462, 4, mov ax, word [byte ebp + 0x18] ; VA=006F9481
c3_at 0x8466, 1, push eax ; VA=006F9485
c3_at 0x8467, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F9486
c3_at 0x846a, 1, push eax ; VA=006F9489
c3_at 0x846b, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F948A
c3_at 0x846e, 3, push dword [byte eax + 4] ; VA=006F948D
c3_at 0x8471, 2, push dword [eax] ; VA=006F9490
c3_at 0x8473, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9492
c3_at 0x8476, 1, push eax ; VA=006F9495
c3_at 0x8477, 3, mov eax, dword [byte ebp + 8] ; VA=006F9496
c3_at 0x847a, 2, mov eax, dword [eax] ; VA=006F9499
c3_at 0x847c, 1, push eax ; VA=006F949B
c3_at 0x847d, 5, mov eax, dword [dword 0x8fc66c] ; VA=006F949C
c3_at 0x8482, 2, mov eax, dword [eax] ; VA=006F94A1
c3_at 0x8484, 2, call eax ; VA=006F94A3
c3_at 0x8486, 3, add esp, strict byte 0x1c ; VA=006F94A5
c3_at 0x8489, 2, jmp short 0x6f94ac ; VA=006F94A8
c3_at 0x848b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F94AA
c3_at 0x848d, 1, pop ebp ; VA=006F94AC
c3_at 0x848e, 3, ret 0x18 ; VA=006F94AD
c3_at 0x8491, 1, push ebp ; VA=006F94B0
c3_at 0x8492, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F94B1
c3_at 0x8494, 5, mov eax, dword [dword 0x8fbea4] ; VA=006F94B3
c3_at 0x8499, 3, cmp dword [eax], strict byte 0 ; VA=006F94B8
c3_at 0x849c, 2, je short 0x6f94d2 ; VA=006F94BB
c3_at 0x849e, 4, mov ax, word [byte ebp + 0xc] ; VA=006F94BD
c3_at 0x84a2, 1, push eax ; VA=006F94C1
c3_at 0x84a3, 3, mov eax, dword [byte ebp + 8] ; VA=006F94C2
c3_at 0x84a6, 1, push eax ; VA=006F94C5
c3_at 0x84a7, 5, mov eax, dword [dword 0x8fbea4] ; VA=006F94C6
c3_at 0x84ac, 2, mov eax, dword [eax] ; VA=006F94CB
c3_at 0x84ae, 2, call eax ; VA=006F94CD
c3_at 0x84b0, 3, add esp, strict byte 8 ; VA=006F94CF
c3_at 0x84b3, 1, pop ebp ; VA=006F94D2
c3_at 0x84b4, 3, ret 8 ; VA=006F94D3
opaque 0x84b7, 0x2f88d6, 0x2
c3_at 0x84b9, 1, push ebp ; VA=006F94D8
c3_at 0x84ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F94D9
c3_at 0x84bc, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F94DB
c3_at 0x84bf, 5, call near 0x4058b0 ; VA=006F94DE
c3_at 0x84c4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F94E3
c3_at 0x84c6, 1, push ebp ; VA=006F94E5
c3_at 0x84c7, 5, push strict dword 0x6f9532 ; VA=006F94E6
c3_at 0x84cc, 3, push dword fs:[eax] ; VA=006F94EB
c3_at 0x84cf, 3, mov dword fs:[eax], esp ; VA=006F94EE
c3_at 0x84d2, 5, mov eax, dword [dword 0x8fbb58] ; VA=006F94F1
c3_at 0x84d7, 3, cmp dword [eax], strict byte 0 ; VA=006F94F6
c3_at 0x84da, 2, je short 0x6f951c ; VA=006F94F9
c3_at 0x84dc, 3, lea eax, [byte ebp + 0x10] ; VA=006F94FB
c3_at 0x84df, 5, call near 0x405918 ; VA=006F94FE
c3_at 0x84e4, 1, push eax ; VA=006F9503
c3_at 0x84e5, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9504
c3_at 0x84e8, 1, push eax ; VA=006F9507
c3_at 0x84e9, 3, mov eax, dword [byte ebp + 8] ; VA=006F9508
c3_at 0x84ec, 3, push dword [byte eax + 4] ; VA=006F950B
c3_at 0x84ef, 2, push dword [eax] ; VA=006F950E
c3_at 0x84f1, 5, mov eax, dword [dword 0x8fbb58] ; VA=006F9510
c3_at 0x84f6, 2, mov eax, dword [eax] ; VA=006F9515
c3_at 0x84f8, 2, call eax ; VA=006F9517
c3_at 0x84fa, 3, add esp, strict byte 0x10 ; VA=006F9519
c3_at 0x84fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F951C
c3_at 0x84ff, 1, pop edx ; VA=006F951E
c3_at 0x8500, 1, pop ecx ; VA=006F951F
c3_at 0x8501, 1, pop ecx ; VA=006F9520
c3_at 0x8502, 3, mov dword fs:[eax], edx ; VA=006F9521
c3_at 0x8505, 5, push strict dword 0x6f9539 ; VA=006F9524
c3_at 0x850a, 3, lea eax, [byte ebp + 0x10] ; VA=006F9529
c3_at 0x850d, 5, call near 0x405400 ; VA=006F952C
c3_at 0x8512, 1, ret ; VA=006F9531
c3_at 0x8513, 5, jmp near 0x404d1c ; VA=006F9532
c3_at 0x8518, 2, jmp short 0x6f9529 ; VA=006F9537
c3_at 0x851a, 1, pop ebp ; VA=006F9539
c3_at 0x851b, 3, ret 0xc ; VA=006F953A
opaque 0x851e, 0x2f893d, 0x3
c3_at 0x8521, 1, push ebp ; VA=006F9540
c3_at 0x8522, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9541
c3_at 0x8524, 1, push ebx ; VA=006F9543
c3_at 0x8525, 1, push esi ; VA=006F9544
c3_at 0x8526, 3, mov esi, dword [byte ebp + 0xc] ; VA=006F9545
c3_at 0x8529, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9548
c3_at 0x852c, 5, mov eax, dword [dword 0x8fc350] ; VA=006F954B
c3_at 0x8531, 3, cmp dword [eax], strict byte 0 ; VA=006F9550
c3_at 0x8534, 2, je short 0x6f9575 ; VA=006F9553
c3_at 0x8536, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F9555
c3_at 0x8538, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006F9557
c3_at 0x853a, 5, call near 0x405a4c ; VA=006F9559
c3_at 0x853f, 1, push esi ; VA=006F955E
c3_at 0x8540, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F955F
c3_at 0x8542, 5, call near 0x405918 ; VA=006F9561
c3_at 0x8547, 1, push eax ; VA=006F9566
c3_at 0x8548, 5, mov eax, dword [dword 0x8fc350] ; VA=006F9567
c3_at 0x854d, 2, mov eax, dword [eax] ; VA=006F956C
c3_at 0x854f, 2, call eax ; VA=006F956E
c3_at 0x8551, 3, add esp, strict byte 8 ; VA=006F9570
c3_at 0x8554, 2, jmp short 0x6f9577 ; VA=006F9573
c3_at 0x8556, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9575
c3_at 0x8558, 1, pop esi ; VA=006F9577
c3_at 0x8559, 1, pop ebx ; VA=006F9578
c3_at 0x855a, 1, pop ebp ; VA=006F9579
c3_at 0x855b, 3, ret 8 ; VA=006F957A
opaque 0x855e, 0x2f897d, 0x3
c3_at 0x8561, 5, mov eax, dword [dword 0x8fc7c8] ; VA=006F9580
c3_at 0x8566, 3, cmp dword [eax], strict byte 0 ; VA=006F9585
c3_at 0x8569, 2, je short 0x6f9593 ; VA=006F9588
c3_at 0x856b, 5, mov eax, dword [dword 0x8fc7c8] ; VA=006F958A
c3_at 0x8570, 2, mov eax, dword [eax] ; VA=006F958F
c3_at 0x8572, 2, call eax ; VA=006F9591
c3_at 0x8574, 1, ret ; VA=006F9593
c3_at 0x8575, 5, mov eax, dword [dword 0x8fc29c] ; VA=006F9594
c3_at 0x857a, 3, cmp dword [eax], strict byte 0 ; VA=006F9599
c3_at 0x857d, 2, je short 0x6f95a7 ; VA=006F959C
c3_at 0x857f, 5, mov eax, dword [dword 0x8fc29c] ; VA=006F959E
c3_at 0x8584, 2, mov eax, dword [eax] ; VA=006F95A3
c3_at 0x8586, 2, call eax ; VA=006F95A5
c3_at 0x8588, 1, ret ; VA=006F95A7
c3_at 0x8589, 1, push ebp ; VA=006F95A8
c3_at 0x858a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F95A9
c3_at 0x858c, 5, mov eax, dword [dword 0x8fc3e0] ; VA=006F95AB
c3_at 0x8591, 3, cmp dword [eax], strict byte 0 ; VA=006F95B0
c3_at 0x8594, 2, je short 0x6f95d2 ; VA=006F95B3
c3_at 0x8596, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F95B5
c3_at 0x8599, 1, push eax ; VA=006F95B8
c3_at 0x859a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F95B9
c3_at 0x859d, 1, push eax ; VA=006F95BC
c3_at 0x859e, 3, mov eax, dword [byte ebp + 8] ; VA=006F95BD
c3_at 0x85a1, 1, push eax ; VA=006F95C0
c3_at 0x85a2, 5, mov eax, dword [dword 0x8fc3e0] ; VA=006F95C1
c3_at 0x85a7, 2, mov eax, dword [eax] ; VA=006F95C6
c3_at 0x85a9, 2, call eax ; VA=006F95C8
c3_at 0x85ab, 3, add esp, strict byte 0xc ; VA=006F95CA
c3_at 0x85ae, 3, and eax, strict byte 0x7f ; VA=006F95CD
c3_at 0x85b1, 2, jmp short 0x6f95d4 ; VA=006F95D0
c3_at 0x85b3, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F95D2
c3_at 0x85b5, 1, pop ebp ; VA=006F95D4
c3_at 0x85b6, 3, ret 0xc ; VA=006F95D5
c3_at 0x85b9, 1, push ebp ; VA=006F95D8
c3_at 0x85ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F95D9
c3_at 0x85bc, 5, mov eax, dword [dword 0x8fc608] ; VA=006F95DB
c3_at 0x85c1, 3, cmp dword [eax], strict byte 0 ; VA=006F95E0
c3_at 0x85c4, 2, je short 0x6f961e ; VA=006F95E3
c3_at 0x85c6, 3, mov eax, dword [byte ebp + 0x28] ; VA=006F95E5
c3_at 0x85c9, 1, push eax ; VA=006F95E8
c3_at 0x85ca, 3, mov eax, dword [byte ebp + 0x24] ; VA=006F95E9
c3_at 0x85cd, 1, push eax ; VA=006F95EC
c3_at 0x85ce, 3, mov eax, dword [byte ebp + 0x20] ; VA=006F95ED
c3_at 0x85d1, 1, push eax ; VA=006F95F0
c3_at 0x85d2, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006F95F1
c3_at 0x85d5, 2, mov eax, dword [eax] ; VA=006F95F4
c3_at 0x85d7, 1, push eax ; VA=006F95F6
c3_at 0x85d8, 3, mov al, byte [byte ebp + 0x18] ; VA=006F95F7
c3_at 0x85db, 1, push eax ; VA=006F95FA
c3_at 0x85dc, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F95FB
c3_at 0x85df, 1, push eax ; VA=006F95FE
c3_at 0x85e0, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F95FF
c3_at 0x85e3, 1, push eax ; VA=006F9602
c3_at 0x85e4, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9603
c3_at 0x85e7, 2, mov eax, dword [eax] ; VA=006F9606
c3_at 0x85e9, 1, push eax ; VA=006F9608
c3_at 0x85ea, 3, mov al, byte [byte ebp + 8] ; VA=006F9609
c3_at 0x85ed, 1, push eax ; VA=006F960C
c3_at 0x85ee, 5, mov eax, dword [dword 0x8fc608] ; VA=006F960D
c3_at 0x85f3, 2, mov eax, dword [eax] ; VA=006F9612
c3_at 0x85f5, 2, call eax ; VA=006F9614
c3_at 0x85f7, 3, add esp, strict byte 0x24 ; VA=006F9616
c3_at 0x85fa, 3, and eax, strict byte 0x7f ; VA=006F9619
c3_at 0x85fd, 2, jmp short 0x6f9620 ; VA=006F961C
c3_at 0x85ff, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F961E
c3_at 0x8601, 1, pop ebp ; VA=006F9620
c3_at 0x8602, 3, ret 0x24 ; VA=006F9621
c3_at 0x8605, 1, push ebp ; VA=006F9624
c3_at 0x8606, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9625
c3_at 0x8608, 5, mov eax, dword [dword 0x8fc484] ; VA=006F9627
c3_at 0x860d, 3, cmp dword [eax], strict byte 0 ; VA=006F962C
c3_at 0x8610, 2, je short 0x6f965c ; VA=006F962F
c3_at 0x8612, 3, mov eax, dword [byte ebp + 0x1c] ; VA=006F9631
c3_at 0x8615, 1, push eax ; VA=006F9634
c3_at 0x8616, 3, mov eax, dword [byte ebp + 0x18] ; VA=006F9635
c3_at 0x8619, 1, push eax ; VA=006F9638
c3_at 0x861a, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F9639
c3_at 0x861d, 1, push eax ; VA=006F963C
c3_at 0x861e, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F963D
c3_at 0x8621, 2, mov eax, dword [eax] ; VA=006F9640
c3_at 0x8623, 1, push eax ; VA=006F9642
c3_at 0x8624, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9643
c3_at 0x8627, 1, push eax ; VA=006F9646
c3_at 0x8628, 3, mov eax, dword [byte ebp + 8] ; VA=006F9647
c3_at 0x862b, 1, push eax ; VA=006F964A
c3_at 0x862c, 5, mov eax, dword [dword 0x8fc484] ; VA=006F964B
c3_at 0x8631, 2, mov eax, dword [eax] ; VA=006F9650
c3_at 0x8633, 2, call eax ; VA=006F9652
c3_at 0x8635, 3, add esp, strict byte 0x18 ; VA=006F9654
c3_at 0x8638, 3, and eax, strict byte 0x7f ; VA=006F9657
c3_at 0x863b, 2, jmp short 0x6f965e ; VA=006F965A
c3_at 0x863d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F965C
c3_at 0x863f, 1, pop ebp ; VA=006F965E
c3_at 0x8640, 3, ret 0x18 ; VA=006F965F
opaque 0x8643, 0x2f8a62, 0x2
c3_at 0x8645, 5, mov eax, dword [dword 0x8fcccc] ; VA=006F9664
c3_at 0x864a, 3, cmp dword [eax], strict byte 0 ; VA=006F9669
c3_at 0x864d, 2, je short 0x6f9678 ; VA=006F966C
c3_at 0x864f, 5, mov eax, dword [dword 0x8fcccc] ; VA=006F966E
c3_at 0x8654, 2, mov eax, dword [eax] ; VA=006F9673
c3_at 0x8656, 2, call eax ; VA=006F9675
c3_at 0x8658, 1, ret ; VA=006F9677
c3_at 0x8659, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9678
c3_at 0x865b, 1, ret ; VA=006F967A
opaque 0x865c, 0x2f8a7b, 0x1
c3_at 0x865d, 1, push ebp ; VA=006F967C
c3_at 0x865e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F967D
c3_at 0x8660, 5, mov eax, dword [dword 0x8fc7a8] ; VA=006F967F
c3_at 0x8665, 3, cmp dword [eax], strict byte 0 ; VA=006F9684
c3_at 0x8668, 2, je short 0x6f96a5 ; VA=006F9687
c3_at 0x866a, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9689
c3_at 0x866d, 1, push eax ; VA=006F968C
c3_at 0x866e, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F968D
c3_at 0x8671, 1, push eax ; VA=006F9690
c3_at 0x8672, 3, mov eax, dword [byte ebp + 8] ; VA=006F9691
c3_at 0x8675, 2, mov eax, dword [eax] ; VA=006F9694
c3_at 0x8677, 1, push eax ; VA=006F9696
c3_at 0x8678, 5, mov eax, dword [dword 0x8fc7a8] ; VA=006F9697
c3_at 0x867d, 2, mov eax, dword [eax] ; VA=006F969C
c3_at 0x867f, 2, call eax ; VA=006F969E
c3_at 0x8681, 3, add esp, strict byte 0xc ; VA=006F96A0
c3_at 0x8684, 2, jmp short 0x6f96a7 ; VA=006F96A3
c3_at 0x8686, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F96A5
c3_at 0x8688, 1, pop ebp ; VA=006F96A7
c3_at 0x8689, 3, ret 0xc ; VA=006F96A8
opaque 0x868c, 0x2f8aab, 0x1
c3_at 0x868d, 1, push ebp ; VA=006F96AC
c3_at 0x868e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F96AD
c3_at 0x8690, 5, mov eax, dword [dword 0x8fbc5c] ; VA=006F96AF
c3_at 0x8695, 3, cmp dword [eax], strict byte 0 ; VA=006F96B4
c3_at 0x8698, 2, je short 0x6f96da ; VA=006F96B7
c3_at 0x869a, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F96B9
c3_at 0x869d, 3, push dword [byte eax + 4] ; VA=006F96BC
c3_at 0x86a0, 2, push dword [eax] ; VA=006F96BF
c3_at 0x86a2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F96C1
c3_at 0x86a5, 1, push eax ; VA=006F96C4
c3_at 0x86a6, 3, mov eax, dword [byte ebp + 8] ; VA=006F96C5
c3_at 0x86a9, 1, push eax ; VA=006F96C8
c3_at 0x86aa, 5, mov eax, dword [dword 0x8fbc5c] ; VA=006F96C9
c3_at 0x86af, 2, mov eax, dword [eax] ; VA=006F96CE
c3_at 0x86b1, 2, call eax ; VA=006F96D0
c3_at 0x86b3, 3, add esp, strict byte 0x10 ; VA=006F96D2
c3_at 0x86b6, 3, and eax, strict byte 0x7f ; VA=006F96D5
c3_at 0x86b9, 2, jmp short 0x6f96dc ; VA=006F96D8
c3_at 0x86bb, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F96DA
c3_at 0x86bd, 1, pop ebp ; VA=006F96DC
c3_at 0x86be, 3, ret 0xc ; VA=006F96DD
c3_at 0x86c1, 1, push ebp ; VA=006F96E0
c3_at 0x86c2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F96E1
c3_at 0x86c4, 5, mov eax, dword [dword 0x8fcd94] ; VA=006F96E3
c3_at 0x86c9, 3, cmp dword [eax], strict byte 0 ; VA=006F96E8
c3_at 0x86cc, 2, je short 0x6f9701 ; VA=006F96EB
c3_at 0x86ce, 3, mov eax, dword [byte ebp + 8] ; VA=006F96ED
c3_at 0x86d1, 3, push dword [byte eax + 4] ; VA=006F96F0
c3_at 0x86d4, 2, push dword [eax] ; VA=006F96F3
c3_at 0x86d6, 5, mov eax, dword [dword 0x8fcd94] ; VA=006F96F5
c3_at 0x86db, 2, mov eax, dword [eax] ; VA=006F96FA
c3_at 0x86dd, 2, call eax ; VA=006F96FC
c3_at 0x86df, 3, add esp, strict byte 8 ; VA=006F96FE
c3_at 0x86e2, 1, pop ebp ; VA=006F9701
c3_at 0x86e3, 3, ret 4 ; VA=006F9702
opaque 0x86e6, 0x2f8b05, 0x3
c3_at 0x86e9, 1, push ebp ; VA=006F9708
c3_at 0x86ea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9709
c3_at 0x86ec, 5, mov eax, dword [dword 0x8fc480] ; VA=006F970B
c3_at 0x86f1, 3, cmp dword [eax], strict byte 0 ; VA=006F9710
c3_at 0x86f4, 2, je short 0x6f9723 ; VA=006F9713
c3_at 0x86f6, 3, mov eax, dword [byte ebp + 8] ; VA=006F9715
c3_at 0x86f9, 1, push eax ; VA=006F9718
c3_at 0x86fa, 5, mov eax, dword [dword 0x8fc480] ; VA=006F9719
c3_at 0x86ff, 2, mov eax, dword [eax] ; VA=006F971E
c3_at 0x8701, 2, call eax ; VA=006F9720
c3_at 0x8703, 1, pop ecx ; VA=006F9722
c3_at 0x8704, 1, pop ebp ; VA=006F9723
c3_at 0x8705, 3, ret 4 ; VA=006F9724
opaque 0x8708, 0x2f8b27, 0x1
c3_at 0x8709, 1, push ebp ; VA=006F9728
c3_at 0x870a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9729
c3_at 0x870c, 5, mov eax, dword [dword 0x8fc134] ; VA=006F972B
c3_at 0x8711, 3, cmp dword [eax], strict byte 0 ; VA=006F9730
c3_at 0x8714, 2, je short 0x6f9752 ; VA=006F9733
c3_at 0x8716, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9735
c3_at 0x8719, 1, push eax ; VA=006F9738
c3_at 0x871a, 3, mov eax, dword [byte ebp + 8] ; VA=006F9739
c3_at 0x871d, 3, push dword [byte eax + 4] ; VA=006F973C
c3_at 0x8720, 2, push dword [eax] ; VA=006F973F
c3_at 0x8722, 5, mov eax, dword [dword 0x8fc134] ; VA=006F9741
c3_at 0x8727, 2, mov eax, dword [eax] ; VA=006F9746
c3_at 0x8729, 2, call eax ; VA=006F9748
c3_at 0x872b, 3, add esp, strict byte 0xc ; VA=006F974A
c3_at 0x872e, 3, and eax, strict byte 0x7f ; VA=006F974D
c3_at 0x8731, 2, jmp short 0x6f9754 ; VA=006F9750
c3_at 0x8733, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9752
c3_at 0x8735, 1, pop ebp ; VA=006F9754
c3_at 0x8736, 3, ret 8 ; VA=006F9755
c3_at 0x8739, 5, mov eax, dword [dword 0x8fbe2c] ; VA=006F9758
c3_at 0x873e, 3, cmp dword [eax], strict byte 0 ; VA=006F975D
c3_at 0x8741, 2, je short 0x6f976c ; VA=006F9760
c3_at 0x8743, 5, mov eax, dword [dword 0x8fbe2c] ; VA=006F9762
c3_at 0x8748, 2, mov eax, dword [eax] ; VA=006F9767
c3_at 0x874a, 2, call eax ; VA=006F9769
c3_at 0x874c, 1, ret ; VA=006F976B
c3_at 0x874d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F976C
c3_at 0x874f, 1, ret ; VA=006F976E
opaque 0x8750, 0x2f8b6f, 0x1
c3_at 0x8751, 1, push ebp ; VA=006F9770
c3_at 0x8752, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9771
c3_at 0x8754, 5, mov eax, dword [dword 0x8fbfbc] ; VA=006F9773
c3_at 0x8759, 3, cmp dword [eax], strict byte 0 ; VA=006F9778
c3_at 0x875c, 2, je short 0x6f979a ; VA=006F977B
c3_at 0x875e, 4, mov ax, word [byte ebp + 0x10] ; VA=006F977D
c3_at 0x8762, 1, push eax ; VA=006F9781
c3_at 0x8763, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9782
c3_at 0x8766, 1, push eax ; VA=006F9785
c3_at 0x8767, 3, mov eax, dword [byte ebp + 8] ; VA=006F9786
c3_at 0x876a, 3, push dword [byte eax + 4] ; VA=006F9789
c3_at 0x876d, 2, push dword [eax] ; VA=006F978C
c3_at 0x876f, 5, mov eax, dword [dword 0x8fbfbc] ; VA=006F978E
c3_at 0x8774, 2, mov eax, dword [eax] ; VA=006F9793
c3_at 0x8776, 2, call eax ; VA=006F9795
c3_at 0x8778, 3, add esp, strict byte 0x10 ; VA=006F9797
c3_at 0x877b, 1, pop ebp ; VA=006F979A
c3_at 0x877c, 3, ret 0xc ; VA=006F979B
opaque 0x877f, 0x2f8b9e, 0x2
c3_at 0x8781, 1, push ebp ; VA=006F97A0
c3_at 0x8782, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F97A1
c3_at 0x8784, 1, push ebx ; VA=006F97A3
c3_at 0x8785, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006F97A4
c3_at 0x8788, 5, mov eax, dword [dword 0x8fba40] ; VA=006F97A7
c3_at 0x878d, 3, cmp dword [eax], strict byte 0 ; VA=006F97AC
c3_at 0x8790, 2, je short 0x6f97df ; VA=006F97AF
c3_at 0x8792, 3, cmp dword [ebx], strict byte 0 ; VA=006F97B1
c3_at 0x8795, 2, jne short 0x6f97c2 ; VA=006F97B4
c3_at 0x8797, 5, mov eax, strict dword 8 ; VA=006F97B6
c3_at 0x879c, 5, call near 0x402e7c ; VA=006F97BB
c3_at 0x87a1, 2, mov dword [ebx], eax ; VA=006F97C0
c3_at 0x87a3, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F97C2
c3_at 0x87a6, 1, push eax ; VA=006F97C5
c3_at 0x87a7, 3, mov eax, dword [byte ebp + 8] ; VA=006F97C6
c3_at 0x87aa, 2, mov eax, dword [eax] ; VA=006F97C9
c3_at 0x87ac, 1, push eax ; VA=006F97CB
c3_at 0x87ad, 5, mov eax, dword [dword 0x8fba40] ; VA=006F97CC
c3_at 0x87b2, 2, mov eax, dword [eax] ; VA=006F97D1
c3_at 0x87b4, 2, call eax ; VA=006F97D3
c3_at 0x87b6, 3, add esp, strict byte 8 ; VA=006F97D5
c3_at 0x87b9, 2, mov ecx, dword [ebx] ; VA=006F97D8
c3_at 0x87bb, 2, mov dword [ecx], eax ; VA=006F97DA
c3_at 0x87bd, 3, mov dword [byte ecx + 4], edx ; VA=006F97DC
c3_at 0x87c0, 1, pop ebx ; VA=006F97DF
c3_at 0x87c1, 1, pop ebp ; VA=006F97E0
c3_at 0x87c2, 3, ret 0xc ; VA=006F97E1
c3_at 0x87c5, 1, push ebp ; VA=006F97E4
c3_at 0x87c6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F97E5
c3_at 0x87c8, 5, mov eax, dword [dword 0x8fbb88] ; VA=006F97E7
c3_at 0x87cd, 3, cmp dword [eax], strict byte 0 ; VA=006F97EC
c3_at 0x87d0, 2, je short 0x6f980d ; VA=006F97EF
c3_at 0x87d2, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F97F1
c3_at 0x87d5, 1, push eax ; VA=006F97F4
c3_at 0x87d6, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F97F5
c3_at 0x87d9, 1, push eax ; VA=006F97F8
c3_at 0x87da, 3, mov eax, dword [byte ebp + 8] ; VA=006F97F9
c3_at 0x87dd, 2, mov eax, dword [eax] ; VA=006F97FC
c3_at 0x87df, 1, push eax ; VA=006F97FE
c3_at 0x87e0, 5, mov eax, dword [dword 0x8fbb88] ; VA=006F97FF
c3_at 0x87e5, 2, mov eax, dword [eax] ; VA=006F9804
c3_at 0x87e7, 2, call eax ; VA=006F9806
c3_at 0x87e9, 3, add esp, strict byte 0xc ; VA=006F9808
c3_at 0x87ec, 2, jmp short 0x6f980f ; VA=006F980B
c3_at 0x87ee, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F980D
c3_at 0x87f0, 1, pop ebp ; VA=006F980F
c3_at 0x87f1, 3, ret 0xc ; VA=006F9810
    D7_linker_align 1
c3_at 0x87f5, 1, push ebp ; VA=006F9814
c3_at 0x87f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9815
c3_at 0x87f8, 5, mov eax, dword [dword 0x8fba3c] ; VA=006F9817
c3_at 0x87fd, 3, cmp dword [eax], strict byte 0 ; VA=006F981C
c3_at 0x8800, 2, je short 0x6f9837 ; VA=006F981F
c3_at 0x8802, 3, mov al, byte [byte ebp + 0xc] ; VA=006F9821
c3_at 0x8805, 1, push eax ; VA=006F9824
c3_at 0x8806, 3, mov eax, dword [byte ebp + 8] ; VA=006F9825
c3_at 0x8809, 1, push eax ; VA=006F9828
c3_at 0x880a, 5, mov eax, dword [dword 0x8fba3c] ; VA=006F9829
c3_at 0x880f, 2, mov eax, dword [eax] ; VA=006F982E
c3_at 0x8811, 2, call eax ; VA=006F9830
c3_at 0x8813, 3, add esp, strict byte 8 ; VA=006F9832
c3_at 0x8816, 2, jmp short 0x6f9839 ; VA=006F9835
c3_at 0x8818, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9837
c3_at 0x881a, 1, pop ebp ; VA=006F9839
c3_at 0x881b, 3, ret 8 ; VA=006F983A
opaque 0x881e, 0x2f8c3d, 0x3
c3_at 0x8821, 5, mov eax, dword [dword 0x8fc988] ; VA=006F9840
c3_at 0x8826, 3, cmp dword [eax], strict byte 0 ; VA=006F9845
c3_at 0x8829, 2, je short 0x6f9854 ; VA=006F9848
c3_at 0x882b, 5, mov eax, dword [dword 0x8fc988] ; VA=006F984A
c3_at 0x8830, 2, mov eax, dword [eax] ; VA=006F984F
c3_at 0x8832, 2, call eax ; VA=006F9851
c3_at 0x8834, 1, ret ; VA=006F9853
c3_at 0x8835, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9854
c3_at 0x8837, 1, ret ; VA=006F9856
opaque 0x8838, 0x2f8c57, 0x1
c3_at 0x8839, 5, mov eax, dword [dword 0x8fc928] ; VA=006F9858
c3_at 0x883e, 3, cmp dword [eax], strict byte 0 ; VA=006F985D
c3_at 0x8841, 2, je short 0x6f986c ; VA=006F9860
c3_at 0x8843, 5, mov eax, dword [dword 0x8fc928] ; VA=006F9862
c3_at 0x8848, 2, mov eax, dword [eax] ; VA=006F9867
c3_at 0x884a, 2, call eax ; VA=006F9869
c3_at 0x884c, 1, ret ; VA=006F986B
c3_at 0x884d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F986C
c3_at 0x884f, 1, ret ; VA=006F986E
opaque 0x8850, 0x2f8c6f, 0x1
c3_at 0x8851, 1, push ebp ; VA=006F9870
c3_at 0x8852, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9871
c3_at 0x8854, 1, push ebx ; VA=006F9873
c3_at 0x8855, 3, mov eax, dword [byte ebp + 8] ; VA=006F9874
c3_at 0x8858, 5, call near 0x4058b0 ; VA=006F9877
c3_at 0x885d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F987C
c3_at 0x885f, 1, push ebp ; VA=006F987E
c3_at 0x8860, 5, push strict dword 0x6f98c9 ; VA=006F987F
c3_at 0x8865, 3, push dword fs:[eax] ; VA=006F9884
c3_at 0x8868, 3, mov dword fs:[eax], esp ; VA=006F9887
c3_at 0x886b, 5, mov eax, dword [dword 0x8fc0c0] ; VA=006F988A
c3_at 0x8870, 3, cmp dword [eax], strict byte 0 ; VA=006F988F
c3_at 0x8873, 2, je short 0x6f98b1 ; VA=006F9892
c3_at 0x8875, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9894
c3_at 0x8878, 1, push eax ; VA=006F9897
c3_at 0x8879, 3, lea eax, [byte ebp + 8] ; VA=006F9898
c3_at 0x887c, 5, call near 0x405918 ; VA=006F989B
c3_at 0x8881, 1, push eax ; VA=006F98A0
c3_at 0x8882, 5, mov eax, dword [dword 0x8fc0c0] ; VA=006F98A1
c3_at 0x8887, 2, mov eax, dword [eax] ; VA=006F98A6
c3_at 0x8889, 2, call eax ; VA=006F98A8
c3_at 0x888b, 3, add esp, strict byte 8 ; VA=006F98AA
c3_at 0x888e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F98AD
c3_at 0x8890, 2, jmp short 0x6f98b3 ; VA=006F98AF
c3_at 0x8892, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F98B1
c3_at 0x8894, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F98B3
c3_at 0x8896, 1, pop edx ; VA=006F98B5
c3_at 0x8897, 1, pop ecx ; VA=006F98B6
c3_at 0x8898, 1, pop ecx ; VA=006F98B7
c3_at 0x8899, 3, mov dword fs:[eax], edx ; VA=006F98B8
c3_at 0x889c, 5, push strict dword 0x6f98d0 ; VA=006F98BB
c3_at 0x88a1, 3, lea eax, [byte ebp + 8] ; VA=006F98C0
c3_at 0x88a4, 5, call near 0x405400 ; VA=006F98C3
c3_at 0x88a9, 1, ret ; VA=006F98C8
opaque 0x88aa, 0x2f8cc9, 0xf
c3_at 0x88b9, 1, push ebp ; VA=006F98D8
c3_at 0x88ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F98D9
c3_at 0x88bc, 1, push ebx ; VA=006F98DB
c3_at 0x88bd, 3, mov eax, dword [byte ebp + 8] ; VA=006F98DC
c3_at 0x88c0, 5, call near 0x4058b0 ; VA=006F98DF
c3_at 0x88c5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F98E4
c3_at 0x88c7, 1, push ebp ; VA=006F98E6
c3_at 0x88c8, 5, push strict dword 0x6f9931 ; VA=006F98E7
c3_at 0x88cd, 3, push dword fs:[eax] ; VA=006F98EC
c3_at 0x88d0, 3, mov dword fs:[eax], esp ; VA=006F98EF
c3_at 0x88d3, 5, mov eax, dword [dword 0x8fc924] ; VA=006F98F2
c3_at 0x88d8, 3, cmp dword [eax], strict byte 0 ; VA=006F98F7
c3_at 0x88db, 2, je short 0x6f9919 ; VA=006F98FA
c3_at 0x88dd, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F98FC
c3_at 0x88e0, 1, push eax ; VA=006F98FF
c3_at 0x88e1, 3, lea eax, [byte ebp + 8] ; VA=006F9900
c3_at 0x88e4, 5, call near 0x405918 ; VA=006F9903
c3_at 0x88e9, 1, push eax ; VA=006F9908
c3_at 0x88ea, 5, mov eax, dword [dword 0x8fc924] ; VA=006F9909
c3_at 0x88ef, 2, mov eax, dword [eax] ; VA=006F990E
c3_at 0x88f1, 2, call eax ; VA=006F9910
c3_at 0x88f3, 3, add esp, strict byte 8 ; VA=006F9912
c3_at 0x88f6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9915
c3_at 0x88f8, 2, jmp short 0x6f991b ; VA=006F9917
c3_at 0x88fa, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9919
c3_at 0x88fc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F991B
c3_at 0x88fe, 1, pop edx ; VA=006F991D
c3_at 0x88ff, 1, pop ecx ; VA=006F991E
c3_at 0x8900, 1, pop ecx ; VA=006F991F
c3_at 0x8901, 3, mov dword fs:[eax], edx ; VA=006F9920
c3_at 0x8904, 5, push strict dword 0x6f9938 ; VA=006F9923
c3_at 0x8909, 3, lea eax, [byte ebp + 8] ; VA=006F9928
c3_at 0x890c, 5, call near 0x405400 ; VA=006F992B
c3_at 0x8911, 1, ret ; VA=006F9930
opaque 0x8912, 0x2f8d31, 0xf
c3_at 0x8921, 1, push ebp ; VA=006F9940
c3_at 0x8922, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9941
c3_at 0x8924, 1, push ebx ; VA=006F9943
c3_at 0x8925, 3, mov eax, dword [byte ebp + 8] ; VA=006F9944
c3_at 0x8928, 5, call near 0x4058b0 ; VA=006F9947
c3_at 0x892d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F994C
c3_at 0x892f, 1, push ebp ; VA=006F994E
c3_at 0x8930, 5, push strict dword 0x6f9999 ; VA=006F994F
c3_at 0x8935, 3, push dword fs:[eax] ; VA=006F9954
c3_at 0x8938, 3, mov dword fs:[eax], esp ; VA=006F9957
c3_at 0x893b, 5, mov eax, dword [dword 0x8fcbb0] ; VA=006F995A
c3_at 0x8940, 3, cmp dword [eax], strict byte 0 ; VA=006F995F
c3_at 0x8943, 2, je short 0x6f9981 ; VA=006F9962
c3_at 0x8945, 3, lea eax, [byte ebp + 0xc] ; VA=006F9964
c3_at 0x8948, 1, push eax ; VA=006F9967
c3_at 0x8949, 3, lea eax, [byte ebp + 8] ; VA=006F9968
c3_at 0x894c, 5, call near 0x405918 ; VA=006F996B
c3_at 0x8951, 1, push eax ; VA=006F9970
c3_at 0x8952, 5, mov eax, dword [dword 0x8fcbb0] ; VA=006F9971
c3_at 0x8957, 2, mov eax, dword [eax] ; VA=006F9976
c3_at 0x8959, 2, call eax ; VA=006F9978
c3_at 0x895b, 3, add esp, strict byte 8 ; VA=006F997A
c3_at 0x895e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F997D
c3_at 0x8960, 2, jmp short 0x6f9983 ; VA=006F997F
c3_at 0x8962, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9981
c3_at 0x8964, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9983
c3_at 0x8966, 1, pop edx ; VA=006F9985
c3_at 0x8967, 1, pop ecx ; VA=006F9986
c3_at 0x8968, 1, pop ecx ; VA=006F9987
c3_at 0x8969, 3, mov dword fs:[eax], edx ; VA=006F9988
c3_at 0x896c, 5, push strict dword 0x6f99a0 ; VA=006F998B
c3_at 0x8971, 3, lea eax, [byte ebp + 8] ; VA=006F9990
c3_at 0x8974, 5, call near 0x405400 ; VA=006F9993
c3_at 0x8979, 1, ret ; VA=006F9998
opaque 0x897a, 0x2f8d99, 0xf
c3_at 0x8989, 1, push ebp ; VA=006F99A8
c3_at 0x898a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F99A9
c3_at 0x898c, 1, push ebx ; VA=006F99AB
c3_at 0x898d, 3, mov eax, dword [byte ebp + 8] ; VA=006F99AC
c3_at 0x8990, 5, call near 0x4058b0 ; VA=006F99AF
c3_at 0x8995, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F99B4
c3_at 0x8997, 1, push ebp ; VA=006F99B6
c3_at 0x8998, 5, push strict dword 0x6f9a01 ; VA=006F99B7
c3_at 0x899d, 3, push dword fs:[eax] ; VA=006F99BC
c3_at 0x89a0, 3, mov dword fs:[eax], esp ; VA=006F99BF
c3_at 0x89a3, 5, mov eax, dword [dword 0x8fbf70] ; VA=006F99C2
c3_at 0x89a8, 3, cmp dword [eax], strict byte 0 ; VA=006F99C7
c3_at 0x89ab, 2, je short 0x6f99e9 ; VA=006F99CA
c3_at 0x89ad, 3, lea eax, [byte ebp + 0xc] ; VA=006F99CC
c3_at 0x89b0, 1, push eax ; VA=006F99CF
c3_at 0x89b1, 3, lea eax, [byte ebp + 8] ; VA=006F99D0
c3_at 0x89b4, 5, call near 0x405918 ; VA=006F99D3
c3_at 0x89b9, 1, push eax ; VA=006F99D8
c3_at 0x89ba, 5, mov eax, dword [dword 0x8fbf70] ; VA=006F99D9
c3_at 0x89bf, 2, mov eax, dword [eax] ; VA=006F99DE
c3_at 0x89c1, 2, call eax ; VA=006F99E0
c3_at 0x89c3, 3, add esp, strict byte 8 ; VA=006F99E2
c3_at 0x89c6, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F99E5
c3_at 0x89c8, 2, jmp short 0x6f99eb ; VA=006F99E7
c3_at 0x89ca, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F99E9
c3_at 0x89cc, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F99EB
c3_at 0x89ce, 1, pop edx ; VA=006F99ED
c3_at 0x89cf, 1, pop ecx ; VA=006F99EE
c3_at 0x89d0, 1, pop ecx ; VA=006F99EF
c3_at 0x89d1, 3, mov dword fs:[eax], edx ; VA=006F99F0
c3_at 0x89d4, 5, push strict dword 0x6f9a08 ; VA=006F99F3
c3_at 0x89d9, 3, lea eax, [byte ebp + 8] ; VA=006F99F8
c3_at 0x89dc, 5, call near 0x405400 ; VA=006F99FB
c3_at 0x89e1, 1, ret ; VA=006F9A00
opaque 0x89e2, 0x2f8e01, 0xf
c3_at 0x89f1, 1, push ebp ; VA=006F9A10
c3_at 0x89f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9A11
c3_at 0x89f4, 1, push ebx ; VA=006F9A13
c3_at 0x89f5, 3, mov eax, dword [byte ebp + 8] ; VA=006F9A14
c3_at 0x89f8, 5, call near 0x4058b0 ; VA=006F9A17
c3_at 0x89fd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9A1C
c3_at 0x89ff, 1, push ebp ; VA=006F9A1E
c3_at 0x8a00, 5, push strict dword 0x6f9a72 ; VA=006F9A1F
c3_at 0x8a05, 3, push dword fs:[eax] ; VA=006F9A24
c3_at 0x8a08, 3, mov dword fs:[eax], esp ; VA=006F9A27
c3_at 0x8a0b, 5, mov eax, dword [dword 0x8fc6ec] ; VA=006F9A2A
c3_at 0x8a10, 3, cmp dword [eax], strict byte 0 ; VA=006F9A2F
c3_at 0x8a13, 2, je short 0x6f9a5a ; VA=006F9A32
c3_at 0x8a15, 3, fld dword [byte ebp + 0x10] ; VA=006F9A34
c3_at 0x8a18, 3, add esp, strict byte -8 ; VA=006F9A37
c3_at 0x8a1b, 3, fstp qword [esp] ; VA=006F9A3A
c3_at 0x8a1e, 1, wait ; VA=006F9A3D
c3_at 0x8a1f, 3, push dword [byte ebp + 0xc] ; VA=006F9A3E
c3_at 0x8a22, 3, lea eax, [byte ebp + 8] ; VA=006F9A41
c3_at 0x8a25, 5, call near 0x405918 ; VA=006F9A44
c3_at 0x8a2a, 1, push eax ; VA=006F9A49
c3_at 0x8a2b, 5, mov eax, dword [dword 0x8fc6ec] ; VA=006F9A4A
c3_at 0x8a30, 2, mov eax, dword [eax] ; VA=006F9A4F
c3_at 0x8a32, 2, call eax ; VA=006F9A51
c3_at 0x8a34, 3, add esp, strict byte 0x10 ; VA=006F9A53
c3_at 0x8a37, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9A56
c3_at 0x8a39, 2, jmp short 0x6f9a5c ; VA=006F9A58
c3_at 0x8a3b, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9A5A
c3_at 0x8a3d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9A5C
c3_at 0x8a3f, 1, pop edx ; VA=006F9A5E
c3_at 0x8a40, 1, pop ecx ; VA=006F9A5F
c3_at 0x8a41, 1, pop ecx ; VA=006F9A60
c3_at 0x8a42, 3, mov dword fs:[eax], edx ; VA=006F9A61
c3_at 0x8a45, 5, push strict dword 0x6f9a79 ; VA=006F9A64
c3_at 0x8a4a, 3, lea eax, [byte ebp + 8] ; VA=006F9A69
c3_at 0x8a4d, 5, call near 0x405400 ; VA=006F9A6C
c3_at 0x8a52, 1, ret ; VA=006F9A71
opaque 0x8a53, 0x2f8e72, 0xe
c3_at 0x8a61, 1, push ebp ; VA=006F9A80
c3_at 0x8a62, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9A81
c3_at 0x8a64, 1, push ebx ; VA=006F9A83
c3_at 0x8a65, 3, mov eax, dword [byte ebp + 8] ; VA=006F9A84
c3_at 0x8a68, 5, call near 0x4058b0 ; VA=006F9A87
c3_at 0x8a6d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9A8C
c3_at 0x8a6f, 1, push ebp ; VA=006F9A8E
c3_at 0x8a70, 5, push strict dword 0x6f9ad9 ; VA=006F9A8F
c3_at 0x8a75, 3, push dword fs:[eax] ; VA=006F9A94
c3_at 0x8a78, 3, mov dword fs:[eax], esp ; VA=006F9A97
c3_at 0x8a7b, 5, mov eax, dword [dword 0x8fcc34] ; VA=006F9A9A
c3_at 0x8a80, 3, cmp dword [eax], strict byte 0 ; VA=006F9A9F
c3_at 0x8a83, 2, je short 0x6f9ac1 ; VA=006F9AA2
c3_at 0x8a85, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9AA4
c3_at 0x8a88, 1, push eax ; VA=006F9AA7
c3_at 0x8a89, 3, lea eax, [byte ebp + 8] ; VA=006F9AA8
c3_at 0x8a8c, 5, call near 0x405918 ; VA=006F9AAB
c3_at 0x8a91, 1, push eax ; VA=006F9AB0
c3_at 0x8a92, 5, mov eax, dword [dword 0x8fcc34] ; VA=006F9AB1
c3_at 0x8a97, 2, mov eax, dword [eax] ; VA=006F9AB6
c3_at 0x8a99, 2, call eax ; VA=006F9AB8
c3_at 0x8a9b, 3, add esp, strict byte 8 ; VA=006F9ABA
c3_at 0x8a9e, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9ABD
c3_at 0x8aa0, 2, jmp short 0x6f9ac3 ; VA=006F9ABF
c3_at 0x8aa2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9AC1
c3_at 0x8aa4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9AC3
c3_at 0x8aa6, 1, pop edx ; VA=006F9AC5
c3_at 0x8aa7, 1, pop ecx ; VA=006F9AC6
c3_at 0x8aa8, 1, pop ecx ; VA=006F9AC7
c3_at 0x8aa9, 3, mov dword fs:[eax], edx ; VA=006F9AC8
c3_at 0x8aac, 5, push strict dword 0x6f9ae0 ; VA=006F9ACB
c3_at 0x8ab1, 3, lea eax, [byte ebp + 8] ; VA=006F9AD0
c3_at 0x8ab4, 5, call near 0x405400 ; VA=006F9AD3
c3_at 0x8ab9, 1, ret ; VA=006F9AD8
opaque 0x8aba, 0x2f8ed9, 0xf
c3_at 0x8ac9, 1, push ebp ; VA=006F9AE8
c3_at 0x8aca, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9AE9
c3_at 0x8acc, 1, push ebx ; VA=006F9AEB
c3_at 0x8acd, 3, mov eax, dword [byte ebp + 8] ; VA=006F9AEC
c3_at 0x8ad0, 5, call near 0x4058b0 ; VA=006F9AEF
c3_at 0x8ad5, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9AF4
c3_at 0x8ad7, 1, push ebp ; VA=006F9AF6
c3_at 0x8ad8, 5, push strict dword 0x6f9b3b ; VA=006F9AF7
c3_at 0x8add, 3, push dword fs:[eax] ; VA=006F9AFC
c3_at 0x8ae0, 3, mov dword fs:[eax], esp ; VA=006F9AFF
c3_at 0x8ae3, 5, mov eax, dword [dword 0x8fc25c] ; VA=006F9B02
c3_at 0x8ae8, 3, cmp dword [eax], strict byte 0 ; VA=006F9B07
c3_at 0x8aeb, 2, je short 0x6f9b23 ; VA=006F9B0A
c3_at 0x8aed, 3, lea eax, [byte ebp + 8] ; VA=006F9B0C
c3_at 0x8af0, 5, call near 0x405918 ; VA=006F9B0F
c3_at 0x8af5, 1, push eax ; VA=006F9B14
c3_at 0x8af6, 5, mov eax, dword [dword 0x8fc25c] ; VA=006F9B15
c3_at 0x8afb, 2, mov eax, dword [eax] ; VA=006F9B1A
c3_at 0x8afd, 2, call eax ; VA=006F9B1C
c3_at 0x8aff, 1, pop ecx ; VA=006F9B1E
c3_at 0x8b00, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9B1F
c3_at 0x8b02, 2, jmp short 0x6f9b25 ; VA=006F9B21
c3_at 0x8b04, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9B23
c3_at 0x8b06, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9B25
c3_at 0x8b08, 1, pop edx ; VA=006F9B27
c3_at 0x8b09, 1, pop ecx ; VA=006F9B28
c3_at 0x8b0a, 1, pop ecx ; VA=006F9B29
c3_at 0x8b0b, 3, mov dword fs:[eax], edx ; VA=006F9B2A
c3_at 0x8b0e, 5, push strict dword 0x6f9b42 ; VA=006F9B2D
c3_at 0x8b13, 3, lea eax, [byte ebp + 8] ; VA=006F9B32
c3_at 0x8b16, 5, call near 0x405400 ; VA=006F9B35
c3_at 0x8b1b, 1, ret ; VA=006F9B3A
opaque 0x8b1c, 0x2f8f3b, 0x11
c3_at 0x8b2d, 1, push ebp ; VA=006F9B4C
c3_at 0x8b2e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9B4D
c3_at 0x8b30, 1, push ebx ; VA=006F9B4F
c3_at 0x8b31, 3, mov eax, dword [byte ebp + 8] ; VA=006F9B50
c3_at 0x8b34, 5, call near 0x4058b0 ; VA=006F9B53
c3_at 0x8b39, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9B58
c3_at 0x8b3b, 1, push ebp ; VA=006F9B5A
c3_at 0x8b3c, 5, push strict dword 0x6f9b9f ; VA=006F9B5B
c3_at 0x8b41, 3, push dword fs:[eax] ; VA=006F9B60
c3_at 0x8b44, 3, mov dword fs:[eax], esp ; VA=006F9B63
c3_at 0x8b47, 5, mov eax, dword [dword 0x8fbf6c] ; VA=006F9B66
c3_at 0x8b4c, 3, cmp dword [eax], strict byte 0 ; VA=006F9B6B
c3_at 0x8b4f, 2, je short 0x6f9b87 ; VA=006F9B6E
c3_at 0x8b51, 3, lea eax, [byte ebp + 8] ; VA=006F9B70
c3_at 0x8b54, 5, call near 0x405918 ; VA=006F9B73
c3_at 0x8b59, 1, push eax ; VA=006F9B78
c3_at 0x8b5a, 5, mov eax, dword [dword 0x8fbf6c] ; VA=006F9B79
c3_at 0x8b5f, 2, mov eax, dword [eax] ; VA=006F9B7E
c3_at 0x8b61, 2, call eax ; VA=006F9B80
c3_at 0x8b63, 1, pop ecx ; VA=006F9B82
c3_at 0x8b64, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9B83
c3_at 0x8b66, 2, jmp short 0x6f9b89 ; VA=006F9B85
c3_at 0x8b68, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9B87
c3_at 0x8b6a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9B89
c3_at 0x8b6c, 1, pop edx ; VA=006F9B8B
c3_at 0x8b6d, 1, pop ecx ; VA=006F9B8C
c3_at 0x8b6e, 1, pop ecx ; VA=006F9B8D
c3_at 0x8b6f, 3, mov dword fs:[eax], edx ; VA=006F9B8E
c3_at 0x8b72, 5, push strict dword 0x6f9ba6 ; VA=006F9B91
c3_at 0x8b77, 3, lea eax, [byte ebp + 8] ; VA=006F9B96
c3_at 0x8b7a, 5, call near 0x405400 ; VA=006F9B99
c3_at 0x8b7f, 1, ret ; VA=006F9B9E
opaque 0x8b80, 0x2f8f9f, 0x11
c3_at 0x8b91, 1, push ebp ; VA=006F9BB0
c3_at 0x8b92, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9BB1
c3_at 0x8b94, 1, push ebx ; VA=006F9BB3
c3_at 0x8b95, 3, mov eax, dword [byte ebp + 8] ; VA=006F9BB4
c3_at 0x8b98, 5, call near 0x4058b0 ; VA=006F9BB7
c3_at 0x8b9d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9BBC
c3_at 0x8b9f, 1, push ebp ; VA=006F9BBE
c3_at 0x8ba0, 5, push strict dword 0x6f9c0d ; VA=006F9BBF
c3_at 0x8ba5, 3, push dword fs:[eax] ; VA=006F9BC4
c3_at 0x8ba8, 3, mov dword fs:[eax], esp ; VA=006F9BC7
c3_at 0x8bab, 5, mov eax, dword [dword 0x8fcdd0] ; VA=006F9BCA
c3_at 0x8bb0, 3, cmp dword [eax], strict byte 0 ; VA=006F9BCF
c3_at 0x8bb3, 2, je short 0x6f9bf5 ; VA=006F9BD2
c3_at 0x8bb5, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9BD4
c3_at 0x8bb8, 1, push eax ; VA=006F9BD7
c3_at 0x8bb9, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9BD8
c3_at 0x8bbc, 1, push eax ; VA=006F9BDB
c3_at 0x8bbd, 3, lea eax, [byte ebp + 8] ; VA=006F9BDC
c3_at 0x8bc0, 5, call near 0x405918 ; VA=006F9BDF
c3_at 0x8bc5, 1, push eax ; VA=006F9BE4
c3_at 0x8bc6, 5, mov eax, dword [dword 0x8fcdd0] ; VA=006F9BE5
c3_at 0x8bcb, 2, mov eax, dword [eax] ; VA=006F9BEA
c3_at 0x8bcd, 2, call eax ; VA=006F9BEC
c3_at 0x8bcf, 3, add esp, strict byte 0xc ; VA=006F9BEE
c3_at 0x8bd2, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9BF1
c3_at 0x8bd4, 2, jmp short 0x6f9bf7 ; VA=006F9BF3
c3_at 0x8bd6, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9BF5
c3_at 0x8bd8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9BF7
c3_at 0x8bda, 1, pop edx ; VA=006F9BF9
c3_at 0x8bdb, 1, pop ecx ; VA=006F9BFA
c3_at 0x8bdc, 1, pop ecx ; VA=006F9BFB
c3_at 0x8bdd, 3, mov dword fs:[eax], edx ; VA=006F9BFC
c3_at 0x8be0, 5, push strict dword 0x6f9c14 ; VA=006F9BFF
c3_at 0x8be5, 3, lea eax, [byte ebp + 8] ; VA=006F9C04
c3_at 0x8be8, 5, call near 0x405400 ; VA=006F9C07
c3_at 0x8bed, 1, ret ; VA=006F9C0C
opaque 0x8bee, 0x2f900d, 0xf
c3_at 0x8bfd, 5, mov eax, dword [dword 0x8fbd48] ; VA=006F9C1C
c3_at 0x8c02, 3, cmp dword [eax], strict byte 0 ; VA=006F9C21
c3_at 0x8c05, 2, je short 0x6f9c30 ; VA=006F9C24
c3_at 0x8c07, 5, mov eax, dword [dword 0x8fbd48] ; VA=006F9C26
c3_at 0x8c0c, 2, mov eax, dword [eax] ; VA=006F9C2B
c3_at 0x8c0e, 2, call eax ; VA=006F9C2D
c3_at 0x8c10, 1, ret ; VA=006F9C2F
c3_at 0x8c11, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9C30
c3_at 0x8c13, 1, ret ; VA=006F9C32
opaque 0x8c14, 0x2f9033, 0x1
c3_at 0x8c15, 1, push ebp ; VA=006F9C34
c3_at 0x8c16, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9C35
c3_at 0x8c18, 1, push ebx ; VA=006F9C37
c3_at 0x8c19, 3, mov eax, dword [byte ebp + 8] ; VA=006F9C38
c3_at 0x8c1c, 5, call near 0x4058b0 ; VA=006F9C3B
c3_at 0x8c21, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9C40
c3_at 0x8c23, 1, push ebp ; VA=006F9C42
c3_at 0x8c24, 5, push strict dword 0x6f9c87 ; VA=006F9C43
c3_at 0x8c29, 3, push dword fs:[eax] ; VA=006F9C48
c3_at 0x8c2c, 3, mov dword fs:[eax], esp ; VA=006F9C4B
c3_at 0x8c2f, 5, mov eax, dword [dword 0x8fc4b4] ; VA=006F9C4E
c3_at 0x8c34, 3, cmp dword [eax], strict byte 0 ; VA=006F9C53
c3_at 0x8c37, 2, je short 0x6f9c6f ; VA=006F9C56
c3_at 0x8c39, 3, lea eax, [byte ebp + 8] ; VA=006F9C58
c3_at 0x8c3c, 5, call near 0x405918 ; VA=006F9C5B
c3_at 0x8c41, 1, push eax ; VA=006F9C60
c3_at 0x8c42, 5, mov eax, dword [dword 0x8fc4b4] ; VA=006F9C61
c3_at 0x8c47, 2, mov eax, dword [eax] ; VA=006F9C66
c3_at 0x8c49, 2, call eax ; VA=006F9C68
c3_at 0x8c4b, 1, pop ecx ; VA=006F9C6A
c3_at 0x8c4c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9C6B
c3_at 0x8c4e, 2, jmp short 0x6f9c71 ; VA=006F9C6D
c3_at 0x8c50, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9C6F
c3_at 0x8c52, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9C71
c3_at 0x8c54, 1, pop edx ; VA=006F9C73
c3_at 0x8c55, 1, pop ecx ; VA=006F9C74
c3_at 0x8c56, 1, pop ecx ; VA=006F9C75
c3_at 0x8c57, 3, mov dword fs:[eax], edx ; VA=006F9C76
c3_at 0x8c5a, 5, push strict dword 0x6f9c8e ; VA=006F9C79
c3_at 0x8c5f, 3, lea eax, [byte ebp + 8] ; VA=006F9C7E
c3_at 0x8c62, 5, call near 0x405400 ; VA=006F9C81
c3_at 0x8c67, 1, ret ; VA=006F9C86
opaque 0x8c68, 0x2f9087, 0x11
c3_at 0x8c79, 1, push ebp ; VA=006F9C98
c3_at 0x8c7a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9C99
c3_at 0x8c7c, 1, push ebx ; VA=006F9C9B
c3_at 0x8c7d, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9C9C
c3_at 0x8c80, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9C9F
c3_at 0x8c83, 5, call near 0x4058b0 ; VA=006F9CA2
c3_at 0x8c88, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9CA7
c3_at 0x8c8b, 5, call near 0x4058b0 ; VA=006F9CAA
c3_at 0x8c90, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9CAF
c3_at 0x8c92, 1, push ebp ; VA=006F9CB1
c3_at 0x8c93, 5, push strict dword 0x6f9d12 ; VA=006F9CB2
c3_at 0x8c98, 3, push dword fs:[eax] ; VA=006F9CB7
c3_at 0x8c9b, 3, mov dword fs:[eax], esp ; VA=006F9CBA
c3_at 0x8c9e, 5, mov eax, dword [dword 0x8fcb90] ; VA=006F9CBD
c3_at 0x8ca3, 3, cmp dword [eax], strict byte 0 ; VA=006F9CC2
c3_at 0x8ca6, 2, je short 0x6f9cf0 ; VA=006F9CC5
c3_at 0x8ca8, 3, lea eax, [byte ebp + 0x10] ; VA=006F9CC7
c3_at 0x8cab, 5, call near 0x405918 ; VA=006F9CCA
c3_at 0x8cb0, 1, push eax ; VA=006F9CCF
c3_at 0x8cb1, 3, lea eax, [byte ebp + 0xc] ; VA=006F9CD0
c3_at 0x8cb4, 5, call near 0x405918 ; VA=006F9CD3
c3_at 0x8cb9, 1, push eax ; VA=006F9CD8
c3_at 0x8cba, 5, mov eax, dword [dword 0x8fcb90] ; VA=006F9CD9
c3_at 0x8cbf, 2, mov eax, dword [eax] ; VA=006F9CDE
c3_at 0x8cc1, 2, call eax ; VA=006F9CE0
c3_at 0x8cc3, 3, add esp, strict byte 8 ; VA=006F9CE2
c3_at 0x8cc6, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006F9CE5
c3_at 0x8cc8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F9CE7
c3_at 0x8cca, 5, call near 0x4055f8 ; VA=006F9CE9
c3_at 0x8ccf, 2, jmp short 0x6f9cf7 ; VA=006F9CEE
c3_at 0x8cd1, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F9CF0
c3_at 0x8cd3, 5, call near 0x405400 ; VA=006F9CF2
c3_at 0x8cd8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9CF7
c3_at 0x8cda, 1, pop edx ; VA=006F9CF9
c3_at 0x8cdb, 1, pop ecx ; VA=006F9CFA
c3_at 0x8cdc, 1, pop ecx ; VA=006F9CFB
c3_at 0x8cdd, 3, mov dword fs:[eax], edx ; VA=006F9CFC
c3_at 0x8ce0, 5, push strict dword 0x6f9d19 ; VA=006F9CFF
c3_at 0x8ce5, 3, lea eax, [byte ebp + 0xc] ; VA=006F9D04
c3_at 0x8ce8, 5, mov edx, strict dword 2 ; VA=006F9D07
c3_at 0x8ced, 5, call near 0x405424 ; VA=006F9D0C
c3_at 0x8cf2, 1, ret ; VA=006F9D11
c3_at 0x8cf3, 5, jmp near 0x404d1c ; VA=006F9D12
c3_at 0x8cf8, 2, jmp short 0x6f9d04 ; VA=006F9D17
c3_at 0x8cfa, 1, pop ebx ; VA=006F9D19
c3_at 0x8cfb, 1, pop ebp ; VA=006F9D1A
c3_at 0x8cfc, 3, ret 0xc ; VA=006F9D1B
opaque 0x8cff, 0x2f911e, 0x2
c3_at 0x8d01, 1, push ebp ; VA=006F9D20
c3_at 0x8d02, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9D21
c3_at 0x8d04, 1, push ebx ; VA=006F9D23
c3_at 0x8d05, 3, mov eax, dword [byte ebp + 8] ; VA=006F9D24
c3_at 0x8d08, 5, call near 0x4058b0 ; VA=006F9D27
c3_at 0x8d0d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9D2C
c3_at 0x8d0f, 1, push ebp ; VA=006F9D2E
c3_at 0x8d10, 5, push strict dword 0x6f9d7d ; VA=006F9D2F
c3_at 0x8d15, 3, push dword fs:[eax] ; VA=006F9D34
c3_at 0x8d18, 3, mov dword fs:[eax], esp ; VA=006F9D37
c3_at 0x8d1b, 5, mov eax, dword [dword 0x8fcdc0] ; VA=006F9D3A
c3_at 0x8d20, 3, cmp dword [eax], strict byte 0 ; VA=006F9D3F
c3_at 0x8d23, 2, je short 0x6f9d65 ; VA=006F9D42
c3_at 0x8d25, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9D44
c3_at 0x8d28, 1, push eax ; VA=006F9D47
c3_at 0x8d29, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9D48
c3_at 0x8d2c, 1, push eax ; VA=006F9D4B
c3_at 0x8d2d, 3, lea eax, [byte ebp + 8] ; VA=006F9D4C
c3_at 0x8d30, 5, call near 0x405918 ; VA=006F9D4F
c3_at 0x8d35, 1, push eax ; VA=006F9D54
c3_at 0x8d36, 5, mov eax, dword [dword 0x8fcdc0] ; VA=006F9D55
c3_at 0x8d3b, 2, mov eax, dword [eax] ; VA=006F9D5A
c3_at 0x8d3d, 2, call eax ; VA=006F9D5C
c3_at 0x8d3f, 3, add esp, strict byte 0xc ; VA=006F9D5E
c3_at 0x8d42, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9D61
c3_at 0x8d44, 2, jmp short 0x6f9d67 ; VA=006F9D63
c3_at 0x8d46, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9D65
c3_at 0x8d48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9D67
c3_at 0x8d4a, 1, pop edx ; VA=006F9D69
c3_at 0x8d4b, 1, pop ecx ; VA=006F9D6A
c3_at 0x8d4c, 1, pop ecx ; VA=006F9D6B
c3_at 0x8d4d, 3, mov dword fs:[eax], edx ; VA=006F9D6C
c3_at 0x8d50, 5, push strict dword 0x6f9d84 ; VA=006F9D6F
c3_at 0x8d55, 3, lea eax, [byte ebp + 8] ; VA=006F9D74
c3_at 0x8d58, 5, call near 0x405400 ; VA=006F9D77
c3_at 0x8d5d, 1, ret ; VA=006F9D7C
opaque 0x8d5e, 0x2f917d, 0xf
c3_at 0x8d6d, 5, mov eax, dword [dword 0x8fc2f8] ; VA=006F9D8C
c3_at 0x8d72, 3, cmp dword [eax], strict byte 0 ; VA=006F9D91
c3_at 0x8d75, 2, je short 0x6f9da0 ; VA=006F9D94
c3_at 0x8d77, 5, mov eax, dword [dword 0x8fc2f8] ; VA=006F9D96
c3_at 0x8d7c, 2, mov eax, dword [eax] ; VA=006F9D9B
c3_at 0x8d7e, 2, call eax ; VA=006F9D9D
c3_at 0x8d80, 1, ret ; VA=006F9D9F
c3_at 0x8d81, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9DA0
c3_at 0x8d83, 1, ret ; VA=006F9DA2
opaque 0x8d84, 0x2f91a3, 0x1
c3_at 0x8d85, 1, push ebp ; VA=006F9DA4
c3_at 0x8d86, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9DA5
c3_at 0x8d88, 1, push ebx ; VA=006F9DA7
c3_at 0x8d89, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9DA8
c3_at 0x8d8c, 5, mov eax, dword [dword 0x8fc7e8] ; VA=006F9DAB
c3_at 0x8d91, 3, cmp dword [eax], strict byte 0 ; VA=006F9DB0
c3_at 0x8d94, 2, je short 0x6f9dce ; VA=006F9DB3
c3_at 0x8d96, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9DB5
c3_at 0x8d99, 1, push eax ; VA=006F9DB8
c3_at 0x8d9a, 5, mov eax, dword [dword 0x8fc7e8] ; VA=006F9DB9
c3_at 0x8d9f, 2, mov eax, dword [eax] ; VA=006F9DBE
c3_at 0x8da1, 2, call eax ; VA=006F9DC0
c3_at 0x8da3, 1, pop ecx ; VA=006F9DC2
c3_at 0x8da4, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006F9DC3
c3_at 0x8da6, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F9DC5
c3_at 0x8da8, 5, call near 0x4055f8 ; VA=006F9DC7
c3_at 0x8dad, 2, jmp short 0x6f9dd5 ; VA=006F9DCC
c3_at 0x8daf, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006F9DCE
c3_at 0x8db1, 5, call near 0x405400 ; VA=006F9DD0
c3_at 0x8db6, 1, pop ebx ; VA=006F9DD5
c3_at 0x8db7, 1, pop ebp ; VA=006F9DD6
c3_at 0x8db8, 3, ret 8 ; VA=006F9DD7
opaque 0x8dbb, 0x2f91da, 0x2
c3_at 0x8dbd, 1, push ebp ; VA=006F9DDC
c3_at 0x8dbe, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9DDD
c3_at 0x8dc0, 1, push ebx ; VA=006F9DDF
c3_at 0x8dc1, 1, push esi ; VA=006F9DE0
c3_at 0x8dc2, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006F9DE1
c3_at 0x8dc5, 3, mov esi, dword [byte ebp + 8] ; VA=006F9DE4
c3_at 0x8dc8, 5, mov eax, dword [dword 0x8fc630] ; VA=006F9DE7
c3_at 0x8dcd, 3, cmp dword [eax], strict byte 0 ; VA=006F9DEC
c3_at 0x8dd0, 2, je short 0x6f9e1e ; VA=006F9DEF
c3_at 0x8dd2, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006F9DF1
c3_at 0x8dd4, 2, je short 0x6f9e1e ; VA=006F9DF3
c3_at 0x8dd6, 3, cmp dword [ebx], strict byte 0 ; VA=006F9DF5
c3_at 0x8dd9, 2, jne short 0x6f9e06 ; VA=006F9DF8
c3_at 0x8ddb, 5, mov eax, strict dword 8 ; VA=006F9DFA
c3_at 0x8de0, 5, call near 0x402e7c ; VA=006F9DFF
c3_at 0x8de5, 2, mov dword [ebx], eax ; VA=006F9E04
c3_at 0x8de7, 3, push dword [byte esi + 4] ; VA=006F9E06
c3_at 0x8dea, 2, push dword [esi] ; VA=006F9E09
c3_at 0x8dec, 5, mov eax, dword [dword 0x8fc630] ; VA=006F9E0B
c3_at 0x8df1, 2, mov eax, dword [eax] ; VA=006F9E10
c3_at 0x8df3, 2, call eax ; VA=006F9E12
c3_at 0x8df5, 3, add esp, strict byte 8 ; VA=006F9E14
c3_at 0x8df8, 2, mov ecx, dword [ebx] ; VA=006F9E17
c3_at 0x8dfa, 2, mov dword [ecx], eax ; VA=006F9E19
c3_at 0x8dfc, 3, mov dword [byte ecx + 4], edx ; VA=006F9E1B
c3_at 0x8dff, 1, pop esi ; VA=006F9E1E
c3_at 0x8e00, 1, pop ebx ; VA=006F9E1F
c3_at 0x8e01, 1, pop ebp ; VA=006F9E20
c3_at 0x8e02, 3, ret 8 ; VA=006F9E21
c3_at 0x8e05, 1, push ebp ; VA=006F9E24
c3_at 0x8e06, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9E25
c3_at 0x8e08, 1, push ebx ; VA=006F9E27
c3_at 0x8e09, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9E28
c3_at 0x8e0c, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9E2B
c3_at 0x8e0f, 5, call near 0x4058b0 ; VA=006F9E2E
c3_at 0x8e14, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9E33
c3_at 0x8e16, 1, push ebp ; VA=006F9E35
c3_at 0x8e17, 5, push strict dword 0x6f9e8d ; VA=006F9E36
c3_at 0x8e1c, 3, push dword fs:[eax] ; VA=006F9E3B
c3_at 0x8e1f, 3, mov dword fs:[eax], esp ; VA=006F9E3E
c3_at 0x8e22, 5, mov eax, dword [dword 0x8fbd70] ; VA=006F9E41
c3_at 0x8e27, 3, cmp dword [eax], strict byte 0 ; VA=006F9E46
c3_at 0x8e2a, 2, je short 0x6f9e75 ; VA=006F9E49
c3_at 0x8e2c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9E4B
c3_at 0x8e2e, 2, jne short 0x6f9e53 ; VA=006F9E4D
c3_at 0x8e30, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9E4F
c3_at 0x8e32, 2, jmp short 0x6f9e77 ; VA=006F9E51
c3_at 0x8e34, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9E53
c3_at 0x8e37, 1, push eax ; VA=006F9E56
c3_at 0x8e38, 3, lea eax, [byte ebp + 0xc] ; VA=006F9E57
c3_at 0x8e3b, 5, call near 0x405918 ; VA=006F9E5A
c3_at 0x8e40, 1, push eax ; VA=006F9E5F
c3_at 0x8e41, 3, push dword [byte ebx + 4] ; VA=006F9E60
c3_at 0x8e44, 2, push dword [ebx] ; VA=006F9E63
c3_at 0x8e46, 5, mov eax, dword [dword 0x8fbd70] ; VA=006F9E65
c3_at 0x8e4b, 2, mov eax, dword [eax] ; VA=006F9E6A
c3_at 0x8e4d, 2, call eax ; VA=006F9E6C
c3_at 0x8e4f, 3, add esp, strict byte 0x10 ; VA=006F9E6E
c3_at 0x8e52, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9E71
c3_at 0x8e54, 2, jmp short 0x6f9e77 ; VA=006F9E73
c3_at 0x8e56, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9E75
c3_at 0x8e58, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9E77
c3_at 0x8e5a, 1, pop edx ; VA=006F9E79
c3_at 0x8e5b, 1, pop ecx ; VA=006F9E7A
c3_at 0x8e5c, 1, pop ecx ; VA=006F9E7B
c3_at 0x8e5d, 3, mov dword fs:[eax], edx ; VA=006F9E7C
c3_at 0x8e60, 5, push strict dword 0x6f9e94 ; VA=006F9E7F
c3_at 0x8e65, 3, lea eax, [byte ebp + 0xc] ; VA=006F9E84
c3_at 0x8e68, 5, call near 0x405400 ; VA=006F9E87
c3_at 0x8e6d, 1, ret ; VA=006F9E8C
opaque 0x8e6e, 0x2f928d, 0xf
c3_at 0x8e7d, 1, push ebp ; VA=006F9E9C
c3_at 0x8e7e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9E9D
c3_at 0x8e80, 1, push ebx ; VA=006F9E9F
c3_at 0x8e81, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9EA0
c3_at 0x8e84, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9EA3
c3_at 0x8e87, 5, call near 0x4058b0 ; VA=006F9EA6
c3_at 0x8e8c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9EAB
c3_at 0x8e8e, 1, push ebp ; VA=006F9EAD
c3_at 0x8e8f, 5, push strict dword 0x6f9f05 ; VA=006F9EAE
c3_at 0x8e94, 3, push dword fs:[eax] ; VA=006F9EB3
c3_at 0x8e97, 3, mov dword fs:[eax], esp ; VA=006F9EB6
c3_at 0x8e9a, 5, mov eax, dword [dword 0x8fc5a8] ; VA=006F9EB9
c3_at 0x8e9f, 3, cmp dword [eax], strict byte 0 ; VA=006F9EBE
c3_at 0x8ea2, 2, je short 0x6f9eed ; VA=006F9EC1
c3_at 0x8ea4, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9EC3
c3_at 0x8ea6, 2, jne short 0x6f9ecb ; VA=006F9EC5
c3_at 0x8ea8, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9EC7
c3_at 0x8eaa, 2, jmp short 0x6f9eef ; VA=006F9EC9
c3_at 0x8eac, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9ECB
c3_at 0x8eaf, 1, push eax ; VA=006F9ECE
c3_at 0x8eb0, 3, lea eax, [byte ebp + 0xc] ; VA=006F9ECF
c3_at 0x8eb3, 5, call near 0x405918 ; VA=006F9ED2
c3_at 0x8eb8, 1, push eax ; VA=006F9ED7
c3_at 0x8eb9, 3, push dword [byte ebx + 4] ; VA=006F9ED8
c3_at 0x8ebc, 2, push dword [ebx] ; VA=006F9EDB
c3_at 0x8ebe, 5, mov eax, dword [dword 0x8fc5a8] ; VA=006F9EDD
c3_at 0x8ec3, 2, mov eax, dword [eax] ; VA=006F9EE2
c3_at 0x8ec5, 2, call eax ; VA=006F9EE4
c3_at 0x8ec7, 3, add esp, strict byte 0x10 ; VA=006F9EE6
c3_at 0x8eca, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9EE9
c3_at 0x8ecc, 2, jmp short 0x6f9eef ; VA=006F9EEB
c3_at 0x8ece, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9EED
c3_at 0x8ed0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9EEF
c3_at 0x8ed2, 1, pop edx ; VA=006F9EF1
c3_at 0x8ed3, 1, pop ecx ; VA=006F9EF2
c3_at 0x8ed4, 1, pop ecx ; VA=006F9EF3
c3_at 0x8ed5, 3, mov dword fs:[eax], edx ; VA=006F9EF4
c3_at 0x8ed8, 5, push strict dword 0x6f9f0c ; VA=006F9EF7
c3_at 0x8edd, 3, lea eax, [byte ebp + 0xc] ; VA=006F9EFC
c3_at 0x8ee0, 5, call near 0x405400 ; VA=006F9EFF
c3_at 0x8ee5, 1, ret ; VA=006F9F04
opaque 0x8ee6, 0x2f9305, 0xf
c3_at 0x8ef5, 1, push ebp ; VA=006F9F14
c3_at 0x8ef6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9F15
c3_at 0x8ef8, 1, push ebx ; VA=006F9F17
c3_at 0x8ef9, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9F18
c3_at 0x8efc, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9F1B
c3_at 0x8eff, 5, call near 0x4058b0 ; VA=006F9F1E
c3_at 0x8f04, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9F23
c3_at 0x8f06, 1, push ebp ; VA=006F9F25
c3_at 0x8f07, 5, push strict dword 0x6f9f7d ; VA=006F9F26
c3_at 0x8f0c, 3, push dword fs:[eax] ; VA=006F9F2B
c3_at 0x8f0f, 3, mov dword fs:[eax], esp ; VA=006F9F2E
c3_at 0x8f12, 5, mov eax, dword [dword 0x8fc8ac] ; VA=006F9F31
c3_at 0x8f17, 3, cmp dword [eax], strict byte 0 ; VA=006F9F36
c3_at 0x8f1a, 2, je short 0x6f9f65 ; VA=006F9F39
c3_at 0x8f1c, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9F3B
c3_at 0x8f1e, 2, jne short 0x6f9f43 ; VA=006F9F3D
c3_at 0x8f20, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9F3F
c3_at 0x8f22, 2, jmp short 0x6f9f67 ; VA=006F9F41
c3_at 0x8f24, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9F43
c3_at 0x8f27, 1, push eax ; VA=006F9F46
c3_at 0x8f28, 3, lea eax, [byte ebp + 0xc] ; VA=006F9F47
c3_at 0x8f2b, 5, call near 0x405918 ; VA=006F9F4A
c3_at 0x8f30, 1, push eax ; VA=006F9F4F
c3_at 0x8f31, 3, push dword [byte ebx + 4] ; VA=006F9F50
c3_at 0x8f34, 2, push dword [ebx] ; VA=006F9F53
c3_at 0x8f36, 5, mov eax, dword [dword 0x8fc8ac] ; VA=006F9F55
c3_at 0x8f3b, 2, mov eax, dword [eax] ; VA=006F9F5A
c3_at 0x8f3d, 2, call eax ; VA=006F9F5C
c3_at 0x8f3f, 3, add esp, strict byte 0x10 ; VA=006F9F5E
c3_at 0x8f42, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9F61
c3_at 0x8f44, 2, jmp short 0x6f9f67 ; VA=006F9F63
c3_at 0x8f46, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9F65
c3_at 0x8f48, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9F67
c3_at 0x8f4a, 1, pop edx ; VA=006F9F69
c3_at 0x8f4b, 1, pop ecx ; VA=006F9F6A
c3_at 0x8f4c, 1, pop ecx ; VA=006F9F6B
c3_at 0x8f4d, 3, mov dword fs:[eax], edx ; VA=006F9F6C
c3_at 0x8f50, 5, push strict dword 0x6f9f84 ; VA=006F9F6F
c3_at 0x8f55, 3, lea eax, [byte ebp + 0xc] ; VA=006F9F74
c3_at 0x8f58, 5, call near 0x405400 ; VA=006F9F77
c3_at 0x8f5d, 1, ret ; VA=006F9F7C
opaque 0x8f5e, 0x2f937d, 0xf
c3_at 0x8f6d, 1, push ebp ; VA=006F9F8C
c3_at 0x8f6e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006F9F8D
c3_at 0x8f70, 1, push ebx ; VA=006F9F8F
c3_at 0x8f71, 3, mov ebx, dword [byte ebp + 8] ; VA=006F9F90
c3_at 0x8f74, 3, mov eax, dword [byte ebp + 0xc] ; VA=006F9F93
c3_at 0x8f77, 5, call near 0x4058b0 ; VA=006F9F96
c3_at 0x8f7c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9F9B
c3_at 0x8f7e, 1, push ebp ; VA=006F9F9D
c3_at 0x8f7f, 5, push strict dword 0x6f9ff9 ; VA=006F9F9E
c3_at 0x8f84, 3, push dword fs:[eax] ; VA=006F9FA3
c3_at 0x8f87, 3, mov dword fs:[eax], esp ; VA=006F9FA6
c3_at 0x8f8a, 5, mov eax, dword [dword 0x8fca40] ; VA=006F9FA9
c3_at 0x8f8f, 3, cmp dword [eax], strict byte 0 ; VA=006F9FAE
c3_at 0x8f92, 2, je short 0x6f9fe1 ; VA=006F9FB1
c3_at 0x8f94, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006F9FB3
c3_at 0x8f96, 2, jne short 0x6f9fbb ; VA=006F9FB5
c3_at 0x8f98, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9FB7
c3_at 0x8f9a, 2, jmp short 0x6f9fe3 ; VA=006F9FB9
c3_at 0x8f9c, 3, mov eax, dword [byte ebp + 0x14] ; VA=006F9FBB
c3_at 0x8f9f, 1, push eax ; VA=006F9FBE
c3_at 0x8fa0, 3, mov eax, dword [byte ebp + 0x10] ; VA=006F9FBF
c3_at 0x8fa3, 1, push eax ; VA=006F9FC2
c3_at 0x8fa4, 3, lea eax, [byte ebp + 0xc] ; VA=006F9FC3
c3_at 0x8fa7, 5, call near 0x405918 ; VA=006F9FC6
c3_at 0x8fac, 1, push eax ; VA=006F9FCB
c3_at 0x8fad, 3, push dword [byte ebx + 4] ; VA=006F9FCC
c3_at 0x8fb0, 2, push dword [ebx] ; VA=006F9FCF
c3_at 0x8fb2, 5, mov eax, dword [dword 0x8fca40] ; VA=006F9FD1
c3_at 0x8fb7, 2, mov eax, dword [eax] ; VA=006F9FD6
c3_at 0x8fb9, 2, call eax ; VA=006F9FD8
c3_at 0x8fbb, 3, add esp, strict byte 0x14 ; VA=006F9FDA
c3_at 0x8fbe, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006F9FDD
c3_at 0x8fc0, 2, jmp short 0x6f9fe3 ; VA=006F9FDF
c3_at 0x8fc2, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006F9FE1
c3_at 0x8fc4, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006F9FE3
c3_at 0x8fc6, 1, pop edx ; VA=006F9FE5
c3_at 0x8fc7, 1, pop ecx ; VA=006F9FE6
c3_at 0x8fc8, 1, pop ecx ; VA=006F9FE7
c3_at 0x8fc9, 3, mov dword fs:[eax], edx ; VA=006F9FE8
c3_at 0x8fcc, 5, push strict dword 0x6fa000 ; VA=006F9FEB
c3_at 0x8fd1, 3, lea eax, [byte ebp + 0xc] ; VA=006F9FF0
c3_at 0x8fd4, 5, call near 0x405400 ; VA=006F9FF3
c3_at 0x8fd9, 1, ret ; VA=006F9FF8
opaque 0x8fda, 0x2f93f9, 0xf
c3_at 0x8fe9, 1, push ebp ; VA=006FA008
c3_at 0x8fea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA009
c3_at 0x8fec, 5, mov eax, dword [dword 0x8fcc18] ; VA=006FA00B
c3_at 0x8ff1, 3, cmp dword [eax], strict byte 0 ; VA=006FA010
c3_at 0x8ff4, 2, je short 0x6fa025 ; VA=006FA013
c3_at 0x8ff6, 3, mov al, byte [byte ebp + 8] ; VA=006FA015
c3_at 0x8ff9, 1, push eax ; VA=006FA018
c3_at 0x8ffa, 5, mov eax, dword [dword 0x8fcc18] ; VA=006FA019
c3_at 0x8fff, 2, mov eax, dword [eax] ; VA=006FA01E
c3_at 0x9001, 2, call eax ; VA=006FA020
c3_at 0x9003, 1, pop ecx ; VA=006FA022
c3_at 0x9004, 2, jmp short 0x6fa027 ; VA=006FA023
c3_at 0x9006, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA025
c3_at 0x9008, 1, pop ebp ; VA=006FA027
c3_at 0x9009, 3, ret 4 ; VA=006FA028
opaque 0x900c, 0x2f942b, 0x1
c3_at 0x900d, 1, push ebp ; VA=006FA02C
c3_at 0x900e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA02D
c3_at 0x9010, 1, push ebx ; VA=006FA02F
c3_at 0x9011, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006FA030
c3_at 0x9014, 3, mov eax, dword [byte ebp + 8] ; VA=006FA033
c3_at 0x9017, 5, call near 0x4058b0 ; VA=006FA036
c3_at 0x901c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA03B
c3_at 0x901e, 1, push ebp ; VA=006FA03D
c3_at 0x901f, 5, push strict dword 0x6fa09e ; VA=006FA03E
c3_at 0x9024, 3, push dword fs:[eax] ; VA=006FA043
c3_at 0x9027, 3, mov dword fs:[eax], esp ; VA=006FA046
c3_at 0x902a, 5, mov eax, dword [dword 0x8fc64c] ; VA=006FA049
c3_at 0x902f, 3, cmp dword [eax], strict byte 0 ; VA=006FA04E
c3_at 0x9032, 2, je short 0x6fa088 ; VA=006FA051
c3_at 0x9034, 3, cmp dword [ebx], strict byte 0 ; VA=006FA053
c3_at 0x9037, 2, jne short 0x6fa064 ; VA=006FA056
c3_at 0x9039, 5, mov eax, strict dword 8 ; VA=006FA058
c3_at 0x903e, 5, call near 0x402e7c ; VA=006FA05D
c3_at 0x9043, 2, mov dword [ebx], eax ; VA=006FA062
c3_at 0x9045, 3, mov al, byte [byte ebp + 0x10] ; VA=006FA064
c3_at 0x9048, 1, push eax ; VA=006FA067
c3_at 0x9049, 3, mov al, byte [byte ebp + 0xc] ; VA=006FA068
c3_at 0x904c, 1, push eax ; VA=006FA06B
c3_at 0x904d, 3, lea eax, [byte ebp + 8] ; VA=006FA06C
c3_at 0x9050, 5, call near 0x405918 ; VA=006FA06F
c3_at 0x9055, 1, push eax ; VA=006FA074
c3_at 0x9056, 5, mov eax, dword [dword 0x8fc64c] ; VA=006FA075
c3_at 0x905b, 2, mov eax, dword [eax] ; VA=006FA07A
c3_at 0x905d, 2, call eax ; VA=006FA07C
c3_at 0x905f, 3, add esp, strict byte 0xc ; VA=006FA07E
c3_at 0x9062, 2, mov ecx, dword [ebx] ; VA=006FA081
c3_at 0x9064, 2, mov dword [ecx], eax ; VA=006FA083
c3_at 0x9066, 3, mov dword [byte ecx + 4], edx ; VA=006FA085
c3_at 0x9069, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA088
c3_at 0x906b, 1, pop edx ; VA=006FA08A
c3_at 0x906c, 1, pop ecx ; VA=006FA08B
c3_at 0x906d, 1, pop ecx ; VA=006FA08C
c3_at 0x906e, 3, mov dword fs:[eax], edx ; VA=006FA08D
c3_at 0x9071, 5, push strict dword 0x6fa0a5 ; VA=006FA090
c3_at 0x9076, 3, lea eax, [byte ebp + 8] ; VA=006FA095
c3_at 0x9079, 5, call near 0x405400 ; VA=006FA098
c3_at 0x907e, 1, ret ; VA=006FA09D
c3_at 0x907f, 5, jmp near 0x404d1c ; VA=006FA09E
c3_at 0x9084, 2, jmp short 0x6fa095 ; VA=006FA0A3
c3_at 0x9086, 1, pop ebx ; VA=006FA0A5
c3_at 0x9087, 1, pop ebp ; VA=006FA0A6
c3_at 0x9088, 3, ret 0x10 ; VA=006FA0A7
opaque 0x908b, 0x2f94aa, 0x2
c3_at 0x908d, 1, push ebp ; VA=006FA0AC
c3_at 0x908e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA0AD
c3_at 0x9090, 1, push ebx ; VA=006FA0AF
c3_at 0x9091, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA0B0
c3_at 0x9094, 3, mov eax, dword [byte ebp + 8] ; VA=006FA0B3
c3_at 0x9097, 5, call near 0x4058b0 ; VA=006FA0B6
c3_at 0x909c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA0BB
c3_at 0x909e, 1, push ebp ; VA=006FA0BD
c3_at 0x909f, 5, push strict dword 0x6fa114 ; VA=006FA0BE
c3_at 0x90a4, 3, push dword fs:[eax] ; VA=006FA0C3
c3_at 0x90a7, 3, mov dword fs:[eax], esp ; VA=006FA0C6
c3_at 0x90aa, 5, mov eax, dword [dword 0x8fc0fc] ; VA=006FA0C9
c3_at 0x90af, 3, cmp dword [eax], strict byte 0 ; VA=006FA0CE
c3_at 0x90b2, 2, je short 0x6fa0fe ; VA=006FA0D1
c3_at 0x90b4, 3, cmp dword [ebx], strict byte 0 ; VA=006FA0D3
c3_at 0x90b7, 2, jne short 0x6fa0e4 ; VA=006FA0D6
c3_at 0x90b9, 5, mov eax, strict dword 8 ; VA=006FA0D8
c3_at 0x90be, 5, call near 0x402e7c ; VA=006FA0DD
c3_at 0x90c3, 2, mov dword [ebx], eax ; VA=006FA0E2
c3_at 0x90c5, 3, lea eax, [byte ebp + 8] ; VA=006FA0E4
c3_at 0x90c8, 5, call near 0x405918 ; VA=006FA0E7
c3_at 0x90cd, 1, push eax ; VA=006FA0EC
c3_at 0x90ce, 5, mov eax, dword [dword 0x8fc0fc] ; VA=006FA0ED
c3_at 0x90d3, 2, mov eax, dword [eax] ; VA=006FA0F2
c3_at 0x90d5, 2, call eax ; VA=006FA0F4
c3_at 0x90d7, 1, pop ecx ; VA=006FA0F6
c3_at 0x90d8, 2, mov ecx, dword [ebx] ; VA=006FA0F7
c3_at 0x90da, 2, mov dword [ecx], eax ; VA=006FA0F9
c3_at 0x90dc, 3, mov dword [byte ecx + 4], edx ; VA=006FA0FB
c3_at 0x90df, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA0FE
c3_at 0x90e1, 1, pop edx ; VA=006FA100
c3_at 0x90e2, 1, pop ecx ; VA=006FA101
c3_at 0x90e3, 1, pop ecx ; VA=006FA102
c3_at 0x90e4, 3, mov dword fs:[eax], edx ; VA=006FA103
c3_at 0x90e7, 5, push strict dword 0x6fa11b ; VA=006FA106
c3_at 0x90ec, 3, lea eax, [byte ebp + 8] ; VA=006FA10B
c3_at 0x90ef, 5, call near 0x405400 ; VA=006FA10E
c3_at 0x90f4, 1, ret ; VA=006FA113
c3_at 0x90f5, 5, jmp near 0x404d1c ; VA=006FA114
c3_at 0x90fa, 2, jmp short 0x6fa10b ; VA=006FA119
c3_at 0x90fc, 1, pop ebx ; VA=006FA11B
c3_at 0x90fd, 1, pop ebp ; VA=006FA11C
c3_at 0x90fe, 3, ret 8 ; VA=006FA11D
c3_at 0x9101, 1, push ebp ; VA=006FA120
c3_at 0x9102, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA121
c3_at 0x9104, 1, push ebx ; VA=006FA123
c3_at 0x9105, 1, push esi ; VA=006FA124
c3_at 0x9106, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA125
c3_at 0x9109, 3, mov esi, dword [byte ebp + 0xc] ; VA=006FA128
c3_at 0x910c, 5, mov eax, dword [dword 0x8fbddc] ; VA=006FA12B
c3_at 0x9111, 3, cmp dword [eax], strict byte 0 ; VA=006FA130
c3_at 0x9114, 2, je short 0x6fa15e ; VA=006FA133
c3_at 0x9116, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA135
c3_at 0x9118, 2, jne short 0x6fa142 ; VA=006FA137
c3_at 0x911a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA139
c3_at 0x911c, 5, call near 0x405400 ; VA=006FA13B
c3_at 0x9121, 2, jmp short 0x6fa165 ; VA=006FA140
c3_at 0x9123, 3, push dword [byte esi + 4] ; VA=006FA142
c3_at 0x9126, 2, push dword [esi] ; VA=006FA145
c3_at 0x9128, 5, mov eax, dword [dword 0x8fbddc] ; VA=006FA147
c3_at 0x912d, 2, mov eax, dword [eax] ; VA=006FA14C
c3_at 0x912f, 2, call eax ; VA=006FA14E
c3_at 0x9131, 3, add esp, strict byte 8 ; VA=006FA150
c3_at 0x9134, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FA153
c3_at 0x9136, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA155
c3_at 0x9138, 5, call near 0x4055f8 ; VA=006FA157
c3_at 0x913d, 2, jmp short 0x6fa165 ; VA=006FA15C
c3_at 0x913f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA15E
c3_at 0x9141, 5, call near 0x405400 ; VA=006FA160
c3_at 0x9146, 1, pop esi ; VA=006FA165
c3_at 0x9147, 1, pop ebx ; VA=006FA166
c3_at 0x9148, 1, pop ebp ; VA=006FA167
c3_at 0x9149, 3, ret 8 ; VA=006FA168
opaque 0x914c, 0x2f956b, 0x1
c3_at 0x914d, 1, push ebp ; VA=006FA16C
c3_at 0x914e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA16D
c3_at 0x9150, 3, mov eax, dword [byte ebp + 8] ; VA=006FA16F
c3_at 0x9153, 6, mov edx, dword [dword 0x8fba10] ; VA=006FA172
c3_at 0x9159, 3, cmp dword [edx], strict byte 0 ; VA=006FA178
c3_at 0x915c, 2, je short 0x6fa198 ; VA=006FA17B
c3_at 0x915e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FA17D
c3_at 0x9160, 2, jne short 0x6fa185 ; VA=006FA17F
c3_at 0x9162, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA181
c3_at 0x9164, 2, jmp short 0x6fa19a ; VA=006FA183
c3_at 0x9166, 3, push dword [byte eax + 4] ; VA=006FA185
c3_at 0x9169, 2, push dword [eax] ; VA=006FA188
c3_at 0x916b, 5, mov eax, dword [dword 0x8fba10] ; VA=006FA18A
c3_at 0x9170, 2, mov eax, dword [eax] ; VA=006FA18F
c3_at 0x9172, 2, call eax ; VA=006FA191
c3_at 0x9174, 3, add esp, strict byte 8 ; VA=006FA193
c3_at 0x9177, 2, jmp short 0x6fa19a ; VA=006FA196
c3_at 0x9179, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA198
c3_at 0x917b, 1, pop ebp ; VA=006FA19A
c3_at 0x917c, 3, ret 4 ; VA=006FA19B
opaque 0x917f, 0x2f959e, 0x2
c3_at 0x9181, 1, push ebp ; VA=006FA1A0
c3_at 0x9182, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA1A1
c3_at 0x9184, 1, push ebx ; VA=006FA1A3
c3_at 0x9185, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA1A4
c3_at 0x9188, 5, mov eax, dword [dword 0x8fcd24] ; VA=006FA1A7
c3_at 0x918d, 3, cmp dword [eax], strict byte 0 ; VA=006FA1AC
c3_at 0x9190, 2, je short 0x6fa1cf ; VA=006FA1AF
c3_at 0x9192, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006FA1B1
c3_at 0x9194, 2, jne short 0x6fa1b9 ; VA=006FA1B3
c3_at 0x9196, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA1B5
c3_at 0x9198, 2, jmp short 0x6fa1d1 ; VA=006FA1B7
c3_at 0x919a, 3, push dword [byte ebx + 4] ; VA=006FA1B9
c3_at 0x919d, 2, push dword [ebx] ; VA=006FA1BC
c3_at 0x919f, 5, mov eax, dword [dword 0x8fcd24] ; VA=006FA1BE
c3_at 0x91a4, 2, mov eax, dword [eax] ; VA=006FA1C3
c3_at 0x91a6, 2, call eax ; VA=006FA1C5
c3_at 0x91a8, 3, add esp, strict byte 8 ; VA=006FA1C7
c3_at 0x91ab, 3, and eax, strict byte 0x7f ; VA=006FA1CA
c3_at 0x91ae, 2, jmp short 0x6fa1d1 ; VA=006FA1CD
c3_at 0x91b0, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA1CF
c3_at 0x91b2, 1, pop ebx ; VA=006FA1D1
c3_at 0x91b3, 1, pop ebp ; VA=006FA1D2
c3_at 0x91b4, 3, ret 4 ; VA=006FA1D3
opaque 0x91b7, 0x2f95d6, 0x2
c3_at 0x91b9, 1, push ebp ; VA=006FA1D8
c3_at 0x91ba, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA1D9
c3_at 0x91bc, 1, push ebx ; VA=006FA1DB
c3_at 0x91bd, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA1DC
c3_at 0x91c0, 5, mov eax, dword [dword 0x8fc48c] ; VA=006FA1DF
c3_at 0x91c5, 3, cmp dword [eax], strict byte 0 ; VA=006FA1E4
c3_at 0x91c8, 2, je short 0x6fa207 ; VA=006FA1E7
c3_at 0x91ca, 2, c3rr 0x85, ebx, ebx ; test ebx, ebx ; VA=006FA1E9
c3_at 0x91cc, 2, jne short 0x6fa1f1 ; VA=006FA1EB
c3_at 0x91ce, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA1ED
c3_at 0x91d0, 2, jmp short 0x6fa209 ; VA=006FA1EF
c3_at 0x91d2, 3, push dword [byte ebx + 4] ; VA=006FA1F1
c3_at 0x91d5, 2, push dword [ebx] ; VA=006FA1F4
c3_at 0x91d7, 5, mov eax, dword [dword 0x8fc48c] ; VA=006FA1F6
c3_at 0x91dc, 2, mov eax, dword [eax] ; VA=006FA1FB
c3_at 0x91de, 2, call eax ; VA=006FA1FD
c3_at 0x91e0, 3, add esp, strict byte 8 ; VA=006FA1FF
c3_at 0x91e3, 3, and eax, strict byte 0x7f ; VA=006FA202
c3_at 0x91e6, 2, jmp short 0x6fa209 ; VA=006FA205
c3_at 0x91e8, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA207
c3_at 0x91ea, 1, pop ebx ; VA=006FA209
c3_at 0x91eb, 1, pop ebp ; VA=006FA20A
c3_at 0x91ec, 3, ret 4 ; VA=006FA20B
opaque 0x91ef, 0x2f960e, 0x2
c3_at 0x91f1, 1, push ebp ; VA=006FA210
c3_at 0x91f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA211
c3_at 0x91f4, 1, push ebx ; VA=006FA213
c3_at 0x91f5, 1, push esi ; VA=006FA214
c3_at 0x91f6, 3, mov ebx, dword [byte ebp + 0x18] ; VA=006FA215
c3_at 0x91f9, 3, mov esi, dword [byte ebp + 8] ; VA=006FA218
c3_at 0x91fc, 5, mov eax, dword [dword 0x8fc760] ; VA=006FA21B
c3_at 0x9201, 3, cmp dword [eax], strict byte 0 ; VA=006FA220
c3_at 0x9204, 2, je short 0x6fa25e ; VA=006FA223
c3_at 0x9206, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA225
c3_at 0x9208, 2, je short 0x6fa25e ; VA=006FA227
c3_at 0x920a, 3, cmp dword [ebx], strict byte 0 ; VA=006FA229
c3_at 0x920d, 2, jne short 0x6fa23a ; VA=006FA22C
c3_at 0x920f, 5, mov eax, strict dword 8 ; VA=006FA22E
c3_at 0x9214, 5, call near 0x402e7c ; VA=006FA233
c3_at 0x9219, 2, mov dword [ebx], eax ; VA=006FA238
c3_at 0x921b, 3, mov eax, dword [byte ebp + 0x14] ; VA=006FA23A
c3_at 0x921e, 1, push eax ; VA=006FA23D
c3_at 0x921f, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA23E
c3_at 0x9222, 1, push eax ; VA=006FA241
c3_at 0x9223, 3, mov al, byte [byte ebp + 0xc] ; VA=006FA242
c3_at 0x9226, 1, push eax ; VA=006FA245
c3_at 0x9227, 3, push dword [byte esi + 4] ; VA=006FA246
c3_at 0x922a, 2, push dword [esi] ; VA=006FA249
c3_at 0x922c, 5, mov eax, dword [dword 0x8fc760] ; VA=006FA24B
c3_at 0x9231, 2, mov eax, dword [eax] ; VA=006FA250
c3_at 0x9233, 2, call eax ; VA=006FA252
c3_at 0x9235, 3, add esp, strict byte 0x14 ; VA=006FA254
c3_at 0x9238, 2, mov ecx, dword [ebx] ; VA=006FA257
c3_at 0x923a, 2, mov dword [ecx], eax ; VA=006FA259
c3_at 0x923c, 3, mov dword [byte ecx + 4], edx ; VA=006FA25B
c3_at 0x923f, 1, pop esi ; VA=006FA25E
c3_at 0x9240, 1, pop ebx ; VA=006FA25F
c3_at 0x9241, 1, pop ebp ; VA=006FA260
c3_at 0x9242, 3, ret 0x14 ; VA=006FA261
c3_at 0x9245, 1, push ebp ; VA=006FA264
c3_at 0x9246, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA265
c3_at 0x9248, 1, push ebx ; VA=006FA267
c3_at 0x9249, 1, push esi ; VA=006FA268
c3_at 0x924a, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006FA269
c3_at 0x924d, 3, mov esi, dword [byte ebp + 8] ; VA=006FA26C
c3_at 0x9250, 5, mov eax, dword [dword 0x8fcd20] ; VA=006FA26F
c3_at 0x9255, 3, cmp dword [eax], strict byte 0 ; VA=006FA274
c3_at 0x9258, 2, je short 0x6fa2b0 ; VA=006FA277
c3_at 0x925a, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA279
c3_at 0x925c, 2, je short 0x6fa2b0 ; VA=006FA27B
c3_at 0x925e, 3, cmp dword [ebx], strict byte 0 ; VA=006FA27D
c3_at 0x9261, 2, jne short 0x6fa28e ; VA=006FA280
c3_at 0x9263, 5, mov eax, strict dword 8 ; VA=006FA282
c3_at 0x9268, 5, call near 0x402e7c ; VA=006FA287
c3_at 0x926d, 2, mov dword [ebx], eax ; VA=006FA28C
c3_at 0x926f, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA28E
c3_at 0x9272, 1, push eax ; VA=006FA291
c3_at 0x9273, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA292
c3_at 0x9276, 2, mov eax, dword [eax] ; VA=006FA295
c3_at 0x9278, 1, push eax ; VA=006FA297
c3_at 0x9279, 3, push dword [byte esi + 4] ; VA=006FA298
c3_at 0x927c, 2, push dword [esi] ; VA=006FA29B
c3_at 0x927e, 5, mov eax, dword [dword 0x8fcd20] ; VA=006FA29D
c3_at 0x9283, 2, mov eax, dword [eax] ; VA=006FA2A2
c3_at 0x9285, 2, call eax ; VA=006FA2A4
c3_at 0x9287, 3, add esp, strict byte 0x10 ; VA=006FA2A6
c3_at 0x928a, 2, mov ecx, dword [ebx] ; VA=006FA2A9
c3_at 0x928c, 2, mov dword [ecx], eax ; VA=006FA2AB
c3_at 0x928e, 3, mov dword [byte ecx + 4], edx ; VA=006FA2AD
c3_at 0x9291, 1, pop esi ; VA=006FA2B0
c3_at 0x9292, 1, pop ebx ; VA=006FA2B1
c3_at 0x9293, 1, pop ebp ; VA=006FA2B2
c3_at 0x9294, 3, ret 0x10 ; VA=006FA2B3
opaque 0x9297, 0x2f96b6, 0x2
c3_at 0x9299, 1, push ebp ; VA=006FA2B8
c3_at 0x929a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA2B9
c3_at 0x929c, 1, push ebx ; VA=006FA2BB
c3_at 0x929d, 1, push esi ; VA=006FA2BC
c3_at 0x929e, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006FA2BD
c3_at 0x92a1, 3, mov esi, dword [byte ebp + 8] ; VA=006FA2C0
c3_at 0x92a4, 5, mov eax, dword [dword 0x8fc6e8] ; VA=006FA2C3
c3_at 0x92a9, 3, cmp dword [eax], strict byte 0 ; VA=006FA2C8
c3_at 0x92ac, 2, je short 0x6fa308 ; VA=006FA2CB
c3_at 0x92ae, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA2CD
c3_at 0x92b0, 2, jne short 0x6fa2d5 ; VA=006FA2CF
c3_at 0x92b2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA2D1
c3_at 0x92b4, 2, jmp short 0x6fa30a ; VA=006FA2D3
c3_at 0x92b6, 3, cmp dword [ebx], strict byte 0 ; VA=006FA2D5
c3_at 0x92b9, 2, jne short 0x6fa2e6 ; VA=006FA2D8
c3_at 0x92bb, 5, mov eax, strict dword 0x20 ; VA=006FA2DA
c3_at 0x92c0, 5, call near 0x402e7c ; VA=006FA2DF
c3_at 0x92c5, 2, mov dword [ebx], eax ; VA=006FA2E4
c3_at 0x92c7, 3, mov eax, dword [byte ebp + 0x18] ; VA=006FA2E6
c3_at 0x92ca, 1, push eax ; VA=006FA2E9
c3_at 0x92cb, 3, mov eax, dword [byte ebp + 0x14] ; VA=006FA2EA
c3_at 0x92ce, 1, push eax ; VA=006FA2ED
c3_at 0x92cf, 2, mov eax, dword [ebx] ; VA=006FA2EE
c3_at 0x92d1, 1, push eax ; VA=006FA2F0
c3_at 0x92d2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA2F1
c3_at 0x92d5, 1, push eax ; VA=006FA2F4
c3_at 0x92d6, 3, push dword [byte esi + 4] ; VA=006FA2F5
c3_at 0x92d9, 2, push dword [esi] ; VA=006FA2F8
c3_at 0x92db, 5, mov eax, dword [dword 0x8fc6e8] ; VA=006FA2FA
c3_at 0x92e0, 2, mov eax, dword [eax] ; VA=006FA2FF
c3_at 0x92e2, 2, call eax ; VA=006FA301
c3_at 0x92e4, 3, add esp, strict byte 0x18 ; VA=006FA303
c3_at 0x92e7, 2, jmp short 0x6fa30a ; VA=006FA306
c3_at 0x92e9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA308
c3_at 0x92eb, 1, pop esi ; VA=006FA30A
c3_at 0x92ec, 1, pop ebx ; VA=006FA30B
c3_at 0x92ed, 1, pop ebp ; VA=006FA30C
c3_at 0x92ee, 3, ret 0x14 ; VA=006FA30D
c3_at 0x92f1, 1, push ebp ; VA=006FA310
c3_at 0x92f2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA311
c3_at 0x92f4, 1, push ebx ; VA=006FA313
c3_at 0x92f5, 1, push esi ; VA=006FA314
c3_at 0x92f6, 3, mov ebx, dword [byte ebp + 0x1c] ; VA=006FA315
c3_at 0x92f9, 3, mov esi, dword [byte ebp + 8] ; VA=006FA318
c3_at 0x92fc, 5, mov eax, dword [dword 0x8fbdd0] ; VA=006FA31B
c3_at 0x9301, 3, cmp dword [eax], strict byte 0 ; VA=006FA320
c3_at 0x9304, 2, je short 0x6fa362 ; VA=006FA323
c3_at 0x9306, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA325
c3_at 0x9308, 2, je short 0x6fa362 ; VA=006FA327
c3_at 0x930a, 3, cmp dword [ebx], strict byte 0 ; VA=006FA329
c3_at 0x930d, 2, jne short 0x6fa33a ; VA=006FA32C
c3_at 0x930f, 5, mov eax, strict dword 8 ; VA=006FA32E
c3_at 0x9314, 5, call near 0x402e7c ; VA=006FA333
c3_at 0x9319, 2, mov dword [ebx], eax ; VA=006FA338
c3_at 0x931b, 3, mov eax, dword [byte ebp + 0x18] ; VA=006FA33A
c3_at 0x931e, 1, push eax ; VA=006FA33D
c3_at 0x931f, 3, mov eax, dword [byte ebp + 0x14] ; VA=006FA33E
c3_at 0x9322, 1, push eax ; VA=006FA341
c3_at 0x9323, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA342
c3_at 0x9326, 1, push eax ; VA=006FA345
c3_at 0x9327, 3, mov al, byte [byte ebp + 0xc] ; VA=006FA346
c3_at 0x932a, 1, push eax ; VA=006FA349
c3_at 0x932b, 3, push dword [byte esi + 4] ; VA=006FA34A
c3_at 0x932e, 2, push dword [esi] ; VA=006FA34D
c3_at 0x9330, 5, mov eax, dword [dword 0x8fbdd0] ; VA=006FA34F
c3_at 0x9335, 2, mov eax, dword [eax] ; VA=006FA354
c3_at 0x9337, 2, call eax ; VA=006FA356
c3_at 0x9339, 3, add esp, strict byte 0x18 ; VA=006FA358
c3_at 0x933c, 2, mov ecx, dword [ebx] ; VA=006FA35B
c3_at 0x933e, 2, mov dword [ecx], eax ; VA=006FA35D
c3_at 0x9340, 3, mov dword [byte ecx + 4], edx ; VA=006FA35F
c3_at 0x9343, 1, pop esi ; VA=006FA362
c3_at 0x9344, 1, pop ebx ; VA=006FA363
c3_at 0x9345, 1, pop ebp ; VA=006FA364
c3_at 0x9346, 3, ret 0x18 ; VA=006FA365
c3_at 0x9349, 1, push ebp ; VA=006FA368
c3_at 0x934a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA369
c3_at 0x934c, 1, push ebx ; VA=006FA36B
c3_at 0x934d, 1, push esi ; VA=006FA36C
c3_at 0x934e, 1, push edi ; VA=006FA36D
c3_at 0x934f, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006FA36E
c3_at 0x9352, 3, mov edi, dword [byte ebp + 0xc] ; VA=006FA371
c3_at 0x9355, 3, mov esi, dword [byte ebp + 8] ; VA=006FA374
c3_at 0x9358, 5, mov eax, dword [dword 0x8fc15c] ; VA=006FA377
c3_at 0x935d, 3, cmp dword [eax], strict byte 0 ; VA=006FA37C
c3_at 0x9360, 2, je short 0x6fa3b7 ; VA=006FA37F
c3_at 0x9362, 2, c3rr 0x85, esi, esi ; test esi, esi ; VA=006FA381
c3_at 0x9364, 2, je short 0x6fa3b7 ; VA=006FA383
c3_at 0x9366, 2, c3rr 0x85, edi, edi ; test edi, edi ; VA=006FA385
c3_at 0x9368, 2, je short 0x6fa3b7 ; VA=006FA387
c3_at 0x936a, 3, cmp dword [ebx], strict byte 0 ; VA=006FA389
c3_at 0x936d, 2, jne short 0x6fa39a ; VA=006FA38C
c3_at 0x936f, 5, mov eax, strict dword 8 ; VA=006FA38E
c3_at 0x9374, 5, call near 0x402e7c ; VA=006FA393
c3_at 0x9379, 2, mov dword [ebx], eax ; VA=006FA398
c3_at 0x937b, 3, push dword [byte edi + 4] ; VA=006FA39A
c3_at 0x937e, 2, push dword [edi] ; VA=006FA39D
c3_at 0x9380, 3, push dword [byte esi + 4] ; VA=006FA39F
c3_at 0x9383, 2, push dword [esi] ; VA=006FA3A2
c3_at 0x9385, 5, mov eax, dword [dword 0x8fc15c] ; VA=006FA3A4
c3_at 0x938a, 2, mov eax, dword [eax] ; VA=006FA3A9
c3_at 0x938c, 2, call eax ; VA=006FA3AB
c3_at 0x938e, 3, add esp, strict byte 0x10 ; VA=006FA3AD
c3_at 0x9391, 2, mov ecx, dword [ebx] ; VA=006FA3B0
c3_at 0x9393, 2, mov dword [ecx], eax ; VA=006FA3B2
c3_at 0x9395, 3, mov dword [byte ecx + 4], edx ; VA=006FA3B4
c3_at 0x9398, 1, pop edi ; VA=006FA3B7
c3_at 0x9399, 1, pop esi ; VA=006FA3B8
c3_at 0x939a, 1, pop ebx ; VA=006FA3B9
c3_at 0x939b, 1, pop ebp ; VA=006FA3BA
c3_at 0x939c, 3, ret 0xc ; VA=006FA3BB
opaque 0x939f, 0x2f97be, 0x2
c3_at 0x93a1, 1, push ebp ; VA=006FA3C0
c3_at 0x93a2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA3C1
c3_at 0x93a4, 1, push ebx ; VA=006FA3C3
c3_at 0x93a5, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA3C4
c3_at 0x93a8, 5, mov eax, dword [dword 0x8fc3dc] ; VA=006FA3C7
c3_at 0x93ad, 3, cmp dword [eax], strict byte 0 ; VA=006FA3CC
c3_at 0x93b0, 2, je short 0x6fa3f2 ; VA=006FA3CF
c3_at 0x93b2, 3, cmp dword [ebx], strict byte 0 ; VA=006FA3D1
c3_at 0x93b5, 2, jne short 0x6fa3e2 ; VA=006FA3D4
c3_at 0x93b7, 5, mov eax, strict dword 8 ; VA=006FA3D6
c3_at 0x93bc, 5, call near 0x402e7c ; VA=006FA3DB
c3_at 0x93c1, 2, mov dword [ebx], eax ; VA=006FA3E0
c3_at 0x93c3, 5, mov eax, dword [dword 0x8fc3dc] ; VA=006FA3E2
c3_at 0x93c8, 2, mov eax, dword [eax] ; VA=006FA3E7
c3_at 0x93ca, 2, call eax ; VA=006FA3E9
c3_at 0x93cc, 2, mov ecx, dword [ebx] ; VA=006FA3EB
c3_at 0x93ce, 2, mov dword [ecx], eax ; VA=006FA3ED
c3_at 0x93d0, 3, mov dword [byte ecx + 4], edx ; VA=006FA3EF
c3_at 0x93d3, 1, pop ebx ; VA=006FA3F2
c3_at 0x93d4, 1, pop ebp ; VA=006FA3F3
c3_at 0x93d5, 3, ret 4 ; VA=006FA3F4
opaque 0x93d8, 0x2f97f7, 0x1
c3_at 0x93d9, 1, push ebp ; VA=006FA3F8
c3_at 0x93da, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA3F9
c3_at 0x93dc, 1, push ebx ; VA=006FA3FB
c3_at 0x93dd, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA3FC
c3_at 0x93e0, 5, mov eax, dword [dword 0x8fc1d8] ; VA=006FA3FF
c3_at 0x93e5, 3, cmp dword [eax], strict byte 0 ; VA=006FA404
c3_at 0x93e8, 2, je short 0x6fa42a ; VA=006FA407
c3_at 0x93ea, 3, cmp dword [ebx], strict byte 0 ; VA=006FA409
c3_at 0x93ed, 2, jne short 0x6fa41a ; VA=006FA40C
c3_at 0x93ef, 5, mov eax, strict dword 8 ; VA=006FA40E
c3_at 0x93f4, 5, call near 0x402e7c ; VA=006FA413
c3_at 0x93f9, 2, mov dword [ebx], eax ; VA=006FA418
c3_at 0x93fb, 5, mov eax, dword [dword 0x8fc1d8] ; VA=006FA41A
c3_at 0x9400, 2, mov eax, dword [eax] ; VA=006FA41F
c3_at 0x9402, 2, call eax ; VA=006FA421
c3_at 0x9404, 2, mov ecx, dword [ebx] ; VA=006FA423
c3_at 0x9406, 2, mov dword [ecx], eax ; VA=006FA425
c3_at 0x9408, 3, mov dword [byte ecx + 4], edx ; VA=006FA427
c3_at 0x940b, 1, pop ebx ; VA=006FA42A
c3_at 0x940c, 1, pop ebp ; VA=006FA42B
c3_at 0x940d, 3, ret 4 ; VA=006FA42C
opaque 0x9410, 0x2f982f, 0x1
c3_at 0x9411, 1, push ebp ; VA=006FA430
c3_at 0x9412, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA431
c3_at 0x9414, 1, push ebx ; VA=006FA433
c3_at 0x9415, 1, push esi ; VA=006FA434
c3_at 0x9416, 3, mov esi, dword [byte ebp + 0xc] ; VA=006FA435
c3_at 0x9419, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA438
c3_at 0x941c, 5, mov eax, dword [dword 0x8fcbc0] ; VA=006FA43B
c3_at 0x9421, 3, cmp dword [eax], strict byte 0 ; VA=006FA440
c3_at 0x9424, 2, je short 0x6fa46d ; VA=006FA443
c3_at 0x9426, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA445
c3_at 0x9428, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FA447
c3_at 0x942a, 5, call near 0x405a4c ; VA=006FA449
c3_at 0x942f, 3, mov eax, dword [byte ebp + 0x14] ; VA=006FA44E
c3_at 0x9432, 1, push eax ; VA=006FA451
c3_at 0x9433, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA452
c3_at 0x9436, 1, push eax ; VA=006FA455
c3_at 0x9437, 1, push esi ; VA=006FA456
c3_at 0x9438, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA457
c3_at 0x943a, 5, call near 0x405918 ; VA=006FA459
c3_at 0x943f, 1, push eax ; VA=006FA45E
c3_at 0x9440, 5, mov eax, dword [dword 0x8fcbc0] ; VA=006FA45F
c3_at 0x9445, 2, mov eax, dword [eax] ; VA=006FA464
c3_at 0x9447, 2, call eax ; VA=006FA466
c3_at 0x9449, 3, add esp, strict byte 0x10 ; VA=006FA468
c3_at 0x944c, 2, jmp short 0x6fa46f ; VA=006FA46B
c3_at 0x944e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA46D
c3_at 0x9450, 1, pop esi ; VA=006FA46F
c3_at 0x9451, 1, pop ebx ; VA=006FA470
c3_at 0x9452, 1, pop ebp ; VA=006FA471
c3_at 0x9453, 3, ret 0x10 ; VA=006FA472
opaque 0x9456, 0x2f9875, 0x3
c3_at 0x9459, 1, push ebp ; VA=006FA478
c3_at 0x945a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA479
c3_at 0x945c, 1, push ebx ; VA=006FA47B
c3_at 0x945d, 3, mov eax, dword [byte ebp + 8] ; VA=006FA47C
c3_at 0x9460, 5, call near 0x4058b0 ; VA=006FA47F
c3_at 0x9465, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA484
c3_at 0x9467, 1, push ebp ; VA=006FA486
c3_at 0x9468, 5, push strict dword 0x6fa4d1 ; VA=006FA487
c3_at 0x946d, 3, push dword fs:[eax] ; VA=006FA48C
c3_at 0x9470, 3, mov dword fs:[eax], esp ; VA=006FA48F
c3_at 0x9473, 5, mov eax, dword [dword 0x8fc3b8] ; VA=006FA492
c3_at 0x9478, 3, cmp dword [eax], strict byte 0 ; VA=006FA497
c3_at 0x947b, 2, je short 0x6fa4b9 ; VA=006FA49A
c3_at 0x947d, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA49C
c3_at 0x9480, 1, push eax ; VA=006FA49F
c3_at 0x9481, 3, lea eax, [byte ebp + 8] ; VA=006FA4A0
c3_at 0x9484, 5, call near 0x405918 ; VA=006FA4A3
c3_at 0x9489, 1, push eax ; VA=006FA4A8
c3_at 0x948a, 5, mov eax, dword [dword 0x8fc3b8] ; VA=006FA4A9
c3_at 0x948f, 2, mov eax, dword [eax] ; VA=006FA4AE
c3_at 0x9491, 2, call eax ; VA=006FA4B0
c3_at 0x9493, 3, add esp, strict byte 8 ; VA=006FA4B2
c3_at 0x9496, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FA4B5
c3_at 0x9498, 2, jmp short 0x6fa4bb ; VA=006FA4B7
c3_at 0x949a, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006FA4B9
c3_at 0x949c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA4BB
c3_at 0x949e, 1, pop edx ; VA=006FA4BD
c3_at 0x949f, 1, pop ecx ; VA=006FA4BE
c3_at 0x94a0, 1, pop ecx ; VA=006FA4BF
c3_at 0x94a1, 3, mov dword fs:[eax], edx ; VA=006FA4C0
c3_at 0x94a4, 5, push strict dword 0x6fa4d8 ; VA=006FA4C3
c3_at 0x94a9, 3, lea eax, [byte ebp + 8] ; VA=006FA4C8
c3_at 0x94ac, 5, call near 0x405400 ; VA=006FA4CB
c3_at 0x94b1, 1, ret ; VA=006FA4D0
opaque 0x94b2, 0x2f98d1, 0xf
c3_at 0x94c1, 1, push ebp ; VA=006FA4E0
c3_at 0x94c2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA4E1
c3_at 0x94c4, 1, push ebx ; VA=006FA4E3
c3_at 0x94c5, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA4E4
c3_at 0x94c8, 5, mov eax, dword [dword 0x8fc4ec] ; VA=006FA4E7
c3_at 0x94cd, 3, cmp dword [eax], strict byte 0 ; VA=006FA4EC
c3_at 0x94d0, 2, je short 0x6fa517 ; VA=006FA4EF
c3_at 0x94d2, 3, cmp dword [ebx], strict byte 0 ; VA=006FA4F1
c3_at 0x94d5, 2, jne short 0x6fa502 ; VA=006FA4F4
c3_at 0x94d7, 5, mov eax, strict dword 8 ; VA=006FA4F6
c3_at 0x94dc, 5, call near 0x402e7c ; VA=006FA4FB
c3_at 0x94e1, 2, mov dword [ebx], eax ; VA=006FA500
c3_at 0x94e3, 3, mov eax, dword [byte ebp + 8] ; VA=006FA502
c3_at 0x94e6, 1, push eax ; VA=006FA505
c3_at 0x94e7, 5, mov eax, dword [dword 0x8fc4ec] ; VA=006FA506
c3_at 0x94ec, 2, mov eax, dword [eax] ; VA=006FA50B
c3_at 0x94ee, 2, call eax ; VA=006FA50D
c3_at 0x94f0, 1, pop ecx ; VA=006FA50F
c3_at 0x94f1, 2, mov ecx, dword [ebx] ; VA=006FA510
c3_at 0x94f3, 2, mov dword [ecx], eax ; VA=006FA512
c3_at 0x94f5, 3, mov dword [byte ecx + 4], edx ; VA=006FA514
c3_at 0x94f8, 1, pop ebx ; VA=006FA517
c3_at 0x94f9, 1, pop ebp ; VA=006FA518
c3_at 0x94fa, 3, ret 8 ; VA=006FA519
c3_at 0x94fd, 1, push ebp ; VA=006FA51C
c3_at 0x94fe, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA51D
c3_at 0x9500, 1, push ebx ; VA=006FA51F
c3_at 0x9501, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA520
c3_at 0x9504, 3, mov eax, dword [byte ebp + 8] ; VA=006FA523
c3_at 0x9507, 5, call near 0x4058b0 ; VA=006FA526
c3_at 0x950c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA52B
c3_at 0x950e, 1, push ebp ; VA=006FA52D
c3_at 0x950f, 5, push strict dword 0x6fa588 ; VA=006FA52E
c3_at 0x9514, 3, push dword fs:[eax] ; VA=006FA533
c3_at 0x9517, 3, mov dword fs:[eax], esp ; VA=006FA536
c3_at 0x951a, 5, mov eax, dword [dword 0x8fc684] ; VA=006FA539
c3_at 0x951f, 3, cmp dword [eax], strict byte 0 ; VA=006FA53E
c3_at 0x9522, 2, je short 0x6fa570 ; VA=006FA541
c3_at 0x9524, 3, cmp dword [ebx], strict byte 0 ; VA=006FA543
c3_at 0x9527, 2, jne short 0x6fa554 ; VA=006FA546
c3_at 0x9529, 5, mov eax, strict dword 8 ; VA=006FA548
c3_at 0x952e, 5, call near 0x402e7c ; VA=006FA54D
c3_at 0x9533, 2, mov dword [ebx], eax ; VA=006FA552
c3_at 0x9535, 2, mov eax, dword [ebx] ; VA=006FA554
c3_at 0x9537, 1, push eax ; VA=006FA556
c3_at 0x9538, 3, lea eax, [byte ebp + 8] ; VA=006FA557
c3_at 0x953b, 5, call near 0x405918 ; VA=006FA55A
c3_at 0x9540, 1, push eax ; VA=006FA55F
c3_at 0x9541, 5, mov eax, dword [dword 0x8fc684] ; VA=006FA560
c3_at 0x9546, 2, mov eax, dword [eax] ; VA=006FA565
c3_at 0x9548, 2, call eax ; VA=006FA567
c3_at 0x954a, 3, add esp, strict byte 8 ; VA=006FA569
c3_at 0x954d, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FA56C
c3_at 0x954f, 2, jmp short 0x6fa572 ; VA=006FA56E
c3_at 0x9551, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006FA570
c3_at 0x9553, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA572
c3_at 0x9555, 1, pop edx ; VA=006FA574
c3_at 0x9556, 1, pop ecx ; VA=006FA575
c3_at 0x9557, 1, pop ecx ; VA=006FA576
c3_at 0x9558, 3, mov dword fs:[eax], edx ; VA=006FA577
c3_at 0x955b, 5, push strict dword 0x6fa58f ; VA=006FA57A
c3_at 0x9560, 3, lea eax, [byte ebp + 8] ; VA=006FA57F
c3_at 0x9563, 5, call near 0x405400 ; VA=006FA582
c3_at 0x9568, 1, ret ; VA=006FA587
opaque 0x9569, 0x2f9988, 0x10
c3_at 0x9579, 1, push ebp ; VA=006FA598
c3_at 0x957a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA599
c3_at 0x957c, 1, push ebx ; VA=006FA59B
c3_at 0x957d, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA59C
c3_at 0x9580, 3, mov eax, dword [byte ebp + 8] ; VA=006FA59F
c3_at 0x9583, 5, call near 0x4058b0 ; VA=006FA5A2
c3_at 0x9588, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA5A7
c3_at 0x958a, 1, push ebp ; VA=006FA5A9
c3_at 0x958b, 5, push strict dword 0x6fa604 ; VA=006FA5AA
c3_at 0x9590, 3, push dword fs:[eax] ; VA=006FA5AF
c3_at 0x9593, 3, mov dword fs:[eax], esp ; VA=006FA5B2
c3_at 0x9596, 5, mov eax, dword [dword 0x8fccd8] ; VA=006FA5B5
c3_at 0x959b, 3, cmp dword [eax], strict byte 0 ; VA=006FA5BA
c3_at 0x959e, 2, je short 0x6fa5ec ; VA=006FA5BD
c3_at 0x95a0, 3, cmp dword [ebx], strict byte 0 ; VA=006FA5BF
c3_at 0x95a3, 2, jne short 0x6fa5d0 ; VA=006FA5C2
c3_at 0x95a5, 5, mov eax, strict dword 8 ; VA=006FA5C4
c3_at 0x95aa, 5, call near 0x402e7c ; VA=006FA5C9
c3_at 0x95af, 2, mov dword [ebx], eax ; VA=006FA5CE
c3_at 0x95b1, 2, mov eax, dword [ebx] ; VA=006FA5D0
c3_at 0x95b3, 1, push eax ; VA=006FA5D2
c3_at 0x95b4, 3, lea eax, [byte ebp + 8] ; VA=006FA5D3
c3_at 0x95b7, 5, call near 0x405918 ; VA=006FA5D6
c3_at 0x95bc, 1, push eax ; VA=006FA5DB
c3_at 0x95bd, 5, mov eax, dword [dword 0x8fccd8] ; VA=006FA5DC
c3_at 0x95c2, 2, mov eax, dword [eax] ; VA=006FA5E1
c3_at 0x95c4, 2, call eax ; VA=006FA5E3
c3_at 0x95c6, 3, add esp, strict byte 8 ; VA=006FA5E5
c3_at 0x95c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FA5E8
c3_at 0x95cb, 2, jmp short 0x6fa5ee ; VA=006FA5EA
c3_at 0x95cd, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006FA5EC
c3_at 0x95cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA5EE
c3_at 0x95d1, 1, pop edx ; VA=006FA5F0
c3_at 0x95d2, 1, pop ecx ; VA=006FA5F1
c3_at 0x95d3, 1, pop ecx ; VA=006FA5F2
c3_at 0x95d4, 3, mov dword fs:[eax], edx ; VA=006FA5F3
c3_at 0x95d7, 5, push strict dword 0x6fa60b ; VA=006FA5F6
c3_at 0x95dc, 3, lea eax, [byte ebp + 8] ; VA=006FA5FB
c3_at 0x95df, 5, call near 0x405400 ; VA=006FA5FE
c3_at 0x95e4, 1, ret ; VA=006FA603
opaque 0x95e5, 0x2f9a04, 0x10
c3_at 0x95f5, 1, push ebp ; VA=006FA614
c3_at 0x95f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA615
c3_at 0x95f8, 1, push ebx ; VA=006FA617
c3_at 0x95f9, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA618
c3_at 0x95fc, 3, mov eax, dword [byte ebp + 8] ; VA=006FA61B
c3_at 0x95ff, 5, call near 0x4058b0 ; VA=006FA61E
c3_at 0x9604, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA623
c3_at 0x9606, 1, push ebp ; VA=006FA625
c3_at 0x9607, 5, push strict dword 0x6fa684 ; VA=006FA626
c3_at 0x960c, 3, push dword fs:[eax] ; VA=006FA62B
c3_at 0x960f, 3, mov dword fs:[eax], esp ; VA=006FA62E
c3_at 0x9612, 5, mov eax, dword [dword 0x8fbb20] ; VA=006FA631
c3_at 0x9617, 3, cmp dword [eax], strict byte 0 ; VA=006FA636
c3_at 0x961a, 2, je short 0x6fa66c ; VA=006FA639
c3_at 0x961c, 3, cmp dword [ebx], strict byte 0 ; VA=006FA63B
c3_at 0x961f, 2, jne short 0x6fa64c ; VA=006FA63E
c3_at 0x9621, 5, mov eax, strict dword 8 ; VA=006FA640
c3_at 0x9626, 5, call near 0x402e7c ; VA=006FA645
c3_at 0x962b, 2, mov dword [ebx], eax ; VA=006FA64A
c3_at 0x962d, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA64C
c3_at 0x9630, 1, push eax ; VA=006FA64F
c3_at 0x9631, 2, mov eax, dword [ebx] ; VA=006FA650
c3_at 0x9633, 1, push eax ; VA=006FA652
c3_at 0x9634, 3, lea eax, [byte ebp + 8] ; VA=006FA653
c3_at 0x9637, 5, call near 0x405918 ; VA=006FA656
c3_at 0x963c, 1, push eax ; VA=006FA65B
c3_at 0x963d, 5, mov eax, dword [dword 0x8fbb20] ; VA=006FA65C
c3_at 0x9642, 2, mov eax, dword [eax] ; VA=006FA661
c3_at 0x9644, 2, call eax ; VA=006FA663
c3_at 0x9646, 3, add esp, strict byte 0xc ; VA=006FA665
c3_at 0x9649, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FA668
c3_at 0x964b, 2, jmp short 0x6fa66e ; VA=006FA66A
c3_at 0x964d, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006FA66C
c3_at 0x964f, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA66E
c3_at 0x9651, 1, pop edx ; VA=006FA670
c3_at 0x9652, 1, pop ecx ; VA=006FA671
c3_at 0x9653, 1, pop ecx ; VA=006FA672
c3_at 0x9654, 3, mov dword fs:[eax], edx ; VA=006FA673
c3_at 0x9657, 5, push strict dword 0x6fa68b ; VA=006FA676
c3_at 0x965c, 3, lea eax, [byte ebp + 8] ; VA=006FA67B
c3_at 0x965f, 5, call near 0x405400 ; VA=006FA67E
c3_at 0x9664, 1, ret ; VA=006FA683
opaque 0x9665, 0x2f9a84, 0x10
c3_at 0x9675, 1, push ebp ; VA=006FA694
c3_at 0x9676, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA695
c3_at 0x9678, 1, push ebx ; VA=006FA697
c3_at 0x9679, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA698
c3_at 0x967c, 3, mov eax, dword [byte ebp + 8] ; VA=006FA69B
c3_at 0x967f, 5, call near 0x4058b0 ; VA=006FA69E
c3_at 0x9684, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA6A3
c3_at 0x9686, 1, push ebp ; VA=006FA6A5
c3_at 0x9687, 5, push strict dword 0x6fa704 ; VA=006FA6A6
c3_at 0x968c, 3, push dword fs:[eax] ; VA=006FA6AB
c3_at 0x968f, 3, mov dword fs:[eax], esp ; VA=006FA6AE
c3_at 0x9692, 5, mov eax, dword [dword 0x8fc124] ; VA=006FA6B1
c3_at 0x9697, 3, cmp dword [eax], strict byte 0 ; VA=006FA6B6
c3_at 0x969a, 2, je short 0x6fa6ec ; VA=006FA6B9
c3_at 0x969c, 3, cmp dword [ebx], strict byte 0 ; VA=006FA6BB
c3_at 0x969f, 2, jne short 0x6fa6cc ; VA=006FA6BE
c3_at 0x96a1, 5, mov eax, strict dword 8 ; VA=006FA6C0
c3_at 0x96a6, 5, call near 0x402e7c ; VA=006FA6C5
c3_at 0x96ab, 2, mov dword [ebx], eax ; VA=006FA6CA
c3_at 0x96ad, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA6CC
c3_at 0x96b0, 1, push eax ; VA=006FA6CF
c3_at 0x96b1, 2, mov eax, dword [ebx] ; VA=006FA6D0
c3_at 0x96b3, 1, push eax ; VA=006FA6D2
c3_at 0x96b4, 3, lea eax, [byte ebp + 8] ; VA=006FA6D3
c3_at 0x96b7, 5, call near 0x405918 ; VA=006FA6D6
c3_at 0x96bc, 1, push eax ; VA=006FA6DB
c3_at 0x96bd, 5, mov eax, dword [dword 0x8fc124] ; VA=006FA6DC
c3_at 0x96c2, 2, mov eax, dword [eax] ; VA=006FA6E1
c3_at 0x96c4, 2, call eax ; VA=006FA6E3
c3_at 0x96c6, 3, add esp, strict byte 0xc ; VA=006FA6E5
c3_at 0x96c9, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FA6E8
c3_at 0x96cb, 2, jmp short 0x6fa6ee ; VA=006FA6EA
c3_at 0x96cd, 2, c3rr 0x33, ebx, ebx ; xor ebx, ebx ; VA=006FA6EC
c3_at 0x96cf, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA6EE
c3_at 0x96d1, 1, pop edx ; VA=006FA6F0
c3_at 0x96d2, 1, pop ecx ; VA=006FA6F1
c3_at 0x96d3, 1, pop ecx ; VA=006FA6F2
c3_at 0x96d4, 3, mov dword fs:[eax], edx ; VA=006FA6F3
c3_at 0x96d7, 5, push strict dword 0x6fa70b ; VA=006FA6F6
c3_at 0x96dc, 3, lea eax, [byte ebp + 8] ; VA=006FA6FB
c3_at 0x96df, 5, call near 0x405400 ; VA=006FA6FE
c3_at 0x96e4, 1, ret ; VA=006FA703
opaque 0x96e5, 0x2f9b04, 0x10
c3_at 0x96f5, 1, push ebp ; VA=006FA714
c3_at 0x96f6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA715
c3_at 0x96f8, 1, push ebx ; VA=006FA717
c3_at 0x96f9, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA718
c3_at 0x96fc, 5, mov eax, dword [dword 0x8fba50] ; VA=006FA71B
c3_at 0x9701, 3, cmp dword [eax], strict byte 0 ; VA=006FA720
c3_at 0x9704, 2, je short 0x6fa739 ; VA=006FA723
c3_at 0x9706, 5, mov eax, dword [dword 0x8fba50] ; VA=006FA725
c3_at 0x970b, 2, mov eax, dword [eax] ; VA=006FA72A
c3_at 0x970d, 2, call eax ; VA=006FA72C
c3_at 0x970f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FA72E
c3_at 0x9711, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA730
c3_at 0x9713, 5, call near 0x4055f8 ; VA=006FA732
c3_at 0x9718, 2, jmp short 0x6fa740 ; VA=006FA737
c3_at 0x971a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA739
c3_at 0x971c, 5, call near 0x405400 ; VA=006FA73B
c3_at 0x9721, 1, pop ebx ; VA=006FA740
c3_at 0x9722, 1, pop ebp ; VA=006FA741
c3_at 0x9723, 3, ret 4 ; VA=006FA742
opaque 0x9726, 0x2f9b45, 0x3
c3_at 0x9729, 1, push ebp ; VA=006FA748
c3_at 0x972a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA749
c3_at 0x972c, 5, mov eax, dword [dword 0x8fc504] ; VA=006FA74B
c3_at 0x9731, 3, cmp dword [eax], strict byte 0 ; VA=006FA750
c3_at 0x9734, 2, je short 0x6fa76a ; VA=006FA753
c3_at 0x9736, 3, mov eax, dword [byte ebp + 8] ; VA=006FA755
c3_at 0x9739, 5, call near 0x405918 ; VA=006FA758
c3_at 0x973e, 1, push eax ; VA=006FA75D
c3_at 0x973f, 5, mov eax, dword [dword 0x8fc504] ; VA=006FA75E
c3_at 0x9744, 2, mov eax, dword [eax] ; VA=006FA763
c3_at 0x9746, 2, call eax ; VA=006FA765
c3_at 0x9748, 1, pop ecx ; VA=006FA767
c3_at 0x9749, 2, jmp short 0x6fa76c ; VA=006FA768
c3_at 0x974b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA76A
c3_at 0x974d, 1, pop ebp ; VA=006FA76C
c3_at 0x974e, 3, ret 4 ; VA=006FA76D
c3_at 0x9751, 5, mov eax, dword [dword 0x8fc184] ; VA=006FA770
c3_at 0x9756, 3, cmp dword [eax], strict byte 0 ; VA=006FA775
c3_at 0x9759, 2, je short 0x6fa784 ; VA=006FA778
c3_at 0x975b, 5, mov eax, dword [dword 0x8fc184] ; VA=006FA77A
c3_at 0x9760, 2, mov eax, dword [eax] ; VA=006FA77F
c3_at 0x9762, 2, call eax ; VA=006FA781
c3_at 0x9764, 1, ret ; VA=006FA783
c3_at 0x9765, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA784
c3_at 0x9767, 1, ret ; VA=006FA786
opaque 0x9768, 0x2f9b87, 0x1
c3_at 0x9769, 1, push ebp ; VA=006FA788
c3_at 0x976a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA789
c3_at 0x976c, 5, mov eax, dword [dword 0x8fc9d4] ; VA=006FA78B
c3_at 0x9771, 3, cmp dword [eax], strict byte 0 ; VA=006FA790
c3_at 0x9774, 2, je short 0x6fa7a5 ; VA=006FA793
c3_at 0x9776, 3, mov eax, dword [byte ebp + 8] ; VA=006FA795
c3_at 0x9779, 1, push eax ; VA=006FA798
c3_at 0x977a, 5, mov eax, dword [dword 0x8fc9d4] ; VA=006FA799
c3_at 0x977f, 2, mov eax, dword [eax] ; VA=006FA79E
c3_at 0x9781, 2, call eax ; VA=006FA7A0
c3_at 0x9783, 1, pop ecx ; VA=006FA7A2
c3_at 0x9784, 2, jmp short 0x6fa7a7 ; VA=006FA7A3
c3_at 0x9786, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA7A5
c3_at 0x9788, 1, pop ebp ; VA=006FA7A7
c3_at 0x9789, 3, ret 4 ; VA=006FA7A8
opaque 0x978c, 0x2f9bab, 0x1
c3_at 0x978d, 1, push ebp ; VA=006FA7AC
c3_at 0x978e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA7AD
c3_at 0x9790, 3, add esp, strict byte -8 ; VA=006FA7AF
c3_at 0x9793, 1, push ebx ; VA=006FA7B2
c3_at 0x9794, 3, mov ebx, dword [byte ebp + 0x10] ; VA=006FA7B3
c3_at 0x9797, 5, mov eax, dword [dword 0x8fc6b4] ; VA=006FA7B6
c3_at 0x979c, 3, cmp dword [eax], strict byte 0 ; VA=006FA7BB
c3_at 0x979f, 2, je short 0x6fa7f6 ; VA=006FA7BE
c3_at 0x97a1, 3, cmp dword [ebx], strict byte 0 ; VA=006FA7C0
c3_at 0x97a4, 2, jne short 0x6fa7d1 ; VA=006FA7C3
c3_at 0x97a6, 5, mov eax, strict dword 8 ; VA=006FA7C5
c3_at 0x97ab, 5, call near 0x402e7c ; VA=006FA7CA
c3_at 0x97b0, 2, mov dword [ebx], eax ; VA=006FA7CF
c3_at 0x97b2, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA7D1
c3_at 0x97b5, 1, push eax ; VA=006FA7D4
c3_at 0x97b6, 3, mov eax, dword [byte ebp + 8] ; VA=006FA7D5
c3_at 0x97b9, 1, push eax ; VA=006FA7D8
c3_at 0x97ba, 3, lea eax, [byte ebp - 8] ; VA=006FA7D9
c3_at 0x97bd, 1, push eax ; VA=006FA7DC
c3_at 0x97be, 5, mov eax, dword [dword 0x8fc6b4] ; VA=006FA7DD
c3_at 0x97c3, 2, mov eax, dword [eax] ; VA=006FA7E2
c3_at 0x97c5, 2, call eax ; VA=006FA7E4
c3_at 0x97c7, 3, add esp, strict byte 0xc ; VA=006FA7E6
c3_at 0x97ca, 2, mov eax, dword [ebx] ; VA=006FA7E9
c3_at 0x97cc, 3, mov edx, dword [byte ebp - 8] ; VA=006FA7EB
c3_at 0x97cf, 2, mov dword [eax], edx ; VA=006FA7EE
c3_at 0x97d1, 3, mov edx, dword [byte ebp - 4] ; VA=006FA7F0
c3_at 0x97d4, 3, mov dword [byte eax + 4], edx ; VA=006FA7F3
c3_at 0x97d7, 1, pop ebx ; VA=006FA7F6
c3_at 0x97d8, 1, pop ecx ; VA=006FA7F7
c3_at 0x97d9, 1, pop ecx ; VA=006FA7F8
c3_at 0x97da, 1, pop ebp ; VA=006FA7F9
c3_at 0x97db, 3, ret 0xc ; VA=006FA7FA
opaque 0x97de, 0x2f9bfd, 0x3
c3_at 0x97e1, 1, push ebp ; VA=006FA800
c3_at 0x97e2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA801
c3_at 0x97e4, 5, mov eax, dword [dword 0x8fc300] ; VA=006FA803
c3_at 0x97e9, 3, cmp dword [eax], strict byte 0 ; VA=006FA808
c3_at 0x97ec, 2, je short 0x6fa82d ; VA=006FA80B
c3_at 0x97ee, 4, cmp dword [byte ebp + 8], strict byte 0 ; VA=006FA80D
c3_at 0x97f2, 2, je short 0x6fa829 ; VA=006FA811
c3_at 0x97f4, 3, mov eax, dword [byte ebp + 8] ; VA=006FA813
c3_at 0x97f7, 3, push dword [byte eax + 4] ; VA=006FA816
c3_at 0x97fa, 2, push dword [eax] ; VA=006FA819
c3_at 0x97fc, 5, mov eax, dword [dword 0x8fc300] ; VA=006FA81B
c3_at 0x9801, 2, mov eax, dword [eax] ; VA=006FA820
c3_at 0x9803, 2, call eax ; VA=006FA822
c3_at 0x9805, 3, add esp, strict byte 8 ; VA=006FA824
c3_at 0x9808, 2, jmp short 0x6fa82f ; VA=006FA827
c3_at 0x980a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA829
c3_at 0x980c, 2, jmp short 0x6fa82f ; VA=006FA82B
c3_at 0x980e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA82D
c3_at 0x9810, 1, pop ebp ; VA=006FA82F
c3_at 0x9811, 3, ret 4 ; VA=006FA830
opaque 0x9814, 0x2f9c33, 0x1
c3_at 0x9815, 1, push ebp ; VA=006FA834
c3_at 0x9816, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA835
c3_at 0x9818, 5, mov eax, dword [dword 0x8fc140] ; VA=006FA837
c3_at 0x981d, 3, cmp dword [eax], strict byte 0 ; VA=006FA83C
c3_at 0x9820, 2, je short 0x6fa861 ; VA=006FA83F
c3_at 0x9822, 4, cmp dword [byte ebp + 8], strict byte 0 ; VA=006FA841
c3_at 0x9826, 2, je short 0x6fa85d ; VA=006FA845
c3_at 0x9828, 3, mov eax, dword [byte ebp + 8] ; VA=006FA847
c3_at 0x982b, 3, push dword [byte eax + 4] ; VA=006FA84A
c3_at 0x982e, 2, push dword [eax] ; VA=006FA84D
c3_at 0x9830, 5, mov eax, dword [dword 0x8fc140] ; VA=006FA84F
c3_at 0x9835, 2, mov eax, dword [eax] ; VA=006FA854
c3_at 0x9837, 2, call eax ; VA=006FA856
c3_at 0x9839, 3, add esp, strict byte 8 ; VA=006FA858
c3_at 0x983c, 2, jmp short 0x6fa863 ; VA=006FA85B
c3_at 0x983e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA85D
c3_at 0x9840, 2, jmp short 0x6fa863 ; VA=006FA85F
c3_at 0x9842, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA861
c3_at 0x9844, 1, pop ebp ; VA=006FA863
c3_at 0x9845, 3, ret 4 ; VA=006FA864
opaque 0x9848, 0x2f9c67, 0x1
c3_at 0x9849, 1, push ebp ; VA=006FA868
c3_at 0x984a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA869
c3_at 0x984c, 1, push ebx ; VA=006FA86B
c3_at 0x984d, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA86C
c3_at 0x9850, 5, mov eax, dword [dword 0x8fba38] ; VA=006FA86F
c3_at 0x9855, 3, cmp dword [eax], strict byte 0 ; VA=006FA874
c3_at 0x9858, 2, je short 0x6fa8a7 ; VA=006FA877
c3_at 0x985a, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=006FA879
c3_at 0x985e, 2, je short 0x6fa89e ; VA=006FA87D
c3_at 0x9860, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA87F
c3_at 0x9863, 3, push dword [byte eax + 4] ; VA=006FA882
c3_at 0x9866, 2, push dword [eax] ; VA=006FA885
c3_at 0x9868, 5, mov eax, dword [dword 0x8fba38] ; VA=006FA887
c3_at 0x986d, 2, mov eax, dword [eax] ; VA=006FA88C
c3_at 0x986f, 2, call eax ; VA=006FA88E
c3_at 0x9871, 3, add esp, strict byte 8 ; VA=006FA890
c3_at 0x9874, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FA893
c3_at 0x9876, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA895
c3_at 0x9878, 5, call near 0x4055f8 ; VA=006FA897
c3_at 0x987d, 2, jmp short 0x6fa8ae ; VA=006FA89C
c3_at 0x987f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA89E
c3_at 0x9881, 5, call near 0x405400 ; VA=006FA8A0
c3_at 0x9886, 2, jmp short 0x6fa8ae ; VA=006FA8A5
c3_at 0x9888, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA8A7
c3_at 0x988a, 5, call near 0x405400 ; VA=006FA8A9
c3_at 0x988f, 1, pop ebx ; VA=006FA8AE
c3_at 0x9890, 1, pop ebp ; VA=006FA8AF
c3_at 0x9891, 3, ret 8 ; VA=006FA8B0
opaque 0x9894, 0x2f9cb3, 0x1
c3_at 0x9895, 1, push ebp ; VA=006FA8B4
c3_at 0x9896, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA8B5
c3_at 0x9898, 1, push ebx ; VA=006FA8B7
c3_at 0x9899, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FA8B8
c3_at 0x989c, 5, mov eax, dword [dword 0x8fca00] ; VA=006FA8BB
c3_at 0x98a1, 3, cmp dword [eax], strict byte 0 ; VA=006FA8C0
c3_at 0x98a4, 2, je short 0x6fa8f9 ; VA=006FA8C3
c3_at 0x98a6, 3, cmp dword [ebx], strict byte 0 ; VA=006FA8C5
c3_at 0x98a9, 2, jne short 0x6fa8d6 ; VA=006FA8C8
c3_at 0x98ab, 5, mov eax, strict dword 0x18 ; VA=006FA8CA
c3_at 0x98b0, 5, call near 0x402e7c ; VA=006FA8CF
c3_at 0x98b5, 2, mov dword [ebx], eax ; VA=006FA8D4
c3_at 0x98b7, 4, cmp dword [byte ebp + 8], strict byte 0 ; VA=006FA8D6
c3_at 0x98bb, 2, je short 0x6fa8f5 ; VA=006FA8DA
c3_at 0x98bd, 2, mov eax, dword [ebx] ; VA=006FA8DC
c3_at 0x98bf, 1, push eax ; VA=006FA8DE
c3_at 0x98c0, 3, mov eax, dword [byte ebp + 8] ; VA=006FA8DF
c3_at 0x98c3, 3, push dword [byte eax + 4] ; VA=006FA8E2
c3_at 0x98c6, 2, push dword [eax] ; VA=006FA8E5
c3_at 0x98c8, 5, mov eax, dword [dword 0x8fca00] ; VA=006FA8E7
c3_at 0x98cd, 2, mov eax, dword [eax] ; VA=006FA8EC
c3_at 0x98cf, 2, call eax ; VA=006FA8EE
c3_at 0x98d1, 3, add esp, strict byte 0xc ; VA=006FA8F0
c3_at 0x98d4, 2, jmp short 0x6fa8fb ; VA=006FA8F3
c3_at 0x98d6, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA8F5
c3_at 0x98d8, 2, jmp short 0x6fa8fb ; VA=006FA8F7
c3_at 0x98da, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA8F9
c3_at 0x98dc, 1, pop ebx ; VA=006FA8FB
c3_at 0x98dd, 1, pop ebp ; VA=006FA8FC
c3_at 0x98de, 3, ret 8 ; VA=006FA8FD
c3_at 0x98e1, 1, push ebp ; VA=006FA900
c3_at 0x98e2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA901
c3_at 0x98e4, 1, push ebx ; VA=006FA903
c3_at 0x98e5, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA904
c3_at 0x98e8, 5, mov eax, dword [dword 0x8fc2c0] ; VA=006FA907
c3_at 0x98ed, 3, cmp dword [eax], strict byte 0 ; VA=006FA90C
c3_at 0x98f0, 2, je short 0x6fa943 ; VA=006FA90F
c3_at 0x98f2, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=006FA911
c3_at 0x98f6, 2, je short 0x6fa93a ; VA=006FA915
c3_at 0x98f8, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FA917
c3_at 0x98fb, 1, push eax ; VA=006FA91A
c3_at 0x98fc, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA91B
c3_at 0x98ff, 3, push dword [byte eax + 4] ; VA=006FA91E
c3_at 0x9902, 2, push dword [eax] ; VA=006FA921
c3_at 0x9904, 5, mov eax, dword [dword 0x8fc2c0] ; VA=006FA923
c3_at 0x9909, 2, mov eax, dword [eax] ; VA=006FA928
c3_at 0x990b, 2, call eax ; VA=006FA92A
c3_at 0x990d, 3, add esp, strict byte 0xc ; VA=006FA92C
c3_at 0x9910, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FA92F
c3_at 0x9912, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA931
c3_at 0x9914, 5, call near 0x4055f8 ; VA=006FA933
c3_at 0x9919, 2, jmp short 0x6fa94a ; VA=006FA938
c3_at 0x991b, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA93A
c3_at 0x991d, 5, call near 0x405400 ; VA=006FA93C
c3_at 0x9922, 2, jmp short 0x6fa94a ; VA=006FA941
c3_at 0x9924, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA943
c3_at 0x9926, 5, call near 0x405400 ; VA=006FA945
c3_at 0x992b, 1, pop ebx ; VA=006FA94A
c3_at 0x992c, 1, pop ebp ; VA=006FA94B
c3_at 0x992d, 3, ret 0xc ; VA=006FA94C
opaque 0x9930, 0x2f9d4f, 0x1
c3_at 0x9931, 1, push ebp ; VA=006FA950
c3_at 0x9932, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA951
c3_at 0x9934, 1, push ebx ; VA=006FA953
c3_at 0x9935, 3, mov ebx, dword [byte ebp + 8] ; VA=006FA954
c3_at 0x9938, 5, mov eax, dword [dword 0x8fce08] ; VA=006FA957
c3_at 0x993d, 3, cmp dword [eax], strict byte 0 ; VA=006FA95C
c3_at 0x9940, 2, je short 0x6fa98f ; VA=006FA95F
c3_at 0x9942, 4, cmp dword [byte ebp + 0xc], strict byte 0 ; VA=006FA961
c3_at 0x9946, 2, je short 0x6fa986 ; VA=006FA965
c3_at 0x9948, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA967
c3_at 0x994b, 3, push dword [byte eax + 4] ; VA=006FA96A
c3_at 0x994e, 2, push dword [eax] ; VA=006FA96D
c3_at 0x9950, 5, mov eax, dword [dword 0x8fce08] ; VA=006FA96F
c3_at 0x9955, 2, mov eax, dword [eax] ; VA=006FA974
c3_at 0x9957, 2, call eax ; VA=006FA976
c3_at 0x9959, 3, add esp, strict byte 8 ; VA=006FA978
c3_at 0x995c, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FA97B
c3_at 0x995e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA97D
c3_at 0x9960, 5, call near 0x4055f8 ; VA=006FA97F
c3_at 0x9965, 2, jmp short 0x6fa996 ; VA=006FA984
c3_at 0x9967, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA986
c3_at 0x9969, 5, call near 0x405400 ; VA=006FA988
c3_at 0x996e, 2, jmp short 0x6fa996 ; VA=006FA98D
c3_at 0x9970, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FA98F
c3_at 0x9972, 5, call near 0x405400 ; VA=006FA991
c3_at 0x9977, 1, pop ebx ; VA=006FA996
c3_at 0x9978, 1, pop ebp ; VA=006FA997
c3_at 0x9979, 3, ret 8 ; VA=006FA998
opaque 0x997c, 0x2f9d9b, 0x1
c3_at 0x997d, 1, push ebp ; VA=006FA99C
c3_at 0x997e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FA99D
c3_at 0x9980, 5, mov eax, dword [dword 0x8fcd70] ; VA=006FA99F
c3_at 0x9985, 3, cmp dword [eax], strict byte 0 ; VA=006FA9A4
c3_at 0x9988, 2, je short 0x6fa9cd ; VA=006FA9A7
c3_at 0x998a, 4, cmp dword [byte ebp + 8], strict byte 0 ; VA=006FA9A9
c3_at 0x998e, 2, je short 0x6fa9c9 ; VA=006FA9AD
c3_at 0x9990, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FA9AF
c3_at 0x9993, 1, push eax ; VA=006FA9B2
c3_at 0x9994, 3, mov eax, dword [byte ebp + 8] ; VA=006FA9B3
c3_at 0x9997, 3, push dword [byte eax + 4] ; VA=006FA9B6
c3_at 0x999a, 2, push dword [eax] ; VA=006FA9B9
c3_at 0x999c, 5, mov eax, dword [dword 0x8fcd70] ; VA=006FA9BB
c3_at 0x99a1, 2, mov eax, dword [eax] ; VA=006FA9C0
c3_at 0x99a3, 2, call eax ; VA=006FA9C2
c3_at 0x99a5, 3, add esp, strict byte 0xc ; VA=006FA9C4
c3_at 0x99a8, 2, jmp short 0x6fa9cf ; VA=006FA9C7
c3_at 0x99aa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA9C9
c3_at 0x99ac, 2, jmp short 0x6fa9cf ; VA=006FA9CB
c3_at 0x99ae, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA9CD
c3_at 0x99b0, 1, pop ebp ; VA=006FA9CF
c3_at 0x99b1, 3, ret 8 ; VA=006FA9D0
opaque 0x99b4, 0x2f9dd3, 0x1
c3_at 0x99b5, 5, mov eax, dword [dword 0x8fc408] ; VA=006FA9D4
c3_at 0x99ba, 3, cmp dword [eax], strict byte 0 ; VA=006FA9D9
c3_at 0x99bd, 2, je short 0x6fa9e8 ; VA=006FA9DC
c3_at 0x99bf, 5, mov eax, dword [dword 0x8fc408] ; VA=006FA9DE
c3_at 0x99c4, 2, mov eax, dword [eax] ; VA=006FA9E3
c3_at 0x99c6, 2, call eax ; VA=006FA9E5
c3_at 0x99c8, 1, ret ; VA=006FA9E7
c3_at 0x99c9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FA9E8
c3_at 0x99cb, 1, ret ; VA=006FA9EA
opaque 0x99cc, 0x2f9deb, 0x1
c3_at 0x99cd, 5, mov eax, dword [dword 0x8fc3d8] ; VA=006FA9EC
c3_at 0x99d2, 3, cmp dword [eax], strict byte 0 ; VA=006FA9F1
c3_at 0x99d5, 2, je short 0x6faa00 ; VA=006FA9F4
c3_at 0x99d7, 5, mov eax, dword [dword 0x8fc3d8] ; VA=006FA9F6
c3_at 0x99dc, 2, mov eax, dword [eax] ; VA=006FA9FB
c3_at 0x99de, 2, call eax ; VA=006FA9FD
c3_at 0x99e0, 1, ret ; VA=006FA9FF
c3_at 0x99e1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAA00
c3_at 0x99e3, 1, ret ; VA=006FAA02
opaque 0x99e4, 0x2f9e03, 0x1
c3_at 0x99e5, 5, mov eax, dword [dword 0x8fc7e4] ; VA=006FAA04
c3_at 0x99ea, 3, cmp dword [eax], strict byte 0 ; VA=006FAA09
c3_at 0x99ed, 2, je short 0x6faa18 ; VA=006FAA0C
c3_at 0x99ef, 5, mov eax, dword [dword 0x8fc7e4] ; VA=006FAA0E
c3_at 0x99f4, 2, mov eax, dword [eax] ; VA=006FAA13
c3_at 0x99f6, 2, call eax ; VA=006FAA15
c3_at 0x99f8, 1, ret ; VA=006FAA17
c3_at 0x99f9, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAA18
c3_at 0x99fb, 1, ret ; VA=006FAA1A
opaque 0x99fc, 0x2f9e1b, 0x1
c3_at 0x99fd, 5, mov eax, dword [dword 0x8fbb44] ; VA=006FAA1C
c3_at 0x9a02, 3, cmp dword [eax], strict byte 0 ; VA=006FAA21
c3_at 0x9a05, 2, je short 0x6faa30 ; VA=006FAA24
c3_at 0x9a07, 5, mov eax, dword [dword 0x8fbb44] ; VA=006FAA26
c3_at 0x9a0c, 2, mov eax, dword [eax] ; VA=006FAA2B
c3_at 0x9a0e, 2, call eax ; VA=006FAA2D
c3_at 0x9a10, 1, ret ; VA=006FAA2F
c3_at 0x9a11, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAA30
c3_at 0x9a13, 1, ret ; VA=006FAA32
opaque 0x9a14, 0x2f9e33, 0x1
c3_at 0x9a15, 1, push ebp ; VA=006FAA34
c3_at 0x9a16, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAA35
c3_at 0x9a18, 1, push ebx ; VA=006FAA37
c3_at 0x9a19, 3, mov ebx, dword [byte ebp + 8] ; VA=006FAA38
c3_at 0x9a1c, 5, mov eax, dword [dword 0x8fccf4] ; VA=006FAA3B
c3_at 0x9a21, 3, cmp dword [eax], strict byte 0 ; VA=006FAA40
c3_at 0x9a24, 2, je short 0x6faa59 ; VA=006FAA43
c3_at 0x9a26, 5, mov eax, dword [dword 0x8fccf4] ; VA=006FAA45
c3_at 0x9a2b, 2, mov eax, dword [eax] ; VA=006FAA4A
c3_at 0x9a2d, 2, call eax ; VA=006FAA4C
c3_at 0x9a2f, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FAA4E
c3_at 0x9a31, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAA50
c3_at 0x9a33, 5, call near 0x4055f8 ; VA=006FAA52
c3_at 0x9a38, 2, jmp short 0x6faa60 ; VA=006FAA57
c3_at 0x9a3a, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAA59
c3_at 0x9a3c, 5, call near 0x405400 ; VA=006FAA5B
c3_at 0x9a41, 1, pop ebx ; VA=006FAA60
c3_at 0x9a42, 1, pop ebp ; VA=006FAA61
c3_at 0x9a43, 3, ret 4 ; VA=006FAA62
opaque 0x9a46, 0x2f9e65, 0x3
c3_at 0x9a49, 1, push ebp ; VA=006FAA68
c3_at 0x9a4a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAA69
c3_at 0x9a4c, 1, push ebx ; VA=006FAA6B
c3_at 0x9a4d, 3, mov ebx, dword [byte ebp + 8] ; VA=006FAA6C
c3_at 0x9a50, 5, mov eax, dword [dword 0x8fc318] ; VA=006FAA6F
c3_at 0x9a55, 3, cmp dword [eax], strict byte 0 ; VA=006FAA74
c3_at 0x9a58, 2, je short 0x6faa8d ; VA=006FAA77
c3_at 0x9a5a, 5, mov eax, dword [dword 0x8fc318] ; VA=006FAA79
c3_at 0x9a5f, 2, mov eax, dword [eax] ; VA=006FAA7E
c3_at 0x9a61, 2, call eax ; VA=006FAA80
c3_at 0x9a63, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FAA82
c3_at 0x9a65, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAA84
c3_at 0x9a67, 5, call near 0x4055f8 ; VA=006FAA86
c3_at 0x9a6c, 2, jmp short 0x6faa94 ; VA=006FAA8B
c3_at 0x9a6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAA8D
c3_at 0x9a70, 5, call near 0x405400 ; VA=006FAA8F
c3_at 0x9a75, 1, pop ebx ; VA=006FAA94
c3_at 0x9a76, 1, pop ebp ; VA=006FAA95
c3_at 0x9a77, 3, ret 4 ; VA=006FAA96
opaque 0x9a7a, 0x2f9e99, 0x3
c3_at 0x9a7d, 1, push ebp ; VA=006FAA9C
c3_at 0x9a7e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAA9D
c3_at 0x9a80, 5, mov eax, dword [dword 0x8fc61c] ; VA=006FAA9F
c3_at 0x9a85, 3, cmp dword [eax], strict byte 0 ; VA=006FAAA4
c3_at 0x9a88, 2, je short 0x6faab9 ; VA=006FAAA7
c3_at 0x9a8a, 3, mov eax, dword [byte ebp + 8] ; VA=006FAAA9
c3_at 0x9a8d, 1, push eax ; VA=006FAAAC
c3_at 0x9a8e, 5, mov eax, dword [dword 0x8fc61c] ; VA=006FAAAD
c3_at 0x9a93, 2, mov eax, dword [eax] ; VA=006FAAB2
c3_at 0x9a95, 2, call eax ; VA=006FAAB4
c3_at 0x9a97, 1, pop ecx ; VA=006FAAB6
c3_at 0x9a98, 2, jmp short 0x6faabb ; VA=006FAAB7
c3_at 0x9a9a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAAB9
c3_at 0x9a9c, 1, pop ebp ; VA=006FAABB
c3_at 0x9a9d, 3, ret 4 ; VA=006FAABC
    D7_linker_align 1
c3_at 0x9aa1, 1, push ebp ; VA=006FAAC0
c3_at 0x9aa2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAAC1
c3_at 0x9aa4, 5, mov eax, dword [dword 0x8fcbbc] ; VA=006FAAC3
c3_at 0x9aa9, 3, cmp dword [eax], strict byte 0 ; VA=006FAAC8
c3_at 0x9aac, 2, je short 0x6faadd ; VA=006FAACB
c3_at 0x9aae, 3, mov eax, dword [byte ebp + 8] ; VA=006FAACD
c3_at 0x9ab1, 1, push eax ; VA=006FAAD0
c3_at 0x9ab2, 5, mov eax, dword [dword 0x8fcbbc] ; VA=006FAAD1
c3_at 0x9ab7, 2, mov eax, dword [eax] ; VA=006FAAD6
c3_at 0x9ab9, 2, call eax ; VA=006FAAD8
c3_at 0x9abb, 1, pop ecx ; VA=006FAADA
c3_at 0x9abc, 2, jmp short 0x6faadf ; VA=006FAADB
c3_at 0x9abe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAADD
c3_at 0x9ac0, 1, pop ebp ; VA=006FAADF
c3_at 0x9ac1, 3, ret 4 ; VA=006FAAE0
    D7_linker_align 1
c3_at 0x9ac5, 1, push ebp ; VA=006FAAE4
c3_at 0x9ac6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAAE5
c3_at 0x9ac8, 5, mov eax, dword [dword 0x8fbe28] ; VA=006FAAE7
c3_at 0x9acd, 3, cmp dword [eax], strict byte 0 ; VA=006FAAEC
c3_at 0x9ad0, 2, je short 0x6fab01 ; VA=006FAAEF
c3_at 0x9ad2, 3, mov eax, dword [byte ebp + 8] ; VA=006FAAF1
c3_at 0x9ad5, 1, push eax ; VA=006FAAF4
c3_at 0x9ad6, 5, mov eax, dword [dword 0x8fbe28] ; VA=006FAAF5
c3_at 0x9adb, 2, mov eax, dword [eax] ; VA=006FAAFA
c3_at 0x9add, 2, call eax ; VA=006FAAFC
c3_at 0x9adf, 1, pop ecx ; VA=006FAAFE
c3_at 0x9ae0, 2, jmp short 0x6fab03 ; VA=006FAAFF
c3_at 0x9ae2, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAB01
c3_at 0x9ae4, 1, pop ebp ; VA=006FAB03
c3_at 0x9ae5, 3, ret 4 ; VA=006FAB04
opaque 0x9ae8, 0x2f9f07, 0x1
c3_at 0x9ae9, 5, mov eax, dword [dword 0x8fc0f8] ; VA=006FAB08
c3_at 0x9aee, 3, cmp dword [eax], strict byte 0 ; VA=006FAB0D
c3_at 0x9af1, 2, je short 0x6fab1c ; VA=006FAB10
c3_at 0x9af3, 5, mov eax, dword [dword 0x8fc0f8] ; VA=006FAB12
c3_at 0x9af8, 2, mov eax, dword [eax] ; VA=006FAB17
c3_at 0x9afa, 2, call eax ; VA=006FAB19
c3_at 0x9afc, 1, ret ; VA=006FAB1B
c3_at 0x9afd, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAB1C
c3_at 0x9aff, 1, ret ; VA=006FAB1E
opaque 0x9b00, 0x2f9f1f, 0x1
c3_at 0x9b01, 5, mov eax, dword [dword 0x8fc874] ; VA=006FAB20
c3_at 0x9b06, 3, cmp dword [eax], strict byte 0 ; VA=006FAB25
c3_at 0x9b09, 2, je short 0x6fab34 ; VA=006FAB28
c3_at 0x9b0b, 5, mov eax, dword [dword 0x8fc874] ; VA=006FAB2A
c3_at 0x9b10, 2, mov eax, dword [eax] ; VA=006FAB2F
c3_at 0x9b12, 2, call eax ; VA=006FAB31
c3_at 0x9b14, 1, ret ; VA=006FAB33
c3_at 0x9b15, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAB34
c3_at 0x9b17, 1, ret ; VA=006FAB36
opaque 0x9b18, 0x2f9f37, 0x1
c3_at 0x9b19, 1, push ebp ; VA=006FAB38
c3_at 0x9b1a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAB39
c3_at 0x9b1c, 1, push ebx ; VA=006FAB3B
c3_at 0x9b1d, 1, push esi ; VA=006FAB3C
c3_at 0x9b1e, 3, mov esi, dword [byte ebp + 0x18] ; VA=006FAB3D
c3_at 0x9b21, 3, mov ebx, dword [byte ebp + 0x14] ; VA=006FAB40
c3_at 0x9b24, 5, mov eax, dword [dword 0x8fc8c0] ; VA=006FAB43
c3_at 0x9b29, 3, cmp dword [eax], strict byte 0 ; VA=006FAB48
c3_at 0x9b2c, 2, je short 0x6fab79 ; VA=006FAB4B
c3_at 0x9b2e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAB4D
c3_at 0x9b30, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FAB4F
c3_at 0x9b32, 5, call near 0x405a4c ; VA=006FAB51
c3_at 0x9b37, 1, push esi ; VA=006FAB56
c3_at 0x9b38, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAB57
c3_at 0x9b3a, 5, call near 0x405918 ; VA=006FAB59
c3_at 0x9b3f, 1, push eax ; VA=006FAB5E
c3_at 0x9b40, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FAB5F
c3_at 0x9b43, 1, push eax ; VA=006FAB62
c3_at 0x9b44, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FAB63
c3_at 0x9b47, 1, push eax ; VA=006FAB66
c3_at 0x9b48, 3, mov eax, dword [byte ebp + 8] ; VA=006FAB67
c3_at 0x9b4b, 1, push eax ; VA=006FAB6A
c3_at 0x9b4c, 5, mov eax, dword [dword 0x8fc8c0] ; VA=006FAB6B
c3_at 0x9b51, 2, mov eax, dword [eax] ; VA=006FAB70
c3_at 0x9b53, 2, call eax ; VA=006FAB72
c3_at 0x9b55, 3, add esp, strict byte 0x14 ; VA=006FAB74
c3_at 0x9b58, 2, jmp short 0x6fab7b ; VA=006FAB77
c3_at 0x9b5a, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAB79
c3_at 0x9b5c, 1, pop esi ; VA=006FAB7B
c3_at 0x9b5d, 1, pop ebx ; VA=006FAB7C
c3_at 0x9b5e, 1, pop ebp ; VA=006FAB7D
c3_at 0x9b5f, 3, ret 0x14 ; VA=006FAB7E
opaque 0x9b62, 0x2f9f81, 0x3
c3_at 0x9b65, 1, push ebp ; VA=006FAB84
c3_at 0x9b66, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAB85
c3_at 0x9b68, 5, mov eax, dword [dword 0x8fc7e0] ; VA=006FAB87
c3_at 0x9b6d, 3, cmp dword [eax], strict byte 0 ; VA=006FAB8C
c3_at 0x9b70, 2, je short 0x6fab9f ; VA=006FAB8F
c3_at 0x9b72, 3, mov eax, dword [byte ebp + 8] ; VA=006FAB91
c3_at 0x9b75, 1, push eax ; VA=006FAB94
c3_at 0x9b76, 5, mov eax, dword [dword 0x8fc7e0] ; VA=006FAB95
c3_at 0x9b7b, 2, mov eax, dword [eax] ; VA=006FAB9A
c3_at 0x9b7d, 2, call eax ; VA=006FAB9C
c3_at 0x9b7f, 1, pop ecx ; VA=006FAB9E
c3_at 0x9b80, 1, pop ebp ; VA=006FAB9F
c3_at 0x9b81, 3, ret 4 ; VA=006FABA0
    D7_linker_align 1
c3_at 0x9b85, 1, push ebp ; VA=006FABA4
c3_at 0x9b86, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FABA5
c3_at 0x9b88, 5, mov eax, dword [dword 0x8fc1d4] ; VA=006FABA7
c3_at 0x9b8d, 3, cmp dword [eax], strict byte 0 ; VA=006FABAC
c3_at 0x9b90, 2, je short 0x6fabbf ; VA=006FABAF
c3_at 0x9b92, 3, mov eax, dword [byte ebp + 8] ; VA=006FABB1
c3_at 0x9b95, 1, push eax ; VA=006FABB4
c3_at 0x9b96, 5, mov eax, dword [dword 0x8fc1d4] ; VA=006FABB5
c3_at 0x9b9b, 2, mov eax, dword [eax] ; VA=006FABBA
c3_at 0x9b9d, 2, call eax ; VA=006FABBC
c3_at 0x9b9f, 1, pop ecx ; VA=006FABBE
c3_at 0x9ba0, 1, pop ebp ; VA=006FABBF
c3_at 0x9ba1, 3, ret 4 ; VA=006FABC0
opaque 0x9ba4, 0x2f9fc3, 0x1
c3_at 0x9ba5, 1, push ebp ; VA=006FABC4
c3_at 0x9ba6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FABC5
c3_at 0x9ba8, 5, mov eax, dword [dword 0x8fc730] ; VA=006FABC7
c3_at 0x9bad, 3, cmp dword [eax], strict byte 0 ; VA=006FABCC
c3_at 0x9bb0, 2, je short 0x6fabdf ; VA=006FABCF
c3_at 0x9bb2, 3, mov eax, dword [byte ebp + 8] ; VA=006FABD1
c3_at 0x9bb5, 1, push eax ; VA=006FABD4
c3_at 0x9bb6, 5, mov eax, dword [dword 0x8fc730] ; VA=006FABD5
c3_at 0x9bbb, 2, mov eax, dword [eax] ; VA=006FABDA
c3_at 0x9bbd, 2, call eax ; VA=006FABDC
c3_at 0x9bbf, 1, pop ecx ; VA=006FABDE
c3_at 0x9bc0, 1, pop ebp ; VA=006FABDF
c3_at 0x9bc1, 3, ret 4 ; VA=006FABE0
opaque 0x9bc4, 0x2f9fe3, 0x1
c3_at 0x9bc5, 1, push ebp ; VA=006FABE4
c3_at 0x9bc6, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FABE5
c3_at 0x9bc8, 1, push ebx ; VA=006FABE7
c3_at 0x9bc9, 1, push esi ; VA=006FABE8
c3_at 0x9bca, 3, mov esi, dword [byte ebp + 0xc] ; VA=006FABE9
c3_at 0x9bcd, 3, mov ebx, dword [byte ebp + 8] ; VA=006FABEC
c3_at 0x9bd0, 5, mov eax, dword [dword 0x8fc120] ; VA=006FABEF
c3_at 0x9bd5, 3, cmp dword [eax], strict byte 0 ; VA=006FABF4
c3_at 0x9bd8, 2, je short 0x6fac19 ; VA=006FABF7
c3_at 0x9bda, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FABF9
c3_at 0x9bdc, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FABFB
c3_at 0x9bde, 5, call near 0x405a4c ; VA=006FABFD
c3_at 0x9be3, 1, push esi ; VA=006FAC02
c3_at 0x9be4, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAC03
c3_at 0x9be6, 5, call near 0x405918 ; VA=006FAC05
c3_at 0x9beb, 1, push eax ; VA=006FAC0A
c3_at 0x9bec, 5, mov eax, dword [dword 0x8fc120] ; VA=006FAC0B
c3_at 0x9bf1, 2, mov eax, dword [eax] ; VA=006FAC10
c3_at 0x9bf3, 2, call eax ; VA=006FAC12
c3_at 0x9bf5, 3, add esp, strict byte 8 ; VA=006FAC14
c3_at 0x9bf8, 2, jmp short 0x6fac1b ; VA=006FAC17
c3_at 0x9bfa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAC19
c3_at 0x9bfc, 1, pop esi ; VA=006FAC1B
c3_at 0x9bfd, 1, pop ebx ; VA=006FAC1C
c3_at 0x9bfe, 1, pop ebp ; VA=006FAC1D
c3_at 0x9bff, 3, ret 8 ; VA=006FAC1E
opaque 0x9c02, 0x2fa021, 0x3
c3_at 0x9c05, 1, push ebp ; VA=006FAC24
c3_at 0x9c06, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAC25
c3_at 0x9c08, 5, mov eax, dword [dword 0x8fc9f0] ; VA=006FAC27
c3_at 0x9c0d, 3, cmp dword [eax], strict byte 0 ; VA=006FAC2C
c3_at 0x9c10, 2, je short 0x6fac41 ; VA=006FAC2F
c3_at 0x9c12, 3, mov al, byte [byte ebp + 8] ; VA=006FAC31
c3_at 0x9c15, 1, push eax ; VA=006FAC34
c3_at 0x9c16, 5, mov eax, dword [dword 0x8fc9f0] ; VA=006FAC35
c3_at 0x9c1b, 2, mov eax, dword [eax] ; VA=006FAC3A
c3_at 0x9c1d, 2, call eax ; VA=006FAC3C
c3_at 0x9c1f, 1, pop ecx ; VA=006FAC3E
c3_at 0x9c20, 2, jmp short 0x6fac43 ; VA=006FAC3F
c3_at 0x9c22, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAC41
c3_at 0x9c24, 1, pop ebp ; VA=006FAC43
c3_at 0x9c25, 3, ret 4 ; VA=006FAC44
    D7_linker_align 1
c3_at 0x9c29, 1, push ebp ; VA=006FAC48
c3_at 0x9c2a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAC49
c3_at 0x9c2c, 5, mov eax, dword [dword 0x8fc828] ; VA=006FAC4B
c3_at 0x9c31, 3, cmp dword [eax], strict byte 0 ; VA=006FAC50
c3_at 0x9c34, 2, je short 0x6fac6f ; VA=006FAC53
c3_at 0x9c36, 3, mov eax, dword [byte ebp + 0x10] ; VA=006FAC55
c3_at 0x9c39, 1, push eax ; VA=006FAC58
c3_at 0x9c3a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FAC59
c3_at 0x9c3d, 1, push eax ; VA=006FAC5C
c3_at 0x9c3e, 3, mov eax, dword [byte ebp + 8] ; VA=006FAC5D
c3_at 0x9c41, 1, push eax ; VA=006FAC60
c3_at 0x9c42, 5, mov eax, dword [dword 0x8fc828] ; VA=006FAC61
c3_at 0x9c47, 2, mov eax, dword [eax] ; VA=006FAC66
c3_at 0x9c49, 2, call eax ; VA=006FAC68
c3_at 0x9c4b, 3, add esp, strict byte 0xc ; VA=006FAC6A
c3_at 0x9c4e, 2, jmp short 0x6fac71 ; VA=006FAC6D
c3_at 0x9c50, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAC6F
c3_at 0x9c52, 1, pop ebp ; VA=006FAC71
c3_at 0x9c53, 3, ret 0xc ; VA=006FAC72
opaque 0x9c56, 0x2fa075, 0x3
c3_at 0x9c59, 1, push ebp ; VA=006FAC78
c3_at 0x9c5a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAC79
c3_at 0x9c5c, 1, push ebx ; VA=006FAC7B
c3_at 0x9c5d, 1, push esi ; VA=006FAC7C
c3_at 0x9c5e, 3, mov esi, dword [byte ebp + 0x10] ; VA=006FAC7D
c3_at 0x9c61, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FAC80
c3_at 0x9c64, 5, mov eax, dword [dword 0x8fc9d0] ; VA=006FAC83
c3_at 0x9c69, 3, cmp dword [eax], strict byte 0 ; VA=006FAC88
c3_at 0x9c6c, 2, je short 0x6facb1 ; VA=006FAC8B
c3_at 0x9c6e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAC8D
c3_at 0x9c70, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FAC8F
c3_at 0x9c72, 5, call near 0x405a4c ; VA=006FAC91
c3_at 0x9c77, 1, push esi ; VA=006FAC96
c3_at 0x9c78, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAC97
c3_at 0x9c7a, 5, call near 0x405918 ; VA=006FAC99
c3_at 0x9c7f, 1, push eax ; VA=006FAC9E
c3_at 0x9c80, 3, mov eax, dword [byte ebp + 8] ; VA=006FAC9F
c3_at 0x9c83, 1, push eax ; VA=006FACA2
c3_at 0x9c84, 5, mov eax, dword [dword 0x8fc9d0] ; VA=006FACA3
c3_at 0x9c89, 2, mov eax, dword [eax] ; VA=006FACA8
c3_at 0x9c8b, 2, call eax ; VA=006FACAA
c3_at 0x9c8d, 3, add esp, strict byte 0xc ; VA=006FACAC
c3_at 0x9c90, 2, jmp short 0x6facb3 ; VA=006FACAF
c3_at 0x9c92, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FACB1
c3_at 0x9c94, 1, pop esi ; VA=006FACB3
c3_at 0x9c95, 1, pop ebx ; VA=006FACB4
c3_at 0x9c96, 1, pop ebp ; VA=006FACB5
c3_at 0x9c97, 3, ret 0xc ; VA=006FACB6
opaque 0x9c9a, 0x2fa0b9, 0x3
c3_at 0x9c9d, 1, push ebp ; VA=006FACBC
c3_at 0x9c9e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FACBD
c3_at 0x9ca0, 5, mov eax, dword [dword 0x8fbce4] ; VA=006FACBF
c3_at 0x9ca5, 3, cmp dword [eax], strict byte 0 ; VA=006FACC4
c3_at 0x9ca8, 2, je short 0x6facd9 ; VA=006FACC7
c3_at 0x9caa, 3, mov eax, dword [byte ebp + 8] ; VA=006FACC9
c3_at 0x9cad, 1, push eax ; VA=006FACCC
c3_at 0x9cae, 5, mov eax, dword [dword 0x8fbce4] ; VA=006FACCD
c3_at 0x9cb3, 2, mov eax, dword [eax] ; VA=006FACD2
c3_at 0x9cb5, 2, call eax ; VA=006FACD4
c3_at 0x9cb7, 1, pop ecx ; VA=006FACD6
c3_at 0x9cb8, 2, jmp short 0x6facdb ; VA=006FACD7
c3_at 0x9cba, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FACD9
c3_at 0x9cbc, 1, pop ebp ; VA=006FACDB
c3_at 0x9cbd, 3, ret 4 ; VA=006FACDC
opaque 0x9cc0, 0x2fa0df, 0x1
c3_at 0x9cc1, 1, push ebp ; VA=006FACE0
c3_at 0x9cc2, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FACE1
c3_at 0x9cc4, 3, add esp, strict byte -8 ; VA=006FACE3
c3_at 0x9cc7, 1, push ebx ; VA=006FACE6
c3_at 0x9cc8, 3, mov ebx, dword [byte ebp + 8] ; VA=006FACE7
c3_at 0x9ccb, 5, mov eax, dword [dword 0x8fbaa8] ; VA=006FACEA
c3_at 0x9cd0, 3, cmp dword [eax], strict byte 0 ; VA=006FACEF
c3_at 0x9cd3, 2, je short 0x6fad20 ; VA=006FACF2
c3_at 0x9cd5, 3, cmp dword [ebx], strict byte 0 ; VA=006FACF4
c3_at 0x9cd8, 2, jne short 0x6fad05 ; VA=006FACF7
c3_at 0x9cda, 5, mov eax, strict dword 8 ; VA=006FACF9
c3_at 0x9cdf, 5, call near 0x402e7c ; VA=006FACFE
c3_at 0x9ce4, 2, mov dword [ebx], eax ; VA=006FAD03
c3_at 0x9ce6, 3, lea eax, [byte ebp - 8] ; VA=006FAD05
c3_at 0x9ce9, 1, push eax ; VA=006FAD08
c3_at 0x9cea, 5, mov eax, dword [dword 0x8fbaa8] ; VA=006FAD09
c3_at 0x9cef, 2, mov eax, dword [eax] ; VA=006FAD0E
c3_at 0x9cf1, 2, call eax ; VA=006FAD10
c3_at 0x9cf3, 1, pop ecx ; VA=006FAD12
c3_at 0x9cf4, 2, mov eax, dword [ebx] ; VA=006FAD13
c3_at 0x9cf6, 3, mov edx, dword [byte ebp - 8] ; VA=006FAD15
c3_at 0x9cf9, 2, mov dword [eax], edx ; VA=006FAD18
c3_at 0x9cfb, 3, mov edx, dword [byte ebp - 4] ; VA=006FAD1A
c3_at 0x9cfe, 3, mov dword [byte eax + 4], edx ; VA=006FAD1D
c3_at 0x9d01, 1, pop ebx ; VA=006FAD20
c3_at 0x9d02, 1, pop ecx ; VA=006FAD21
c3_at 0x9d03, 1, pop ecx ; VA=006FAD22
c3_at 0x9d04, 1, pop ebp ; VA=006FAD23
c3_at 0x9d05, 3, ret 4 ; VA=006FAD24
opaque 0x9d08, 0x2fa127, 0x1
c3_at 0x9d09, 1, push ebp ; VA=006FAD28
c3_at 0x9d0a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAD29
c3_at 0x9d0c, 1, push ebx ; VA=006FAD2B
c3_at 0x9d0d, 3, mov ebx, dword [byte ebp + 8] ; VA=006FAD2C
c3_at 0x9d10, 5, mov eax, dword [dword 0x8fc51c] ; VA=006FAD2F
c3_at 0x9d15, 3, cmp dword [eax], strict byte 0 ; VA=006FAD34
c3_at 0x9d18, 2, je short 0x6fad57 ; VA=006FAD37
c3_at 0x9d1a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FAD39
c3_at 0x9d1d, 5, call near 0x405918 ; VA=006FAD3C
c3_at 0x9d22, 1, push eax ; VA=006FAD41
c3_at 0x9d23, 5, mov eax, dword [dword 0x8fc51c] ; VA=006FAD42
c3_at 0x9d28, 2, mov eax, dword [eax] ; VA=006FAD47
c3_at 0x9d2a, 2, call eax ; VA=006FAD49
c3_at 0x9d2c, 1, pop ecx ; VA=006FAD4B
c3_at 0x9d2d, 2, c3rr 0x8b, edx, eax ; mov edx, eax ; VA=006FAD4C
c3_at 0x9d2f, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAD4E
c3_at 0x9d31, 5, call near 0x4055f8 ; VA=006FAD50
c3_at 0x9d36, 2, jmp short 0x6fad5e ; VA=006FAD55
c3_at 0x9d38, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAD57
c3_at 0x9d3a, 5, call near 0x405400 ; VA=006FAD59
c3_at 0x9d3f, 1, pop ebx ; VA=006FAD5E
c3_at 0x9d40, 1, pop ebp ; VA=006FAD5F
c3_at 0x9d41, 3, ret 8 ; VA=006FAD60
opaque 0x9d44, 0x2fa163, 0x1
c3_at 0x9d45, 5, mov eax, dword [dword 0x8fc6e4] ; VA=006FAD64
c3_at 0x9d4a, 3, cmp dword [eax], strict byte 0 ; VA=006FAD69
c3_at 0x9d4d, 2, je short 0x6fad78 ; VA=006FAD6C
c3_at 0x9d4f, 5, mov eax, dword [dword 0x8fc6e4] ; VA=006FAD6E
c3_at 0x9d54, 2, mov eax, dword [eax] ; VA=006FAD73
c3_at 0x9d56, 2, call eax ; VA=006FAD75
c3_at 0x9d58, 1, ret ; VA=006FAD77
c3_at 0x9d59, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAD78
c3_at 0x9d5b, 1, ret ; VA=006FAD7A
opaque 0x9d5c, 0x2fa17b, 0x1
c3_at 0x9d5d, 1, push ebp ; VA=006FAD7C
c3_at 0x9d5e, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAD7D
c3_at 0x9d60, 5, mov eax, dword [dword 0x8fc7a4] ; VA=006FAD7F
c3_at 0x9d65, 3, cmp dword [eax], strict byte 0 ; VA=006FAD84
c3_at 0x9d68, 2, je short 0x6fad9f ; VA=006FAD87
c3_at 0x9d6a, 3, mov eax, dword [byte ebp + 0xc] ; VA=006FAD89
c3_at 0x9d6d, 1, push eax ; VA=006FAD8C
c3_at 0x9d6e, 3, mov eax, dword [byte ebp + 8] ; VA=006FAD8D
c3_at 0x9d71, 1, push eax ; VA=006FAD90
c3_at 0x9d72, 5, mov eax, dword [dword 0x8fc7a4] ; VA=006FAD91
c3_at 0x9d77, 2, mov eax, dword [eax] ; VA=006FAD96
c3_at 0x9d79, 2, call eax ; VA=006FAD98
c3_at 0x9d7b, 3, add esp, strict byte 8 ; VA=006FAD9A
c3_at 0x9d7e, 2, jmp short 0x6fada1 ; VA=006FAD9D
c3_at 0x9d80, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAD9F
c3_at 0x9d82, 1, pop ebp ; VA=006FADA1
c3_at 0x9d83, 3, ret 8 ; VA=006FADA2
opaque 0x9d86, 0x2fa1a5, 0x3
c3_at 0x9d89, 1, push ebp ; VA=006FADA8
c3_at 0x9d8a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FADA9
c3_at 0x9d8c, 1, push ebx ; VA=006FADAB
c3_at 0x9d8d, 1, push esi ; VA=006FADAC
c3_at 0x9d8e, 3, mov esi, dword [byte ebp + 0x10] ; VA=006FADAD
c3_at 0x9d91, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FADB0
c3_at 0x9d94, 5, mov eax, dword [dword 0x8fc374] ; VA=006FADB3
c3_at 0x9d99, 3, cmp dword [eax], strict byte 0 ; VA=006FADB8
c3_at 0x9d9c, 2, je short 0x6fade1 ; VA=006FADBB
c3_at 0x9d9e, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FADBD
c3_at 0x9da0, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FADBF
c3_at 0x9da2, 5, call near 0x405a4c ; VA=006FADC1
c3_at 0x9da7, 1, push esi ; VA=006FADC6
c3_at 0x9da8, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FADC7
c3_at 0x9daa, 5, call near 0x405918 ; VA=006FADC9
c3_at 0x9daf, 1, push eax ; VA=006FADCE
c3_at 0x9db0, 3, mov eax, dword [byte ebp + 8] ; VA=006FADCF
c3_at 0x9db3, 1, push eax ; VA=006FADD2
c3_at 0x9db4, 5, mov eax, dword [dword 0x8fc374] ; VA=006FADD3
c3_at 0x9db9, 2, mov eax, dword [eax] ; VA=006FADD8
c3_at 0x9dbb, 2, call eax ; VA=006FADDA
c3_at 0x9dbd, 3, add esp, strict byte 0xc ; VA=006FADDC
c3_at 0x9dc0, 2, jmp short 0x6fade4 ; VA=006FADDF
c3_at 0x9dc2, 3, or eax, strict byte 0xffffffff ; VA=006FADE1
c3_at 0x9dc5, 1, pop esi ; VA=006FADE4
c3_at 0x9dc6, 1, pop ebx ; VA=006FADE5
c3_at 0x9dc7, 1, pop ebp ; VA=006FADE6
c3_at 0x9dc8, 3, ret 0xc ; VA=006FADE7
opaque 0x9dcb, 0x2fa1ea, 0x2
c3_at 0x9dcd, 1, push ebp ; VA=006FADEC
c3_at 0x9dce, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FADED
c3_at 0x9dd0, 1, push ebx ; VA=006FADEF
c3_at 0x9dd1, 1, push esi ; VA=006FADF0
c3_at 0x9dd2, 3, mov esi, dword [byte ebp + 0x10] ; VA=006FADF1
c3_at 0x9dd5, 3, mov ebx, dword [byte ebp + 0xc] ; VA=006FADF4
c3_at 0x9dd8, 5, mov eax, dword [dword 0x8fc220] ; VA=006FADF7
c3_at 0x9ddd, 3, cmp dword [eax], strict byte 0 ; VA=006FADFC
c3_at 0x9de0, 2, je short 0x6fae25 ; VA=006FADFF
c3_at 0x9de2, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAE01
c3_at 0x9de4, 2, c3rr 0x8b, edx, esi ; mov edx, esi ; VA=006FAE03
c3_at 0x9de6, 5, call near 0x405a4c ; VA=006FAE05
c3_at 0x9deb, 1, push esi ; VA=006FAE0A
c3_at 0x9dec, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAE0B
c3_at 0x9dee, 5, call near 0x405918 ; VA=006FAE0D
c3_at 0x9df3, 1, push eax ; VA=006FAE12
c3_at 0x9df4, 3, mov eax, dword [byte ebp + 8] ; VA=006FAE13
c3_at 0x9df7, 1, push eax ; VA=006FAE16
c3_at 0x9df8, 5, mov eax, dword [dword 0x8fc220] ; VA=006FAE17
c3_at 0x9dfd, 2, mov eax, dword [eax] ; VA=006FAE1C
c3_at 0x9dff, 2, call eax ; VA=006FAE1E
c3_at 0x9e01, 3, add esp, strict byte 0xc ; VA=006FAE20
c3_at 0x9e04, 2, jmp short 0x6fae28 ; VA=006FAE23
c3_at 0x9e06, 3, or eax, strict byte 0xffffffff ; VA=006FAE25
c3_at 0x9e09, 1, pop esi ; VA=006FAE28
c3_at 0x9e0a, 1, pop ebx ; VA=006FAE29
c3_at 0x9e0b, 1, pop ebp ; VA=006FAE2A
c3_at 0x9e0c, 3, ret 0xc ; VA=006FAE2B
opaque 0x9e0f, 0x2fa22e, 0x2
c3_at 0x9e11, 1, push ebp ; VA=006FAE30
c3_at 0x9e12, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAE31
c3_at 0x9e14, 5, mov eax, dword [dword 0x8fcaf0] ; VA=006FAE33
c3_at 0x9e19, 3, cmp dword [eax], strict byte 0 ; VA=006FAE38
c3_at 0x9e1c, 2, je short 0x6fae4d ; VA=006FAE3B
c3_at 0x9e1e, 3, mov eax, dword [byte ebp + 8] ; VA=006FAE3D
c3_at 0x9e21, 1, push eax ; VA=006FAE40
c3_at 0x9e22, 5, mov eax, dword [dword 0x8fcaf0] ; VA=006FAE41
c3_at 0x9e27, 2, mov eax, dword [eax] ; VA=006FAE46
c3_at 0x9e29, 2, call eax ; VA=006FAE48
c3_at 0x9e2b, 1, pop ecx ; VA=006FAE4A
c3_at 0x9e2c, 2, jmp short 0x6fae4f ; VA=006FAE4B
c3_at 0x9e2e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAE4D
c3_at 0x9e30, 1, pop ebp ; VA=006FAE4F
c3_at 0x9e31, 3, ret 4 ; VA=006FAE50
    D7_linker_align 1
c3_at 0x9e35, 5, call near 0x703bfc ; VA=006FAE54
c3_at 0x9e3a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAE59
c3_at 0x9e3c, 2, je short 0x6fae6b ; VA=006FAE5B
c3_at 0x9e3e, 5, call near 0x703bfc ; VA=006FAE5D
c3_at 0x9e43, 5, call near 0x7047ac ; VA=006FAE62
c3_at 0x9e48, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAE67
c3_at 0x9e4a, 2, jne short 0x6fae6e ; VA=006FAE69
c3_at 0x9e4c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAE6B
c3_at 0x9e4e, 1, ret ; VA=006FAE6D
c3_at 0x9e4f, 2, mov al, strict byte 1 ; VA=006FAE6E
c3_at 0x9e51, 1, ret ; VA=006FAE70
    D7_linker_align 3
c3_at 0x9e55, 5, call near 0x703bfc ; VA=006FAE74
c3_at 0x9e5a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAE79
c3_at 0x9e5c, 2, je short 0x6fae8b ; VA=006FAE7B
c3_at 0x9e5e, 5, call near 0x703bfc ; VA=006FAE7D
c3_at 0x9e63, 5, call near 0x7047b4 ; VA=006FAE82
c3_at 0x9e68, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAE87
c3_at 0x9e6a, 2, jne short 0x6fae8e ; VA=006FAE89
c3_at 0x9e6c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAE8B
c3_at 0x9e6e, 1, ret ; VA=006FAE8D
c3_at 0x9e6f, 2, mov al, strict byte 1 ; VA=006FAE8E
c3_at 0x9e71, 1, ret ; VA=006FAE90
    D7_linker_align 3
c3_at 0x9e75, 5, call near 0x703bfc ; VA=006FAE94
c3_at 0x9e7a, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAE99
c3_at 0x9e7c, 2, je short 0x6faeab ; VA=006FAE9B
c3_at 0x9e7e, 5, call near 0x703bfc ; VA=006FAE9D
c3_at 0x9e83, 5, call near 0x7047c4 ; VA=006FAEA2
c3_at 0x9e88, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAEA7
c3_at 0x9e8a, 2, jne short 0x6faeae ; VA=006FAEA9
c3_at 0x9e8c, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAEAB
c3_at 0x9e8e, 1, ret ; VA=006FAEAD
c3_at 0x9e8f, 2, mov al, strict byte 1 ; VA=006FAEAE
c3_at 0x9e91, 1, ret ; VA=006FAEB0
opaque 0x9e92, 0x2fa2b1, 0x3
c3_at 0x9e95, 1, push ebp ; VA=006FAEB4
c3_at 0x9e96, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAEB5
c3_at 0x9e98, 5, call near 0x703be8 ; VA=006FAEB7
c3_at 0x9e9d, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAEBC
c3_at 0x9e9f, 2, je short 0x6faf25 ; VA=006FAEBE
c3_at 0x9ea1, 5, call near 0x703bfc ; VA=006FAEC0
c3_at 0x9ea6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAEC5
c3_at 0x9ea8, 2, jne short 0x6faed0 ; VA=006FAEC7
c3_at 0x9eaa, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAEC9
c3_at 0x9eac, 5, call near 0x703c04 ; VA=006FAECB
c3_at 0x9eb1, 5, call near 0x703bfc ; VA=006FAED0
c3_at 0x9eb6, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAED5
c3_at 0x9eb8, 2, je short 0x6faf25 ; VA=006FAED7
c3_at 0x9eba, 5, call near 0x703bfc ; VA=006FAED9
c3_at 0x9ebf, 5, call near 0x7047ac ; VA=006FAEDE
c3_at 0x9ec4, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAEE3
c3_at 0x9ec6, 2, jne short 0x6faf07 ; VA=006FAEE5
c3_at 0x9ec8, 5, call near 0x703bfc ; VA=006FAEE7
c3_at 0x9ecd, 6, push dword [dword eax + 0x2a4] ; VA=006FAEEC
c3_at 0x9ed3, 6, push dword [dword eax + 0x2a0] ; VA=006FAEF2
c3_at 0x9ed9, 5, call near 0x703bfc ; VA=006FAEF8
c3_at 0x9ede, 3, mov dl, byte [byte ebp + 8] ; VA=006FAEFD
c3_at 0x9ee1, 5, call near 0x7047dc ; VA=006FAF00
c3_at 0x9ee6, 2, jmp short 0x6faf17 ; VA=006FAF05
c3_at 0x9ee8, 4, cmp byte [byte ebp + 8], strict byte 0 ; VA=006FAF07
c3_at 0x9eec, 2, je short 0x6faf17 ; VA=006FAF0B
c3_at 0x9eee, 5, call near 0x703bfc ; VA=006FAF0D
c3_at 0x9ef3, 5, call near 0x704e80 ; VA=006FAF12
c3_at 0x9ef8, 5, call near 0x703bfc ; VA=006FAF17
c3_at 0x9efd, 3, mov dl, byte [byte ebp + 0xc] ; VA=006FAF1C
c3_at 0x9f00, 6, mov byte [dword eax + 0x2c0], dl ; VA=006FAF1F
c3_at 0x9f06, 5, call near 0x703bfc ; VA=006FAF25
c3_at 0x9f0b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAF2A
c3_at 0x9f0d, 2, je short 0x6faf3c ; VA=006FAF2C
c3_at 0x9f0f, 5, call near 0x703bfc ; VA=006FAF2E
c3_at 0x9f14, 5, call near 0x7047ac ; VA=006FAF33
c3_at 0x9f19, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAF38
c3_at 0x9f1b, 2, jne short 0x6faf40 ; VA=006FAF3A
c3_at 0x9f1d, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FAF3C
c3_at 0x9f1f, 2, jmp short 0x6faf42 ; VA=006FAF3E
c3_at 0x9f21, 2, mov al, strict byte 1 ; VA=006FAF40
c3_at 0x9f23, 1, pop ebp ; VA=006FAF42
c3_at 0x9f24, 3, ret 8 ; VA=006FAF43
opaque 0x9f27, 0x2fa346, 0x2
c3_at 0x9f29, 1, push ebx ; VA=006FAF48
c3_at 0x9f2a, 5, call near 0x703be8 ; VA=006FAF49
c3_at 0x9f2f, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAF4E
c3_at 0x9f31, 2, je short 0x6faf73 ; VA=006FAF50
c3_at 0x9f33, 5, call near 0x703bfc ; VA=006FAF52
c3_at 0x9f38, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAF57
c3_at 0x9f3a, 2, je short 0x6faf73 ; VA=006FAF59
c3_at 0x9f3c, 5, call near 0x703bfc ; VA=006FAF5B
c3_at 0x9f41, 5, call near 0x7047ac ; VA=006FAF60
c3_at 0x9f46, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAF65
c3_at 0x9f48, 2, je short 0x6faf73 ; VA=006FAF67
c3_at 0x9f4a, 5, call near 0x703bfc ; VA=006FAF69
c3_at 0x9f4f, 5, call near 0x704e80 ; VA=006FAF6E
c3_at 0x9f54, 2, c3rr 0x8b, eax, ebx ; mov eax, ebx ; VA=006FAF73
c3_at 0x9f56, 1, pop ebx ; VA=006FAF75
c3_at 0x9f57, 1, ret ; VA=006FAF76
opaque 0x9f58, 0x2fa377, 0x1
c3_at 0x9f59, 1, push ebp ; VA=006FAF78
c3_at 0x9f5a, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FAF79
c3_at 0x9f5c, 1, push ebx ; VA=006FAF7B
c3_at 0x9f5d, 5, call near 0x703be8 ; VA=006FAF7C
c3_at 0x9f62, 2, c3rr 0x84, al, al ; test al, al ; VA=006FAF81
c3_at 0x9f64, 2, je short 0x6fb002 ; VA=006FAF83
c3_at 0x9f66, 5, call near 0x703bfc ; VA=006FAF85
c3_at 0x9f6b, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FAF8A
c3_at 0x9f6d, 2, je short 0x6fb002 ; VA=006FAF8C
c3_at 0x9f6f, 5, call near 0x705944 ; VA=006FAF8E
c3_at 0x9f74, 3, mov edx, dword [byte ebp + 8] ; VA=006FAF93
c3_at 0x9f77, 5, call near 0x706000 ; VA=006FAF96
c3_at 0x9f7c, 2, c3rr 0x8b, ebx, eax ; mov ebx, eax ; VA=006FAF9B
c3_at 0x9f7e, 5, call near 0x703bfc ; VA=006FAF9D
c3_at 0x9f83, 6, mov dword [dword eax + 0x2cc], ebx ; VA=006FAFA2
c3_at 0x9f89, 5, call near 0x703bfc ; VA=006FAFA8
c3_at 0x9f8e, 5, add eax, strict dword 0x2d0 ; VA=006FAFAD
c3_at 0x9f93, 3, mov edx, dword [byte ebp + 0xc] ; VA=006FAFB2
c3_at 0x9f96, 5, call near 0x405454 ; VA=006FAFB5
c3_at 0x9f9b, 5, call near 0x703bfc ; VA=006FAFBA
c3_at 0x9fa0, 5, add eax, strict dword 0x2d4 ; VA=006FAFBF
c3_at 0x9fa5, 3, mov edx, dword [byte ebp + 0x10] ; VA=006FAFC4
c3_at 0x9fa8, 5, call near 0x405454 ; VA=006FAFC7
c3_at 0x9fad, 5, call near 0x703bfc ; VA=006FAFCC
c3_at 0x9fb2, 5, add eax, strict dword 0x2d8 ; VA=006FAFD1
c3_at 0x9fb7, 3, mov edx, dword [byte ebp + 0x14] ; VA=006FAFD6
c3_at 0x9fba, 5, call near 0x405454 ; VA=006FAFD9
c3_at 0x9fbf, 5, call near 0x703bfc ; VA=006FAFDE
c3_at 0x9fc4, 5, add eax, strict dword 0x2dc ; VA=006FAFE3
c3_at 0x9fc9, 3, mov edx, dword [byte ebp + 0x18] ; VA=006FAFE8
c3_at 0x9fcc, 5, call near 0x405454 ; VA=006FAFEB
c3_at 0x9fd1, 5, call near 0x703bfc ; VA=006FAFF0
c3_at 0x9fd6, 5, add eax, strict dword 0x2e0 ; VA=006FAFF5
c3_at 0x9fdb, 3, mov edx, dword [byte ebp + 0x1c] ; VA=006FAFFA
c3_at 0x9fde, 5, call near 0x405454 ; VA=006FAFFD
c3_at 0x9fe3, 1, pop ebx ; VA=006FB002
c3_at 0x9fe4, 1, pop ebp ; VA=006FB003
c3_at 0x9fe5, 3, ret 0x18 ; VA=006FB004
opaque 0x9fe8, 0x2fa407, 0x1
c3_at 0x9fe9, 1, push ebp ; VA=006FB008
c3_at 0x9fea, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FB009
c3_at 0x9fec, 5, call near 0x703be8 ; VA=006FB00B
c3_at 0x9ff1, 2, c3rr 0x84, al, al ; test al, al ; VA=006FB010
c3_at 0x9ff3, 2, je short 0x6fb03a ; VA=006FB012
c3_at 0x9ff5, 5, call near 0x703bfc ; VA=006FB014
c3_at 0x9ffa, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB019
c3_at 0x9ffc, 2, je short 0x6fb03a ; VA=006FB01B
c3_at 0x9ffe, 5, call near 0x703bfc ; VA=006FB01D
c3_at 0xa003, 5, call near 0x7047ac ; VA=006FB022
c3_at 0xa008, 2, c3rr 0x84, al, al ; test al, al ; VA=006FB027
c3_at 0xa00a, 2, je short 0x6fb03a ; VA=006FB029
c3_at 0xa00c, 5, call near 0x703bfc ; VA=006FB02B
c3_at 0xa011, 3, mov edx, dword [byte ebp + 8] ; VA=006FB030
c3_at 0xa014, 5, call near 0x7053b8 ; VA=006FB033
c3_at 0xa019, 2, jmp short 0x6fb03c ; VA=006FB038
c3_at 0xa01b, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB03A
c3_at 0xa01d, 1, pop ebp ; VA=006FB03C
c3_at 0xa01e, 3, ret 4 ; VA=006FB03D
c3_at 0xa021, 5, call near 0x703bfc ; VA=006FB040
c3_at 0xa026, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB045
c3_at 0xa028, 2, je short 0x6fb057 ; VA=006FB047
c3_at 0xa02a, 5, call near 0x703bfc ; VA=006FB049
c3_at 0xa02f, 7, cmp byte [dword eax + 0x2c0], strict byte 0 ; VA=006FB04E
c3_at 0xa036, 2, jne short 0x6fb05a ; VA=006FB055
c3_at 0xa038, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB057
c3_at 0xa03a, 1, ret ; VA=006FB059
c3_at 0xa03b, 2, mov al, strict byte 1 ; VA=006FB05A
c3_at 0xa03d, 1, ret ; VA=006FB05C
    D7_linker_align 3
c3_at 0xa041, 1, push ebp ; VA=006FB060
c3_at 0xa042, 2, c3rr 0x8b, ebp, esp ; mov ebp, esp ; VA=006FB061
c3_at 0xa044, 5, call near 0x703bfc ; VA=006FB063
c3_at 0xa049, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB068
c3_at 0xa04b, 2, je short 0x6fb07a ; VA=006FB06A
c3_at 0xa04d, 5, call near 0x703bfc ; VA=006FB06C
c3_at 0xa052, 3, mov dl, byte [byte ebp + 8] ; VA=006FB071
c3_at 0xa055, 6, mov byte [dword eax + 0x2c0], dl ; VA=006FB074
c3_at 0xa05b, 1, pop ebp ; VA=006FB07A
c3_at 0xa05c, 3, ret 4 ; VA=006FB07B
    D7_linker_align 2
c3_at 0xa061, 5, call near 0x703bfc ; VA=006FB080
c3_at 0xa066, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB085
c3_at 0xa068, 2, je short 0x6fb095 ; VA=006FB087
c3_at 0xa06a, 5, call near 0x703bfc ; VA=006FB089
c3_at 0xa06f, 6, mov eax, dword [dword eax + 0x2c4] ; VA=006FB08E
c3_at 0xa075, 1, ret ; VA=006FB094
c3_at 0xa076, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB095
c3_at 0xa078, 1, ret ; VA=006FB097
c3_at 0xa079, 5, call near 0x703bfc ; VA=006FB098
c3_at 0xa07e, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB09D
c3_at 0xa080, 2, je short 0x6fb0ad ; VA=006FB09F
c3_at 0xa082, 5, call near 0x703bfc ; VA=006FB0A1
c3_at 0xa087, 6, mov eax, dword [dword eax + 0x2c8] ; VA=006FB0A6
c3_at 0xa08d, 1, ret ; VA=006FB0AC
c3_at 0xa08e, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB0AD
c3_at 0xa090, 1, ret ; VA=006FB0AF
c3_at 0xa091, 5, call near 0x703bfc ; VA=006FB0B0
c3_at 0xa096, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB0B5
c3_at 0xa098, 2, je short 0x6fb0d8 ; VA=006FB0B7
c3_at 0xa09a, 5, call near 0x703bfc ; VA=006FB0B9
c3_at 0xa09f, 7, cmp dword [dword eax + 0x288], strict byte 0 ; VA=006FB0BE
c3_at 0xa0a6, 2, je short 0x6fb0d8 ; VA=006FB0C5
c3_at 0xa0a8, 5, call near 0x703bfc ; VA=006FB0C7
c3_at 0xa0ad, 6, mov eax, dword [dword eax + 0x288] ; VA=006FB0CC
c3_at 0xa0b3, 5, call near 0x89316c ; VA=006FB0D2
c3_at 0xa0b8, 1, ret ; VA=006FB0D7
c3_at 0xa0b9, 3, or eax, strict byte 0xffffffff ; VA=006FB0D8
c3_at 0xa0bc, 1, ret ; VA=006FB0DB
c3_at 0xa0bd, 5, call near 0x703bfc ; VA=006FB0DC
c3_at 0xa0c2, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB0E1
c3_at 0xa0c4, 2, je short 0x6fb104 ; VA=006FB0E3
c3_at 0xa0c6, 5, call near 0x703bfc ; VA=006FB0E5
c3_at 0xa0cb, 7, cmp dword [dword eax + 0x28c], strict byte 0 ; VA=006FB0EA
c3_at 0xa0d2, 2, je short 0x6fb104 ; VA=006FB0F1
c3_at 0xa0d4, 5, call near 0x703bfc ; VA=006FB0F3
c3_at 0xa0d9, 6, mov eax, dword [dword eax + 0x28c] ; VA=006FB0F8
c3_at 0xa0df, 5, call near 0x89316c ; VA=006FB0FE
c3_at 0xa0e4, 1, ret ; VA=006FB103
c3_at 0xa0e5, 3, or eax, strict byte 0xffffffff ; VA=006FB104
c3_at 0xa0e8, 1, ret ; VA=006FB107
c3_at 0xa0e9, 5, call near 0x703bfc ; VA=006FB108
c3_at 0xa0ee, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB10D
c3_at 0xa0f0, 2, je short 0x6fb11d ; VA=006FB10F
c3_at 0xa0f2, 5, call near 0x703bfc ; VA=006FB111
c3_at 0xa0f7, 6, mov eax, dword [dword eax + 0x290] ; VA=006FB116
c3_at 0xa0fd, 1, ret ; VA=006FB11C
c3_at 0xa0fe, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB11D
c3_at 0xa100, 1, ret ; VA=006FB11F
c3_at 0xa101, 5, call near 0x703bfc ; VA=006FB120
c3_at 0xa106, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB125
c3_at 0xa108, 2, je short 0x6fb135 ; VA=006FB127
c3_at 0xa10a, 5, call near 0x703bfc ; VA=006FB129
c3_at 0xa10f, 6, mov eax, dword [dword eax + 0x2a8] ; VA=006FB12E
c3_at 0xa115, 1, ret ; VA=006FB134
c3_at 0xa116, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB135
c3_at 0xa118, 1, ret ; VA=006FB137
c3_at 0xa119, 3, add esp, strict byte -8 ; VA=006FB138
c3_at 0xa11c, 5, call near 0x703bfc ; VA=006FB13B
c3_at 0xa121, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB140
c3_at 0xa123, 2, je short 0x6fb180 ; VA=006FB142
c3_at 0xa125, 5, call near 0x703bfc ; VA=006FB144
c3_at 0xa12a, 6, mov edx, dword [dword eax + 0x2b4] ; VA=006FB149
c3_at 0xa130, 6, mov eax, dword [dword eax + 0x2b0] ; VA=006FB14F
c3_at 0xa136, 3, mov dword [esp], eax ; VA=006FB155
c3_at 0xa139, 6, sub edx, strict dword 0x80000000 ; VA=006FB158
c3_at 0xa13f, 4, mov dword [byte esp + 4], edx ; VA=006FB15E
c3_at 0xa143, 3, fild qword [esp] ; VA=006FB162
c3_at 0xa146, 6, fadd qword [dword 0x6fb188] ; VA=006FB165
c3_at 0xa14c, 6, fdiv dword [dword 0x6fb194] ; VA=006FB16B
c3_at 0xa152, 3, add esp, strict byte -4 ; VA=006FB171
c3_at 0xa155, 3, fstp dword [esp] ; VA=006FB174
c3_at 0xa158, 1, wait ; VA=006FB177
c3_at 0xa159, 5, call near 0x4a6a5c ; VA=006FB178
c3_at 0xa15e, 1, pop ecx ; VA=006FB17D
c3_at 0xa15f, 1, pop edx ; VA=006FB17E
c3_at 0xa160, 1, ret ; VA=006FB17F
c3_at 0xa161, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB180
c3_at 0xa163, 1, pop ecx ; VA=006FB182
c3_at 0xa164, 1, pop edx ; VA=006FB183
c3_at 0xa165, 1, ret ; VA=006FB184
    dw C3AlignZero30 ; zero alignment before literal Double -0.0 read by Pascal 0x6fb138+47 (game-template-bodies-196-20261123)
    db C3AlignZero30 ; zero alignment before literal Double -0.0 read by Pascal 0x6fb138+47 (game-template-bodies-196-20261123)
opaque 0xa169, 0x2fa588, 0x8
    db 0x3e, 0x40, 0x0, 0x0 ; literal@006fb190.sub_006FB138
opaque 0xa175, 0x2fa594, 0x4
c3_at 0xa179, 3, add esp, strict byte -8 ; VA=006FB198
c3_at 0xa17c, 5, call near 0x703bfc ; VA=006FB19B
c3_at 0xa181, 2, c3rr 0x85, eax, eax ; test eax, eax ; VA=006FB1A0
c3_at 0xa183, 2, je short 0x6fb1e0 ; VA=006FB1A2
c3_at 0xa185, 5, call near 0x703bfc ; VA=006FB1A4
c3_at 0xa18a, 6, mov edx, dword [dword eax + 0x2bc] ; VA=006FB1A9
c3_at 0xa190, 6, mov eax, dword [dword eax + 0x2b8] ; VA=006FB1AF
c3_at 0xa196, 3, mov dword [esp], eax ; VA=006FB1B5
c3_at 0xa199, 6, sub edx, strict dword 0x80000000 ; VA=006FB1B8
c3_at 0xa19f, 4, mov dword [byte esp + 4], edx ; VA=006FB1BE
c3_at 0xa1a3, 3, fild qword [esp] ; VA=006FB1C2
c3_at 0xa1a6, 6, fadd qword [dword 0x6fb1e8] ; VA=006FB1C5
c3_at 0xa1ac, 6, fdiv dword [dword 0x6fb1f4] ; VA=006FB1CB
c3_at 0xa1b2, 3, add esp, strict byte -4 ; VA=006FB1D1
c3_at 0xa1b5, 3, fstp dword [esp] ; VA=006FB1D4
c3_at 0xa1b8, 1, wait ; VA=006FB1D7
c3_at 0xa1b9, 5, call near 0x4a6a5c ; VA=006FB1D8
c3_at 0xa1be, 1, pop ecx ; VA=006FB1DD
c3_at 0xa1bf, 1, pop edx ; VA=006FB1DE
c3_at 0xa1c0, 1, ret ; VA=006FB1DF
c3_at 0xa1c1, 2, c3rr 0x33, eax, eax ; xor eax, eax ; VA=006FB1E0
c3_at 0xa1c3, 1, pop ecx ; VA=006FB1E2
c3_at 0xa1c4, 1, pop edx ; VA=006FB1E3
c3_at 0xa1c5, 1, ret ; VA=006FB1E4
    dw C3AlignZero30 ; zero alignment before literal float_bindings read by Pascal 0x6fb198+47 (game-template-bodies-231-20261123)
    db C3AlignZero30 ; zero alignment before literal float_bindings read by Pascal 0x6fb198+47 (game-template-bodies-231-20261123)
opaque 0xa1c9, 0x2fa5e8, 0x8
    db 0x3e, 0x40, 0x0, 0x0 ; literal@006fb1f0.sub_006FB198
opaque 0xa1d5, 0x2fa5f4, 0x4
    dd 0x6fb1f8+4 ; XDScriptSteamAPP:.3.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.3.kind
    db 2, ".3" ; XDScriptSteamAPP:.3.name
    dd 4 ; elSize ; XDScriptSteamAPP:.3.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.3.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.3.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.3.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.3.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.3.tail
opaque 0xa205, 0x2fa624, 0xcd
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.4.head
    dd 0x6fb2f4+4 ; XDScriptSteamAPP:.4.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.4.kind
    db 2, ".4" ; XDScriptSteamAPP:.4.name
    dd 4 ; elSize ; XDScriptSteamAPP:.4.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.4.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.4.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.4.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.4.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.4.tail
opaque 0xa301, 0x2fa720, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.5.head
    dd 0x6fb3c8+4 ; XDScriptSteamAPP:.5.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.5.kind
    db 2, ".5" ; XDScriptSteamAPP:.5.name
    dd 4 ; elSize ; XDScriptSteamAPP:.5.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.5.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.5.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.5.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.5.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.5.tail
opaque 0xa3d5, 0x2fa7f4, 0xe5
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.6.head
    dd 0x6fb4dc+4 ; XDScriptSteamAPP:.6.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.6.kind
    db 2, ".6" ; XDScriptSteamAPP:.6.name
    dd 4 ; elSize ; XDScriptSteamAPP:.6.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.6.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.6.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.6.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.6.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.6.tail
opaque 0xa4e9, 0x2fa908, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.7.head
    dd 0x6fb5d0+4 ; XDScriptSteamAPP:.7.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.7.kind
    db 2, ".7" ; XDScriptSteamAPP:.7.name
    dd 4 ; elSize ; XDScriptSteamAPP:.7.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.7.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.7.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.7.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.7.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.7.tail
opaque 0xa5dd, 0x2fa9fc, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.8.head
    dd 0x6fb6c4+4 ; XDScriptSteamAPP:.8.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.8.kind
    db 2, ".8" ; XDScriptSteamAPP:.8.name
    dd 4 ; elSize ; XDScriptSteamAPP:.8.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.8.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.8.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.8.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.8.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.8.tail
opaque 0xa6d1, 0x2faaf0, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.9.head
    dd 0x6fb798+4 ; XDScriptSteamAPP:.9.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.9.kind
    db 2, ".9" ; XDScriptSteamAPP:.9.name
    dd 4 ; elSize ; XDScriptSteamAPP:.9.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.9.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.9.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.9.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.9.unit
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.9.tail
opaque 0xa7a5, 0x2fabc4, 0xda
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.01.head
    dd 0x6fb8a0+4 ; XDScriptSteamAPP:.01.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.01.kind
    db 3, ".01" ; XDScriptSteamAPP:.01.name
    dd 4 ; elSize ; XDScriptSteamAPP:.01.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.01.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.01.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.01.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.01.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.01.tail
opaque 0xa8ad, 0x2faccc, 0xb0
    dd 0x6fb97c+4 ; XDScriptSteamAPP:.11.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.11.kind
    db 3, ".11" ; XDScriptSteamAPP:.11.name
    dd 4 ; elSize ; XDScriptSteamAPP:.11.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.11.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.11.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.11.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.11.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.11.tail
opaque 0xa989, 0x2fada8, 0xda
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.21.head
    dd 0x6fba84+4 ; XDScriptSteamAPP:.21.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.21.kind
    db 3, ".21" ; XDScriptSteamAPP:.21.name
    dd 4 ; elSize ; XDScriptSteamAPP:.21.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.21.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.21.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.21.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.21.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.21.tail
opaque 0xaa91, 0x2faeb0, 0xb0
    dd 0x6fbb60+4 ; XDScriptSteamAPP:.31.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.31.kind
    db 3, ".31" ; XDScriptSteamAPP:.31.name
    dd 4 ; elSize ; XDScriptSteamAPP:.31.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.31.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.31.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.31.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.31.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.31.tail
opaque 0xab6d, 0x2faf8c, 0xb0
    dd 0x6fbc3c+4 ; XDScriptSteamAPP:.41.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.41.kind
    db 3, ".41" ; XDScriptSteamAPP:.41.name
    dd 4 ; elSize ; XDScriptSteamAPP:.41.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.41.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.41.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.41.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.41.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.41.tail
opaque 0xac49, 0x2fb068, 0xb0
    dd 0x6fbd18+4 ; XDScriptSteamAPP:.51.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.51.kind
    db 3, ".51" ; XDScriptSteamAPP:.51.name
    dd 4 ; elSize ; XDScriptSteamAPP:.51.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.51.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.51.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.51.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.51.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.51.tail
opaque 0xad25, 0x2fb144, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.61.head
    dd 0x6fbdec+4 ; XDScriptSteamAPP:.61.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.61.kind
    db 3, ".61" ; XDScriptSteamAPP:.61.name
    dd 4 ; elSize ; XDScriptSteamAPP:.61.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.61.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.61.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.61.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.61.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.61.tail
opaque 0xadf9, 0x2fb218, 0x91
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.71.head
    dd 0x6fbeac+4 ; XDScriptSteamAPP:.71.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.71.kind
    db 3, ".71" ; XDScriptSteamAPP:.71.name
    dd 4 ; elSize ; XDScriptSteamAPP:.71.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.71.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.71.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.71.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.71.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.71.tail
opaque 0xaeb9, 0x2fb2d8, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.81.head
    dd 0x6fbf80+4 ; XDScriptSteamAPP:.81.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.81.kind
    db 3, ".81" ; XDScriptSteamAPP:.81.name
    dd 4 ; elSize ; XDScriptSteamAPP:.81.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.81.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.81.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.81.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.81.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.81.tail
opaque 0xaf8d, 0x2fb3ac, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.91.head
    dd 0x6fc054+4 ; XDScriptSteamAPP:.91.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.91.kind
    db 3, ".91" ; XDScriptSteamAPP:.91.name
    dd 4 ; elSize ; XDScriptSteamAPP:.91.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.91.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.91.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.91.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.91.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.91.tail
opaque 0xb061, 0x2fb480, 0xcf
    db 0x90 ; code fill ; XDScriptSteamAPP:.02.head
    dd 0x6fc150+4 ; XDScriptSteamAPP:.02.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.02.kind
    db 3, ".02" ; XDScriptSteamAPP:.02.name
    dd 4 ; elSize ; XDScriptSteamAPP:.02.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.02.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.02.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.02.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.02.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.02.tail
opaque 0xb15d, 0x2fb57c, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.12.head
    dd 0x6fc224+4 ; XDScriptSteamAPP:.12.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.12.kind
    db 3, ".12" ; XDScriptSteamAPP:.12.name
    dd 4 ; elSize ; XDScriptSteamAPP:.12.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.12.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.12.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.12.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.12.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.12.tail
opaque 0xb231, 0x2fb650, 0xb9
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.22.head
    dd 0x6fc30c+4 ; XDScriptSteamAPP:.22.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.22.kind
    db 3, ".22" ; XDScriptSteamAPP:.22.name
    dd 4 ; elSize ; XDScriptSteamAPP:.22.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.22.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.22.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.22.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.22.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.22.tail
opaque 0xb319, 0x2fb738, 0xb9
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.32.head
    dd 0x6fc3f4+4 ; XDScriptSteamAPP:.32.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.32.kind
    db 3, ".32" ; XDScriptSteamAPP:.32.name
    dd 4 ; elSize ; XDScriptSteamAPP:.32.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.32.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.32.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.32.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.32.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.32.tail
opaque 0xb401, 0x2fb820, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.42.head
    dd 0x6fc4c8+4 ; XDScriptSteamAPP:.42.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.42.kind
    db 3, ".42" ; XDScriptSteamAPP:.42.name
    dd 4 ; elSize ; XDScriptSteamAPP:.42.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.42.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.42.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.42.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.42.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.42.tail
opaque 0xb4d5, 0x2fb8f4, 0xb0
    dd 0x6fc5a4+4 ; XDScriptSteamAPP:.52.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.52.kind
    db 3, ".52" ; XDScriptSteamAPP:.52.name
    dd 4 ; elSize ; XDScriptSteamAPP:.52.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.52.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.52.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.52.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.52.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.52.tail
opaque 0xb5b1, 0x2fb9d0, 0xc8
    dd 0x6fc698+4 ; XDScriptSteamAPP:.62.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.62.kind
    db 3, ".62" ; XDScriptSteamAPP:.62.name
    dd 4 ; elSize ; XDScriptSteamAPP:.62.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.62.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.62.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.62.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.62.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.62.tail
opaque 0xb6a5, 0x2fbac4, 0xe5
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.72.head
    dd 0x6fc7ac+4 ; XDScriptSteamAPP:.72.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.72.kind
    db 3, ".72" ; XDScriptSteamAPP:.72.name
    dd 4 ; elSize ; XDScriptSteamAPP:.72.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.72.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.72.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.72.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.72.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.72.tail
opaque 0xb7b9, 0x2fbbd8, 0xb9
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.82.head
    dd 0x6fc894+4 ; XDScriptSteamAPP:.82.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.82.kind
    db 3, ".82" ; XDScriptSteamAPP:.82.name
    dd 4 ; elSize ; XDScriptSteamAPP:.82.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.82.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.82.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.82.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.82.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.82.tail
opaque 0xb8a1, 0x2fbcc0, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.92.head
    dd 0x6fc988+4 ; XDScriptSteamAPP:.92.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.92.kind
    db 3, ".92" ; XDScriptSteamAPP:.92.name
    dd 4 ; elSize ; XDScriptSteamAPP:.92.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.92.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.92.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.92.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.92.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.92.tail
opaque 0xb995, 0x2fbdb4, 0xb9
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.03.head
    dd 0x6fca70+4 ; XDScriptSteamAPP:.03.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.03.kind
    db 3, ".03" ; XDScriptSteamAPP:.03.name
    dd 4 ; elSize ; XDScriptSteamAPP:.03.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.03.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.03.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.03.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.03.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.03.tail
opaque 0xba7d, 0x2fbe9c, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.13.head
    dd 0x6fcb64+4 ; XDScriptSteamAPP:.13.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.13.kind
    db 3, ".13" ; XDScriptSteamAPP:.13.name
    dd 4 ; elSize ; XDScriptSteamAPP:.13.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.13.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.13.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.13.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.13.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.13.tail
opaque 0xbb71, 0x2fbf90, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.23.head
    dd 0x6fcc58+4 ; XDScriptSteamAPP:.23.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.23.kind
    db 3, ".23" ; XDScriptSteamAPP:.23.name
    dd 4 ; elSize ; XDScriptSteamAPP:.23.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.23.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.23.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.23.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.23.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.23.tail
opaque 0xbc65, 0x2fc084, 0xc6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.33.head
    dd 0x6fcd4c+4 ; XDScriptSteamAPP:.33.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.33.kind
    db 3, ".33" ; XDScriptSteamAPP:.33.name
    dd 4 ; elSize ; XDScriptSteamAPP:.33.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.33.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.33.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.33.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.33.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.33.tail
opaque 0xbd59, 0x2fc178, 0xa7
    db 0x90 ; code fill ; XDScriptSteamAPP:.43.head
    dd 0x6fce20+4 ; XDScriptSteamAPP:.43.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.43.kind
    db 3, ".43" ; XDScriptSteamAPP:.43.name
    dd 4 ; elSize ; XDScriptSteamAPP:.43.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.43.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.43.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.43.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.43.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.43.tail
opaque 0xbe2d, 0x2fc24c, 0xb9
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.53.head
    dd 0x6fcf08+4 ; XDScriptSteamAPP:.53.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.53.kind
    db 3, ".53" ; XDScriptSteamAPP:.53.name
    dd 4 ; elSize ; XDScriptSteamAPP:.53.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.53.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.53.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.53.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.53.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.53.tail
opaque 0xbf15, 0x2fc334, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.63.head
    dd 0x6fcfec+4 ; XDScriptSteamAPP:.63.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.63.kind
    db 3, ".63" ; XDScriptSteamAPP:.63.name
    dd 4 ; elSize ; XDScriptSteamAPP:.63.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.63.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.63.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.63.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.63.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.63.tail
opaque 0xbff9, 0x2fc418, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.73.head
    dd 0x6fd0d0+4 ; XDScriptSteamAPP:.73.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.73.kind
    db 3, ".73" ; XDScriptSteamAPP:.73.name
    dd 4 ; elSize ; XDScriptSteamAPP:.73.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.73.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.73.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.73.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.73.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.73.tail
opaque 0xc0dd, 0x2fc4fc, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.83.head
    dd 0x6fd1ac+4 ; XDScriptSteamAPP:.83.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.83.kind
    db 3, ".83" ; XDScriptSteamAPP:.83.name
    dd 4 ; elSize ; XDScriptSteamAPP:.83.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.83.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.83.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.83.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.83.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.83.tail
opaque 0xc1b9, 0x2fc5d8, 0xeb
    db 0x90 ; code fill ; XDScriptSteamAPP:.93.head
    dd 0x6fd2c4+4 ; XDScriptSteamAPP:.93.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.93.kind
    db 3, ".93" ; XDScriptSteamAPP:.93.name
    dd 4 ; elSize ; XDScriptSteamAPP:.93.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.93.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.93.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.93.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.93.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.93.tail
opaque 0xc2d1, 0x2fc6f0, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.04.head
    dd 0x6fd3b0+4 ; XDScriptSteamAPP:.04.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.04.kind
    db 3, ".04" ; XDScriptSteamAPP:.04.name
    dd 4 ; elSize ; XDScriptSteamAPP:.04.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.04.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.04.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.04.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.04.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.04.tail
opaque 0xc3bd, 0x2fc7dc, 0xcc
    dd 0x6fd4a8+4 ; XDScriptSteamAPP:.14.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.14.kind
    db 3, ".14" ; XDScriptSteamAPP:.14.name
    dd 4 ; elSize ; XDScriptSteamAPP:.14.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.14.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.14.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.14.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.14.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.14.tail
opaque 0xc4b5, 0x2fc8d4, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.24.head
    dd 0x6fd594+4 ; XDScriptSteamAPP:.24.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.24.kind
    db 3, ".24" ; XDScriptSteamAPP:.24.name
    dd 4 ; elSize ; XDScriptSteamAPP:.24.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.24.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.24.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.24.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.24.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.24.tail
opaque 0xc5a1, 0x2fc9c0, 0xcc
    dd 0x6fd68c+4 ; XDScriptSteamAPP:.34.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.34.kind
    db 3, ".34" ; XDScriptSteamAPP:.34.name
    dd 4 ; elSize ; XDScriptSteamAPP:.34.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.34.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.34.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.34.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.34.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.34.tail
opaque 0xc699, 0x2fcab8, 0xcc
    dd 0x6fd784+4 ; XDScriptSteamAPP:.44.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.44.kind
    db 3, ".44" ; XDScriptSteamAPP:.44.name
    dd 4 ; elSize ; XDScriptSteamAPP:.44.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.44.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.44.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.44.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.44.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.44.tail
opaque 0xc791, 0x2fcbb0, 0xcc
    dd 0x6fd87c+4 ; XDScriptSteamAPP:.54.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.54.kind
    db 3, ".54" ; XDScriptSteamAPP:.54.name
    dd 4 ; elSize ; XDScriptSteamAPP:.54.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.54.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.54.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.54.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.54.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.54.tail
opaque 0xc889, 0x2fcca8, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.64.head
    dd 0x6fd958+4 ; XDScriptSteamAPP:.64.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.64.kind
    db 3, ".64" ; XDScriptSteamAPP:.64.name
    dd 4 ; elSize ; XDScriptSteamAPP:.64.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.64.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.64.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.64.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.64.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.64.tail
opaque 0xc965, 0x2fcd84, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.74.head
    dd 0x6fda44+4 ; XDScriptSteamAPP:.74.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.74.kind
    db 3, ".74" ; XDScriptSteamAPP:.74.name
    dd 4 ; elSize ; XDScriptSteamAPP:.74.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.74.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.74.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.74.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.74.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.74.tail
opaque 0xca51, 0x2fce70, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.84.head
    dd 0x6fdb28+4 ; XDScriptSteamAPP:.84.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.84.kind
    db 3, ".84" ; XDScriptSteamAPP:.84.name
    dd 4 ; elSize ; XDScriptSteamAPP:.84.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.84.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.84.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.84.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.84.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.84.tail
opaque 0xcb35, 0x2fcf54, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.94.head
    dd 0x6fdc0c+4 ; XDScriptSteamAPP:.94.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.94.kind
    db 3, ".94" ; XDScriptSteamAPP:.94.name
    dd 4 ; elSize ; XDScriptSteamAPP:.94.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.94.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.94.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.94.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.94.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.94.tail
opaque 0xcc19, 0x2fd038, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.05.head
    dd 0x6fdce8+4 ; XDScriptSteamAPP:.05.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.05.kind
    db 3, ".05" ; XDScriptSteamAPP:.05.name
    dd 4 ; elSize ; XDScriptSteamAPP:.05.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.05.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.05.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.05.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.05.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.05.tail
opaque 0xccf5, 0x2fd114, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.15.head
    dd 0x6fddd4+4 ; XDScriptSteamAPP:.15.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.15.kind
    db 3, ".15" ; XDScriptSteamAPP:.15.name
    dd 4 ; elSize ; XDScriptSteamAPP:.15.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.15.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.15.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.15.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.15.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.15.tail
opaque 0xcde1, 0x2fd200, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.25.head
    dd 0x6fdeb8+4 ; XDScriptSteamAPP:.25.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.25.kind
    db 3, ".25" ; XDScriptSteamAPP:.25.name
    dd 4 ; elSize ; XDScriptSteamAPP:.25.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.25.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.25.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.25.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.25.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.25.tail
opaque 0xcec5, 0x2fd2e4, 0x115
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.35.head
    dd 0x6fdffc+4 ; XDScriptSteamAPP:.35.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.35.kind
    db 3, ".35" ; XDScriptSteamAPP:.35.name
    dd 4 ; elSize ; XDScriptSteamAPP:.35.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.35.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.35.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.35.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.35.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.35.tail
opaque 0xd009, 0x2fd428, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.45.head
    dd 0x6fe0e0+4 ; XDScriptSteamAPP:.45.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.45.kind
    db 3, ".45" ; XDScriptSteamAPP:.45.name
    dd 4 ; elSize ; XDScriptSteamAPP:.45.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.45.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.45.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.45.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.45.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.45.tail
opaque 0xd0ed, 0x2fd50c, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.55.head
    dd 0x6fe1cc+4 ; XDScriptSteamAPP:.55.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.55.kind
    db 3, ".55" ; XDScriptSteamAPP:.55.name
    dd 4 ; elSize ; XDScriptSteamAPP:.55.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.55.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.55.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.55.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.55.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.55.tail
opaque 0xd1d9, 0x2fd5f8, 0xe2
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.65.head
    dd 0x6fe2dc+4 ; XDScriptSteamAPP:.65.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.65.kind
    db 3, ".65" ; XDScriptSteamAPP:.65.name
    dd 4 ; elSize ; XDScriptSteamAPP:.65.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.65.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.65.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.65.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.65.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.65.tail
opaque 0xd2e9, 0x2fd708, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.75.head
    dd 0x6fe3c0+4 ; XDScriptSteamAPP:.75.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.75.kind
    db 3, ".75" ; XDScriptSteamAPP:.75.name
    dd 4 ; elSize ; XDScriptSteamAPP:.75.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.75.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.75.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.75.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.75.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.75.tail
opaque 0xd3cd, 0x2fd7ec, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.85.head
    dd 0x6fe49c+4 ; XDScriptSteamAPP:.85.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.85.kind
    db 3, ".85" ; XDScriptSteamAPP:.85.name
    dd 4 ; elSize ; XDScriptSteamAPP:.85.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.85.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.85.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.85.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.85.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.85.tail
opaque 0xd4a9, 0x2fd8c8, 0xed
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.95.head
    dd 0x6fe5b8+4 ; XDScriptSteamAPP:.95.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.95.kind
    db 3, ".95" ; XDScriptSteamAPP:.95.name
    dd 4 ; elSize ; XDScriptSteamAPP:.95.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.95.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.95.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.95.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.95.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.95.tail
opaque 0xd5c5, 0x2fd9e4, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.06.head
    dd 0x6fe69c+4 ; XDScriptSteamAPP:.06.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.06.kind
    db 3, ".06" ; XDScriptSteamAPP:.06.name
    dd 4 ; elSize ; XDScriptSteamAPP:.06.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.06.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.06.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.06.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.06.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.06.tail
opaque 0xd6a9, 0x2fdac8, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.16.head
    dd 0x6fe780+4 ; XDScriptSteamAPP:.16.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.16.kind
    db 3, ".16" ; XDScriptSteamAPP:.16.name
    dd 4 ; elSize ; XDScriptSteamAPP:.16.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.16.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.16.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.16.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.16.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.16.tail
opaque 0xd78d, 0x2fdbac, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.26.head
    dd 0x6fe864+4 ; XDScriptSteamAPP:.26.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.26.kind
    db 3, ".26" ; XDScriptSteamAPP:.26.name
    dd 4 ; elSize ; XDScriptSteamAPP:.26.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.26.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.26.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.26.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.26.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.26.tail
opaque 0xd871, 0x2fdc90, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.36.head
    dd 0x6fe940+4 ; XDScriptSteamAPP:.36.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.36.kind
    db 3, ".36" ; XDScriptSteamAPP:.36.name
    dd 4 ; elSize ; XDScriptSteamAPP:.36.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.36.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.36.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.36.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.36.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.36.tail
opaque 0xd94d, 0x2fdd6c, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.46.head
    dd 0x6fea24+4 ; XDScriptSteamAPP:.46.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.46.kind
    db 3, ".46" ; XDScriptSteamAPP:.46.name
    dd 4 ; elSize ; XDScriptSteamAPP:.46.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.46.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.46.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.46.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.46.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.46.tail
opaque 0xda31, 0x2fde50, 0xd7
    db 0x90 ; code fill ; XDScriptSteamAPP:.56.head
    dd 0x6feb28+4 ; XDScriptSteamAPP:.56.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.56.kind
    db 3, ".56" ; XDScriptSteamAPP:.56.name
    dd 4 ; elSize ; XDScriptSteamAPP:.56.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.56.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.56.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.56.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.56.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.56.tail
opaque 0xdb35, 0x2fdf54, 0x97
    db 0x90 ; code fill ; XDScriptSteamAPP:.66.head
    dd 0x6febec+4 ; XDScriptSteamAPP:.66.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.66.kind
    db 3, ".66" ; XDScriptSteamAPP:.66.name
    dd 4 ; elSize ; XDScriptSteamAPP:.66.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.66.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.66.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.66.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.66.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.66.tail
opaque 0xdbf9, 0x2fe018, 0xad
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.76.head
    dd 0x6fecc8+4 ; XDScriptSteamAPP:.76.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.76.kind
    db 3, ".76" ; XDScriptSteamAPP:.76.name
    dd 4 ; elSize ; XDScriptSteamAPP:.76.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.76.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.76.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.76.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.76.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.76.tail
opaque 0xdcd5, 0x2fe0f4, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.86.head
    dd 0x6fedac+4 ; XDScriptSteamAPP:.86.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.86.kind
    db 3, ".86" ; XDScriptSteamAPP:.86.name
    dd 4 ; elSize ; XDScriptSteamAPP:.86.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.86.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.86.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.86.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.86.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.86.tail
opaque 0xddb9, 0x2fe1d8, 0xcc
    dd 0x6feea4+4 ; XDScriptSteamAPP:.96.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.96.kind
    db 3, ".96" ; XDScriptSteamAPP:.96.name
    dd 4 ; elSize ; XDScriptSteamAPP:.96.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.96.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.96.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.96.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.96.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.96.tail
opaque 0xdeb1, 0x2fe2d0, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.07.head
    dd 0x6fef90+4 ; XDScriptSteamAPP:.07.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.07.kind
    db 3, ".07" ; XDScriptSteamAPP:.07.name
    dd 4 ; elSize ; XDScriptSteamAPP:.07.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.07.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.07.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.07.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.07.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.07.tail
opaque 0xdf9d, 0x2fe3bc, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.17.head
    dd 0x6ff07c+4 ; XDScriptSteamAPP:.17.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.17.kind
    db 3, ".17" ; XDScriptSteamAPP:.17.name
    dd 4 ; elSize ; XDScriptSteamAPP:.17.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.17.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.17.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.17.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.17.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.17.tail
opaque 0xe089, 0x2fe4a8, 0xf6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.27.head
    dd 0x6ff1a0+4 ; XDScriptSteamAPP:.27.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.27.kind
    db 3, ".27" ; XDScriptSteamAPP:.27.name
    dd 4 ; elSize ; XDScriptSteamAPP:.27.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.27.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.27.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.27.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.27.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.27.tail
opaque 0xe1ad, 0x2fe5cc, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.37.head
    dd 0x6ff284+4 ; XDScriptSteamAPP:.37.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.37.kind
    db 3, ".37" ; XDScriptSteamAPP:.37.name
    dd 4 ; elSize ; XDScriptSteamAPP:.37.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.37.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.37.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.37.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.37.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.37.tail
opaque 0xe291, 0x2fe6b0, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.47.head
    dd 0x6ff368+4 ; XDScriptSteamAPP:.47.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.47.kind
    db 3, ".47" ; XDScriptSteamAPP:.47.name
    dd 4 ; elSize ; XDScriptSteamAPP:.47.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.47.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.47.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.47.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.47.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.47.tail
opaque 0xe375, 0x2fe794, 0xe4
    dd 0x6ff478+4 ; XDScriptSteamAPP:.57.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.57.kind
    db 3, ".57" ; XDScriptSteamAPP:.57.name
    dd 4 ; elSize ; XDScriptSteamAPP:.57.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.57.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.57.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.57.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.57.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.57.tail
opaque 0xe485, 0x2fe8a4, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.67.head
    dd 0x6ff564+4 ; XDScriptSteamAPP:.67.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.67.kind
    db 3, ".67" ; XDScriptSteamAPP:.67.name
    dd 4 ; elSize ; XDScriptSteamAPP:.67.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.67.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.67.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.67.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.67.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.67.tail
opaque 0xe571, 0x2fe990, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.77.head
    dd 0x6ff648+4 ; XDScriptSteamAPP:.77.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.77.kind
    db 3, ".77" ; XDScriptSteamAPP:.77.name
    dd 4 ; elSize ; XDScriptSteamAPP:.77.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.77.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.77.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.77.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.77.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.77.tail
opaque 0xe655, 0x2fea74, 0xed
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.87.head
    dd 0x6ff764+4 ; XDScriptSteamAPP:.87.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.87.kind
    db 3, ".87" ; XDScriptSteamAPP:.87.name
    dd 4 ; elSize ; XDScriptSteamAPP:.87.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.87.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.87.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.87.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.87.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.87.tail
opaque 0xe771, 0x2feb90, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.97.head
    dd 0x6ff848+4 ; XDScriptSteamAPP:.97.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.97.kind
    db 3, ".97" ; XDScriptSteamAPP:.97.name
    dd 4 ; elSize ; XDScriptSteamAPP:.97.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.97.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.97.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.97.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.97.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.97.tail
opaque 0xe855, 0x2fec74, 0x109
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.08.head
    dd 0x6ff980+4 ; XDScriptSteamAPP:.08.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.08.kind
    db 3, ".08" ; XDScriptSteamAPP:.08.name
    dd 4 ; elSize ; XDScriptSteamAPP:.08.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.08.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.08.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.08.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.08.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.08.tail
opaque 0xe98d, 0x2fedac, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.18.head
    dd 0x6ffa64+4 ; XDScriptSteamAPP:.18.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.18.kind
    db 3, ".18" ; XDScriptSteamAPP:.18.name
    dd 4 ; elSize ; XDScriptSteamAPP:.18.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.18.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.18.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.18.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.18.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.18.tail
opaque 0xea71, 0x2fee90, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.28.head
    dd 0x6ffb50+4 ; XDScriptSteamAPP:.28.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.28.kind
    db 3, ".28" ; XDScriptSteamAPP:.28.name
    dd 4 ; elSize ; XDScriptSteamAPP:.28.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.28.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.28.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.28.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.28.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.28.tail
opaque 0xeb5d, 0x2fef7c, 0x103
    db 0x90 ; code fill ; XDScriptSteamAPP:.38.head
    dd 0x6ffc80+4 ; XDScriptSteamAPP:.38.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.38.kind
    db 3, ".38" ; XDScriptSteamAPP:.38.name
    dd 4 ; elSize ; XDScriptSteamAPP:.38.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.38.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.38.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.38.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.38.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.38.tail
opaque 0xec8d, 0x2ff0ac, 0x1eb
    db 0x90 ; code fill ; XDScriptSteamAPP:.48.head
    dd 0x6ffe98+4 ; XDScriptSteamAPP:.48.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.48.kind
    db 3, ".48" ; XDScriptSteamAPP:.48.name
    dd 4 ; elSize ; XDScriptSteamAPP:.48.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.48.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.48.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.48.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.48.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.48.tail
opaque 0xeea5, 0x2ff2c4, 0x11f
    db 0x90 ; code fill ; XDScriptSteamAPP:.58.head
    dd 0x6fffe4+4 ; XDScriptSteamAPP:.58.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.58.kind
    db 3, ".58" ; XDScriptSteamAPP:.58.name
    dd 4 ; elSize ; XDScriptSteamAPP:.58.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.58.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.58.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.58.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.58.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.58.tail
opaque 0xeff1, 0x2ff410, 0xe2
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.68.head
    dd 0x7000f4+4 ; XDScriptSteamAPP:.68.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.68.kind
    db 3, ".68" ; XDScriptSteamAPP:.68.name
    dd 4 ; elSize ; XDScriptSteamAPP:.68.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.68.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.68.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.68.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.68.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.68.tail
opaque 0xf101, 0x2ff520, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.78.head
    dd 0x7001d8+4 ; XDScriptSteamAPP:.78.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.78.kind
    db 3, ".78" ; XDScriptSteamAPP:.78.name
    dd 4 ; elSize ; XDScriptSteamAPP:.78.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.78.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.78.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.78.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.78.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.78.tail
opaque 0xf1e5, 0x2ff604, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.88.head
    dd 0x7002bc+4 ; XDScriptSteamAPP:.88.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.88.kind
    db 3, ".88" ; XDScriptSteamAPP:.88.name
    dd 4 ; elSize ; XDScriptSteamAPP:.88.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.88.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.88.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.88.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.88.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.88.tail
opaque 0xf2c9, 0x2ff6e8, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.98.head
    dd 0x7003a0+4 ; XDScriptSteamAPP:.98.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.98.kind
    db 3, ".98" ; XDScriptSteamAPP:.98.name
    dd 4 ; elSize ; XDScriptSteamAPP:.98.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.98.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.98.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.98.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.98.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.98.tail
opaque 0xf3ad, 0x2ff7cc, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.09.head
    dd 0x700484+4 ; XDScriptSteamAPP:.09.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.09.kind
    db 3, ".09" ; XDScriptSteamAPP:.09.name
    dd 4 ; elSize ; XDScriptSteamAPP:.09.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.09.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.09.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.09.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.09.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.09.tail
opaque 0xf491, 0x2ff8b0, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.19.head
    dd 0x700570+4 ; XDScriptSteamAPP:.19.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.19.kind
    db 3, ".19" ; XDScriptSteamAPP:.19.name
    dd 4 ; elSize ; XDScriptSteamAPP:.19.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.19.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.19.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.19.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.19.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.19.tail
opaque 0xf57d, 0x2ff99c, 0xed
    db 0x8d, 0x40, 0x00 ; code fill ; XDScriptSteamAPP:.29.head
    dd 0x70068c+4 ; XDScriptSteamAPP:.29.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.29.kind
    db 3, ".29" ; XDScriptSteamAPP:.29.name
    dd 4 ; elSize ; XDScriptSteamAPP:.29.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.29.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.29.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.29.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.29.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.29.tail
opaque 0xf699, 0x2ffab8, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.39.head
    dd 0x700778+4 ; XDScriptSteamAPP:.39.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.39.kind
    db 3, ".39" ; XDScriptSteamAPP:.39.name
    dd 4 ; elSize ; XDScriptSteamAPP:.39.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.39.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.39.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.39.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.39.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.39.tail
opaque 0xf785, 0x2ffba4, 0x116
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.49.head
    dd 0x7008bc+4 ; XDScriptSteamAPP:.49.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.49.kind
    db 3, ".49" ; XDScriptSteamAPP:.49.name
    dd 4 ; elSize ; XDScriptSteamAPP:.49.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.49.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.49.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.49.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.49.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.49.tail
opaque 0xf8c9, 0x2ffce8, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.59.head
    dd 0x7009a0+4 ; XDScriptSteamAPP:.59.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.59.kind
    db 3, ".59" ; XDScriptSteamAPP:.59.name
    dd 4 ; elSize ; XDScriptSteamAPP:.59.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.59.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.59.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.59.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.59.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.59.tail
opaque 0xf9ad, 0x2ffdcc, 0xbf
    db 0x90 ; code fill ; XDScriptSteamAPP:.69.head
    dd 0x700a8c+4 ; XDScriptSteamAPP:.69.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.69.kind
    db 3, ".69" ; XDScriptSteamAPP:.69.name
    dd 4 ; elSize ; XDScriptSteamAPP:.69.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.69.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.69.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.69.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.69.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.69.tail
opaque 0xfa99, 0x2ffeb8, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.79.head
    dd 0x700b70+4 ; XDScriptSteamAPP:.79.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.79.kind
    db 3, ".79" ; XDScriptSteamAPP:.79.name
    dd 4 ; elSize ; XDScriptSteamAPP:.79.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.79.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.79.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.79.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.79.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.79.tail
opaque 0xfb7d, 0x2fff9c, 0x97
    db 0x90 ; code fill ; XDScriptSteamAPP:.89.head
    dd 0x700c34+4 ; XDScriptSteamAPP:.89.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.89.kind
    db 3, ".89" ; XDScriptSteamAPP:.89.name
    dd 4 ; elSize ; XDScriptSteamAPP:.89.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.89.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.89.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.89.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.89.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.89.tail
opaque 0xfc41, 0x300060, 0xcc
    dd 0x700d2c+4 ; XDScriptSteamAPP:.99.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.99.kind
    db 3, ".99" ; XDScriptSteamAPP:.99.name
    dd 4 ; elSize ; XDScriptSteamAPP:.99.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.99.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.99.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.99.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.99.unit
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.99.tail
opaque 0xfd39, 0x300158, 0xb6
    db 0x8b, 0xc0 ; code fill ; XDScriptSteamAPP:.001.head
    dd 0x700e10+4 ; XDScriptSteamAPP:.001.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.001.kind
    db 4, ".001" ; XDScriptSteamAPP:.001.name
    dd 4 ; elSize ; XDScriptSteamAPP:.001.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.001.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.001.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.001.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.001.unit
    db 0x90 ; code fill ; XDScriptSteamAPP:.001.tail
opaque 0xfe1d, 0x30023c, 0xcc
    dd 0x700f08+4 ; XDScriptSteamAPP:.101.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.101.kind
    db 4, ".101" ; XDScriptSteamAPP:.101.name
    dd 4 ; elSize ; XDScriptSteamAPP:.101.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.101.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.101.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.101.eltype2
    db 16, "XDScriptSteamAPP" ; DynUnitName ; XDScriptSteamAPP:.101.unit
    db 0x90 ; code fill ; XDScriptSteamAPP:.101.tail
opaque 0xff15, 0x300334, 0xcc
    dd 0x701000+4 ; XDScriptSteamAPP:.201.self
    db 17 ; tkDynArray ; XDScriptSteamAPP:.201.kind
    db 4, ".201" ; XDScriptSteamAPP:.201.name
    dd 4 ; elSize ; XDScriptSteamAPP:.201.elsize
    dd 0 ; eltype: nil ; XDScriptSteamAPP:.201.eltype
    dd -1 ; varType ; XDScriptSteamAPP:.201.vartype
    dd 0 ; eltype2: nil ; XDScriptSteamAPP:.201.eltype2
    db 0x10, 0x58, 0x44, 0x53, 0x63 ; unit bytes 0..4 ; XDScriptSteamAPP:.201.unit

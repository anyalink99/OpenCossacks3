// =============================================================== //
// Anonymous bucket: 0x0067xxxx  (3 functions)
// =============================================================== //
//
// Table of contents:
//   FUN_0067e13c             @ 0067e13c  body=49, c=0/1
//   FUN_0067e180             @ 0067e180  body=571, c=2/16
//   FUN_0067e420             @ 0067e420  body=6561, c=1/4
//
// =============================================================== //

// --- FUN_0067e13c  @0067e13c  body=49  c=0/1 ---
//   callees: _System_LStrClr


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_0067e13c(void)

{
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_10;
  undefined1 *puStack_c;
  undefined1 *puStack_8;
  
  puStack_8 = &stack0xfffffffc;
  puStack_c = &LAB_0067e16d;
  uStack_10 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_10;
  _DAT_009048e8 = _DAT_009048e8 + 1;
  if (_DAT_009048e8 == 0) {
    _System_LStrClr((char **)&DAT_008fa3b0);
  }
  *in_FS_OFFSET = uStack_10;
  return;
}


// --- FUN_0067e180  @0067e180  body=571  c=2/16 ---
//   callees: FUN_00404e00, FUN_004055f8, FUN_0040c9b4, FUN_00427ec8, FUN_0042861c, HttpQueryInfoA, InternetCloseHandle, InternetOpenA, ... +8 more
//   callers: HTTPGetData, HTTPGetPars


void FUN_0067e180(undefined4 param_1,undefined4 param_2,undefined4 param_3,char **param_4,
                 int param_5,undefined4 param_6)

{
  undefined4 uVar1;
  undefined1 *puVar2;
  int iVar3;
  int iVar4;
  undefined4 *in_FS_OFFSET;
  undefined4 uStack_460;
  undefined1 *puStack_45c;
  undefined1 *puStack_458;
  undefined4 uStack_454;
  undefined1 *puStack_450;
  undefined1 *puStack_44c;
  char *local_43c;
  undefined1 local_436 [1025];
  char local_35;
  char *local_34;
  undefined *local_30;
  undefined4 local_2c;
  undefined4 local_28;
  undefined4 local_24;
  undefined4 local_20;
  int local_1c;
  int local_18;
  int local_14;
  undefined4 local_10;
  undefined4 local_c;
  undefined4 local_8;
  
  puStack_44c = &stack0xfffffffc;
  local_43c = (char *)0x0;
  local_34 = (char *)0x0;
  puStack_450 = &LAB_0067e3c2;
  uStack_454 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_454;
  puStack_458 = (undefined1 *)0x67e1bc;
  local_10 = param_3;
  local_c = param_2;
  local_8 = param_1;
  _System_LStrClr(param_4);
  local_35 = '\0';
  iVar4 = 0;
  local_14 = 0;
  local_18 = 0;
  puStack_458 = (undefined1 *)0x67e1d9;
  _System_IntfCopy(&local_34,"WinHTTPGet");
  puStack_45c = &LAB_0067e39a;
  uStack_460 = *in_FS_OFFSET;
  *in_FS_OFFSET = &uStack_460;
  puStack_458 = &stack0xfffffffc;
  local_30 = (undefined *)FUN_0042861c(&PTR_LAB_00422dc4,1,0);
  local_24 = local_c;
  local_28 = param_6;
  local_2c = local_10;
  InternetSetOptionA();
  InternetSetOptionA();
  InternetSetOptionA();
  _PChar_NullToEmpty(local_34);
  local_14 = InternetOpenA();
  _PChar_NullToEmpty(local_8);
  local_18 = InternetOpenUrlA();
  if (local_18 == 0) {
    local_35 = 1;
    FUN_00404e00();
  }
  else {
    local_1c = 0x3ff;
    local_20 = 0;
    iVar3 = HttpQueryInfoA();
    if (iVar3 != 0) {
      FUN_004055f8(&local_43c,local_436);
      iVar4 = FUN_0040c9b4(local_43c,0);
    }
    if ((0 < iVar4) && ((param_5 == 0 || (iVar4 <= param_5)))) {
      InternetSetOptionA();
      InternetSetOptionA();
      InternetSetOptionA();
      do {
        if (local_1c == 0) {
LAB_0067e352:
          puVar2 = puStack_458;
          uVar1 = uStack_460;
          *in_FS_OFFSET = uStack_460;
          puStack_458 = (undefined1 *)0x67e3a1;
          if (local_14 != 0) {
            puStack_45c = (undefined1 *)local_14;
            uStack_460 = 0x67e36e;
            InternetCloseHandle(local_14,uVar1,puVar2);
          }
          if (local_18 != 0) {
            puStack_45c = (undefined1 *)local_18;
            uStack_460 = 0x67e37d;
            InternetCloseHandle();
          }
          if (local_35 == '\0') {
            puStack_45c = (undefined1 *)0x67e391;
            _System_LStrAsg(param_4,*(char **)(local_30 + 4));
          }
          puStack_45c = (undefined1 *)0x67e399;
          _TObject_Free(local_30);
          return;
        }
        iVar4 = InternetReadFile();
        if (iVar4 == 0) {
          local_35 = '\x01';
          goto LAB_0067e352;
        }
        FUN_00427ec8(local_30,local_436,local_1c);
      } while( true );
    }
    local_35 = 1;
    FUN_00404e00();
  }
  *in_FS_OFFSET = uStack_454;
  puStack_44c = &LAB_0067e3c9;
  puStack_450 = (undefined1 *)0x67e3b9;
  _System_LStrClr(&local_43c);
  puStack_450 = (undefined1 *)0x67e3c1;
  _System_LStrClr(&local_34);
  return;
}


// --- FUN_0067e420  @0067e420  body=6561  c=1/4 ---
//   callees: FUN_0040c758, FUN_0051f560, _System_LStrArrayClr, _System_LStrConcat
//   callers: FUN_00706880


void FUN_0067e420(int *param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 unaff_EBX;
  undefined4 unaff_ESI;
  undefined4 *in_FS_OFFSET;
  char *local_1ac;
  undefined4 local_1a8;
  undefined4 local_1a4;
  undefined4 local_1a0;
  undefined4 local_19c;
  undefined4 local_198;
  undefined4 local_194;
  undefined4 local_190;
  undefined4 local_18c;
  undefined4 local_188;
  undefined4 local_184;
  undefined4 local_180;
  undefined4 local_17c;
  undefined4 local_178;
  undefined4 local_174;
  undefined4 local_170;
  undefined4 local_16c;
  undefined4 local_168;
  undefined4 local_164;
  undefined4 local_160;
  undefined4 local_15c;
  undefined4 local_158;
  undefined4 local_154;
  undefined4 local_150;
  undefined4 local_14c;
  undefined4 local_148;
  undefined4 local_144;
  undefined4 local_140;
  undefined4 local_13c;
  undefined4 local_138;
  undefined4 local_134;
  undefined4 local_130;
  undefined4 local_12c;
  undefined4 local_128;
  undefined4 local_124;
  undefined4 local_120;
  undefined4 local_11c;
  undefined4 local_118;
  undefined4 local_114;
  undefined4 local_110;
  undefined4 local_10c;
  undefined4 local_108;
  undefined4 local_104;
  undefined4 local_100;
  undefined4 local_fc;
  undefined4 local_f8;
  undefined4 local_f4;
  undefined4 local_f0;
  undefined4 local_ec;
  undefined4 local_e8;
  undefined4 local_e4;
  undefined4 local_e0;
  undefined4 local_dc;
  undefined4 local_d8;
  undefined4 local_d4;
  undefined4 local_d0;
  undefined4 local_cc;
  undefined4 local_c8;
  undefined4 local_c4;
  undefined4 local_c0;
  undefined4 local_bc;
  undefined4 local_b8;
  undefined4 local_b4;
  undefined4 local_b0;
  undefined4 local_ac;
  undefined4 local_a8;
  undefined4 local_a4;
  undefined4 local_a0;
  undefined4 local_9c;
  undefined4 local_98;
  undefined4 local_94;
  undefined4 local_90;
  undefined4 local_8c;
  undefined4 local_88;
  undefined4 local_84;
  undefined4 local_80;
  undefined4 local_7c;
  undefined4 local_78;
  undefined4 local_74;
  undefined4 local_70;
  undefined4 local_6c;
  undefined4 local_68;
  undefined4 local_64;
  undefined4 local_60;
  undefined4 local_5c;
  undefined4 local_58;
  undefined4 local_54;
  undefined4 local_50;
  undefined4 local_4c;
  undefined4 local_48;
  undefined4 local_44;
  undefined4 local_40;
  undefined4 local_3c;
  undefined4 local_38;
  undefined4 local_34;
  undefined4 local_30;
  undefined4 local_2c;
  undefined4 *local_28;
  undefined1 *local_24;
  undefined1 *local_20;
  char *local_1c;
  undefined1 *local_18;
  undefined4 local_c;
  undefined4 local_8;
  
  local_18 = &stack0xfffffffc;
  iVar2 = 0x35;
  do {
    local_8 = 0;
    iVar2 = iVar2 + -1;
  } while (iVar2 != 0);
  local_1c = &LAB_0067fdc1;
  local_20 = (undefined1 *)*in_FS_OFFSET;
  *in_FS_OFFSET = &local_20;
  local_24 = (undefined1 *)0x67e452;
  (**(code **)(*param_1 + 0x30))(param_1," function IsLanGame(): Boolean",IsLanGame);
  local_24 = (undefined1 *)0x67e463;
  (**(code **)(*param_1 + 0x30))(param_1," function IsLanReady(): Boolean",IsLanReady);
  local_24 = (undefined1 *)0x67e474;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanDoReady()",LanDoReady);
  local_24 = (undefined1 *)0x67e485;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanDoReadyDone()",LanDoReadyDone);
  local_24 = (undefined1 *)0x67e496;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanDoReadyForce()",LanDoReadyForce);
  local_24 = (undefined1 *)0x67e4a7;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanDoStart",LanDoStart);
  local_24 = (undefined1 *)0x67e4b8;
  (**(code **)(*param_1 + 0x30))(param_1," function GetLanMode(): Integer",GetLanMode);
  local_24 = (undefined1 *)0x67e4c9;
  (**(code **)(*param_1 + 0x30))(param_1," function GetLanGameState(): Integer",GetLanGameState);
  local_24 = (undefined1 *)0x67e4da;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure SetLanGameState(val: Integer)",SetLanGameState);
  local_24 = (undefined1 *)0x67e4eb;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanKillClient(aip: Integer)",LanKillClient);
  local_24 = (undefined1 *)0x67e4fc;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRecordManagerGameMode: Integer",GetRecordManagerGameMode);
  local_24 = (undefined1 *)0x67e50d;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanSetMyNick(const anick: String)",LanSetMyNick)
  ;
  local_24 = (undefined1 *)0x67e51e;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetMyEmail(const aemail: String)",LanSetMyEmail);
  local_24 = (undefined1 *)0x67e52f;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetMyCDKey(const akey: String)",LanSetMyCDKey);
  local_24 = (undefined1 *)0x67e540;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetMyCountry(const acountry: String)",LanSetMyCountry);
  local_24 = (undefined1 *)0x67e551;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetMyPassword(const apassword: String)",LanSetMyPassword);
  local_24 = (undefined1 *)0x67e562;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetMyProfInfo(const ainfo: String)",LanSetMyProfInfo);
  local_24 = (undefined1 *)0x67e573;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanPublicServerLogin",LanPublicServerLogin);
  local_24 = (undefined1 *)0x67e584;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerRegister",LanPublicServerRegister);
  local_24 = (undefined1 *)0x67e595;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerEnter(const ahost: String; aport: Integer)",
             LanPublicServerEnter);
  local_24 = (undefined1 *)0x67e5a6;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanPublicServerLeave",LanPublicServerLeave);
  local_24 = (undefined1 *)0x67e5b7;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerCloseSession",LanPublicServerCloseSession);
  local_24 = (undefined1 *)0x67e5c8;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerWrongCloseSession",LanPublicServerWrongCloseSession);
  local_24 = (undefined1 *)0x67e5d9;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUserExist(const semail: String)",
             LanPublicServerUserExist);
  local_24 = (undefined1 *)0x67e5ea;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerForgotPassword(const semail: String)",
             LanPublicServerForgotPassword);
  local_24 = (undefined1 *)0x67e5fb;
  (**(code **)(*param_1 + 0x30))
            (param_1," function IsLanPublicServerMode: Boolean",IsLanPublicServerMode);
  local_24 = (undefined1 *)0x67e60c;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerClientsToParser(iparser: Integer)",
             LanPublicServerClientsToParser);
  local_24 = (undefined1 *)0x67e61d;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSessionsToParser(iparser: Integer)",
             LanPublicServerSessionsToParser);
  local_24 = (undefined1 *)0x67e62e;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSendMessage(idprivate: Integer; const smsg: String)",
             LanPublicServerSendMessage);
  local_24 = (undefined1 *)0x67e63f;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanPublicServerSendSessionMessage(idprivate: Integer; const smsg: String)",
             LanPublicServerSendSessionMessage);
  local_24 = (undefined1 *)0x67e650;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanPublicServerSendSessionParser(idprivate, idparser, parserhandle: Integer)"
             ,LanPublicServerSendSessionParser);
  local_24 = (undefined1 *)0x67e661;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateClientInfo(idclient: Integer)",
             LanPublicServerUpdateClientInfo);
  local_24 = (undefined1 *)0x67e672;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateMySessionInfo",
             LanPublicServerUpdateMySessionInfo);
  local_24 = (undefined1 *)0x67e683;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateTopUsers(acount: Integer)",
             LanPublicServerUpdateTopUsers);
  local_24 = (undefined1 *)0x67e694;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateInfo",LanPublicServerUpdateInfo);
  local_24 = (undefined1 *)0x67e6a5;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetRegIDFrom: Integer",LanPublicServerGetRegIDFrom);
  local_24 = (undefined1 *)0x67e6b6;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetRegIDTo: Integer",LanPublicServerGetRegIDTo);
  local_24 = (undefined1 *)0x67e6c7;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetRegMessage: String",LanPublicServerGetRegMessage);
  local_24 = (undefined1 *)0x67e6d8;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientTeamByIndex(aclientindex: Integer): Integer"
             ,LanPublicServerGetClientTeamByIndex);
  local_24 = (undefined1 *)0x67e6e9;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientTeamByClientID(aclientid: Integer): Integer"
             ,LanPublicServerGetClientTeamByClientID);
  local_24 = (undefined1 *)0x67e6fa;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientSpecByIndex(aclientindex: Integer): Boolean"
             ,LanPublicServerGetClientSpecByIndex);
  local_24 = (undefined1 *)0x67e70b;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientSpecByClientID(aclientid: Integer): Boolean"
             ,LanPublicServerGetClientSpecByClientID);
  local_24 = (undefined1 *)0x67e71c;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientInfoToParserByIndex(aclientindex: Integer; aphandle: Integer): Boolean"
             ,LanPublicServerGetClientInfoToParserByIndex);
  local_24 = (undefined1 *)0x67e72d;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean"
             ,LanPublicServerGetClientInfoToParserByClientID);
  local_24 = (undefined1 *)0x67e73e;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientNickByIndex(aclientindex: Integer): String",
             LanPublicServerGetClientNickByIndex);
  local_24 = (undefined1 *)0x67e74f;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientNickByClientID(aclientid: Integer): String",
             LanPublicServerGetClientNickByClientID);
  local_24 = (undefined1 *)0x67e760;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientCountryByIndex(aclientindex: Integer): String",
             LanPublicServerGetClientCountryByIndex);
  local_24 = (undefined1 *)0x67e771;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientCountryByClientID(aclientid: Integer): String",
             LanPublicServerGetClientCountryByClientID);
  local_24 = (undefined1 *)0x67e782;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientIDByIndex(aclientindex: Integer): Integer",
             LanPublicServerGetClientIDByIndex);
  local_24 = (undefined1 *)0x67e793;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientScoreByIndex(aclientindex: Integer): Integer",
             LanPublicServerGetClientScoreByIndex);
  local_24 = (undefined1 *)0x67e7a4;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientScoreByClientID(aclientid: Integer): Integer",
             LanPublicServerGetClientScoreByClientID);
  local_24 = (undefined1 *)0x67e7b5;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanPublicServerGetClientStatesByIndex(aclientindex: Integer; var online, session, master, played: boolean)"
             ,LanPublicServerGetClientStatesByIndex);
  local_24 = (undefined1 *)0x67e7c6;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanPublicServerGetClientStatesByClientID(aclientid: Integer; var online, session, master, played: boolean)"
             ,LanPublicServerGetClientStatesByClientID);
  local_24 = (undefined1 *)0x67e7d7;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientGamesPlayedByIndex(aclientindex: Integer): Integer",
             LanPublicServerGetClientGamesPlayedByIndex);
  local_24 = (undefined1 *)0x67e7e8;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientGamesPlayedByClientID(aclientid: Integer): Integer",
             LanPublicServerGetClientGamesPlayedByClientID);
  local_24 = (undefined1 *)0x67e7f9;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientGamesWinByIndex(aclientindex: Integer): Integer",
             LanPublicServerGetClientGamesWinByIndex);
  local_24 = (undefined1 *)0x67e80a;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientGamesWinByClientID(aclientid: Integer): Integer",
             LanPublicServerGetClientGamesWinByClientID);
  local_24 = (undefined1 *)0x67e81b;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientLastGamePlayedByIndex(aclientindex: Integer): String"
             ,LanPublicServerGetClientLastGamePlayedByIndex);
  local_24 = (undefined1 *)0x67e82c;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientLastGamePlayedByClientID(aclientid: Integer): String"
             ,LanPublicServerGetClientLastGamePlayedByClientID);
  local_24 = (undefined1 *)0x67e83d;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientInfoByIndex(aclientindex: Integer): String",
             LanPublicServerGetClientInfoByIndex);
  local_24 = (undefined1 *)0x67e84e;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientInfoByClientID(aclientid: Integer): String",
             LanPublicServerGetClientInfoByClientID);
  local_24 = (undefined1 *)0x67e85f;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientPingtimeByIndex(aclientindex: Integer): Integer",
             LanPublicServerGetClientPingtimeByIndex);
  local_24 = (undefined1 *)0x67e870;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientPingtimeByClientID(aclientid: Integer): Integer",
             LanPublicServerGetClientPingtimeByClientID);
  local_24 = (undefined1 *)0x67e881;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetSessionInfoToParserByIndex(asessionindex: Integer; aphandle: Integer): Boolean"
             ,LanPublicServerGetSessionInfoToParserByIndex);
  local_24 = (undefined1 *)0x67e892;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetSessionInfoToParserByClientID(aclientid: Integer; aphandle: Integer): Boolean"
             ,LanPublicServerGetSessionInfoToParserByClientID);
  local_24 = (undefined1 *)0x67e8a3;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientsCount: Integer",
             LanPublicServerGetClientsCount);
  local_24 = (undefined1 *)0x67e8b4;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetSessionsCount: Integer",
             LanPublicServerGetSessionsCount);
  local_24 = (undefined1 *)0x67e8c5;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientIndexByClientID(aclientid: Integer): Integer",
             LanPublicServerGetClientIndexByClientID);
  local_24 = (undefined1 *)0x67e8d6;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetClientIndexByClientNick(const anick: String): Integer",
             LanPublicServerGetClientIndexByClientNick);
  local_24 = (undefined1 *)0x67e8e7;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanPublicServerGetSessionIndexByClientID(aclientid: Integer): Integer",
             LanPublicServerGetSessionIndexByClientID);
  local_24 = (undefined1 *)0x67e8f8;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfScore: Integer",LanPublicServerProfScore);
  local_24 = (undefined1 *)0x67e909;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfCountry: String",LanPublicServerProfCountry);
  local_24 = (undefined1 *)0x67e91a;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfGamesPlayed: Integer",
             LanPublicServerProfGamesPlayed);
  local_24 = (undefined1 *)0x67e92b;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfGamesWin: Integer",LanPublicServerProfGamesWin);
  local_24 = (undefined1 *)0x67e93c;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfLastGameTime: String",
             LanPublicServerProfLastGameTime);
  local_24 = (undefined1 *)0x67e94d;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerProfInfo: String",LanPublicServerProfInfo);
  local_24 = (undefined1 *)0x67e95e;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanTerminateGame",LanTerminateGame);
  local_24 = (undefined1 *)0x67e96f;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanShutdown",LanShutdown);
  local_24 = (undefined1 *)0x67e980;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSrvSetMapFile(const amap: String)",LanSrvSetMapFile);
  local_24 = (undefined1 *)0x67e991;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSrvSetMoney(const amoney: Integer)",LanSrvSetMoney);
  local_24 = (undefined1 *)0x67e9a2;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSrvSetFogOfWarMode(const amode: Boolean)",LanSrvSetFogOfWarMode);
  local_24 = (undefined1 *)0x67e9b3;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSrvSetBattleFieldMode(const amode: Byte)",
             LanSrvSetBattleFieldMode);
  local_24 = (undefined1 *)0x67e9c4;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSrvSetClientScore(aclientid: Integer; ascore: Integer)",
             LanSrvSetClientScore);
  local_24 = (undefined1 *)0x67e9d5;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanClSetMyTeam(const ateam: Integer)",LanClSetMyTeam);
  local_24 = (undefined1 *)0x67e9e6;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanClSetMyScore(const ascore: Integer)",LanClSetMyScore);
  local_24 = (undefined1 *)0x67e9f7;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanRefreshServersList",LanRefreshServersList);
  local_24 = (undefined1 *)0x67ea08;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanGetServersListToParser(aparserhandle: Integer)",
             LanGetServersListToParser);
  local_24 = (undefined1 *)0x67ea19;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanCreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers: Integer)"
             ,LanCreateGame);
  local_24 = (undefined1 *)0x67ea2a;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanRecreateGame(const agamepsw: String; const agamename: String; const amap: String; const amaxplayers, asessionid: Integer)"
             ,LanRecreateGame);
  local_24 = (undefined1 *)0x67ea3b;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanJoinGame(const agamepsw: String; const ahost: String; bspec: Boolean)",
             LanJoinGame);
  local_24 = (undefined1 *)0x67ea4c;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure LanLockServer",LanLockServer);
  local_24 = (undefined1 *)0x67ea5d;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoHost: String",LanMyInfoHost);
  local_24 = (undefined1 *)0x67ea6e;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoIP: Integer",LanMyInfoIP);
  local_24 = (undefined1 *)0x67ea7f;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoID: Integer",LanMyInfoID);
  local_24 = (undefined1 *)0x67ea90;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoSpec: Boolean",LanMyInfoSpec);
  local_24 = (undefined1 *)0x67eaa1;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoName: String",LanMyInfoName);
  local_24 = (undefined1 *)0x67eab2;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoPlayer: String",LanMyInfoPlayer);
  local_24 = (undefined1 *)0x67eac3;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function LanGetServerInfoToParser(aip: Integer; aparserhandle: Integer): Boolean",
             LanGetServerInfoToParser);
  local_24 = (undefined1 *)0x67ead4;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanIpToString(aip: Integer): String",LanIpToString);
  local_24 = (undefined1 *)0x67eae5;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanIpToInt(const aip: String): Integer",LanIpToInt);
  local_24 = (undefined1 *)0x67eaf6;
  (**(code **)(*param_1 + 0x30))(param_1," function LanGetClientsCount: Integer",LanGetClientsCount)
  ;
  local_24 = (undefined1 *)0x67eb07;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientIDByIndex(aindex: Integer): Integer",
             LanGetClientIDByIndex);
  local_24 = (undefined1 *)0x67eb18;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientHostByIndex(aindex: Integer): String",
             LanGetClientHostByIndex);
  local_24 = (undefined1 *)0x67eb29;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientNameByIndex(aindex: Integer): String",
             LanGetClientNameByIndex);
  local_24 = (undefined1 *)0x67eb3a;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientSpecByIndex(aindex: Integer): Boolean",
             LanGetClientSpecByIndex);
  local_24 = (undefined1 *)0x67eb4b;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientIndexByID(aid: Integer): Integer",LanGetClientIndexByID)
  ;
  local_24 = (undefined1 *)0x67eb5c;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetClientPlayerNameByIndex(aindex: Integer): String",
             LanGetClientPlayerNameByIndex);
  local_24 = (undefined1 *)0x67eb6d;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetClientPlayerNameByIndex(aindex: Integer; const aname: String)"
             ,LanSetClientPlayerNameByIndex);
  local_24 = (undefined1 *)0x67eb7e;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSendParser(const aid: Integer; const aparserhandle: Integer)",
             LanSendParser);
  local_24 = (undefined1 *)0x67eb8f;
  (**(code **)(*param_1 + 0x30))(param_1," function LanSelectParser: Integer",LanSelectParser);
  local_24 = (undefined1 *)0x67eba0;
  (**(code **)(*param_1 + 0x30))(param_1," function LanGetParserID: Integer",LanGetParserID);
  local_24 = (undefined1 *)0x67ebb1;
  (**(code **)(*param_1 + 0x30))(param_1," function GetRecordEnabled: Boolean",GetRecordEnabled);
  local_24 = (undefined1 *)0x67ebc2;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetRecordEnabled(const val: Boolean)",SetRecordEnabled);
  local_24 = (undefined1 *)0x67ebd3;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRecordInitializeEnabled: Boolean",GetRecordInitializeEnabled);
  local_24 = (undefined1 *)0x67ebe4;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetRecordInitializeEnabled(const val: Boolean)",
             SetRecordInitializeEnabled);
  local_24 = (undefined1 *)0x67ebf5;
  (**(code **)(*param_1 + 0x30))
            (param_1," function GetRecordGroupEnabled: Boolean",GetRecordGroupEnabled);
  local_24 = (undefined1 *)0x67ec06;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure SetRecordGroupEnabled(const val: Boolean)",SetRecordGroupEnabled);
  local_24 = (undefined1 *)0x67ec17;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RecordSynchBegin()",RecordSynchBegin);
  local_24 = (undefined1 *)0x67ec28;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchBeginByHandle(handle: Integer)",RecordSynchBeginByHandle)
  ;
  local_24 = (undefined1 *)0x67ec39;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RecordSynchBeginGUI()",RecordSynchBeginGUI);
  local_24 = (undefined1 *)0x67ec4a;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RecordSynchBeginMAP()",RecordSynchBeginMAP);
  local_24 = (undefined1 *)0x67ec5b;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RecordSynchEnd()",RecordSynchEnd);
  local_24 = (undefined1 *)0x67ec6c;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchState(const name: String)",RecordSynchState);
  local_24 = (undefined1 *)0x67ec7d;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackIntByIndex(index: Integer)",
             RecordSynchStackIntByIndex);
  local_24 = (undefined1 *)0x67ec8e;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackIntByIndexTestChanges(index: Integer)",
             RecordSynchStackIntByIndexTestChanges);
  local_24 = (undefined1 *)0x67ec9f;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackFloatByIndex(index: Integer)",
             RecordSynchStackFloatByIndex);
  local_24 = (undefined1 *)0x67ecb0;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackFloatByIndexTestChanges(index: Integer)",
             RecordSynchStackFloatByIndexTestChanges);
  local_24 = (undefined1 *)0x67ecc1;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackStringByIndex(index: Integer)",
             RecordSynchStackStringByIndex);
  local_24 = (undefined1 *)0x67ecd2;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackStringByIndexTestChanges(index: Integer)",
             RecordSynchStackStringByIndexTestChanges);
  local_24 = (undefined1 *)0x67ece3;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackIntByName(const name: String)",
             RecordSynchStackIntByName);
  local_24 = (undefined1 *)0x67ecf4;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackIntByNameTestChanges(const name: String)",
             RecordSynchStackIntByNameTestChanges);
  local_24 = (undefined1 *)0x67ed05;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackFloatByName(const name: String)",
             RecordSynchStackFloatByName);
  local_24 = (undefined1 *)0x67ed16;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackFloatByNameTestChanges(const name: String)",
             RecordSynchStackFloatByNameTestChanges);
  local_24 = (undefined1 *)0x67ed27;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackStringByName(const name: String)",
             RecordSynchStackStringByName);
  local_24 = (undefined1 *)0x67ed38;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStackStringByNameTestChanges(const name: String)",
             RecordSynchStackStringByNameTestChanges);
  local_24 = (undefined1 *)0x67ed49;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchIntRegister(const index: Integer)",RecordSynchIntRegister
            );
  local_24 = (undefined1 *)0x67ed5a;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchFloatRegister(const index: Integer)",
             RecordSynchFloatRegister);
  local_24 = (undefined1 *)0x67ed6b;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure RecordSynchStringRegister(const index: Integer)",
             RecordSynchStringRegister);
  local_24 = (undefined1 *)0x67ed7c;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetSendDataThreadCount: Integer",LanGetSendDataThreadCount);
  local_24 = (undefined1 *)0x67ed8d;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetSendDataThreadDeltaPriority(const deltapriority: Integer)",
             LanSetSendDataThreadDeltaPriority);
  local_24 = (undefined1 *)0x67ed9e;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetSendDataThreadEnabled: Boolean",LanGetSendDataThreadEnabled);
  local_24 = (undefined1 *)0x67edaf;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetSendDataThreadEnabled(const threadsenabled: Boolean)",
             LanSetSendDataThreadEnabled);
  local_24 = (undefined1 *)0x67edc0;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomBegin(const state: String): Boolean",RecordCustomBegin);
  local_24 = (undefined1 *)0x67edd1;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RecordCustomBeginTagObject(const taghnd: Integer; const state: String): Boolean"
             ,RecordCustomBeginTagObject);
  local_24 = (undefined1 *)0x67ede2;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RecordCustomBeginStateMachine(const smhnd: Integer; const state: String): Boolean"
             ,RecordCustomBeginStateMachine);
  local_24 = (undefined1 *)0x67edf3;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomBeginGUI(const state: String): Boolean",
             RecordCustomBeginGUI);
  local_24 = (undefined1 *)0x67ee04;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomBeginMap(const state: String): Boolean",
             RecordCustomBeginMap);
  local_24 = (undefined1 *)0x67ee15;
  (**(code **)(*param_1 + 0x30))(param_1,"procedure RecordCustomEnd",RecordCustomEnd);
  local_24 = (undefined1 *)0x67ee26;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteBeginBitFields: Boolean",
             RecordCustomWriteBeginBitFields);
  local_24 = (undefined1 *)0x67ee37;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteBit(const value: Boolean): Boolean",
             RecordCustomWriteBit);
  local_24 = (undefined1 *)0x67ee48;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteEndBitFields: Boolean",
             RecordCustomWriteEndBitFields);
  local_24 = (undefined1 *)0x67ee59;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteString(const value: String): Boolean",
             RecordCustomWriteString);
  local_24 = (undefined1 *)0x67ee6a;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteShortString(const value: String): Boolean",
             RecordCustomWriteShortString);
  local_24 = (undefined1 *)0x67ee7b;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteInteger(const value: Integer): Boolean",
             RecordCustomWriteInteger);
  local_24 = (undefined1 *)0x67ee8c;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteInt24(const value: Integer): Boolean",
             RecordCustomWriteInt24);
  local_24 = (undefined1 *)0x67ee9d;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteSmallInt(const value: SmallInt): Boolean",
             RecordCustomWriteSmallInt);
  local_24 = (undefined1 *)0x67eeae;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteWord(const value: Word): Boolean",
             RecordCustomWriteWord);
  local_24 = (undefined1 *)0x67eebf;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteByte(const value: Byte): Boolean",
             RecordCustomWriteByte);
  local_24 = (undefined1 *)0x67eed0;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteBoolean(const value: Boolean): Boolean",
             RecordCustomWriteBoolean);
  local_24 = (undefined1 *)0x67eee1;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomWriteFloat(const value: Float): Boolean",
             RecordCustomWriteFloat);
  local_24 = (undefined1 *)0x67eef2;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RecordCustomWritePackedFloat(const value, minfloat, maxfloat: Float): Boolean"
             ,RecordCustomWritePackedFloat);
  local_24 = (undefined1 *)0x67ef03;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RecordCustomWriteBuffer(var buff: Pointer; const buffsize: Integer): Boolean"
             ,RecordCustomWriteBuffer);
  local_24 = (undefined1 *)0x67ef14;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomBeginReadBitFields: Boolean",
             RecordCustomBeginReadBitFields);
  local_24 = (undefined1 *)0x67ef25;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadBit: Boolean",RecordCustomReadBit);
  local_24 = (undefined1 *)0x67ef36;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomEndReadBitFields: Boolean",RecordCustomEndReadBitFields)
  ;
  local_24 = (undefined1 *)0x67ef47;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadString: String",RecordCustomReadString);
  local_24 = (undefined1 *)0x67ef58;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadShortString: String",RecordCustomReadShortString);
  local_24 = (undefined1 *)0x67ef69;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadInteger: Integer",RecordCustomReadInteger);
  local_24 = (undefined1 *)0x67ef7a;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadInt24: Integer",RecordCustomReadInt24);
  local_24 = (undefined1 *)0x67ef8b;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadSmallInt: Smallint",RecordCustomReadSmallInt);
  local_24 = (undefined1 *)0x67ef9c;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadWord: Word",RecordCustomReadWord);
  local_24 = (undefined1 *)0x67efad;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadByte: Byte",RecordCustomReadByte);
  local_24 = (undefined1 *)0x67efbe;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadBoolean: Boolean",RecordCustomReadBoolean);
  local_24 = (undefined1 *)0x67efcf;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadFloat: Float",RecordCustomReadFloat);
  local_24 = (undefined1 *)0x67efe0;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomReadPackedFloat(const minfloat, maxfloat: Float): Float"
             ,RecordCustomReadPackedFloat);
  local_24 = (undefined1 *)0x67eff1;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function RecordCustomReadBuffer(var buff: Pointer; const buffsize: Integer): Boolean"
             ,RecordCustomReadBuffer);
  local_24 = (undefined1 *)0x67f002;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomGetReadPackageSize: Integer",
             RecordCustomGetReadPackageSize);
  local_24 = (undefined1 *)0x67f013;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordCustomGetWritePackageSize: Integer",
             RecordCustomGetWritePackageSize);
  local_24 = (undefined1 *)0x67f024;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetNoDelayOption(opt: boolean)",LanSetNoDelayOption);
  local_24 = (undefined1 *)0x67f035;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetNoDelayOption: boolean",LanGetNoDelayOption);
  local_24 = (undefined1 *)0x67f046;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetCustErrHandler(val: boolean)",LanSetCustErrHandler);
  local_24 = (undefined1 *)0x67f057;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetCustErrHandler: boolean",LanGetCustErrHandler);
  local_24 = (undefined1 *)0x67f068;
  (**(code **)(*param_1 + 0x30))(param_1," function LanGetCustErrEvent: integer",LanGetCustErrEvent)
  ;
  local_24 = (undefined1 *)0x67f079;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetCustErrCode(val: integer)",LanSetCustErrCode);
  local_24 = (undefined1 *)0x67f08a;
  (**(code **)(*param_1 + 0x30))(param_1," function LanGetCustErrCode: integer",LanGetCustErrCode);
  local_24 = (undefined1 *)0x67f09b;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetOptimizedPackage(val: integer)",LanSetOptimizedPackage);
  local_24 = (undefined1 *)0x67f0ac;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetOptimizedPackage: integer",LanGetOptimizedPackage);
  local_24 = (undefined1 *)0x67f0bd;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetOptimizedPackageDef(val: integer)",LanSetOptimizedPackageDef);
  local_24 = (undefined1 *)0x67f0ce;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanGetOptimizedPackageDef: integer",LanGetOptimizedPackageDef);
  local_24 = (undefined1 *)0x67f0df;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetOptimizedMinMaxFloat(min, max: float)",
             LanSetOptimizedMinMaxFloat);
  local_24 = (undefined1 *)0x67f0f0;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanGetOptimizedMinMaxFloat(var min, max: float)",
             LanGetOptimizedMinMaxFloat);
  local_24 = (undefined1 *)0x67f101;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanSetOptimizedMinMaxFloatDef(min, max: float)",
             LanSetOptimizedMinMaxFloatDef);
  local_24 = (undefined1 *)0x67f112;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanGetOptimizedMinMaxFloatDef(var min, max: float)",
             LanGetOptimizedMinMaxFloatDef);
  local_24 = (undefined1 *)0x67f123;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordPackagesCount: Integer",RecordPackagesCount);
  local_24 = (undefined1 *)0x67f134;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordPackagesCursor: Integer",RecordPackagesCursor);
  local_24 = (undefined1 *)0x67f145;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordPackagesSize(cursor: Integer): Integer",RecordPackagesSize);
  local_24 = (undefined1 *)0x67f156;
  (**(code **)(*param_1 + 0x30))
            (param_1," function RecordPackagesTotalSize: Integer",RecordPackagesTotalSize);
  local_24 = (undefined1 *)0x67f167;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             " function HTTPGetData(const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer): string"
             ,HTTPGetData);
  local_24 = (undefined1 *)0x67f178;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure HTTPGetPars(parser: Integer; const url: string; const conntimeout, recvtimeout, sendtimeout, maxfilesize: integer)"
             ,HTTPGetPars);
  local_24 = (undefined1 *)0x67f189;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSelectFriends(limit, offset: integer)",
             LanPublicServerSelectFriends);
  local_24 = (undefined1 *)0x67f19a;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateFriends(friend, status: integer)",
             LanPublicServerUpdateFriends);
  local_24 = (undefined1 *)0x67f1ab;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteFriends(friend: integer)",
             LanPublicServerDeleteFriends);
  local_24 = (undefined1 *)0x67f1bc;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSelectChats(friend, limit, offset, stat: integer)",
             LanPublicServerSelectChats);
  local_24 = (undefined1 *)0x67f1cd;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerInsertChats(recid, stat: integer; mess: string)",
             LanPublicServerInsertChats);
  local_24 = (undefined1 *)0x67f1de;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateChats(id, stat: integer)",
             LanPublicServerUpdateChats);
  local_24 = (undefined1 *)0x67f1ef;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteChats(id: integer)",LanPublicServerDeleteChats)
  ;
  local_24 = (undefined1 *)0x67f200;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSelectClans(id, limit, offset, order: integer)",
             LanPublicServerSelectClans);
  local_24 = (undefined1 *)0x67f211;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerInsertClans(clname: string; status: integer)",
             LanPublicServerInsertClans);
  local_24 = (undefined1 *)0x67f222;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateClans(id, status: integer; clname: string)",
             LanPublicServerUpdateClans);
  local_24 = (undefined1 *)0x67f233;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteClans(id: integer)",LanPublicServerDeleteClans)
  ;
  local_24 = (undefined1 *)0x67f244;
  (**(code **)(*param_1 + 0x30))
            (param_1,
             "procedure LanPublicServerSelectMembers(userid, clanid, limit, offset: integer)",
             LanPublicServerSelectMembers);
  local_24 = (undefined1 *)0x67f255;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerInsertMembers(clanid, userid: integer)",
             LanPublicServerInsertMembers);
  local_24 = (undefined1 *)0x67f266;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteMembers(clanid, userid: integer)",
             LanPublicServerDeleteMembers);
  local_24 = (undefined1 *)0x67f277;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSelectAdmins()",LanPublicServerSelectAdmins);
  local_24 = (undefined1 *)0x67f288;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateAdmins(userid, status: integer)",
             LanPublicServerUpdateAdmins);
  local_24 = (undefined1 *)0x67f299;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteAdmins(userid: integer)",
             LanPublicServerDeleteAdmins);
  local_24 = (undefined1 *)0x67f2aa;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerBanningAdmins(userid, ban: integer)",
             LanPublicServerBanningAdmins);
  local_24 = (undefined1 *)0x67f2bb;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSelectStats()",LanPublicServerSelectStats);
  local_24 = (undefined1 *)0x67f2cc;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerUpdateStats()",LanPublicServerUpdateStats);
  local_24 = (undefined1 *)0x67f2dd;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerDeleteStats()",LanPublicServerDeleteStats);
  local_24 = (undefined1 *)0x67f2ee;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerGetSessions()",LanPublicServerGetSessions);
  local_24 = (undefined1 *)0x67f2ff;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerReconnection(masterid: integer)",
             LanPublicServerReconnection);
  local_24 = (undefined1 *)0x67f310;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerReconnectionBySID(sid: integer)",
             LanPublicServerReconnectionBySID);
  local_24 = (undefined1 *)0x67f321;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerIsReconnection(): boolean",
             LanPublicServerIsReconnection);
  local_24 = (undefined1 *)0x67f332;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerPingLock()",LanPublicServerPingLock);
  local_24 = (undefined1 *)0x67f343;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerPingUnlock()",LanPublicServerPingUnlock);
  local_24 = (undefined1 *)0x67f354;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientSocketHost: string",
             LanPublicServerGetClientSocketHost);
  local_24 = (undefined1 *)0x67f365;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSetClientSocketHost(const val: string)",
             LanPublicServerSetClientSocketHost);
  local_24 = (undefined1 *)0x67f376;
  (**(code **)(*param_1 + 0x30))
            (param_1," function LanPublicServerGetClientSocketPort: integer",
             LanPublicServerGetClientSocketPort);
  local_24 = (undefined1 *)0x67f387;
  (**(code **)(*param_1 + 0x30))
            (param_1,"procedure LanPublicServerSetClientSocketPort(val: integer)",
             LanPublicServerSetClientSocketPort);
  local_24 = (undefined1 *)0x67f398;
  (**(code **)(*param_1 + 0x30))(param_1," function LanMyInfoSessionID: integer",LanMyInfoSessionID)
  ;
  local_24 = &DAT_009048f0;
  local_28 = (undefined4 *)0x67f3a2;
  uVar1 = FUN_0051f560();
  local_28 = (undefined4 *)0x67f3b0;
  (**(code **)(*param_1 + 0x48))(param_1,"gLanEvent",uVar1);
  local_28 = &DAT_009048f4;
  local_2c = 0x67f3ba;
  uVar1 = FUN_0051f560();
  local_2c = 0x67f3c8;
  (**(code **)(*param_1 + 0x48))(param_1,"gLanUID",uVar1);
  local_2c = 0x67f3d2;
  FUN_0040c758(0,&local_c);
  local_2c = 0x67f3e2;
  _System_LStrConcat(&local_8,"leNone = ",local_c);
  local_2c = 0x67f3ec;
  (**(code **)(*param_1 + 0x34))(param_1,local_8);
  local_2c = 0x67f3f9;
  FUN_0040c758(1,&stack0xffffffec);
  local_2c = 0x67f409;
  _System_LStrConcat(&stack0xfffffff0,"leReady = ",unaff_ESI);
  local_2c = 0x67f413;
  (**(code **)(*param_1 + 0x34))(param_1,unaff_EBX);
  local_2c = 0x67f420;
  FUN_0040c758(2,&local_1c);
  local_2c = 0x67f430;
  _System_LStrConcat(&local_18,"leTerminated = ",local_1c);
  local_2c = 0x67f43a;
  (**(code **)(*param_1 + 0x34))(param_1,local_18);
  local_2c = 0x67f447;
  FUN_0040c758(3,&local_24);
  local_2c = 0x67f457;
  _System_LStrConcat(&local_20,"leDisconnect = ",local_24);
  local_2c = 0x67f461;
  (**(code **)(*param_1 + 0x34))(param_1,local_20);
  local_2c = 0x67f46e;
  FUN_0040c758(4,&local_2c);
  uVar1 = local_2c;
  local_2c = 0x67f47e;
  _System_LStrConcat(&local_28,"leConnect = ",uVar1);
  local_2c = 0x67f488;
  (**(code **)(*param_1 + 0x34))(param_1,local_28);
  local_2c = 0x67f495;
  FUN_0040c758(5,&local_34);
  local_2c = 0x67f4a5;
  _System_LStrConcat(&local_30,"leError = ",local_34);
  local_2c = 0x67f4af;
  (**(code **)(*param_1 + 0x34))(param_1,local_30);
  local_2c = 0x67f4bc;
  FUN_0040c758(6,&local_3c);
  local_2c = 0x67f4cc;
  _System_LStrConcat(&local_38,"leParser = ",local_3c);
  local_2c = 0x67f4d6;
  (**(code **)(*param_1 + 0x34))(param_1,local_38);
  local_2c = 0x67f4e3;
  FUN_0040c758(7,&local_44);
  local_2c = 0x67f4f3;
  _System_LStrConcat(&local_40,"leClientInfo = ",local_44);
  local_2c = 0x67f4fd;
  (**(code **)(*param_1 + 0x34))(param_1,local_40);
  local_2c = 0x67f50a;
  FUN_0040c758(8,&local_4c);
  local_2c = 0x67f51a;
  _System_LStrConcat(&local_48,"leServerInfo = ",local_4c);
  local_2c = 0x67f524;
  (**(code **)(*param_1 + 0x34))(param_1,local_48);
  local_2c = 0x67f531;
  FUN_0040c758(9,&local_54);
  local_2c = 0x67f541;
  _System_LStrConcat(&local_50,"leLocalSrvList = ",local_54);
  local_2c = 0x67f54b;
  (**(code **)(*param_1 + 0x34))(param_1,local_50);
  local_2c = 0x67f558;
  FUN_0040c758(10,&local_5c);
  local_2c = 0x67f568;
  _System_LStrConcat(&local_58,"leShutdown = ",local_5c);
  local_2c = 0x67f572;
  (**(code **)(*param_1 + 0x34))(param_1,local_58);
  local_2c = 0x67f57f;
  FUN_0040c758(0xb,&local_64);
  local_2c = 0x67f58f;
  _System_LStrConcat(&local_60,"leShellGetAuth = ",local_64);
  local_2c = 0x67f599;
  (**(code **)(*param_1 + 0x34))(param_1,local_60);
  local_2c = 0x67f5a6;
  FUN_0040c758(0xc,&local_6c);
  local_2c = 0x67f5b6;
  _System_LStrConcat(&local_68,"leShellValidEmail = ",local_6c);
  local_2c = 0x67f5c0;
  (**(code **)(*param_1 + 0x34))(param_1,local_68);
  local_2c = 0x67f5cd;
  FUN_0040c758(0xd,&local_74);
  local_2c = 0x67f5dd;
  _System_LStrConcat(&local_70,"leShellInvalidEmail = ",local_74);
  local_2c = 0x67f5e7;
  (**(code **)(*param_1 + 0x34))(param_1,local_70);
  local_2c = 0x67f5f4;
  FUN_0040c758(0xe,&local_7c);
  local_2c = 0x67f604;
  _System_LStrConcat(&local_78,"leShellLogged = ",local_7c);
  local_2c = 0x67f60e;
  (**(code **)(*param_1 + 0x34))(param_1,local_78);
  local_2c = 0x67f61b;
  FUN_0040c758(0xf,&local_84);
  local_2c = 0x67f62b;
  _System_LStrConcat(&local_80,"leShellCoreVersionFailed = ",local_84);
  local_2c = 0x67f635;
  (**(code **)(*param_1 + 0x34))(param_1,local_80);
  local_2c = 0x67f645;
  FUN_0040c758(0x10,&local_8c);
  local_2c = 0x67f65b;
  _System_LStrConcat(&local_88,"leShellDataVersionFailed = ",local_8c);
  local_2c = 0x67f668;
  (**(code **)(*param_1 + 0x34))(param_1,local_88);
  local_2c = 0x67f678;
  FUN_0040c758(0x11,&local_94);
  local_2c = 0x67f68e;
  _System_LStrConcat(&local_90,"leShellAuthClientFailed = ",local_94);
  local_2c = 0x67f69b;
  (**(code **)(*param_1 + 0x34))(param_1,local_90);
  local_2c = 0x67f6ab;
  FUN_0040c758(0x12,&local_9c);
  local_2c = 0x67f6c1;
  _System_LStrConcat(&local_98,"leShellAuthBannedFailed = ",local_9c);
  local_2c = 0x67f6ce;
  (**(code **)(*param_1 + 0x34))(param_1,local_98);
  local_2c = 0x67f6de;
  FUN_0040c758(0x13,&local_a4);
  local_2c = 0x67f6f4;
  _System_LStrConcat(&local_a0,"leShellAuthCDKeyFailed = ",local_a4);
  local_2c = 0x67f701;
  (**(code **)(*param_1 + 0x34))(param_1,local_a0);
  local_2c = 0x67f711;
  FUN_0040c758(0x14,&local_ac);
  local_2c = 0x67f727;
  _System_LStrConcat(&local_a8,"leShellRegClientFailed = ",local_ac);
  local_2c = 0x67f734;
  (**(code **)(*param_1 + 0x34))(param_1,local_a8);
  local_2c = 0x67f744;
  FUN_0040c758(0x15,&local_b4);
  local_2c = 0x67f75a;
  _System_LStrConcat(&local_b0,"leShellRegCDKeyFailed = ",local_b4);
  local_2c = 0x67f767;
  (**(code **)(*param_1 + 0x34))(param_1,local_b0);
  local_2c = 0x67f777;
  FUN_0040c758(0x16,&local_bc);
  local_2c = 0x67f78d;
  _System_LStrConcat(&local_b8,"leShellRegDataFailed = ",local_bc);
  local_2c = 0x67f79a;
  (**(code **)(*param_1 + 0x34))(param_1,local_b8);
  local_2c = 0x67f7aa;
  FUN_0040c758(0x17,&local_c4);
  local_2c = 0x67f7c0;
  _System_LStrConcat(&local_c0,"leShellMessage = ",local_c4);
  local_2c = 0x67f7cd;
  (**(code **)(*param_1 + 0x34))(param_1,local_c0);
  local_2c = 0x67f7dd;
  FUN_0040c758(0x18,&local_cc);
  local_2c = 0x67f7f3;
  _System_LStrConcat(&local_c8,"leShellSessionMessage = ",local_cc);
  local_2c = 0x67f800;
  (**(code **)(*param_1 + 0x34))(param_1,local_c8);
  local_2c = 0x67f810;
  FUN_0040c758(0x19,&local_d4);
  local_2c = 0x67f826;
  _System_LStrConcat(&local_d0,"leShellSessionCreate = ",local_d4);
  local_2c = 0x67f833;
  (**(code **)(*param_1 + 0x34))(param_1,local_d0);
  local_2c = 0x67f843;
  FUN_0040c758(0x1a,&local_dc);
  local_2c = 0x67f859;
  _System_LStrConcat(&local_d8,"leShellSessionJoin = ",local_dc);
  local_2c = 0x67f866;
  (**(code **)(*param_1 + 0x34))(param_1,local_d8);
  local_2c = 0x67f876;
  FUN_0040c758(0x1d,&local_e4);
  local_2c = 0x67f88c;
  _System_LStrConcat(&local_e0,"leShellSessionLeave = ",local_e4);
  local_2c = 0x67f899;
  (**(code **)(*param_1 + 0x34))(param_1,local_e0);
  local_2c = 0x67f8a9;
  FUN_0040c758(0x1b,&local_ec);
  local_2c = 0x67f8bf;
  _System_LStrConcat(&local_e8,"leShellSessionLock = ",local_ec);
  local_2c = 0x67f8cc;
  (**(code **)(*param_1 + 0x34))(param_1,local_e8);
  local_2c = 0x67f8dc;
  FUN_0040c758(0x1c,&local_f4);
  local_2c = 0x67f8f2;
  _System_LStrConcat(&local_f0,"leShellSessionClose = ",local_f4);
  local_2c = 0x67f8ff;
  (**(code **)(*param_1 + 0x34))(param_1,local_f0);
  local_2c = 0x67f90f;
  FUN_0040c758(0x1f,&local_fc);
  local_2c = 0x67f925;
  _System_LStrConcat(&local_f8,"leShellSessionKick = ",local_fc);
  local_2c = 0x67f932;
  (**(code **)(*param_1 + 0x34))(param_1,local_f8);
  local_2c = 0x67f942;
  FUN_0040c758(0x1e,&local_104);
  local_2c = 0x67f958;
  _System_LStrConcat(&local_100,"leShellSessionInfo = ",local_104);
  local_2c = 0x67f965;
  (**(code **)(*param_1 + 0x34))(param_1,local_100);
  local_2c = 0x67f975;
  FUN_0040c758(0x20,&local_10c);
  local_2c = 0x67f98b;
  _System_LStrConcat(&local_108,"leShellClientInfo = ",local_10c);
  local_2c = 0x67f998;
  (**(code **)(*param_1 + 0x34))(param_1,local_108);
  local_2c = 0x67f9a8;
  FUN_0040c758(0x21,&local_114);
  local_2c = 0x67f9be;
  _System_LStrConcat(&local_110,"leShellClientConnected = ",local_114);
  local_2c = 0x67f9cb;
  (**(code **)(*param_1 + 0x34))(param_1,local_110);
  local_2c = 0x67f9db;
  FUN_0040c758(0x22,&local_11c);
  local_2c = 0x67f9f1;
  _System_LStrConcat(&local_118,"leShellClientDisconnected = ",local_11c);
  local_2c = 0x67f9fe;
  (**(code **)(*param_1 + 0x34))(param_1,local_118);
  local_2c = 0x67fa0e;
  FUN_0040c758(0x23,&local_124);
  local_2c = 0x67fa24;
  _System_LStrConcat(&local_120,"leShellClientUpdateInfo = ",local_124);
  local_2c = 0x67fa31;
  (**(code **)(*param_1 + 0x34))(param_1,local_120);
  local_2c = 0x67fa41;
  FUN_0040c758(0x24,&local_12c);
  local_2c = 0x67fa57;
  _System_LStrConcat(&local_128,"leShellUpdateTopList = ",local_12c);
  local_2c = 0x67fa64;
  (**(code **)(*param_1 + 0x34))(param_1,local_128);
  local_2c = 0x67fa74;
  FUN_0040c758(0x25,&local_134);
  local_2c = 0x67fa8a;
  _System_LStrConcat(&local_130,"leSessionParser = ",local_134);
  local_2c = 0x67fa97;
  (**(code **)(*param_1 + 0x34))(param_1,local_130);
  local_2c = 0x67faa7;
  FUN_0040c758(0x26,&local_13c);
  local_2c = 0x67fabd;
  _System_LStrConcat(&local_138,"leShellServerInfo = ",local_13c);
  local_2c = 0x67faca;
  (**(code **)(*param_1 + 0x34))(param_1,local_138);
  local_2c = 0x67fada;
  FUN_0040c758(0x27,&local_144);
  local_2c = 0x67faf0;
  _System_LStrConcat(&local_140,"leInvalidSynch = ",local_144);
  local_2c = 0x67fafd;
  (**(code **)(*param_1 + 0x34))(param_1,local_140);
  local_2c = 0x67fb0d;
  FUN_0040c758(0x28,&local_14c);
  local_2c = 0x67fb23;
  _System_LStrConcat(&local_148,"leGenerate = ",local_14c);
  local_2c = 0x67fb30;
  (**(code **)(*param_1 + 0x34))(param_1,local_148);
  local_2c = 0x67fb40;
  FUN_0040c758(0x29,&local_154);
  local_2c = 0x67fb56;
  _System_LStrConcat(&local_150,"leLoaded = ",local_154);
  local_2c = 0x67fb63;
  (**(code **)(*param_1 + 0x34))(param_1,local_150);
  local_2c = 0x67fb73;
  FUN_0040c758(0x2a,&local_15c);
  local_2c = 0x67fb89;
  _System_LStrConcat(&local_158,"leSessionRecreate = ",local_15c);
  local_2c = 0x67fb96;
  (**(code **)(*param_1 + 0x34))(param_1,local_158);
  local_2c = 0x67fba6;
  FUN_0040c758(0x2b,&local_164);
  local_2c = 0x67fbbc;
  _System_LStrConcat(&local_160,"leSessionRejoin = ",local_164);
  local_2c = 0x67fbc9;
  (**(code **)(*param_1 + 0x34))(param_1,local_160);
  local_2c = 0x67fbd9;
  FUN_0040c758(0x2c,&local_16c);
  local_2c = 0x67fbef;
  _System_LStrConcat(&local_168,"lePingInfo ",local_16c);
  local_2c = 0x67fbfc;
  (**(code **)(*param_1 + 0x34))(param_1,local_168);
  local_2c = 0x67fc0c;
  FUN_0040c758(0x2d,&local_174);
  local_2c = 0x67fc22;
  _System_LStrConcat(&local_170,"leSelectFriends ",local_174);
  local_2c = 0x67fc2f;
  (**(code **)(*param_1 + 0x34))(param_1,local_170);
  local_2c = 0x67fc3f;
  FUN_0040c758(0x2e,&local_17c);
  local_2c = 0x67fc55;
  _System_LStrConcat(&local_178,"leSelectChats ",local_17c);
  local_2c = 0x67fc62;
  (**(code **)(*param_1 + 0x34))(param_1,local_178);
  local_2c = 0x67fc72;
  FUN_0040c758(0x2f,&local_184);
  local_2c = 0x67fc88;
  _System_LStrConcat(&local_180,"leSelectClans ",local_184);
  local_2c = 0x67fc95;
  (**(code **)(*param_1 + 0x34))(param_1,local_180);
  local_2c = 0x67fca5;
  FUN_0040c758(0x30,&local_18c);
  local_2c = 0x67fcbb;
  _System_LStrConcat(&local_188,"leSelectMembers ",local_18c);
  local_2c = 0x67fcc8;
  (**(code **)(*param_1 + 0x34))(param_1,local_188);
  local_2c = 0x67fcd8;
  FUN_0040c758(0x31,&local_194);
  local_2c = 0x67fcee;
  _System_LStrConcat(&local_190,"leSelectAdmins ",local_194);
  local_2c = 0x67fcfb;
  (**(code **)(*param_1 + 0x34))(param_1,local_190);
  local_2c = 0x67fd0b;
  FUN_0040c758(0x32,&local_19c);
  local_2c = 0x67fd21;
  _System_LStrConcat(&local_198,"leSelectStats ",local_19c);
  local_2c = 0x67fd2e;
  (**(code **)(*param_1 + 0x34))(param_1,local_198);
  local_2c = 0x67fd3e;
  FUN_0040c758(0x33,&local_1a4);
  local_2c = 0x67fd54;
  _System_LStrConcat(&local_1a0,"leGetSessions ",local_1a4);
  local_2c = 0x67fd61;
  (**(code **)(*param_1 + 0x34))(param_1,local_1a0);
  local_2c = 0x67fd71;
  FUN_0040c758(0x34,&local_1ac);
  local_2c = 0x67fd87;
  _System_LStrConcat(&local_1a8,"leChecksumFailed ",local_1ac);
  local_2c = 0x67fd94;
  (**(code **)(*param_1 + 0x34))(param_1,local_1a8);
  *in_FS_OFFSET = local_28;
  local_20 = &LAB_0067fdc8;
  local_24 = (undefined1 *)0x67fdb3;
  _System_LStrArrayClr(&local_1ac,100);
  local_24 = (undefined1 *)0x67fdc0;
  _System_LStrArrayClr(&local_1c,6);
  return;
}



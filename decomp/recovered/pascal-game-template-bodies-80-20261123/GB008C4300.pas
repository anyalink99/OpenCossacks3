//8C4300 152 frmAIXEditor.sub_008C4300 TX.sub_008C4300
unit GB008C4300;
interface
type
TMsgDlgType = (mtWarning, mtError, mtInformation, mtConfirmation, mtCustom);
TMsgDlgBtn = (mbYes, mbNo, mbOK, mbCancel, mbAbort, mbRetry, mbIgnore, mbAll, mbNoToAll, mbYesToAll, mbHelp);
TMsgDlgButtons = set of TMsgDlgBtn;
T3CC = class(TObject)
  procedure v00; virtual;   procedure v04; virtual;   procedure v08; virtual;   procedure v0C; virtual;
  procedure v10; virtual;   procedure v14; virtual;   procedure v18; virtual;   procedure v1C; virtual;
  procedure v20; virtual;   procedure v24; virtual;   procedure v28; virtual;   procedure v2C; virtual;
  procedure v30; virtual;   procedure v34; virtual;   procedure v38; virtual;   procedure v3C; virtual;
  procedure v40; virtual;   procedure v44; virtual;   procedure v48; virtual;   procedure v4C; virtual;
  procedure v50; virtual;   procedure v54; virtual;   procedure v58; virtual;   procedure v5C; virtual;
  procedure v60; virtual;   procedure v64; virtual;   procedure v68; virtual;   procedure v6C; virtual;
  procedure v70; virtual;   procedure v74; virtual;   procedure v78; virtual;   procedure v7C; virtual;
  procedure v80; virtual;   procedure v84; virtual;   procedure v88; virtual;   procedure v8C; virtual;
  procedure v90; virtual;   procedure v94; virtual;   procedure v98; virtual;   procedure v9C; virtual;
  procedure vA0; virtual;   procedure vA4; virtual;   procedure vA8; virtual;   procedure vAC; virtual;
  procedure vB0; virtual;   procedure vB4; virtual;   procedure vB8; virtual;   procedure vBC; virtual;
  procedure vC0; virtual;   procedure vC4; virtual;   procedure vC8; virtual;   procedure vCC; virtual;
  procedure vD0; virtual;   procedure vD4; virtual;   procedure vD8; virtual;
end;
T530 = class(TObject)
  procedure v00; virtual;   procedure v04; virtual;   procedure v08; virtual;   procedure v0C; virtual;
  procedure v10; virtual;   procedure v14; virtual;   procedure v18; virtual;   procedure v1C; virtual;
  procedure v20; virtual;   procedure v24; virtual;   procedure v28; virtual;   procedure v2C; virtual;
  procedure v30; virtual;   procedure v34; virtual;   procedure v38; virtual;   procedure v3C; virtual;
  procedure v40; virtual;   procedure v44; virtual;   procedure v48; virtual;   procedure v4C; virtual;
end;
T504 = class(TObject)
  function dep_00863B54: Integer;
  procedure dep_008628BC;
end;
T510 = class(TObject)
  function dep_0056A8F8: T504;
end;
TX = class(TObject)
  Pad0: array[0..$3CC-$4-1] of Byte;
  F3CC: T3CC;
  Pad1: array[0..$504-$3D0-1] of Byte;
  F504: Pointer;
  Pad2: array[0..$510-$508-1] of Byte;
  F510: T510;
  F514: AnsiString;
  Pad3: array[0..$530-$518-1] of Byte;
  F530: T530;
  procedure dep_008C4924;
  procedure dep_008C4460;
  procedure sub_008C4300;
end;
function dep_00440A98(const Msg: AnsiString; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer;
implementation
procedure T3CC.v00; begin end; procedure T3CC.v04; begin end; procedure T3CC.v08; begin end;
procedure T3CC.v0C; begin end; procedure T3CC.v10; begin end; procedure T3CC.v14; begin end;
procedure T3CC.v18; begin end; procedure T3CC.v1C; begin end; procedure T3CC.v20; begin end;
procedure T3CC.v24; begin end; procedure T3CC.v28; begin end; procedure T3CC.v2C; begin end;
procedure T3CC.v30; begin end; procedure T3CC.v34; begin end; procedure T3CC.v38; begin end;
procedure T3CC.v3C; begin end; procedure T3CC.v40; begin end; procedure T3CC.v44; begin end;
procedure T3CC.v48; begin end; procedure T3CC.v4C; begin end; procedure T3CC.v50; begin end;
procedure T3CC.v54; begin end; procedure T3CC.v58; begin end; procedure T3CC.v5C; begin end;
procedure T3CC.v60; begin end; procedure T3CC.v64; begin end; procedure T3CC.v68; begin end;
procedure T3CC.v6C; begin end; procedure T3CC.v70; begin end; procedure T3CC.v74; begin end;
procedure T3CC.v78; begin end; procedure T3CC.v7C; begin end; procedure T3CC.v80; begin end;
procedure T3CC.v84; begin end; procedure T3CC.v88; begin end; procedure T3CC.v8C; begin end;
procedure T3CC.v90; begin end; procedure T3CC.v94; begin end; procedure T3CC.v98; begin end;
procedure T3CC.v9C; begin end; procedure T3CC.vA0; begin end; procedure T3CC.vA4; begin end;
procedure T3CC.vA8; begin end; procedure T3CC.vAC; begin end; procedure T3CC.vB0; begin end;
procedure T3CC.vB4; begin end; procedure T3CC.vB8; begin end; procedure T3CC.vBC; begin end;
procedure T3CC.vC0; begin end; procedure T3CC.vC4; begin end; procedure T3CC.vC8; begin end;
procedure T3CC.vCC; begin end; procedure T3CC.vD0; begin end; procedure T3CC.vD4; begin end;
procedure T3CC.vD8; begin  end;
procedure T530.v00; begin end; procedure T530.v04; begin end; procedure T530.v08; begin end;
procedure T530.v0C; begin end; procedure T530.v10; begin end; procedure T530.v14; begin end;
procedure T530.v18; begin end; procedure T530.v1C; begin end; procedure T530.v20; begin end;
procedure T530.v24; begin end; procedure T530.v28; begin end; procedure T530.v2C; begin end;
procedure T530.v30; begin end; procedure T530.v34; begin end; procedure T530.v38; begin end;
procedure T530.v3C; begin end; procedure T530.v40; begin end; procedure T530.v44; begin end;
procedure T530.v48; begin end; procedure T530.v4C; begin  end;
function T504.dep_00863B54: Integer; begin Result := 0; end;
procedure T504.dep_008628BC; begin end;
function T510.dep_0056A8F8: T504; begin Result := nil; end;
procedure TX.dep_008C4924; begin end;
procedure TX.dep_008C4460; begin end;
function dep_00440A98(const Msg: AnsiString; DlgType: TMsgDlgType; Buttons: TMsgDlgButtons; HelpCtx: Longint): Integer; begin Result := 0; end;
procedure TX.sub_008C4300;
begin
  if F504 = nil then Exit;
  if T504(F504).dep_00863B54 > 0 then
    if dep_00440A98('Remove all states?', mtConfirmation, [mbYes, mbNo], 0) = 7 then Exit;
  F3CC.vD8;
  F530.v4C;
  F514 := 'noname.aix';
  if F510 = nil then
    T504(F504).dep_008628BC
  else
    F504 := F510.dep_0056A8F8;
  dep_008C4924;
  dep_008C4460;
end;
end.

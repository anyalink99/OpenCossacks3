unit GB0087FA80;
//keep ["TC007C3160"]
interface
type
TVec3 = record X, Y, Z: Single; end;
TVec4 = record X, Y, Z, W: Single; end;
TStrArr = array[0..255] of AnsiString;
PStrArr = ^TStrArr;
TW = class(TObject)
  procedure dep_008971C4(const N: AnsiString; const V: AnsiString);
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
  procedure dep_008970B0(const N: AnsiString; V: Integer);
  procedure dep_0089713C(const N: AnsiString; V: Single);
  procedure dep_00897600(const N: AnsiString; const V: TVec3; C: Integer);
  procedure dep_008972DC(N: AnsiString; V: TVec4; C: Integer);
end;
TC007C3160 = class(TObject)
  Pad0: array[0..$A0-4-1] of Byte;
  FA0: Boolean;
  Pad1: array[0..$174-$A1-1] of Byte;
  F174: Integer;
  function dep_007C7D48: AnsiString;
  function dep_007C7E58: AnsiString;
end;
TM = class(TObject)
  Pad0: array[0..$48-4-1] of Byte;
  F48: AnsiString;
end;
TV = class(TObject)
  function dep_00890C98: TVec3;
end;
TCol = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: TVec4;
end;
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: Integer;
  F10: TM;
  F14: TV;
  F18: TObject;
  F1C: TV;
  F20: Single;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: TCol;
  F34: TCol;
  F38: TCol;
  F3C: Boolean;
  F3D: Boolean;
  F3E: Boolean;
  F3F: Boolean;
  Pad0: array[0..$48-$40-1] of Byte;
  F48: Byte;
  F49: Byte;
  Pad1: array[0..1] of Byte;
  F4C: AnsiString;
  function sub_0087FA80(W: TW): Boolean;
end;
var dep_008FC658: PStrArr;
implementation
procedure TW.dep_008971C4(const N: AnsiString; const V: AnsiString); begin end;
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
procedure TW.dep_008970B0(const N: AnsiString; V: Integer); begin end;
procedure TW.dep_0089713C(const N: AnsiString; V: Single); begin end;
procedure TW.dep_00897600(const N: AnsiString; const V: TVec3; C: Integer); begin end;
procedure TW.dep_008972DC(N: AnsiString; V: TVec4; C: Integer); begin end;
function TC007C3160.dep_007C7D48: AnsiString; begin end;
function TC007C3160.dep_007C7E58: AnsiString; begin end;
function TV.dep_00890C98: TVec3; begin end;
function TX.sub_0087FA80(W: TW): Boolean;
begin
  if W <> nil then begin
    W.dep_008971C4('ClassName', ClassName);
    W.dep_008971C4('Name', F8);
    W.dep_008971C4('LibSourceName', F8);
    if F10 <> nil then W.dep_008971C4('LibManagerName', F10.F48);
    if (F18 <> nil) and (F18 is TC007C3160) then begin
      W.dep_00896E90('TargetObjChild', not TC007C3160(F18).FA0);
      W.dep_008970B0('TargetObjUID', TC007C3160(F18).F174);
      W.dep_008971C4('TargetObjCustom', TC007C3160(F18).dep_007C7D48);
      W.dep_008971C4('TargetObjPlayer', TC007C3160(F18).dep_007C7E58);
    end else begin
      W.dep_00896E90('TargetObjChild', False);
      W.dep_008970B0('TargetObjUID', 0);
      W.dep_008971C4('TargetObjCustom', '');
      W.dep_008971C4('TargetObjPlayer', '');
    end;
    W.dep_00897600('Target', F14.dep_00890C98, 3);
    W.dep_00897600('Offset', F1C.dep_00890C98, 3);
    W.dep_0089713C('GlowSize', F20);
    W.dep_0089713C('CoreSize', F24);
    W.dep_0089713C('Vibrate', F28);
    W.dep_0089713C('Wildness', F2C);
    W.dep_008972DC('InnerColor', F30.F18, 4);
    W.dep_008972DC('OuterColor', F34.F18, 4);
    W.dep_008972DC('CoreColor', F38.F18, 4);
    W.dep_00896E90('Core', F3C);
    W.dep_00896E90('Glow', F3D);
    W.dep_00896E90('ZWrite', F3E);
    W.dep_00896E90('ZTest', F3F);
    W.dep_008971C4('OnCalcPointState', F4C);
    W.dep_008971C4('CoreBlendingMode', dep_008FC658^[F48]);
    W.dep_008971C4('GlowBlendingMode', dep_008FC658^[F49]);
    Result := True;
  end else
    Result := False;
end;
end.

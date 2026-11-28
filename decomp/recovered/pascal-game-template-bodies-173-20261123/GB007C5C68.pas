unit GB007C5C68;
interface
uses Classes, GC007C5C68;
type
TItem = class(TObject)
  Pad: array[4..$B] of Byte;
  FC: Boolean;
  PadD: array[$D..$F] of Byte;
  F10: string;
  F14: Integer;
  F18: TStrings;
end;
TC8 = class(TObject)
  Pad: array[4..$57] of Byte;
  F58: Pointer;
  function dep_00846754(P: Pointer): Boolean;
end;
TX = class(TObject)
  Pad4: array[4..$43] of Byte;
  F44: Pointer;
  Pad48: array[$48..$9F] of Byte;
  FA0: Boolean;
  PadA1: array[$A1..$C7] of Byte;
  FC8: TC8;
  PadCC: array[$CC..$D7] of Byte;
  FD8: TFD8;
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  procedure V1C; virtual; abstract;
  procedure V20; virtual; abstract;
  procedure V24; virtual; abstract;
  procedure V28; virtual; abstract;
  procedure V2C; virtual; abstract;
  procedure V30; virtual; abstract;
  procedure V34; virtual; abstract;
  procedure V38; virtual; abstract;
  procedure V3C; virtual; abstract;
  procedure V40; virtual; abstract;
  procedure V44; virtual; abstract;
  procedure V48; virtual; abstract;
  procedure V4C; virtual; abstract;
  procedure V50; virtual; abstract;
  procedure V54; virtual; abstract;
  procedure V58; virtual; abstract;
  procedure V5C; virtual; abstract;
  procedure V60; virtual; abstract;
  procedure V64; virtual; abstract;
  procedure V68; virtual; abstract;
  procedure V6C; virtual; abstract;
  procedure V70; virtual; abstract;
  procedure V74; virtual; abstract;
  procedure V78; virtual; abstract;
  procedure V7C; virtual; abstract;
  procedure V80; virtual; abstract;
  procedure V84; virtual; abstract;
  procedure V88; virtual; abstract;
  procedure V8C; virtual; abstract;
  procedure V90; virtual; abstract;
  procedure V94; virtual; abstract;
  procedure V98; virtual; abstract;
  procedure V9C; virtual; abstract;
  procedure VA0; virtual; abstract;
  procedure VA4(P: Pointer); virtual; abstract;
  procedure sub_007C5C68(P: TItem);
end;
implementation
function TC8.dep_00846754(P: Pointer): Boolean; begin Result := False; end;
procedure TX.sub_007C5C68(P: TItem);
var S: string;
begin
  if P = nil then Exit;
  if not FC8.dep_00846754(FC8.F58) then Exit;
  if not FA0 then Exit;
  if FD8 <> nil then begin
    dep_008FA508.dep_00710220.dep_0080C7D0(FD8);
    FD8 := nil;
  end;
  if P.FC and (P.F18.Count > 0) then
    S := P.F18[Random(P.F18.Count)]
  else
    S := P.F10;
  FD8 := dep_008FA508.dep_00710220.dep_0080C728(dep_008FA508.dep_00710238, S);
  FD8.FC := Self;
  VA4(F44);
end;
end.

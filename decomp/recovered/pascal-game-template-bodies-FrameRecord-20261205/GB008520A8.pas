unit GB008520A8;
interface
type
{ 32-byte record copied whole into the view's F138; F8 is refreshed from the clock below, F18 holds 1.0. }
TG32 = record F0, F4: Integer; F8, F10, F18: Double; end;
PG32 = ^TG32;
TO4C = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
end;
TO0 = class(TObject)
  Pad0: array[0..$4C-5] of Byte;
  F4C: TO4C;
end;
TW4 = class;
TRA = record F0: TO0; Pad0: array[0..$64-5] of Byte; F64: TW4; end;
TW4 = class(TObject)
  procedure dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject);
end;
TC8 = class(TObject)
  Pad0: array[0..$50-5] of Byte;
  F50: Integer;
  function dep_0082F060: Single;
  function dep_0082F86C: Integer;
  function dep_0082F114: Single;
end;
TB = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
end;
T144 = class(TObject)
  Pad0: array[0..$104-5] of Byte;
  F104: Boolean;
  function dep_00777CD0: Single;
end;
TD = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Integer;
  Pad1: array[0..$144-$C8-1] of Byte;
  F144: T144;
end;
T18 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_00739BF8: TB;
  function dep_00739BD8: TD;
end;
TFC = class(TObject)
  Pad0: array[0..$B9-5] of Byte;
  FB9: Boolean;
  Pad1: array[0..$C0-$BA-1] of Byte;
  FC0: Boolean;
end;
T10 = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: Boolean;
  Pad1: array[0..$D0-$45-1] of Byte;
  FD0, FD4, FD8, FDC, FE0: Integer;
  FE4, FE8: Single;
  FEC: Integer;
  Pad2: array[0..$138-$F0-1] of Byte;
  F138: TG32;
  Pad3: array[0..$174-$158-1] of Byte;
  F174: Single;
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TFC;
  F10: T10;
  F14: Integer;
  F18: T18;
  procedure sub_008520A8(U: Integer; const A: TRA);
end;
var
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1). }
  FrameRecord: TG32 = (F0: 0; F4: 0; F8: 0; F10: 0; F18: 1);
implementation
procedure TW4.dep_0088F1B8(P0: TObject; const P1: TRA; P2: TObject); begin end;
function TC8.dep_0082F060: Single; begin Result := 0; end;
function TC8.dep_0082F86C: Integer; begin Result := 0; end;
function TC8.dep_0082F114: Single; begin Result := 0; end;
function T144.dep_00777CD0: Single; begin Result := 0; end;
function T18.dep_00739BF8: TB; begin Result := nil; end;
function T18.dep_00739BD8: TD; begin Result := nil; end;
procedure TX.sub_008520A8(U: Integer; const A: TRA);
begin
  if F10.F44 then Exit;
  if F18 <> nil then FrameRecord.F8 := F18.dep_00739BF8.FC8.dep_0082F060;
  F10.F138 := FrameRecord;
  if (F18 <> nil) and F18.dep_00739BD8.F144.F104 then
    F10.F174 := F18.dep_00739BD8.F144.dep_00777CD0
  else
    F10.F174 := A.F0.F4C.FA4;
  if (F18 <> nil) and (FC <> nil) and FC.FB9 then begin
    F10.FE0 := F18.dep_00739BF8.FC8.dep_0082F86C;
    F10.FD8 := F18.dep_00739BF8.FC8.F50;
    F10.FD0 := F18.F8;
    F10.FD4 := F18.FC;
    F10.FE4 := F18.dep_00739BF8.FC8.dep_0082F060;
    F10.FE8 := F18.dep_00739BF8.FC8.dep_0082F114;
  end else
    F10.FE0 := 0;
  if (F18 <> nil) and (FC <> nil) and FC.FC0 then
    F10.FEC := F18.dep_00739BD8.FC4
  else
    F10.FEC := 0;
  A.F64.dep_0088F1B8(F10, A, Self);
end;
end.

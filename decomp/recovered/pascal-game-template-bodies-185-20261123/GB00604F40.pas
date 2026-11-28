unit GB00604F40;
//keep ["TC00604548","TC004C6550","TC008749C8"]
interface
type
TC008749C8 = class(TObject)
  procedure dep_00877E8C(B: Boolean);
end;
T38 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
  procedure V22; virtual;
  procedure V23; virtual;
  procedure V24; virtual;
  procedure V25; virtual;
  procedure V26; virtual;
  function V27(C: TClass): TObject; virtual;
  procedure V28; virtual;
  procedure V29; virtual;
  procedure V30; virtual;
  procedure V31; virtual;
  procedure V32(A: TObject; B: Integer); virtual;
end;
T5C = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: T38;
end;
TC004C6550 = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: T5C;
end;
TB4 = class(TObject)
  F4: TObject;
end;
TA4 = class(TObject)
  F4: TB4;
end;
TC00604548 = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TA4;
end;
TOSWMovementPath = class(TObject)
  F4: TObject;
  F8: Integer;
  FC: TC008749C8;
  F10: Boolean;
  F11: Boolean;
  procedure dep_00604EF8;
  procedure SetShowPath(Value: Boolean);
end;
implementation
procedure TC008749C8.dep_00877E8C(B: Boolean); begin end;
procedure T38.V0; begin end;
procedure T38.V1; begin end;
procedure T38.V2; begin end;
procedure T38.V3; begin end;
procedure T38.V4; begin end;
procedure T38.V5; begin end;
procedure T38.V6; begin end;
procedure T38.V7; begin end;
procedure T38.V8; begin end;
procedure T38.V9; begin end;
procedure T38.V10; begin end;
procedure T38.V11; begin end;
procedure T38.V12; begin end;
procedure T38.V13; begin end;
procedure T38.V14; begin end;
procedure T38.V15; begin end;
procedure T38.V16; begin end;
procedure T38.V17; begin end;
procedure T38.V18; begin end;
procedure T38.V19; begin end;
procedure T38.V20; begin end;
procedure T38.V21; begin end;
procedure T38.V22; begin end;
procedure T38.V23; begin end;
procedure T38.V24; begin end;
procedure T38.V25; begin end;
procedure T38.V26; begin end;
function T38.V27(C: TClass): TObject; begin Result := nil; end;
procedure T38.V28; begin end;
procedure T38.V29; begin end;
procedure T38.V30; begin end;
procedure T38.V31; begin end;
procedure T38.V32(A: TObject; B: Integer); begin end;
procedure TOSWMovementPath.dep_00604EF8; begin end;
procedure TOSWMovementPath.SetShowPath(Value: Boolean);
var M: TC004C6550; X: TC008749C8;
begin
  if Value = F10 then Exit;
  F10 := Value;
  M := (F4 as TC00604548).F18.F4.F4 as TC004C6550;
  if F10 then begin
    X := M.F5C.F38.V27(TC008749C8) as TC008749C8;
    FC := X;
    FC.dep_00877E8C(F11);
    dep_00604EF8;
  end else begin
    M.F5C.F38.V32(TObject(FC), 0);
    TObject(FC).Free;
    FC := nil;
  end;
end;
end.

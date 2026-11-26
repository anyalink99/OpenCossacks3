unit GB004ED0D8;
//SYM TX.sub_004ED0D8
interface
type
TS = set of 0..7;
TF = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  procedure dep_004C06C0;
end;
TV = class(TObject)
  procedure V0; virtual; abstract;
  procedure V1; virtual; abstract;
  procedure V2; virtual; abstract;
  procedure V3; virtual; abstract;
  procedure V4; virtual; abstract;
  procedure V5; virtual; abstract;
  procedure V6; virtual; abstract;
  procedure V7; virtual; abstract;
  procedure V8; virtual; abstract;
  procedure V9; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V11; virtual; abstract;
  class function V12: Integer; virtual; abstract;
end;
TFn = function: Integer;
TT = record Pad: array[0..11] of Pointer; F30: TFn; end;
PT = ^TT;
PPT = ^PT;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TF;
  Pad1: array[0..5] of Byte;
  F22: TS;
  Pad2: Byte;
  F24: TV;
  procedure W0; virtual; abstract;
  procedure W1; virtual; abstract;
  procedure W2; virtual; abstract;
  procedure W3; virtual; abstract;
  procedure W4; virtual; abstract;
  procedure W5; virtual; abstract;
  procedure W6; virtual; abstract;
  procedure W7(V: Integer); virtual; abstract;
  function sub_004ED0D8: Integer;
end;
var
  dep_008FCBB4: ^Boolean;
procedure dep_004AFB0C(A, B: Integer); stdcall;
implementation
procedure TF.dep_004C06C0; begin end;
procedure dep_004AFB0C(A, B: Integer); stdcall; begin end;
function TX.sub_004ED0D8: Integer;
var V: Integer;
begin
  if F18.F8 = 0 then begin
    F18.dep_004C06C0;
    if F18.F8 = 0 then begin
      Result := 0;
      Exit;
    end;
  end;
  V := F24.V12;
  if (V <> $8513) or dep_008FCBB4^ then
  begin
    dep_004AFB0C(V, F18.F8);
    W7(V);
  end;
  Result := F18.F8;
  F22 := [];
end;
end.

unit GB007D0CE0;
{$G+}
interface
uses GC007D0CE0;
type
TSet = set of 0..7;
TF44 = class(TObject)
  function dep_00890D28: TV3;
  function dep_00890C98: TV3;
  procedure dep_00890C7C(const V: TV3);
end;
TF198 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
end;
TFA4 = class(TObject)
  Pad0: array[0..243] of Byte;
  FF8: Single;
end;
TQ = class(TObject)
  Pad0: array[0..251] of Byte;
  F100: Integer;
end;
TF8 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TF44;
  Pad1: array[0..11] of Byte;
  F54: TSet;
  Pad2: array[0..78] of Byte;
  FA4: TFA4;
  Pad3: array[0..239] of Byte;
  F198: TF198;
  F19C: Boolean;
  function dep_007CC45C: TV3;
  function dep_007C770C: Integer;
  function dep_007C76EC: Integer;
  function dep_007C772C: Integer;
  function dep_007C76A8: TQ;
end;
TF104 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Single;
  F1C: Single;
  F20: Single;
end;
TS = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TF8;
  Pad1: array[0..19] of Byte;
  F20: TV3;
  F2C: Integer;
  Pad2: array[0..191] of Byte;
  FF0: Single;
  FF4: Single;
  Pad3: array[0..5] of Byte;
  FFE: Boolean;
  FFF: Boolean;
  Pad4: array[0..3] of Byte;
  F104: TF104;
  F108: Boolean;
  Pad5: array[0..2] of Byte;
  F10C: Single;
  procedure dep_007D0AD4(A: Single; B: Double);
  procedure sub_007D0CE0(var P1: Double);
end;

function dep_00872CE4: Integer;
function dep_00872DBC(P0: Integer): Single;
function dep_004A2504(const A, B: TV3): TV3;
function dep_004A3214(const V: TV3): Single;
procedure dep_004A328C(var V: TV3);
function dep_0050FD4C(const A, B: TV3): Boolean;
function dep_004A2A60(const A, B: TV3): TV3;
function dep_004A27A4(const A, B: TV3; S: Single): TV3;
implementation
function TF44.dep_00890D28: TV3; begin end;
function TF44.dep_00890C98: TV3; begin end;
procedure TF44.dep_00890C7C(const V: TV3); begin end;
function TF8.dep_007CC45C: TV3; begin end;
function TF8.dep_007C770C: Integer; begin Result := 0; end;
function TF8.dep_007C76EC: Integer; begin Result := 0; end;
function TF8.dep_007C772C: Integer; begin Result := 0; end;
function TF8.dep_007C76A8: TQ; begin Result := nil; end;
procedure TS.dep_007D0AD4(A: Single; B: Double); begin end;
function dep_00872CE4: Integer; begin Result := 0; end;
function dep_00872DBC(P0: Integer): Single; begin Result := 0; end;
function dep_004A2504(const A, B: TV3): TV3; begin end;
function dep_004A3214(const V: TV3): Single; begin Result := 0; end;
procedure dep_004A328C(var V: TV3); begin end;
function dep_0050FD4C(const A, B: TV3): Boolean; begin Result := False; end;
function dep_004A2A60(const A, B: TV3): TV3; begin end;
function dep_004A27A4(const A, B: TV3; S: Single): TV3; begin end;
procedure TS.sub_007D0CE0(var P1: Double);
var
  V0, S4, S8: Single;
  D10: Double;
  A18, A1C, A20, A24, A28, A2C, A30, A34, A38, A3C, A40, A44, A48: Single;
  R4C, R58, R64: TV3;
begin
  V0 := FF0;
  A34 := F104.F1C;
  A38 := F104.F20;
  S8 := dep_00872DBC(dep_00872CE4) * 1000.0 / F2C * P1;
  A40 := F10C;
  A1C := (A40 * A40 - FF0 * FF0) / (2.0 * A34);
  A24 := A40 * A40 / (2.0 * A38);
  if A1C + A24 < FF4 then
  begin
    A18 := (A40 - FF0) / A34;
    A20 := A40 / A38;
    A2C := FF4 - A1C - A24;
    A28 := A2C / A40;
    A30 := A18 + A28 + A20;
  end
  else
  begin
    A40 := Sqrt((FF4 * 2.0 * A34 * A38 + A38 * FF0 * FF0) / (A34 + A38));
    A18 := (A40 - FF0) / A34;
    A20 := A40 / A38;
    A24 := A40 * A40 / (2.0 * A38);
    A28 := 0;
    A30 := A18 + A28 + A20;
  end;
  if A24 >= FF4 then
  begin
    FF0 := FF0 - A38 * S8;
    if FF0 < 0 then
    begin
      S8 := V0 / A38;
      FF0 := 0;
      FFE := False;
    end;
    S4 := V0 * S8 - 0.5 * A38 * S8 * S8;
  end
  else if FF0 < F10C then
  begin
    FF0 := A34 * S8 + FF0;
    if FF0 > F10C then
    begin
      S8 := (F10C - V0) / A34;
      FF0 := F10C;
    end;
    S4 := V0 * S8 + 0.5 * A34 * S8 * S8;
  end
  else if FF0 > F10C then
  begin
    FF0 := FF0 - A34 * S8;
    if FF0 < F10C then
    begin
      S8 := (V0 - F10C) / A34;
      FF0 := F10C;
    end;
    S4 := V0 * S8 - 0.5 * A34 * S8 * S8;
  end
  else
  begin
    FF0 := F10C;
    S4 := FF0 * S8;
  end;
  D10 := S8 / (dep_00872DBC(dep_00872CE4) * 1000.0 / F2C);
  P1 := P1 - D10;
  R64 := dep_004A2504(F20, F8.F44.dep_00890D28);
  R64.Y := 0;
  A3C := dep_004A3214(R64);
  R4C := R64;
  R58 := F8.dep_007CC45C;
  R58.Y := 0;
  dep_004A328C(R58);
  if dep_0050FD4C(R4C, dep_008F4A98) then R4C := R58;
  if A3C > F104.F10 then
  begin
    if dep_004A2A60(R4C, R58).Y > 0 then
      dep_007D0AD4(1.0, (F104.F10 / A3C + 1.0) * D10)
    else
      dep_007D0AD4(-1.0, (F104.F10 / A3C + 1.0) * D10);
  end;
  if A3C <= S4 then
    F8.F44.dep_00890C7C(F20)
  else if F8.F19C and (4 in F8.F54) and (F8.F198.F10 + dep_008F5CC4 > A3C) then
  begin
    F8.F44.dep_00890C7C(dep_004A27A4(F8.F44.dep_00890C98, R64, S4 / A3C));
  end
  else if FFF or (A3C < F104.F10) then
  begin
    F8.F44.dep_00890C7C(dep_004A27A4(F8.F44.dep_00890C98, R64, S4 / A3C));
  end
  else
  begin
    F8.F44.dep_00890C7C(dep_004A27A4(F8.F44.dep_00890C98, F8.dep_007CC45C, S4));
  end;
  if F104 <> nil then
  begin
    A44 := F8.dep_007C770C - F8.dep_007C76EC;
    A44 := F8.dep_007C76A8.F100 * (A44 * 2.0) / 1000.0;
    if A44 <= A30 then F108 := True;
    if F108 then
    begin
      A48 := F8.dep_007C770C - F8.dep_007C772C;
      if (F8.dep_007C770C - F8.dep_007C76EC) div 2 >= A48 then
        A48 := F8.dep_007C770C + A48 - F8.dep_007C76EC;
      A48 := F8.dep_007C76A8.F100 * A48 / 1000.0;
      A44 := F8.dep_007C770C - F8.dep_007C76EC;
      A44 := F8.dep_007C76A8.F100 * (1.6 * A44) / 1000.0;
      if (A48 <= A30) and (A44 >= A30) then
      begin
        F8.FA4.FF8 := A48 / A30;
        F108 := False;
      end
      else
      begin
        A48 := FF0 / F104.FC;
        if A48 < F104.F14 then
          A48 := F104.F14
        else if A48 > F104.F18 then
          A48 := F104.F18;
        F8.FA4.FF8 := A48;
      end;
    end;
  end;
end;

end.

unit GB007D2788;
{$G+}
interface
uses GC007D2788;
type
TA4 = class(TObject)
  Pad0: array[0..$F0-$4-1] of Byte;
  FF0: Integer;
  Pad1: array[0..$F8-$F4-1] of Byte;
  FF8: Single;
end;
T44 = class(TObject)
  function dep_00890D28: TVec3;
end;
T8 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
  Pad1: array[0..$A4-$48-1] of Byte;
  FA4: TA4;
  function dep_007CC45C: TVec3;
end;
T78 = class(TObject)
  Pad0: array[0..$44-$4-1] of Byte;
  F44: T44;
end;
{$A1}
TX = class(TObject)
  F4: Integer;
  F8: T8;
  Pad0: array[0..$48-$C-1] of Byte;
  F48: Boolean;
  Pad1: array[0..$4C-$49-1] of Byte;
  F4C: Pointer;
  F50: TObject;
  Pad2: array[0..$78-$54-1] of Byte;
  F78: T78;
  F7C: Byte;
  Pad3: array[0..$80-$7D-1] of Byte;
  F80: TVec3;
  F8C: TVec3;
  Pad4: array[0..$108-$98-1] of Byte;
  F108: Boolean;
  Pad5: array[0..$118-$109-1] of Byte;
  F118: Integer;
  Pad6: array[0..$124-$11C-1] of Byte;
  F124: Single;
  F128: Integer;
  procedure dep_007D1E34(V: Integer; P: Integer);
  procedure dep_007D1F6C(O: TObject);
  procedure dep_007D1AA0(V: Integer);
  procedure sub_007D2788(Value: Byte);
end;
{$A8}
function dep_004A2520(const A, B: TVec3): TVec3;
function dep_0050FD4C(const A, B: TVec3): Boolean;
function dep_004A3528(const A, B: TVec3): Single;
function dep_004A6E64(X, Lo, Hi: Single): Single;
function dep_004A67B8(X: Single): Single;
function dep_004A6520(X: Single): Single;
implementation
function T44.dep_00890D28: TVec3; begin end;
function T8.dep_007CC45C: TVec3; begin end;
procedure TX.dep_007D1E34(V: Integer; P: Integer); begin end;
procedure TX.dep_007D1F6C(O: TObject); begin end;
procedure TX.dep_007D1AA0(V: Integer); begin end;
function dep_004A2520(const A, B: TVec3): TVec3; begin end;
function dep_0050FD4C(const A, B: TVec3): Boolean; begin end;
function dep_004A3528(const A, B: TVec3): Single; begin end;
function dep_004A6E64(X, Lo, Hi: Single): Single; begin end;
function dep_004A67B8(X: Single): Single; begin end;
function dep_004A6520(X: Single): Single; begin end;
procedure TX.sub_007D2788(Value: Byte);
var A, B: TVec3; S: T78;
begin
  if F7C <> Value then
  begin
    F7C := Value;
    F108 := True;
    F8.FA4.FF8 := 1;
    if F128 < 1 then F128 := 1;
    if F7C = 0 then
    begin
      F128 := 1;
      if (F50 <> nil) and not F48 then
      begin
        if F118 = 0 then dep_007D1E34(F8.FA4.FF0, 0);
        dep_007D1F6C(F50);
      end;
    end
    else
    begin
      dep_007D1AA0(0);
      if F4C <> nil then dep_007D1F6C(TObject(F4C));
      A := F8.dep_007CC45C;
      case F7C of
        1:
          begin
            S := F78;
            if S <> nil then
            begin
              A := dep_004A2520(S.F44.dep_00890D28, F8.F44.dep_00890D28);
              A.Y := 0;
            end;
          end;
        2:
          begin
            A := dep_004A2520(F8C, F8.F44.dep_00890D28);
            A.Y := 0;
          end;
        3:
          begin
            A := F80;
            A.Y := 0;
          end;
      end;
      B := F8.dep_007CC45C;
      if dep_0050FD4C(A, dep_008F4A98) then A := B;
      F124 := dep_004A6520(dep_004A67B8(dep_004A6E64(dep_004A3528(A, B), -1, 1)));
      if F4C <> nil then
      begin
        F108 := False;
        F8.FA4.FF8 := 1;
      end;
    end;
  end;
end;
end.

unit GB007D2458;
{$G+}
interface
uses GC007D2458;
type
TW2 = class(TObject)
  function dep_00890D28: TVec;
end;
TW1 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW2;
  function dep_007CC45C: TVec;
end;
TW3 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW2;
end;
TV007D2458 = class(TObject)
  F4: Integer;
  F8: TW1;
  Pad0: array[0..51] of Byte;
  F40: Single;
  Pad1: array[0..51] of Byte;
  F78: TW3;
  F7C: Byte;
  Pad2: array[0..2] of Byte;
  F80: TVec;
  F8C: TVec;
  function sub_007D2458: Boolean;
end;
function dep_004A2520(const A, B: TVec): TVec;
function dep_0050FD4C(const A, B: TVec): Boolean;
function dep_004A3528(const A, B: TVec): Single;
implementation
function TW2.dep_00890D28: TVec; begin Result.X := 0; end;
function TW1.dep_007CC45C: TVec; begin Result.X := 0; end;
function dep_004A2520(const A, B: TVec): TVec; begin Result.X := 0; end;
function dep_0050FD4C(const A, B: TVec): Boolean; begin Result := False; end;
function dep_004A3528(const A, B: TVec): Single; begin Result := 0; end;
function TV007D2458.sub_007D2458: Boolean;
var D: Single; P, Q: TVec; O: TW3;
begin
  P := F8.dep_007CC45C;
  case F7C of
    1: begin
         O := F78;
         if O <> nil then begin
           P := dep_004A2520(O.F44.dep_00890D28, F8.F44.dep_00890D28);
           P.Y := 0;
         end;
       end;
    2: begin
         P := dep_004A2520(F8C, F8.F44.dep_00890D28);
         P.Y := 0;
       end;
    3: begin
         P := F80;
         P.Y := 0;
       end;
  end;
  Q := F8.dep_007CC45C;
  if dep_0050FD4C(P, dep_008F4A98) then P := Q;
  D := dep_004A3528(P, Q);
  if D < F40 then Result := False else Result := True;
end;
end.

unit GB0061063C;
interface
type
TQuad = packed record B0, B1, B2, B3: Byte; end;
TQuads = array[0..$FFFFFF] of Byte;
PQuads = ^TQuads;
TCv = class(TObject)
  procedure dep_00432BE8(X, Y: Integer; C: Integer);
end;
TBmp = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  function V8: Integer; virtual;
  procedure V9; virtual; procedure V10; virtual;
  function V11: Integer; virtual;
  function dep_004376EC: Byte;
  function dep_00437770(Y: Integer): PQuads;
  function dep_00437600: TCv;
end;
procedure sub_0061063C(Bmp: TBmp; X, Y: Integer; R, G, B, A: Single); stdcall;
function dep_004A6A5C(V: Single): Byte;
function dep_008912CC(R, G, B: Single): Integer;
implementation
procedure TBmp.V0; begin end;
procedure TBmp.V1; begin end;
procedure TBmp.V2; begin end;
procedure TBmp.V3; begin end;
procedure TBmp.V4; begin end;
procedure TBmp.V5; begin end;
procedure TBmp.V6; begin end;
procedure TBmp.V7; begin end;
function TBmp.V8: Integer; begin Result := 0; end;
procedure TBmp.V9; begin end; procedure TBmp.V10; begin end;
function TBmp.V11: Integer; begin Result := 0; end;
function TBmp.dep_004376EC: Byte; begin Result := 0; end;
function TBmp.dep_00437770(Y: Integer): PQuads; begin Result := nil; end;
function TBmp.dep_00437600: TCv; begin Result := nil; end;
procedure TCv.dep_00432BE8(X, Y: Integer; C: Integer); begin end;
function dep_004A6A5C(V: Single): Byte; begin Result := 0; end;
function dep_008912CC(R, G, B: Single): Integer; begin Result := 0; end;
procedure sub_0061063C(Bmp: TBmp; X, Y: Integer; R, G, B, A: Single); stdcall;
var P: PQuads;
begin
  try
    if (Bmp <> nil) and (X >= 0) and (X < Bmp.V11) and (Y >= 0) and (Y < Bmp.V8) then
      if Bmp.dep_004376EC = 7 then begin
        P := Bmp.dep_00437770(Y);
        P^[X * 4] := dep_004A6A5C(B * 255);
        P^[X * 4 + 1] := dep_004A6A5C(G * 255);
        P^[X * 4 + 2] := dep_004A6A5C(R * 255);
        P^[X * 4 + 3] := dep_004A6A5C(A * 255);
      end else
        Bmp.dep_00437600.dep_00432BE8(X, Y, dep_008912CC(R, G, B));
  except
  end;
end;
end.

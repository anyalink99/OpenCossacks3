unit GB0088FCB0;
interface
type
TR4 = record A, B, C, D: Integer; end;
TX = class(TObject)
  Pad0: array[0..$158-5] of Byte;
  F158: TR4;
  procedure sub_0088FCB0(const R: TR4);
end;
function dep_004A3878(const A, B: TR4): Boolean;
procedure dep_004AFC2C(A, B, C, D: Integer); stdcall;
implementation
function dep_004A3878(const A, B: TR4): Boolean; begin Result := False; end;
procedure dep_004AFC2C(A, B, C, D: Integer); stdcall; begin end;
procedure TX.sub_0088FCB0(const R: TR4);
begin
  if not dep_004A3878(F158, R) then begin
    F158 := R;
    dep_004AFC2C(R.A, R.B, R.C, R.D);
  end;
end;
end.

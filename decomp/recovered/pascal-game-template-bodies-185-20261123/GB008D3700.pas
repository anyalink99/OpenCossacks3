unit GB008D3700;
interface
type
TQuad = packed record B, G, R, A: Byte; end;
PQArr = ^TQArr;
TQArr = array[0..100000] of Byte;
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
  procedure V9; virtual;
  procedure V10; virtual;
  function V11: Integer; virtual;
  function dep_00437770(Y: Integer): PQArr;
end;
TX = class(TObject)
  function dep_00492324: Cardinal;
  procedure sub_008D3700(B: TBmp);
end;
function dep_00408524(X1, Y1, X2, Y2: Integer): Cardinal; stdcall;
function dep_004084C4(D, S1, S2: Cardinal; M: Integer): Integer; stdcall;
function dep_00408544(H: Cardinal): LongBool; stdcall;
function dep_00408E34(W, R: Cardinal; Redraw: LongBool): Integer; stdcall;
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
procedure TBmp.V9; begin end;
procedure TBmp.V10; begin end;
function TBmp.V11: Integer; begin Result := 0; end;
function TBmp.dep_00437770(Y: Integer): PQArr; begin Result := nil; end;
function TX.dep_00492324: Cardinal; begin Result := 0; end;
function dep_00408524(X1, Y1, X2, Y2: Integer): Cardinal; stdcall; begin Result := 0; end;
function dep_004084C4(D, S1, S2: Cardinal; M: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408544(H: Cardinal): LongBool; stdcall; begin Result := False; end;
function dep_00408E34(W, R: Cardinal; Redraw: LongBool): Integer; stdcall; begin Result := 0; end;
procedure TX.sub_008D3700(B: TBmp);
var
  X: Integer;
  Y, S: Integer;
  Rgn, T: Cardinal;
  Row: PQArr;
  On: Boolean;
begin

  Rgn := dep_00408524(0, 0, 1, 1);
  for Y := 0 to B.V8 - 1 do begin
    S := 0;
    On := False;
    Row := B.dep_00437770(Y);
    for X := 0 to B.V11 - 1 do begin
      if (Row^[X * 4 + 3] >= $80) and (X <> B.V11 - 1) then begin
        if not On then begin

          repeat On := True; S := X; until True;
        end;
      end else if On then begin
        On := False;
        T := dep_00408524(S, Y, X, Y + 1);
        dep_004084C4(Rgn, Rgn, T, 2);
        dep_00408544(T);
      end;
    end;
  end;
  dep_00408E34(dep_00492324, Rgn, True);
end;
end.

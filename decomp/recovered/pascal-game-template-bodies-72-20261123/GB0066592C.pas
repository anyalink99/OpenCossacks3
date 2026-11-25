unit GB0066592C;
{$G+}
interface
uses GC0066592C;
type
TW4 = class(TObject)
  function dep_00863E74(I: Integer): AnsiString;
  function dep_00863C3C(const S: AnsiString): Integer;
end;
TW3 = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TW4;
end;
TW2 = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TW2;
  procedure dep_007CA4F8(I: Integer);
end;
TW0 = class(TObject)
  function dep_007B1F4C: Integer;
  function dep_007B1D58(I: Integer): TW1;
end;
TG = class(TObject)
  function dep_007060D8(const S: AnsiString): TW0;
end;
function dep_00705944: TG;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
procedure sub_0066592C(const P1, P2, P3: AnsiString); stdcall;
implementation
function TW4.dep_00863E74(I: Integer): AnsiString; begin end;
function TW4.dep_00863C3C(const S: AnsiString): Integer; begin Result := 0; end;
procedure TW1.dep_007CA4F8(I: Integer); begin end;
function TW0.dep_007B1F4C: Integer; begin Result := 0; end;
function TW0.dep_007B1D58(I: Integer): TW1; begin Result := nil; end;
function TG.dep_007060D8(const S: AnsiString): TW0; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
procedure sub_0066592C(const P1, P2, P3: AnsiString); stdcall;
var A, B: TW0; E: TW1; Idx, Cnt, I: Integer; F: TW1;
begin
  A := dep_00705944.dep_007060D8(P1);
  B := dep_00705944.dep_007060D8(P2);
  if (A <> nil) and (B <> nil) then begin
    Cnt := B.dep_007B1F4C;
    Idx := -1;
    for I := 0 to A.dep_007B1F4C - 1 do begin
      E := A.dep_007B1D58(I);
      F := B.dep_007B1D58(I mod Cnt);
      if F <> nil then begin
        dep_00904464 := F;
        if dep_0040BE30(E.FC8.F28.F10.dep_00863E74(Idx), P3) then
          E.dep_007CA4F8(Idx)
        else begin
          Idx := E.FC8.F28.F10.dep_00863C3C(P3);
          E.dep_007CA4F8(Idx);
        end;
      end;
    end;
  end;
end;
end.

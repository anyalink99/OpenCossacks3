unit GB00866BB4;
interface
type
TPA = array[0..1000] of Pointer;
PPA = ^TPA;
TC = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: PPA;
  procedure dep_004A95B4(N: Integer);
end;
TD = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
end;
TG = class(TObject)
  function dep_007071F0(A, B: Integer): Pointer;
  procedure dep_0070D704(A: Pointer; B: Pointer);
end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: TC;
  function dep_00866B88: Integer;
  procedure dep_00866AD8;
  function dep_00866CF0: Integer;
  function dep_00866D3C(I: Integer): TD;
  function sub_00866BB4(I: Integer): Pointer;
end;
function dep_00705944: TG;
implementation
procedure TC.dep_004A95B4(N: Integer); begin end;
function TG.dep_007071F0(A, B: Integer): Pointer; begin Result := nil; end;
procedure TG.dep_0070D704(A: Pointer; B: Pointer); begin end;
function TX.dep_00866B88: Integer; begin Result := 0; end;
procedure TX.dep_00866AD8; begin end;
function TX.dep_00866CF0: Integer; begin Result := 0; end;
function TX.dep_00866D3C(I: Integer): TD; begin Result := nil; end;
function dep_00705944: TG; begin Result := nil; end;
function TX.sub_00866BB4(I: Integer): Pointer;
var D: TD;
begin
  if I >= dep_00866B88 then begin
    dep_00866AD8;
    FC.dep_004A95B4(dep_00866CF0);
  end;
  Result := FC.F24^[I];
  if Result = nil then begin
    D := dep_00866D3C(I);
    if (D <> nil) and (D.F8 > 0) then begin
      GetMem(Result, D.F8);
      FillChar(Result^, D.F8, 0);
      dep_00705944.dep_0070D704(dep_00705944.dep_007071F0(D.F10, 0), Result);
      FC.F24^[I] := Result;
    end;
  end;
end;
end.

unit GB00866D60;
interface
type
TE = class(TObject) public
  F4: AnsiString; F8: Integer; FC: Boolean;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject) public
  F4: Integer; F8: PArr; FC: Integer;
end;
TM = class(TObject) public
  F4: Integer; F8: TL;
end;
function dep_00866C64(A: TObject): TM;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function sub_00866D60(A: TObject; const S: AnsiString; N: Integer): Integer;
implementation
function dep_00866C64(A: TObject): TM; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function sub_00866D60(A: TObject; const S: AnsiString; N: Integer): Integer;
var L: TM; E: TE; I: Integer;
begin
  Result := -1;
  L := dep_00866C64(A);
  if L.F8 <> nil then
    for I := 0 to L.F8.FC - 1 do begin
      E := L.F8.F8^[I];
      if (E <> nil) and E.FC and (N = E.F8) and dep_0040BE30(S, E.F4) then begin
        Result := I;
        Break;
      end;
    end;
end;
end.

unit GB005E27C4;
//SYM TX.sub_005E27C4
interface
type
TI = class(TObject) Pad0: array[0..7] of Byte; FC: AnsiString; end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
  procedure dep_0089DD90(I: TI);
end;
TX = class;
TDI = class(TI) constructor dep_005E1BE0(A: TX); end;
TDIC = class of TDI;
TX = class(TObject)
  F4: TL;
  function sub_005E27C4(const S: AnsiString): TI;
end;
var
  dep_005E0748: TDIC;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_0089DD90(I: TI); begin end;
constructor TDI.dep_005E1BE0(A: TX); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005E27C4(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, F4.dep_0089DF30(I).FC) then begin
      Result := F4.dep_0089DF30(I);
      Break;
    end;
  if Result = nil then begin
    Result := dep_005E0748.dep_005E1BE0(Self);
    Result.FC := S;
    F4.dep_0089DD90(Result);
  end;
end;
end.

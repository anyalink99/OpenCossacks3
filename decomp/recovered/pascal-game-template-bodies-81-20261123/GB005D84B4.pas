unit GB005D84B4;
//SYM TX.sub_005D84B4
interface
type
TI = class(TObject) Pad0: array[0..3] of Byte; F8: Integer; end;
TL = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
  procedure dep_0089DD90(I: TI);
end;
TX = class;
TDI = class(TI) constructor dep_005D88CC(A: TX; B: Integer); end;
TDIC = class of TDI;
TX = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TL;
  Pad1: array[0..$F8-$A4-1] of Byte;
  FF8: TI;
  function sub_005D84B4(Id: Integer): TI;
end;
var
  dep_005D6770: TDIC;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_0089DD90(I: TI); begin end;
constructor TDI.dep_005D88CC(A: TX; B: Integer); begin end;
function TX.sub_005D84B4(Id: Integer): TI;
var I: Integer;
begin
  Result := nil;
  FF8 := nil;
  if Id = 0 then Exit;
  for I := FA0.FC - 1 downto 0 do begin
    Result := FA0.dep_0089DF30(I);
    if Id = Result.F8 then begin
      FF8 := Result;
      Exit;
    end;
  end;
  Result := dep_005D6770.dep_005D88CC(Self, Id);
  FA0.dep_0089DD90(Result);
  FF8 := Result;
end;
end.

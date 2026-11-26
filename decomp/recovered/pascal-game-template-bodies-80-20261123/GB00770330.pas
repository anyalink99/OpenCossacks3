unit GB00770330;
//M TX.sub_00770330
interface
type
TI = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: AnsiString;
end;
TL = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
  procedure dep_0089E128(I: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$280-$4-1] of Byte;
  F280: TL;
  Pad1: array[0..$2A0-$284-1] of Byte;
  F2A0: TI;
  procedure sub_00770330(S: AnsiString);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
procedure TL.dep_0089E128(I: Integer); begin end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00770330(S: AnsiString);
var I: Integer;
begin
  for I := 0 to F280.FC - 1 do
    if dep_0040BE30(F280.dep_0089DF30(I).F1C, S) then begin
      F280.dep_0089E128(I);
      if F280.dep_0089DF30(I) = F2A0 then F2A0 := nil;
      Break;
    end;
end;
end.

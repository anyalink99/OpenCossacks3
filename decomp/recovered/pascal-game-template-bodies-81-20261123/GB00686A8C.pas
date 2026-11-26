unit GB00686A8C;
//SYM sub_00686A8C
interface
type
TA = array[0..129] of Integer;
TE = class(TObject) function dep_00895594: Integer; end;
TL = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TF = class(TObject) function dep_008959F8(const S: AnsiString): TL; end;
TQ = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: TF;
  procedure dep_005B7040(const A: array of Integer);
end;
TR = class(TObject) Pad0: array[0..$6C-5] of Byte; F6C: TQ; end;
TM = class(TObject) Pad0: array[0..$4C-5] of Byte; F4C: TR; end;
function dep_00705944: TM;
procedure sub_00686A8C;
implementation
function TE.dep_00895594: Integer; begin Result := 0; end;
function TL.dep_008959B0: Integer; begin Result := 0; end;
function TL.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
function TF.dep_008959F8(const S: AnsiString): TL; begin Result := nil; end;
procedure TQ.dep_005B7040(const A: array of Integer); begin end;
function dep_00705944: TM; begin Result := nil; end;
procedure sub_00686A8C;
var A: TA; L: TL; I: Integer;
begin
  L := dep_00705944.F4C.F6C.F74.dep_008959F8('stats');
  for I := 0 to L.dep_008959B0 - 1 do
    if I < $82 then
      A[I] := L.dep_00895D5C(I).dep_00895594;
  dep_00705944.F4C.F6C.dep_005B7040(A);
end;
end.

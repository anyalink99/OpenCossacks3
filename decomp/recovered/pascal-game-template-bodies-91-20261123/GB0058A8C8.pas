unit GB0058A8C8;
//SYM TX.sub_0058A8C8
interface
type
TE = class(TObject) Pad: array[4..$F] of Byte; F10: Integer; F14: AnsiString; end;
TN = class(TObject)
  function dep_008959F8(const S: AnsiString): TN;
  function dep_008959B0: Integer;
  function dep_00895D5C(I: Integer): TE;
end;
TL = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(P: Pointer);
  function dep_0089909C: Integer;
  function dep_008990A4(I: Integer): TN;
end;
TLC = class of TL;
TM = class(TObject) procedure dep_00587618(V: Integer); end;
TT = class(TObject) procedure dep_005859A0(N: TN); end;
TX = class(TObject)
  Pad: array[4..$37] of Byte; F38: TT;
  function dep_005882C0(J: Integer): TM;
  procedure sub_0058A8C8(P: Pointer);
end;
var dep_00894E68: TLC;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer;
implementation
function TN.dep_008959F8(const S: AnsiString): TN; begin Result := nil; end;
function TN.dep_008959B0: Integer; begin Result := 0; end;
function TN.dep_00895D5C(I: Integer): TE; begin Result := nil; end;
constructor TL.dep_008986C0; begin end;
procedure TL.dep_0089917C(P: Pointer); begin end;
function TL.dep_0089909C: Integer; begin Result := 0; end;
function TL.dep_008990A4(I: Integer): TN; begin Result := nil; end;
procedure TM.dep_00587618(V: Integer); begin end;
procedure TT.dep_005859A0(N: TN); begin end;
function TX.dep_005882C0(J: Integer): TM; begin Result := nil; end;
function dep_0040C9B4(const S: AnsiString; D: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0058A8C8(P: Pointer);
var L: TL; D, N: TN; I, J: Integer;
begin
  L := dep_00894E68.dep_008986C0;
  L.dep_0089917C(P);
  if L.dep_0089909C > 0 then D := L.dep_008990A4(0) else D := nil;
  if D <> nil then
  begin
    N := D.dep_008959F8('colortable');
    for I := 0 to N.dep_008959B0 - 1 do
    begin
      J := dep_0040C9B4(N.dep_00895D5C(I).F14, -1);
      if J >= 0 then
        dep_005882C0(J).dep_00587618(N.dep_00895D5C(I).F10);
    end;
    N := D.dep_008959F8('StaticTables');
    F38.dep_005859A0(N);
  end;
  L.Free;
end;
end.

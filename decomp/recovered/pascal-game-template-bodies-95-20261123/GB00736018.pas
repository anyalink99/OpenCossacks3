unit GB00736018;
interface
type
TM = class(TObject)
  procedure dep_0076D208(Sender: TObject; P: Pointer);
end;
TL = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
  procedure dep_0071749C;
end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TL;
  procedure dep_005BA7F4(P: Pointer);
  procedure sub_00736018(P: Pointer);
end;
function dep_00710248(L: TL): TM;
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
procedure TM.dep_0076D208(Sender: TObject; P: Pointer); begin end;
procedure TL.dep_0071749C; begin end;
procedure TX.dep_005BA7F4(P: Pointer); begin end;
function dep_00710248(L: TL): TM; begin Result := nil; end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_00736018(P: Pointer);
var L: TL;
begin
  P := P;
  try
    dep_005BA7F4(P);
    L := F70;
    if L.F74 = 2 then
      dep_00710248(L).dep_0076D208(Self, P);
  except
    dep_008CECB0('OnException: DoLanClientInfoChanged');
    F70.dep_0071749C;
  end;
end;
end.

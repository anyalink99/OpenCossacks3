unit GB00736350;
interface
type
TQ = class(TObject)
  Pad0: array[0..$74-5] of Byte;
  F74: Byte;
  function dep_00710248: TObject;
  procedure dep_0071749C;
end;
TX = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TQ;
  procedure dep_005BA710(P: TObject);
  procedure sub_00736350(P: TObject);
end;
procedure dep_0076D28C(A: TObject; B: TX; C: TObject);
function dep_008CECB0(const S: AnsiString): AnsiString;
implementation
function TQ.dep_00710248: TObject; begin Result := nil; end;
procedure TQ.dep_0071749C; begin end;
procedure TX.dep_005BA710(P: TObject); begin end;
procedure dep_0076D28C(A: TObject; B: TX; C: TObject); begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin end;
procedure TX.sub_00736350(P: TObject);
var Q: TQ;
begin
  P := P;
  try
    dep_005BA710(P);
    Q := F70;
    if Q.F74 = 2 then
      dep_0076D28C(Q.dep_00710248, Self, P);
  except
    dep_008CECB0('OnException: DoLanOnParserReceive');
    F70.dep_0071749C;
  end;
end;
end.

unit GB0076AA58B;
interface
type
TQ = class(TObject)
  procedure dep_00897D88;
end;
TP = class(TObject)
  procedure dep_0076A030(P: TObject);
end;
TXProgressBarTypeSetup = class(TP)
  Pad0: array[0..$14-5] of Byte;
  F14: TQ;
  procedure sub_0076AA58(P: TObject);
end;
function dep_008959F8(P: TObject; const S: AnsiString): TQ;
implementation
procedure TQ.dep_00897D88; begin end;
procedure TP.dep_0076A030(P: TObject); begin end;
function dep_008959F8(P: TObject; const S: AnsiString): TQ; begin Result := nil; end;
procedure TXProgressBarTypeSetup.sub_0076AA58(P: TObject);
var L: TQ;
begin
  dep_0076A030(P);
  F14.Free;
  F14 := dep_008959F8(P, 'setup');
  if F14 <> nil then F14.dep_00897D88;
end;
end.
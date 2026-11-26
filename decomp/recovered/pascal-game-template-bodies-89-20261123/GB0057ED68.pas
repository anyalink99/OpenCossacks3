unit GB0057ED68;
interface
type
TP = class(TObject)
end;
TW = class(TObject)
  procedure dep_00896E90(const N: AnsiString; V: Boolean);
  procedure dep_008971C4(const N, V: AnsiString);
  function dep_00895430(const N: AnsiString): TW;
end;
TQ = class(TObject)
  procedure dep_0057DDE4(W: TW);
end;
TX = class(TObject)
  Pad0: array[0..$268-5] of Byte;
  F268, F26C, F270, F274, F278: TQ;
  Pad27C: array[0..$284-$27C-1] of Byte;
  F284: Boolean;
  Pad285: array[0..$2A4-$285-1] of Byte;
  F2A4: Boolean;
  F2A5: Byte;
  procedure dep_0086C5E4(W: TW);
  procedure sub_0057ED68(W: TW);
end;
var dep_008F7080: array[0..3] of AnsiString;
implementation
procedure TW.dep_00896E90(const N: AnsiString; V: Boolean); begin end;
procedure TW.dep_008971C4(const N, V: AnsiString); begin end;
function TW.dep_00895430(const N: AnsiString): TW; begin Result := nil; end;
procedure TQ.dep_0057DDE4(W: TW); begin end;
procedure TX.dep_0086C5E4(W: TW); begin end;
procedure TX.sub_0057ED68(W: TW);
begin
  if W <> nil then begin
    dep_0086C5E4(W);
    W.dep_00896E90('Enable', F284);
    W.dep_00896E90('HoverEnabled', F2A4);
    W.dep_008971C4('ButtonStyle', dep_008F7080[F2A5]);
    F268.dep_0057DDE4(W.dep_00895430('DownProperty'));
    F26C.dep_0057DDE4(W.dep_00895430('CheckOnProperty'));
    F270.dep_0057DDE4(W.dep_00895430('UpProperty'));
    F274.dep_0057DDE4(W.dep_00895430('DisableProperty'));
    F278.dep_0057DDE4(W.dep_00895430('HoverProperty'));
  end;
end;
end.
unit GB008CFC2C;
interface
type
TS = class(TObject)
  procedure V00; virtual; abstract;
  procedure V04; virtual; abstract;
  procedure V08; virtual; abstract;
  procedure V0C; virtual; abstract;
  procedure V10; virtual; abstract;
  procedure V14; virtual; abstract;
  procedure V18; virtual; abstract;
  function GetText: AnsiString; virtual; abstract;
end;
TM = class(TObject)
  Pad: array[0..$218-4-1] of Byte;
  F218: TS;
end;
TC = class(TObject)
  procedure dep_00446368(const S: AnsiString);
  property AsText: AnsiString write dep_00446368;
end;
TF = class(TObject)
  Pad: array[0..$2F8-4-1] of Byte;
  F2F8: TM;
  procedure sub_008CFC2C(Sender: TObject);
end;
function dep_004467D4: TC;
implementation
procedure TC.dep_00446368(const S: AnsiString); begin end;
function dep_004467D4: TC; begin Result := nil; end;
procedure TF.sub_008CFC2C(Sender: TObject);
begin
  dep_004467D4.AsText := F2F8.F218.GetText;
end;
end.

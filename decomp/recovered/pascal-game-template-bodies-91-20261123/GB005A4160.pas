//SYM TV005A4160.Create
//BINDS {"GB005A4160.TP005A4160.Create": 4348400}
unit GB005A4160;
interface
type
TRec = record A: Integer; end;
PRec = ^TRec;
TS = class(TObject)
  procedure dep_004EC124(B: Boolean);
  procedure dep_004EC114(B: Boolean);
  procedure dep_004EC0F4(B: Boolean);
  procedure dep_004EC104(B: Boolean);
end;
T1C = class(TObject)
  procedure dep_004E9A90(var V: TRec);
end;
T18 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: T1C;
end;
T108 = class(TObject)
  Pad0: array[0..$1C-$4-1] of Byte;
  F1C: T1C;
end;
T30 = class(TObject)
  Pad0: array[0..$18-$4-1] of Byte;
  F18: T18;
  procedure dep_004EF134(B: Boolean);
  function dep_004EF158: TS;
  procedure dep_004EF2A0(K: Byte);
  function dep_004EF108: T108;
end;
TD0053DC74 = class(TObject)
  Pad0: array[0..$30-$4-1] of Byte;
  F30: T30;
  constructor dep_0053DC74(AOwner: TObject);
end;
TD0053DC74C = class of TD0053DC74;
TP005A4160 = class(TObject)
  constructor Create(Collection: TObject);
end;
TV005A4160 = class(TP005A4160)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: TD0053DC74;
  constructor Create(Collection: TObject);
end;
var
  dep_0053AF38: TD0053DC74C;
  dep_008FCE14: PRec;
implementation
procedure TS.dep_004EC124(B: Boolean); begin end;
procedure TS.dep_004EC114(B: Boolean); begin end;
procedure TS.dep_004EC0F4(B: Boolean); begin end;
procedure TS.dep_004EC104(B: Boolean); begin end;
procedure T1C.dep_004E9A90(var V: TRec); begin end;
procedure T30.dep_004EF134(B: Boolean); begin end;
function T30.dep_004EF158: TS; begin Result := nil; end;
procedure T30.dep_004EF2A0(K: Byte); begin end;
function T30.dep_004EF108: T108; begin Result := nil; end;
constructor TD0053DC74.dep_0053DC74(AOwner: TObject); begin end;
constructor TP005A4160.Create(Collection: TObject); begin end;
constructor TV005A4160.Create(Collection: TObject);
begin
  inherited Create(Collection);
  FC := dep_0053AF38.dep_0053DC74(nil);
  FC.F30.dep_004EF134(True);
  FC.F30.dep_004EF158.dep_004EC124(False);
  FC.F30.dep_004EF158.dep_004EC114(True);
  FC.F30.dep_004EF158.dep_004EC0F4(False);
  FC.F30.dep_004EF158.dep_004EC104(False);
  FC.F30.dep_004EF2A0(2);
  FC.F30.F18.F1C.dep_004E9A90(dep_008FCE14^);
  FC.F30.dep_004EF108.F1C.dep_004E9A90(dep_008FCE14^);
end;
end.

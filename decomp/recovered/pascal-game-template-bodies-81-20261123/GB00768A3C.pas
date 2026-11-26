unit GB00768A3C;
//SYM TX.sub_00768A3C
interface
type
TQ = class(TObject) function dep_00872DBC: Single; end;
TR = class(TObject) procedure dep_00863984; end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Boolean;
  Pad1: array[0..$40-$11-1] of Byte;
  F40: TR;
  F44: Boolean;
  Pad2: array[0..2] of Byte;
  F48: Integer;
  F4C: Single;
  function dep_00766D4C: TQ;
  procedure dep_00768824(A: Boolean; B: Integer);
  procedure sub_00768A3C(var D: Double);
end;
implementation
function TQ.dep_00872DBC: Single; begin Result := 0; end;
procedure TR.dep_00863984; begin end;
function TX.dep_00766D4C: TQ; begin Result := nil; end;
procedure TX.dep_00768824(A: Boolean; B: Integer); begin end;
procedure TX.sub_00768A3C(var D: Double);
begin
  if F10 and (F48 > 0) and (dep_00766D4C <> nil) then begin
    F4C := F4C + dep_00766D4C.dep_00872DBC * (D * 1000) / F48;
    if F4C > 1 then begin
      if F44 then begin
        dep_00768824(True, 0);
        F40.dep_00863984;
      end;
      F4C := 0;
    end;
  end;
end;
end.

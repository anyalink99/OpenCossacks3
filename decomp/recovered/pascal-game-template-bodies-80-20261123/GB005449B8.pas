unit GB005449B8;
interface
type
{$A1}
TEntry = record
  F0: Integer;
  F4: Integer;
  F8: Integer;
  FC: Boolean;
  Pad0: array[0..$18-$D-1] of Byte;
  F18: Integer;
end;
PEntry = ^TEntry;
TArr = array[0..1000] of Pointer;
PArr = ^TArr;
TQ = class(TObject)
  Pad0: array[0..$68-$4-1] of Byte;
  F68: Integer;
  function dep_00425A7C: Integer;
end;
T34 = class(TObject)
  function dep_004F0D48(K: Integer): TQ;
end;
T4 = class(TObject)
  Pad0: array[0..$34-$4-1] of Byte;
  F34: T34;
end;
T20 = class(TObject)
  F4: T4;
  function dep_00543408(K: Integer): Integer;
end;
TX = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
  Pad0: array[0..$20-$10-1] of Byte;
  F20: T20;
  procedure sub_005449B8;
end;
{$A8}
implementation
function TQ.dep_00425A7C: Integer; begin Result := 0; end;
function T34.dep_004F0D48(K: Integer): TQ; begin Result := nil; end;
function T20.dep_00543408(K: Integer): Integer; begin Result := 0; end;
procedure TX.sub_005449B8;
var I: Integer; O: TQ; E: PEntry;
begin
  O := O; O := O;
  for I := 0 to FC - 1 do
    if F8[I] <> nil then
    begin
      O := F20.F4.F34.dep_004F0D48(PEntry(F8[I]).F18);
      if O <> nil then
      begin
        PEntry(F8[I]).F8 := O.dep_00425A7C;
        if O.F68 <> 0 then
        begin
          E := F8[I];
          E.F4 := F20.dep_00543408(O.F68);
          if E.F4 > -1 then E.FC := True else E.FC := False;
        end
        else
          PEntry(F8[I]).FC := False;
      end;
    end;
end;
end.

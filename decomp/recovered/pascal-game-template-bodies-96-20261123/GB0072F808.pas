unit GB0072F808;
interface
type
TA = record X: Integer; end;
TB = record Y: Integer; end;
TQ = class(TObject)
  Pad: array[0..$90-5] of Byte;
  F90: array of Single;
  F94: array of Single;
end;
TP = class(TObject)
  Pad: array[0..$18-5] of Byte;
  F18: TQ;
  function dep_00425DDC: Integer;
  procedure Notify(Item: TObject; Action: Integer); virtual;
end;
TX = class(TP)
  procedure Notify(Item: TObject; Action: Integer); override;
end;
function dep_00406B7C(P: Pointer): Integer;
implementation
function dep_00406B7C(P: Pointer): Integer; begin Result := 0; end;
function TP.dep_00425DDC: Integer; begin Result := 0; end;
procedure TP.Notify(Item: TObject; Action: Integer); begin end;
procedure TX.Notify(Item: TObject; Action: Integer);
var O: TQ;
begin
  inherited Notify(Item, Action);
  if F18 <> nil then begin
    O := F18;
    if (dep_00425DDC <> dep_00406B7C(Pointer(O.F90))) or (dep_00425DDC <> dep_00406B7C(Pointer(O.F94))) then begin
      SetLength(O.F90, dep_00425DDC);
      SetLength(O.F94, dep_00425DDC);
    end;
  end;
end;
end.

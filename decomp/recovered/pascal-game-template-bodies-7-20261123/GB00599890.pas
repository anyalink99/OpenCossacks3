unit GB00599890;
interface
type
TV00599890 = class;
TV00599890 = class(TObject) Pad0: array[0..47] of Byte; FCurrent: Integer; function dep_00599B04: Integer; procedure sub_00599890(Value: Integer); end;
implementation
function TV00599890.dep_00599B04: Integer;
begin Result := 0; end;
procedure TV00599890.sub_00599890(Value: Integer);
begin if (Value >= 0) and (Value < dep_00599B04) then FCurrent := Value; end;
end.

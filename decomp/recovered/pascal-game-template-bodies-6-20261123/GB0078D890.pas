unit GB0078D890;
interface
type
TV0078D890 = class;
TW0078D890 = class;
TV0078D890 = class(TObject) Pad0: array[0..35] of Byte; FX: Pointer; procedure sub_0078D890(P: Pointer); end;
TW0078D890 = class(TObject)  function dep_0070E9FC(P: Pointer): Pointer; end;
function dep_00705944: TW0078D890;
implementation
function dep_00705944: TW0078D890;
begin Result := nil; end;
function TW0078D890.dep_0070E9FC(P: Pointer): Pointer;
begin Result := nil; end;
procedure TV0078D890.sub_0078D890(P: Pointer);
begin if P <> nil then FX := dep_00705944.dep_0070E9FC(P) else FX := nil; end;
end.

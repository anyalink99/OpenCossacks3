library EditorSystem;

{ References the simple types and the classes of the System unit so the linker keeps their records. }

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TypeInfo(Boolean);
    1: Result := TypeInfo(WideChar);
    2: Result := TypeInfo(Char);
    3: Result := TypeInfo(ShortInt);
    4: Result := TypeInfo(SmallInt);
    5: Result := TypeInfo(Integer);
    6: Result := TypeInfo(Byte);
    7: Result := TypeInfo(Word);
    8: Result := TypeInfo(Cardinal);
    9: Result := TypeInfo(Int64);
    10: Result := TypeInfo(Single);
    11: Result := TypeInfo(Double);
    12: Result := TypeInfo(string);
    13: Result := TypeInfo(WideString);
    14: Result := TypeInfo(Variant);
    15: Result := TypeInfo(OleVariant);
    16: Result := TObject;
    17: Result := TypeInfo(TObject);
    18: Result := TypeInfo(IInterface);
    19: Result := TInterfacedObject;
    20: Result := TypeInfo(TDateTime);
  end;
end;

exports
  Keep;

begin
end.

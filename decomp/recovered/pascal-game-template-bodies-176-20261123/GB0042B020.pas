unit GB0042B020;
interface
type
TValueType = (vaNull, vaList, vaInt8, vaInt16, vaInt32, vaExtended,
  vaString, vaIdent, vaFalse, vaTrue, vaBinary, vaSet, vaLString,
  vaNil, vaCollection, vaSingle, vaCurrency, vaDate, vaWString, vaInt64,
  vaUTF8String);
TReader = class(TObject)
  function dep_0042AF10: TValueType;
  procedure dep_0042B418(Count: Longint);
  function dep_0042AD34: string;
  procedure dep_0042AF24;
  procedure SkipValue;
end;
implementation
function TReader.dep_0042AF10: TValueType; begin Result := vaNull; end;
procedure TReader.dep_0042B418(Count: Longint); begin end;
function TReader.dep_0042AD34: string; begin end;
procedure TReader.dep_0042AF24; begin end;
procedure TReader.SkipValue;

  procedure dep_0042AF6C;
  begin
    Self.dep_0042AF24;
  end;

  procedure dep_0042AF94(BytesPerUnit: Integer);
  begin
    Self.dep_0042B418(BytesPerUnit);
  end;

  procedure dep_0042AFC4;
  begin
    Self.dep_0042AF24;
  end;

begin
  case dep_0042AF10 of
    vaNull: { no value field, just an identifier };
    vaList: dep_0042AF6C;
    vaInt8: dep_0042B418(SizeOf(Byte));
    vaInt16: dep_0042B418(SizeOf(Word));
    vaInt32: dep_0042B418(SizeOf(LongInt));
    vaExtended: dep_0042B418(SizeOf(Extended));
    vaString, vaIdent: dep_0042AD34;
    vaFalse, vaTrue: { no value field, just an identifier };
    vaBinary: dep_0042AF94(1);
    vaSet: dep_0042AF24;
    vaLString: dep_0042AF94(1);
    vaCollection: dep_0042AFC4;
    vaSingle: dep_0042B418(Sizeof(Single));
    vaCurrency: dep_0042B418(SizeOf(Currency));
    vaDate: dep_0042B418(Sizeof(TDateTime));
    vaWString: dep_0042AF94(Sizeof(WideChar));
    vaInt64: dep_0042B418(Sizeof(Int64));
    vaUTF8String: dep_0042AF94(1);
  end;
end;
end.

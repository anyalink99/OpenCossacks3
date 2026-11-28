unit GB00429F20;
interface
type
TValueType = (vaNull, vaList, vaInt8, vaInt16, vaInt32, vaExtended,
  vaString, vaIdent, vaFalse, vaTrue, vaBinary, vaSet, vaLString,
  vaNil, vaCollection, vaSingle, vaCurrency, vaDate, vaWString, vaInt64, vaUTF8String);
TReader = class(TObject)
  function dep_0042AF10: TValueType;
  procedure dep_004294D4(var Buf; Count: Longint);
  function ReadIdent: string;
end;
procedure dep_00428FAC;
implementation
function TReader.dep_0042AF10: TValueType; begin Result := vaNull; end;
procedure TReader.dep_004294D4(var Buf; Count: Longint); begin end;
procedure dep_00428FAC; begin end;
function TReader.ReadIdent: string;
var
  L: Byte;
begin
  case dep_0042AF10 of
    vaIdent:
      begin
        dep_004294D4(L, SizeOf(Byte));
        SetString(Result, PChar(nil), L);
        dep_004294D4(Result[1], L);
      end;
    vaFalse:
      Result := 'False';
    vaTrue:
      Result := 'True';
    vaNil:
      Result := 'nil';
    vaNull:
      Result := 'Null';
  else
    dep_00428FAC;
  end;
end;
end.

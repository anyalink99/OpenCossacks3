library WideMathProbe;

uses WSDLIntf, Math, Registry;

function KeepWideStrings(List: TWideStrings; const Value: WideString;
  Index, Action: Integer): Integer;
begin
  Result := 0;
  case Action of
    0: Result := List.IndexOf(Value);
    1: Result := List.IndexOfIgnoreCase(Value);
    2: Result := List.Count;
    3: Result := List.Add(Value);
    4: List.Insert(Index, Value);
    5: List[Index] := Value;
    6: Result := Length(List[Index]);
    7: List.Clear;
    8: Result := Integer(TWideStrings.Create);
    9: List.Free;
  end;
end;

function KeepRegistry(Access: LongWord; DefaultAccess: Boolean): TRegistry;
begin
  if DefaultAccess then
    Result := TRegistry.Create
  else
    Result := TRegistry.Create(Access);
end;

function KeepInt(A, B: Integer): Integer;
begin
  Result := Math.Min(A, B) + Math.Max(A, B) + Math.Sign(A);
  if Math.InRange(A, B, Result) then Inc(Result);
end;

function KeepInt64(const A, B: Int64): Int64;
begin
  Result := Math.Min(A, B) + Math.Max(A, B) + Math.Sign(A);
  if Math.InRange(A, B, Result) then Inc(Result);
end;

function KeepSingle(const A, B: Single): Single;
begin
  Result := Math.Min(A, B) + Math.Max(A, B);
  if Math.IsNan(A) then Result := B;
end;

function KeepDouble(const A, B: Double): Double;
begin
  Result := Math.Min(A, B) + Math.Max(A, B) + Math.Sign(A);
  if Math.IsNan(A) or Math.InRange(A, B, Result) then Result := B;
end;

function KeepExtended(const A, B: Extended): Extended;
begin
  Result := Math.Min(A, B) + Math.Max(A, B);
  if Math.IsNan(A) then Result := B;
end;

exports KeepWideStrings, KeepRegistry, KeepInt, KeepInt64, KeepSingle,
  KeepDouble, KeepExtended;

begin
end.

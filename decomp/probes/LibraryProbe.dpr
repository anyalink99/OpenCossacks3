program LibraryProbe;

// Link-time probe only: never execute this or the game while inspecting RTL.
uses Classes, SysUtils, TypInfo, Math;

function ProbeIndexOf(List: TList; Item: Pointer): Integer;
begin
  Result := List.IndexOf(Item);
end;

function ProbeGetItem(List: TList; Index: Integer): Pointer;
begin
  Result := List.Items[Index];
end;

procedure ProbeAdd(List: TList; Item: Pointer);
begin
  List.Add(Item);
end;

procedure ProbeMove(List: TList; CurrentIndex, NewIndex: Integer);
begin
  List.Move(CurrentIndex, NewIndex);
end;

procedure ProbeExchange(List: TList; FirstIndex, SecondIndex: Integer);
begin
  List.Exchange(FirstIndex, SecondIndex);
end;

function ProbeTypes(Selector: Integer): TClass;
begin
  case Selector of
    0: Result := TList;
    1: Result := TPersistent;
    2: Result := TReader;
    3: Result := TWriter;
    4: Result := TCollection;
    5: Result := TStringStream;
    6: Result := Exception;
  else
    Result := TFiler;
  end;
end;

function ProbeStringStream: TStringStream;
begin
  Result := TStringStream.Create('');
end;

function ProbeException: Exception;
begin
  Result := Exception.Create('');
end;

exports ProbeIndexOf, ProbeGetItem, ProbeAdd, ProbeMove, ProbeExchange, ProbeTypes, ProbeStringStream, ProbeException;

begin
end.

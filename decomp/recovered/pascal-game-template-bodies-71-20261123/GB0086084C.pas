unit GB0086084C;
interface
type
TW1 = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
  F10: Double;
  F18: Double;
  Pad1: array[0..7] of Byte;
  F28: Double;
  F30: Byte;
  F31: Byte;
  Pad2: array[0..1] of Byte;
  F34: AnsiString;
  F38: Byte;
end;
TW3 = class(TObject)
  procedure dep_008971C4(const Name, Value: AnsiString);
  procedure dep_0089713C(const Name: AnsiString; Value: Single);
  procedure dep_00896E90(const Name: AnsiString; Value: Byte);
end;
TW2 = class(TObject)
  function dep_00895430(const Name: AnsiString): TW3;
end;
TV0086084C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0086032C(I: Integer): TW1;
  procedure sub_0086084C(Node: TW2);
end;
function dep_0084728C(B: Byte): AnsiString;
function dep_008472C4(B: Byte): AnsiString;
implementation
procedure TW3.dep_008971C4(const Name, Value: AnsiString); begin end;
procedure TW3.dep_0089713C(const Name: AnsiString; Value: Single); begin end;
procedure TW3.dep_00896E90(const Name: AnsiString; Value: Byte); begin end;
function TW2.dep_00895430(const Name: AnsiString): TW3; begin Result := nil; end;
function TV0086084C.dep_00425DDC: Integer; begin Result := 0; end;
function TV0086084C.dep_0086032C(I: Integer): TW1; begin Result := nil; end;
function dep_0084728C(B: Byte): AnsiString; begin Result := ''; end;
function dep_008472C4(B: Byte): AnsiString; begin Result := ''; end;
procedure TV0086084C.sub_0086084C(Node: TW2);
var I: Integer; C: TW3;
begin
  for I := 0 to dep_00425DDC - 1 do begin
    C := Node.dep_00895430('*');
    C.dep_008971C4('name', dep_0086032C(I).FC);
    C.dep_0089713C('StartTime', dep_0086032C(I).F10);
    C.dep_0089713C('EndTime', dep_0086032C(I).F18);
    C.dep_0089713C('Period', dep_0086032C(I).F28);
    C.dep_008971C4('EventType', dep_0084728C(dep_0086032C(I).F30));
    C.dep_008971C4('EventMode', dep_008472C4(dep_0086032C(I).F31));
    C.dep_008971C4('OnEventState', dep_0086032C(I).F34);
    C.dep_00896E90('Enabled', dep_0086032C(I).F38);
  end;
end;
end.

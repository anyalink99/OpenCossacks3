unit GB00840CBC;
interface
type
TN = class(TObject)
  procedure dep_00895E58(var V: Integer; const Name: AnsiString);
  procedure dep_00895F6C(var V: AnsiString; const Name: AnsiString);
  procedure dep_00895DFC(var V: Boolean; const Name: AnsiString);
  procedure dep_0089630C(var V: AnsiString; const Name: AnsiString; B: Boolean);
  function dep_008959F8(const Name: AnsiString): TN;
  procedure dep_00895878;
  procedure dep_00898270(X: TN; B: Boolean);
end;
TD008958C4 = class(TN) constructor dep_008958C4(P: TN); end; TD008958C4C = class of TD008958C4;
TV00840CBC = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  F0C: Integer;
  F10: AnsiString;
  F14: AnsiString;
  F18: AnsiString;
  F1C: TN;
  F20: AnsiString;
  F24: TN;
  F28: Boolean;
  F29: Boolean;
  Pad1: array[0..$2C-$2A-1] of Byte;
  F2C: TN;
  F30: TN;
  F34: TObject;
  F38: AnsiString;
  function dep_0083959C(N: TN): Boolean;
  function sub_00840CBC(N: TN): Boolean;
end;
var dep_00894DBC: TD008958C4C;
implementation
procedure TN.dep_00895E58(var V: Integer; const Name: AnsiString); begin end;
procedure TN.dep_00895F6C(var V: AnsiString; const Name: AnsiString); begin end;
procedure TN.dep_00895DFC(var V: Boolean; const Name: AnsiString); begin end;
procedure TN.dep_0089630C(var V: AnsiString; const Name: AnsiString; B: Boolean); begin end;
function TN.dep_008959F8(const Name: AnsiString): TN; begin Result := nil; end;
procedure TN.dep_00895878; begin end;
procedure TN.dep_00898270(X: TN; B: Boolean); begin end;
constructor TD008958C4.dep_008958C4(P: TN); begin end;
function TV00840CBC.dep_0083959C(N: TN): Boolean; begin Result := False; end;
function TV00840CBC.sub_00840CBC(N: TN): Boolean;
var X: TN;
begin
  Result := False;
  if dep_0083959C(N) then
  begin
    N.dep_00895E58(F0C, 'LibSourceID');
    N.dep_00895F6C(F10, 'LibSourceName');
    N.dep_00895F6C(F14, 'LibManagerName');
    N.dep_00895F6C(F18, 'BehaviourClass');
    X := N.dep_008959F8('BehaviourStruct');
    F1C.dep_00895878;
    F1C.dep_00898270(X, True);
    N.dep_00895F6C(F20, 'EffectClass');
    X := N.dep_008959F8('EffectStruct');
    F24.dep_00895878;
    F24.dep_00898270(X, True);
    N.dep_00895DFC(F28, 'BehavioursStored');
    N.dep_00895DFC(F29, 'EffectsStored');
    X := N.dep_008959F8('Effects');
    if X <> nil then
    begin
      if F2C = nil then
        F2C := dep_00894DBC.dep_008958C4(nil);
      F2C.dep_00895878;
      F2C.dep_00898270(X, True);
    end
    else if F2C <> nil then
    begin
      F2C.Free;
      F2C := nil;
    end;
    X := N.dep_008959F8('Behaviours');
    if X <> nil then
    begin
      if F30 = nil then
        F30 := dep_00894DBC.dep_008958C4(nil);
      F30.dep_00895878;
      F30.dep_00898270(X, True);
    end
    else if F30 <> nil then
    begin
      F30.Free;
      F30 := nil;
    end;
    if F34 <> nil then
    begin
      F34.Free;
      F34 := nil;
    end;
    N.dep_0089630C(F38, 'RunCode', True);
    Result := True;
  end;
end;
end.

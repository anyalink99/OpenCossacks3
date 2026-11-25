unit GB00806EE4;
interface
type
TW3 = class(TObject)
  F4: AnsiString;
  F8: TObject;
end;
TW2 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00806914(I: Integer): TW3;
end;
TW1 = class(TObject)
  Pad0: array[0..39] of Byte;
  F2C: TW2;
  F30: TW3;
end;
TW6 = class(TObject)
  function dep_0080BF3C(const S: AnsiString): TObject;
end;
TW5 = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: TW6;
end;
TW4 = class(TObject)
  Pad0: array[0..75] of Byte;
  F50: TW5;
end;
TV00806EE4 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  Pad1: array[0..11] of Byte;
  F1C: TW4;
  function dep_00806CFC(I: Integer): TW1;
  procedure sub_00806EE4;
end;
function dep_008CEBEC(const S: AnsiString): AnsiString;
implementation
function TW2.dep_00806914(I: Integer): TW3; begin Result := nil; end;
function TW6.dep_0080BF3C(const S: AnsiString): TObject; begin Result := nil; end;
function TV00806EE4.dep_00806CFC(I: Integer): TW1; begin Result := nil; end;
function dep_008CEBEC(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TV00806EE4.sub_00806EE4;
var I, J: Integer; X: TW1;
begin
  for I := 0 to FC - 1 do
    for J := 0 to dep_00806CFC(I).F2C.FC - 1 do begin
      X := dep_00806CFC(I);
      X.F2C.dep_00806914(J).F8 := F1C.F50.F5C.dep_0080BF3C(X.F2C.dep_00806914(J).F4);
      if X.F2C.dep_00806914(J).F8 = nil then
        dep_008CEBEC('Decal ' + X.F2C.dep_00806914(J).F4 + ' doesn''t exist!');
      X.F30.F8 := F1C.F50.F5C.dep_0080BF3C(X.F30.F4);
      if X.F30.F8 = nil then
        dep_008CEBEC('Decal ' + X.F30.F4 + ' doesn''t exist!');
    end;
end;
end.

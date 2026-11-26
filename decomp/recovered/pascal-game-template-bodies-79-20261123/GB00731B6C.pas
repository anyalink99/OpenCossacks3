unit GB00731B6C;
interface
type
TStrs = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  function V0C(J: Integer): AnsiString; virtual; abstract;
  procedure v4; virtual; abstract;
  function V14: Integer; virtual; abstract;
end;
TQ = class(TObject)
  procedure dep_004AA56C(P: TObject);
end;
TRow = class(TObject)
  F4: Integer;
  F8: TStrs;
  FC: TQ;
end;
TB = class(TObject)
  function dep_0082E438(const S: AnsiString): TObject;
end;
TA = class(TObject)
  function dep_00576E34: TB;
end;
T5C = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TA;
end;
T1C = class(TObject)
  Pad0: array[0..87] of Byte;
  F5C: T5C;
end;
TV00731B6C = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  Pad0: array[0..11] of Byte;
  F1C: T1C;
  function dep_00731B48(I: Integer): TRow;
  procedure M;
end;
implementation
procedure TQ.dep_004AA56C(P: TObject); begin end;
function TB.dep_0082E438(const S: AnsiString): TObject; begin Result := nil; end;
function TA.dep_00576E34: TB; begin Result := nil; end;
function TV00731B6C.dep_00731B48(I: Integer): TRow; begin Result := nil; end;
procedure TV00731B6C.M;
var I, J: Integer;
begin
  for I := 0 to FC - 1 do
    for J := 0 to dep_00731B48(I).F8.V14 - 1 do
      dep_00731B48(I).FC.dep_004AA56C(F1C.F5C.F18.dep_00576E34.dep_0082E438(dep_00731B48(I).F8.V0C(J)));
end;
end.

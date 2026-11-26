unit GB007CE60C;
{$G+}
interface
uses GC007CE60C;
type
TC8 = class(TObject)
  function dep_0082F214(A, B: Integer): Pointer;
end;
TM = class(TObject)
  Pad0: array[0..$C8-5] of Byte;
  FC8: TC8;
  Pad1: array[0..$D4-$CC-1] of Byte;
  FD4: Integer;
  FD8: Integer;
end;
TW = class(TObject)
  function dep_007101F8: TM;
end;
T44 = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TQ = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  function dep_0085135C: Single;
end;
TX = class(TObject)
  Pad0: array[0..$44-5] of Byte;
  F44: T44;
  function sub_007CE60C: Boolean;
end;
var
  dep_008FA508: TW absolute GC007CE60C.dep_008FA508;
function dep_004A6AA0(V: Single): Integer;
implementation
function TC8.dep_0082F214(A, B: Integer): Pointer; begin Result := nil; end;
function TW.dep_007101F8: TM; begin Result := nil; end;
function TQ.dep_0085135C: Single; begin Result := 0; end;
function dep_004A6AA0(V: Single): Integer; begin Result := 0; end;
function TX.sub_007CE60C: Boolean;
var Q: TQ;
begin
  Q := TQ(dep_008FA508.dep_007101F8.FC8.dep_0082F214(
    dep_004A6AA0(F44.F1C) + dep_008FA508.dep_007101F8.FD4 div 2,
    dep_004A6AA0(F44.F24) + dep_008FA508.dep_007101F8.FD8 div 2));
  if (Q = nil) or not (Q.dep_0085135C + Q.F44.F20 > F44.F20) then
    Result := False
  else
    Result := True;
end;
end.

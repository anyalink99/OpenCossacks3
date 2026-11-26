unit GB007391F8;
interface
type
TC007C3160 = class(TObject)
  procedure dep_007CA8D8;
end;
TN = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
{$A1}
TQ = class(TObject)
  Pad: array[0..$190-4-1] of Byte;
  F190: Boolean;
end;
{$A8}
TP = class(TObject)
  Pad: array[0..$11C-4-1] of Byte;
  F11C: TQ;
end;
TA = class(TObject)
  function dep_007101F0: TP;
end;
TB = class(TObject)
  procedure dep_0080C9E8;
end;
TX = class(TObject)
  Pad: array[0..$10-4-1] of Byte;
  F10: TA;
  Pad2: array[0..$20-$14-1] of Byte;
  F20: TB;
  function dep_00739BE4: TN;
  procedure sub_007391F8;
end;
implementation
procedure TC007C3160.dep_007CA8D8; begin end;
function TN.dep_004C9D90: Integer; begin Result := 0; end;
function TN.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
function TA.dep_007101F0: TP; begin Result := nil; end;
procedure TB.dep_0080C9E8; begin end;
function TX.dep_00739BE4: TN; begin Result := nil; end;
procedure TX.sub_007391F8;
var I: Integer;
begin
  for I := 0 to dep_00739BE4.dep_004C9D90 - 1 do
    if dep_00739BE4.dep_004C9D70(I) is TC007C3160 then
      TC007C3160(dep_00739BE4.dep_004C9D70(I)).dep_007CA8D8;
  F10.dep_007101F0.F11C.F190 := False;
  F20.dep_0080C9E8;
end;
end.

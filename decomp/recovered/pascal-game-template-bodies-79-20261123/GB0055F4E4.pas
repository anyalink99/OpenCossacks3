unit GB0055F4E4;
interface
type
TVec4 = record X, Y, Z, W: Single; end;
TFn = function(Sender: TObject): Single of object;
TQ = class(TObject)
  function dep_004CA7DC: Single;
end;
TP = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TQ;
  Pad1: array[0..$20-$14-1] of Byte;
  F20: TFn;
  Pad2: array[0..$B0-$28-1] of Byte;
  FB0: TVec4;
  Pad3: array[0..$10C-$C0-1] of Byte;
  F10C: Single;
end;
TM = class(TObject)
  procedure dep_0055E79C;
  procedure dep_0055E760;
end;
TB = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: TVec4;
end;
TV = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TB;
  Pad1: array[0..$48-$38-1] of Byte;
  F48: Boolean;
  Pad2: array[0..$78-$49-1] of Byte;
  F78: TM;
  F7C, F80, F84, F88, F8C: Integer;
  F90, F94, F98: Single;
  procedure sub_0055F4E4(P: TP);
end;
implementation
function TQ.dep_004CA7DC: Single; begin Result := 0; end;
procedure TM.dep_0055E79C; begin end;
procedure TM.dep_0055E760; begin end;
procedure TV.sub_0055F4E4(P: TP);
var S: Single;
begin
  F78.dep_0055E79C;
  F78.dep_0055E760;
  F88 := F80 div F7C;
  F8C := F84 div F7C;
  F90 := 1 / F88;
  F94 := 1 / F8C;
  if Assigned(P.F20) then S := P.F20(P) / F98
  else S := P.F10.dep_004CA7DC / F98;
  if not F48 then P.F10C := S else P.F10C := S * 0.5;
  P.FB0 := F34.F1C;
end;
end.

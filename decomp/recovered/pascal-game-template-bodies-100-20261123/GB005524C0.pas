unit GB005524C0;
interface
type
TX = class(TObject)
  Pad0: array[0..$E4-5] of Byte;
  FE4: Integer;
  FE8: Integer;
  PadEC: array[0..7] of Byte;
  FF4: Single;
  FF8: Integer;
  FFC: Integer;
  F100: Integer;
  F104: Boolean;
  function dep_0055247C: Integer;
  procedure dep_00551C58(I: Integer);
  procedure sub_005524C0(var D: Double);
end;
procedure dep_00872CE4;
function dep_00872DBC: Double;
function dep_004A69FC(S: Single): Single;
function dep_004A698C(S: Single): Integer;
implementation
procedure dep_00872CE4; begin end;
function dep_00872DBC: Double; begin Result := 0; end;
function dep_004A69FC(S: Single): Single; begin Result := 0; end;
function dep_004A698C(S: Single): Integer; begin Result := 0; end;
function TX.dep_0055247C: Integer; begin Result := 0; end;
procedure TX.dep_00551C58(I: Integer); begin end;
procedure TX.sub_005524C0(var D: Double);
var L: Single;
begin
  if F104 and (FFC > 0) and (FE4 <> FE8) and (dep_0055247C > 1) then begin
    dep_00872CE4;
    FF4 := FF4 + dep_00872DBC * D * 1000 / FFC;
    if FF4 > 1 then begin
      L := dep_004A69FC(FF4);
      dep_00551C58(dep_004A698C(FF4));
      FF4 := L;
    end;
  end;
end;
end.

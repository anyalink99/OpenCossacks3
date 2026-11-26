unit GB0057B2DC;
interface
type
TS = class(TObject)
  function dep_0047A1D0: Integer;
  function dep_0047A1C4: Integer;
end;
PS = ^TS;
TF = class(TObject)
  procedure dep_00479174;
end;
TV = class(TObject)
  Pad0: array[0..$5C-5] of Byte;
  F5C: TF;
  Pad1: array[0..$65-$60-1] of Byte;
  F65: Boolean;
  procedure dep_0057B150;
  procedure dep_0057B154;
  procedure dep_004D2BC4(A: Integer);
  procedure dep_004D2BE8(A: Integer);
  procedure dep_0057B7FC(B: Byte);
  procedure sub_0057B2DC;
end;
var dep_008FCD5C: PS;
function dep_008915A8: Integer;
implementation
function TS.dep_0047A1D0: Integer; begin Result := 0; end;
function TS.dep_0047A1C4: Integer; begin Result := 0; end;
procedure TF.dep_00479174; begin end;
procedure TV.dep_0057B150; begin end;
procedure TV.dep_0057B154; begin end;
procedure TV.dep_004D2BC4(A: Integer); begin end;
procedure TV.dep_004D2BE8(A: Integer); begin end;
procedure TV.dep_0057B7FC(B: Byte); begin end;
function dep_008915A8: Integer; begin Result := 0; end;
procedure TV.sub_0057B2DC;
begin
  dep_0057B150;
  try
    dep_004D2BC4(dep_008FCD5C^.dep_0047A1D0);
    dep_004D2BE8(dep_008FCD5C^.dep_0047A1C4);
    case dep_008915A8 of
      24: dep_0057B7FC(2);
      16: dep_0057B7FC(1);
      8: dep_0057B7FC(0);
    else dep_0057B7FC(3);
    end;
    if F65 and (F5C <> nil) then F5C.dep_00479174;
  finally
    dep_0057B154;
  end;
end;
end.

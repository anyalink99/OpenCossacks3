unit GB00657830;
interface
type
PSingle = ^Single;
PBoolean = ^Boolean;
TQ = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Single;
  F10: Single;
  F14: Single;
  F18: Boolean;
  F19: array[0..2] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TK = class(TObject)
  Pad: array[0..$3F-4] of Byte;
  F40: TQ;
  function dep_00846754(Q: TQ): Boolean;
end;
TP = class(TObject)
  Pad: array[0..$1B-4] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TU = class(TObject)
  Pad: array[0..$4F-4] of Byte;
  F50: TP;
  Pad2: array[0..$C7-$54] of Byte;
  FC8: TK;
end;
TG = class(TObject)
  function dep_00706090(N: Integer): TU;
end;
function dep_00705944: TG;
procedure sub_00657830(N: Integer; var W0C, W10, W14: Single; var B18: Boolean; var W1C, W20, W24: Single); stdcall;
implementation
function dep_00705944: TG; begin Result := nil; end;
function TK.dep_00846754(Q: TQ): Boolean; begin Result := False; end;
function TG.dep_00706090(N: Integer): TU; begin Result := nil; end;
procedure sub_00657830(N: Integer; var W0C, W10, W14: Single; var B18: Boolean; var W1C, W20, W24: Single); stdcall;
var U: TU;
begin
  U := dep_00705944.dep_00706090(N);
  if (U <> nil) and U.FC8.dep_00846754(U.FC8.F40) then
    begin
      W0C := U.FC8.F40.FC;
      W10 := U.FC8.F40.F10;
      W14 := U.FC8.F40.F14;
      B18 := U.FC8.F40.F18;
      W1C := U.FC8.F40.F1C;
      W20 := U.FC8.F40.F20;
      W24 := U.FC8.F40.F24;
    end
  else
  begin
    W0C := U.F50.F1C;
    W10 := U.F50.F20;
    W14 := U.F50.F24;
    B18 := False;
    W1C := 1;
    W20 := 1;
    W24 := 1;
  end;
end;
end.

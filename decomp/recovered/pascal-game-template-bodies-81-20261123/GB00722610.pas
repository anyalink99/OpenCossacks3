unit GB00722610;
interface
type
TA = class(TObject) public
  FPad: array[0..$23] of Byte; F28: Integer;
end;
TB = class(TObject) public
  FPad: array[0..$CF] of Byte; FD4, FD8: Integer;
end;
TE = class(TObject)
  procedure dep_0072DD94(A, B, C, D: Integer; var E: Integer; F: Integer);
end;
TS = class(TObject) public
  F4: TA; FPad: array[0..$23] of Byte; F2C: Boolean; FPad2: array[0..$22] of Byte; F50: TE;
  FPad3: array[0..$4F] of Byte; FA4: Integer;
  procedure dep_00720DA0;
  function dep_0071D89C: TB;
  procedure dep_007203E4;
  procedure sub_00722610;
end;
implementation
procedure TE.dep_0072DD94(A, B, C, D: Integer; var E: Integer; F: Integer); begin end;
procedure TS.dep_00720DA0; begin end;
function TS.dep_0071D89C: TB; begin Result := nil; end;
procedure TS.dep_007203E4; begin end;
procedure TS.sub_00722610;
var B: Boolean;
begin
  if F4.F28 > 0 then begin
    B := F2C;
    F2C := False;
    dep_00720DA0;
    F50.dep_0072DD94(0, 0, dep_0071D89C.FD4, dep_0071D89C.FD8, FA4, F4.F28);
    dep_007203E4;
    F2C := B;
  end;
end;
end.

unit GB00547138;
interface
type
TItem = class Pad: array[0..$18-5] of Byte; F18: Single; end;
TItemArr = array[0..1000] of TItem; PItemArr = ^TItemArr;
TL = class Pad4: Integer; F8: PItemArr; FC: Integer; end;
TR = class F4: TL; Pad8: Integer; FC: Single; Pad10: Integer; F14: Single; end;
TQF = class Pad4: Integer; end;
TQE = class Pad: array[0..$C-5] of Byte; FC: TQF; end;
TQArr = array[0..1000] of TQE; PQArr = ^TQArr;
TQL = class Pad4: Integer; F8: PQArr; end;
TX = class
  F4: TR;
  F8: TQL;
  function sub_00547138(P: Pointer; V: Single): Integer;
end;
procedure dep_0089DD90(A: Integer; P: Pointer);
implementation
procedure dep_0089DD90(A: Integer; P: Pointer); begin end;
function TX.sub_00547138(P: Pointer; V: Single): Integer;
var A: PItemArr; I: Integer;
begin
  with F4 do
    if (V >= FC) and (V < F14) then begin
      A := F4.F8;
      for I := F4.FC - 1 downto 0 do
        if V >= A^[I].F18 then begin Result := I; Break; end;
      dep_0089DD90(F8.F8^[Result].FC.Pad4, P);
    end else Result := -1;
end;
end.

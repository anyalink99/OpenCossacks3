unit GB008F05B0;
interface
type
TS = set of 0..7;
TR = record Msg: Integer; Key: Integer; Pad: Integer; Result: Integer; end;
TB = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: Boolean;
end;
TA = class(TObject)
  Pad0: array[0..$70-5] of Byte;
  F70: TB;
  F74: Byte;
  procedure dep_007171E4(Sender: TObject; var Key: Word; Shift: TS);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TA;
  procedure WMHotKey(var Msg: TR); message $0312;
end;
function dep_00473818: TS;
implementation
function dep_00473818: TS; begin Result := []; end;
procedure TA.dep_007171E4(Sender: TObject; var Key: Word; Shift: TS); begin end;
procedure TX.WMHotKey(var Msg: TR);
var K: Word;
begin
  Msg.Result := 0;
  if (F2FC <> nil) and (F2FC.F74 = 2) and F2FC.F70.F40 then begin
    if (Msg.Key >= 101) and (Msg.Key <= 102) then begin
      K := 44;
      F2FC.dep_007171E4(Self, K, dep_00473818);
    end else if Msg.Key = 103 then begin
      K := 115;
      F2FC.dep_007171E4(Self, K, dep_00473818);
    end;
  end else
    inherited;
end;
end.

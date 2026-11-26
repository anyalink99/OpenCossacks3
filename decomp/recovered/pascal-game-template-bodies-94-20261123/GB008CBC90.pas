unit GB008CBC90;
//va=8CBC90
//size=139
//sym=TX.ToolButtonDebuggerClick
//keep=@TX.ToolButtonDebuggerClick
interface
type
TY = class(TObject)
  function dep_00864A80: Boolean;
  procedure dep_00864A88(B: Boolean);
  property P: Boolean read dep_00864A80 write dep_00864A88;
end;
TC = class(TObject)
  Pad0: array[0..$60-5] of Byte;
  F60: TObject;
end;
TB = class(TObject)
  function dep_0051D710: TC;
end;
TA = class(TObject)
  function dep_0051B760: TB;
end;
TW = class(TObject)
  procedure dep_0045A5E8(B: Boolean);
end;
TX = class(TObject)
  Pad0: array[0..$378-5] of Byte;
  F378: TW;
  Pad1: array[0..$3B0-$37C-1] of Byte;
  F3B0: TA;
  function dep_008CB514: Boolean;
  procedure ToolButtonDebuggerClick(Sender: TObject);
end;
var dep_008625E4: TClass;
implementation
function TY.dep_00864A80: Boolean; begin Result := False; end;
procedure TY.dep_00864A88(B: Boolean); begin end;
function TB.dep_0051D710: TC; begin Result := nil; end;
function TA.dep_0051B760: TB; begin Result := nil; end;
procedure TW.dep_0045A5E8(B: Boolean); begin end;
function TX.dep_008CB514: Boolean; begin Result := False; end;
procedure TX.ToolButtonDebuggerClick(Sender: TObject);
begin
  if not dep_008CB514 then
    if F3B0.dep_0051B760.dep_0051D710.F60 is dep_008625E4 then
    begin
      TY(F3B0.dep_0051B760.dep_0051D710.F60).P := not TY(F3B0.dep_0051B760.dep_0051D710.F60).P;
      F378.dep_0045A5E8(TY(F3B0.dep_0051B760.dep_0051D710.F60).P);
    end;
end;
end.

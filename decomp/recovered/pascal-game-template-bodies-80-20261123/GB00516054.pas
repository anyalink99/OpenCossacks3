unit GB00516054;
interface
type
TE = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TE;
TR = record S: TS; Pad: array[0..6] of Byte; end;
T46 = class(TObject)
  Pad0: array[0..$46-4-1] of Byte;
  F46: Byte;
end;
T18 = class(TObject)
  function dep_005151E8: T46;
end;
TItem = class(TObject)
  Pad0: array[0..$18-4-1] of Byte;
  F18: T18;
  Pad1: array[0..3] of Byte;
  F20: Integer;
  Pad2: array[0..3] of Byte;
  F28: Double;
  F30: TS;
  F31: Boolean;
end;
T20 = class(TObject)
  procedure dep_0089E038(O: TItem);
end;
T24 = class(TObject)
  procedure dep_00517064(O: TItem);
end;
TX = class(TObject)
  Pad0: array[0..$20-4-1] of Byte;
  F20: T20;
  F24: T24;
  Pad1: array[0..$44-$28-1] of Byte;
  F44: Single;
  Pad2: array[0..$54-$48-1] of Byte;
  F54: array[0..255] of TR;
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12(O: TItem); virtual;
  procedure V13; virtual;
  function V14(O: TItem): Integer; virtual;
  procedure dep_00515ABC(O: TItem);
  procedure sub_00516054(O: TItem; B: Boolean; C: Boolean);
end;
implementation
procedure TX.V0; begin end;
procedure TX.V1; begin end;
procedure TX.V2; begin end;
procedure TX.V3; begin end;
procedure TX.V4; begin end;
procedure TX.V5; begin end;
procedure TX.V6; begin end;
procedure TX.V7; begin end;
procedure TX.V8; begin end;
procedure TX.V9; begin end;
procedure TX.V10; begin end;
procedure TX.V11; begin end;
procedure TX.V12(O: TItem); begin end;
procedure TX.V13; begin end;
function TX.V14(O: TItem): Integer; begin end;
function T18.dep_005151E8: T46; begin end;
procedure T20.dep_0089E038(O: TItem); begin end;
procedure T24.dep_00517064(O: TItem); begin end;
procedure TX.dep_00515ABC(O: TItem); begin end;
procedure TX.sub_00516054(O: TItem; B: Boolean; C: Boolean);
begin
  if B then
  begin
    if not (e0 in O.F30) then
    begin
      O.F30 := O.F30 + [e0];
      if e2 in O.F30 then
      begin
        O.F20 := V14(O);
        O.F28 := F44;
        V12(O);
        if C then
        begin
          F20.dep_0089E038(O);
          F24.dep_00517064(O);
        end;
      end
      else
        dep_00515ABC(O);
    end;
  end
  else if e0 in O.F30 then
  begin
    dep_00515ABC(O);
    if not O.F31 then
      if (O.F18.dep_005151E8 = nil) or not (e0 in F54[O.F18.dep_005151E8.F46].S) then
        O.F30 := O.F30 - [e0];
  end;
end;
end.

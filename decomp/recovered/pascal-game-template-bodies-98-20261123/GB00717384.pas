unit GB00717384;
interface
type TQ = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: Byte;
end;
TP = class(TObject)
  Pad0: array[0..$2BC-5] of Byte;
  F2BC: TQ;
  procedure dep_0076CF48;
end;
TA = class(TObject)
  function dep_007406D0: TP;
end;
TS = class(TObject)
  procedure dep_005DC74C;
end;
TB = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: TS;
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TB;
  Pad1: array[0..$68-$5C-1] of Byte;
  F68: TA;
  Pad2: array[0..$74-$6C-1] of Byte;
  F74: Byte;
  Pad3: array[0..$1D0-$75-1] of Byte;
  F1D0: Byte;
  procedure dep_007179A4(B: Byte);
  procedure dep_0071749C;
  procedure sub_00717384(P: Integer);
end;
function dep_008CECB0(const S: AnsiString): AnsiString;

implementation
procedure TP.dep_0076CF48; begin end;
function TA.dep_007406D0: TP; begin Result := nil; end;
procedure TS.dep_005DC74C; begin end;
procedure TX.dep_007179A4(B: Byte); begin end;
procedure TX.dep_0071749C; begin end;
function dep_008CECB0(const S: AnsiString): AnsiString; begin Result := ''; end;
procedure TX.sub_00717384(P: Integer);
var SA: Pointer absolute Self;
begin
  try
    if (F74 = 2) and (F68 <> nil) and (F68.dep_007406D0 <> nil) then
    begin
      F68.dep_007406D0.dep_0076CF48;
      if F68.dep_007406D0.F2BC <> nil then F68.dep_007406D0.F2BC.F190 := 0;
    end;
    if F58 <> nil then F58.F34.dep_005DC74C;
    dep_007179A4(F1D0);
  except
    dep_008CECB0('OnException: Resize');
    dep_0071749C;
  end;
end;
end.

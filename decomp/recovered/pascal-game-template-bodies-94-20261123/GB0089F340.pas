unit GB0089F340;
interface
type
TD0042861C = class(TObject)
  constructor dep_0042861C(P: Pointer);
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6(const Offset: Int64; Origin: Byte); virtual;
  procedure dep_00428730(const S: AnsiString);
end;
TD0042861CC = class of TD0042861C;
TD008986C0 = class(TObject)
  constructor dep_008986C0;
  procedure dep_0089917C(S: TD0042861C);
  function dep_008990A4(P: Pointer): Pointer;
end;
TD008986C0C = class of TD008986C0;
TI = class(TObject)
  Pad0: array[0..$318-5] of Byte;
  F318, F31C: Integer;
  function dep_0089EDC4: AnsiString;
  procedure dep_0089EDDC(P: Pointer);
  procedure dep_0089EF84(V: Int64);
  procedure dep_0089EFC4(V: Int64);
  procedure dep_0047916C;
end;
TN = class(TObject)
  procedure dep_00895878;
  procedure dep_00898270(P: Pointer; Q: Pointer);
end;
TM = class(TObject)
  Pad0: array[0..$8-5] of Byte;
  F8: TN;
end;
TX = class(TObject)
  Pad0: array[0..$314-5] of Byte;
  F314: TM;
  procedure sub_0089F340(D: Integer);
end;
function dep_0089ED84: TI;
var
  dep_00422D78: TD0042861CC;
  dep_00894E68: TD008986C0C;
implementation
constructor TD0042861C.dep_0042861C(P: Pointer); begin end;
procedure TD0042861C.V0; begin end;
procedure TD0042861C.V1; begin end;
procedure TD0042861C.V2; begin end;
procedure TD0042861C.V3; begin end;
procedure TD0042861C.V4; begin end;
procedure TD0042861C.V5; begin end;
procedure TD0042861C.V6(const Offset: Int64; Origin: Byte); begin end;
procedure TD0042861C.dep_00428730(const S: AnsiString); begin end;
constructor TD008986C0.dep_008986C0; begin end;
procedure TD008986C0.dep_0089917C(S: TD0042861C); begin end;
function TD008986C0.dep_008990A4(P: Pointer): Pointer; begin Result := nil; end;
function TI.dep_0089EDC4: AnsiString; begin end;
procedure TI.dep_0089EDDC(P: Pointer); begin end;
procedure TI.dep_0089EF84(V: Int64); begin end;
procedure TI.dep_0089EFC4(V: Int64); begin end;
procedure TI.dep_0047916C; begin end;
procedure TN.dep_00895878; begin end;
procedure TN.dep_00898270(P: Pointer; Q: Pointer); begin end;
function dep_0089ED84: TI; begin Result := nil; end;
procedure TX.sub_0089F340(D: Integer);
var L: TD008986C0; S: TD0042861C; P: Pointer;
begin
  if (F314 <> nil) and (F314.F8 <> nil) then begin
    S := dep_00422D78.dep_0042861C(nil);
    S.dep_00428730(dep_0089ED84.dep_0089EDC4);
    L := dep_00894E68.dep_008986C0;
    S.V6(0, 0);
    L.dep_0089917C(S);
    P := L.dep_008990A4(nil);
    F314.F8.dep_00895878;
    F314.F8.dep_00898270(P, nil);
    L.Free;
    S.Free;
  end;
    dep_0089ED84.dep_0089EDDC(nil);
    with dep_0089ED84 do begin
      F318 := 0;
      F31C := F318;
    end;
    dep_0089ED84.dep_0089EF84(0);
    dep_0089ED84.dep_0089EFC4(0);
    dep_0089ED84.dep_0047916C;
end;
end.

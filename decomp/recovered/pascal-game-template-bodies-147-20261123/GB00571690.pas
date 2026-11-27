unit GB00571690;
interface
uses GC00571690;
type
TObj = class
  function dep_004CA428: TVec4;
  function dep_004CA360: TVec4;
end;
TSnd = class
  Pad0: array[0..$20-5] of Byte;
  F20: Single; F24: Single; F28: Single; F2C: Single; F30: Single;
  Pad1: array[0..$44-$34-1] of Byte;
  F44: Integer;
end;
TQ = class
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TSrc = class
  Pad0: array[0..$18-5] of Byte;
  F18: TSnd;
  F1C: Cardinal;
  function dep_00516F68: Boolean;
  function dep_004CC5C8: TObj;
  procedure dep_00516D1C(const V: TVec4; var I: Integer);
  function dep_00516F2C: Boolean;
  function dep_00516FA4: TQ;
end;
TX00571690 = class
  Pad0: array[0..$C-5] of Byte;
  FC: TObj;
  Pad1: array[0..$78-$10-1] of Byte;
  F78: Single; F7C: Single;
  procedure dep_00515C48(P: TSrc);
  procedure sub_00571690(P: TSrc);
end;
function dep_00570F40: Boolean;
procedure dep_00570C78;
function dep_004A257C(const A, B: TVec4): TVec4;
function dep_004A3224(const V: TVec4): Single;
procedure dep_004A35F4(var V: TVec4; S: Single);
procedure dep_00571114(const V: TVec4; var R: TVec4);
function dep_005725CC(P: TObject): Boolean;
implementation
function TObj.dep_004CA428: TVec4; begin end;
function TObj.dep_004CA360: TVec4; begin end;
function TSrc.dep_00516F68: Boolean; begin Result := False; end;
function TSrc.dep_004CC5C8: TObj; begin Result := nil; end;
procedure TSrc.dep_00516D1C(const V: TVec4; var I: Integer); begin end;
function TSrc.dep_00516F2C: Boolean; begin Result := False; end;
function TSrc.dep_00516FA4: TQ; begin Result := nil; end;
procedure TX00571690.dep_00515C48(P: TSrc); begin end;
function dep_00570F40: Boolean; begin Result := False; end;
procedure dep_00570C78; begin end;
function dep_004A257C(const A, B: TVec4): TVec4; begin end;
function dep_004A3224(const V: TVec4): Single; begin Result := 0; end;
procedure dep_004A35F4(var V: TVec4; S: Single); begin end;
procedure dep_00571114(const V: TVec4; var R: TVec4); begin end;
function dep_005725CC(P: TObject): Boolean; begin Result := False; end;
procedure TX00571690.sub_00571690(P: TSrc);
var L: Single; I, State: Integer; Pos, Vel, D: TVec4;
begin
  dep_00570F40;
  dep_009034F8(P.F1C, $1010, @State);
  if State = $1012 then begin
    P.dep_00516F68;
    if P.dep_004CC5C8 <> nil then begin
      D := dep_004A257C(P.dep_004CC5C8.dep_004CA428, FC.dep_004CA428);
      D.Y := D.Y * F7C;
      L := dep_004A3224(D);
      if L > dep_008F4BD4 then begin
        dep_004A35F4(D, 1 / L);
        Pos.X := FC.dep_004CA428.X + D.X * L * F78;
        Pos.Y := FC.dep_004CA428.Y + D.Y * L * F78;
        Pos.Z := FC.dep_004CA428.Z + D.Z * L * F78;
      end
      else Pos := P.dep_004CC5C8.dep_004CA428;
      Vel := P.dep_004CC5C8.dep_004CA360;
    end
    else begin
      Pos := dep_008F4B34;
      Vel := dep_008F4B34;
    end;
    dep_00571114(Pos, Pos);
    dep_00571114(Vel, Vel);
    P.dep_00516D1C(FC.dep_004CA428, I);
    dep_009034F4(P.F1C, $1004, @Pos); dep_00570C78;
    dep_009034F4(P.F1C, $1005, @Vel); dep_00570C78;
    dep_009034EC(P.F1C, $1021, 1); dep_00570C78;
    dep_009034EC(P.F1C, $1003, 1); dep_00570C78;
    dep_009034EC(P.F1C, $1020, P.F18.F20); dep_00570C78;
    dep_009034EC(P.F1C, $1023, P.F18.F24); dep_00570C78;
    dep_009034EC(P.F1C, $1001, P.F18.F28); dep_00570C78;
    dep_009034EC(P.F1C, $1002, P.F18.F2C); dep_00570C78;
    dep_009034EC(P.F1C, $1022, P.F18.F30); dep_00570C78;
    dep_009034EC(P.F1C, $100A, I / 255); dep_00570C78;
  end
  else if P.dep_00516F2C then begin
    if (P.F18.F44 > 1) or not dep_005725CC(P.dep_00516FA4.FC) then begin
      if P.dep_00516F68 then dep_00903510(P.F1C)
      else dep_00515C48(P);
    end
    else dep_00515C48(P);
  end
  else dep_00515C48(P);
end;
end.

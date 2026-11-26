unit GB00821254;
interface
type
TVec3 = record X, Y, Z: Single; end;
TFC = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Boolean;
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
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  function V18: Boolean; virtual;
end;
TP = class(TObject)
  F4: Integer;
  F8: TVec3;
  Pad0: array[0..$61-$14-1] of Byte;
  F61: Byte;
end;
TE = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TFC;
  procedure dep_0081F6F8(P: TP);
  function dep_0081F818(const V: TVec3): Single;
end;
TEArr = array[0..1000] of TE;
PEArr = ^TEArr;
T158 = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: Integer;
  procedure dep_0089DD90(O: TFC);
end;
T15C = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  procedure dep_004AA7AC(S: Single);
end;
T1C = class(TObject)
  Pad0: array[0..$158-5] of Byte;
  F158: T158;
  F15C: T15C;
end;
TX = class(TObject)
  F4: Integer;
  F8: PEArr;
  FC: Integer;
  Pad0: array[0..$1C-$10-1] of Byte;
  F1C: T1C;
  procedure sub_00821254(P: TP);
end;
implementation
procedure TFC.V0; begin end;
procedure TFC.V1; begin end;
procedure TFC.V2; begin end;
procedure TFC.V3; begin end;
procedure TFC.V4; begin end;
procedure TFC.V5; begin end;
procedure TFC.V6; begin end;
procedure TFC.V7; begin end;
procedure TFC.V8; begin end;
procedure TFC.V9; begin end;
procedure TFC.V10; begin end;
procedure TFC.V11; begin end;
procedure TFC.V12; begin end;
procedure TFC.V13; begin end;
procedure TFC.V14; begin end;
procedure TFC.V15; begin end;
procedure TFC.V16; begin end;
procedure TFC.V17; begin end;
function TFC.V18: Boolean; begin Result := False; end;
procedure TE.dep_0081F6F8(P: TP); begin end;
function TE.dep_0081F818(const V: TVec3): Single; begin Result := 0; end;
procedure T158.dep_0089DD90(O: TFC); begin end;
procedure T15C.dep_004AA7AC(S: Single); begin end;
procedure TX.sub_00821254(P: TP);
var
  I: Integer;
  E: TE;
begin I := I; I := I; P := P;
  if FC <> 0 then
    case P.F61 of
      1:
        for I := FC - 1 downto 0 do begin
          E := F8[I];
          if E.FC.F64 then E.dep_0081F6F8(P);
        end;
      2..4: begin
        if FC > F1C.F15C.F10 then begin
          F1C.F15C.F10 := FC;
          F1C.F158.F14 := F1C.F15C.F10;
        end;
        case P.F61 of
          3:
            for I := FC - 1 downto 0 do begin
              E := F8[I];
              if E.FC.F64 then
                if not E.FC.V18 then
                  E.dep_0081F6F8(P)
                else begin
                  F1C.F158.dep_0089DD90(E.FC);
                  F1C.F15C.dep_004AA7AC(E.dep_0081F818(P.F8) + 1);
                end;
            end;
          2:
            for I := FC - 1 downto 0 do begin
              E := F8[I];
              if E.FC.F64 then begin
                F1C.F158.dep_0089DD90(E.FC);
                F1C.F15C.dep_004AA7AC(E.dep_0081F818(P.F8) + 1);
              end;
            end;
          4:
            for I := FC - 1 downto 0 do begin
              E := F8[I];
              if E.FC.F64 then begin
                F1C.F158.dep_0089DD90(E.FC);
                F1C.F15C.dep_004AA7AC(-1 - E.dep_0081F818(P.F8));
              end;
            end;
        end;
      end;
    end;
end;
end.

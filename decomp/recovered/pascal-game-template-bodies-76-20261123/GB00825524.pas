unit GB00825524;
interface
type
TVec3 = record X, Y, Z: Single; end;
TA = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TVec3;
  Pad1: array[0..$4C] of Byte;
  F61: Byte;
end;
TC = class(TObject)
  procedure V0; virtual; procedure V1; virtual; procedure V2; virtual; procedure V3; virtual; procedure V4; virtual;
  procedure V5; virtual; procedure V6; virtual; procedure V7; virtual; procedure V8; virtual; procedure V9; virtual;
  procedure V10; virtual; procedure V11; virtual; procedure V12; virtual; procedure V13; virtual; procedure V14; virtual;
  procedure V15; virtual; procedure V16; virtual; procedure V17; virtual;
  function V18: Boolean; virtual;
public
  Pad0: array[0..$5F] of Byte;
  F64: Boolean;
end;
TO_ = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TC;
  procedure dep_0081F6F8(A: TA);
  function dep_0081F818(const V: TVec3): Single;
end;
TArr = array[0..0] of TO_;
PArr = ^TArr;
TL = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: PArr;
  FC: Integer;
end;
TL2 = class(TObject)
  Pad0: array[0..$F] of Byte;
  F14: Integer;
  procedure dep_0089DD90(O: TObject);
end;
TL3 = class(TObject)
  Pad0: array[0..$B] of Byte;
  F10: Integer;
  procedure dep_004AA7AC(S: Single);
end;
TV = class(TObject)
  Pad0: array[0..$BF] of Byte;
  FC4: TL;
  Pad1: array[0..$8F] of Byte;
  F158: TL2;
  F15C: TL3;
  function dep_004C9D90: Integer;
  procedure sub_00825524(A: TA);
end;
implementation
procedure TC.V0; begin end; procedure TC.V1; begin end; procedure TC.V2; begin end; procedure TC.V3; begin end; procedure TC.V4; begin end;
procedure TC.V5; begin end; procedure TC.V6; begin end; procedure TC.V7; begin end; procedure TC.V8; begin end; procedure TC.V9; begin end;
procedure TC.V10; begin end; procedure TC.V11; begin end; procedure TC.V12; begin end; procedure TC.V13; begin end; procedure TC.V14; begin end;
procedure TC.V15; begin end; procedure TC.V16; begin end; procedure TC.V17; begin end;
function TC.V18: Boolean; begin Result := False; end;
procedure TO_.dep_0081F6F8(A: TA); begin end;
function TO_.dep_0081F818(const V: TVec3): Single; begin Result := 0; end;
procedure TL2.dep_0089DD90(O: TObject); begin end;
procedure TL3.dep_004AA7AC(S: Single); begin end;
function TV.dep_004C9D90: Integer; begin Result := 0; end;
{$R-}
procedure TV.sub_00825524(A: TA);
var I: Integer; O, O1: TO_;
begin
  case A.F61 of
    1:
      for I := FC4.FC - 1 downto 0 do begin
        O := FC4.F8^[I];
        if O.FC.F64 then
          O.dep_0081F6F8(A);
      end;
    2..4: begin
      if dep_004C9D90 + FC4.FC > F15C.F10 then begin
        I := dep_004C9D90 + FC4.FC;
        F15C.F10 := I;
        F158.F14 := I;
      end;
      case A.F61 of
        3:
          for I := FC4.FC - 1 downto 0 do begin
            O := FC4.F8^[I];
            if O.FC.F64 then
              if not O.FC.V18 then
                O.dep_0081F6F8(A)
              else begin
                F158.dep_0089DD90(O.FC);
                F15C.dep_004AA7AC(O.dep_0081F818(A.F8) + 1);
              end;
          end;
        2:
          for I := FC4.FC - 1 downto 0 do begin
            O1 := FC4.F8^[I];
            if O1.FC.F64 then begin
              F158.dep_0089DD90(O1.FC);
              F15C.dep_004AA7AC(O1.dep_0081F818(A.F8) + 1);
            end;
          end;
        4:
          for I := FC4.FC - 1 downto 0 do begin
            O1 := FC4.F8^[I];
            if O1.FC.F64 then begin
              F158.dep_0089DD90(O1.FC);
              F15C.dep_004AA7AC(-1 - O1.dep_0081F818(A.F8));
            end;
          end;
      end;
    end;
  end;
end;
end.

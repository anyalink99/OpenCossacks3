unit GB00742EC8;
interface
type
TV3 = record X, Y, Z: Single; end;
TBig = record A: array[0..31] of Integer; end;
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$10C-5] of Byte;
  F10C: Single;
  Pad1: array[0..$130-$110-1] of Byte;
  F130: Byte;
  F131: Boolean;
  Pad2: array[0..1] of Byte;
  F134: TV3;
  F140: TV3;
  F14C: Byte;
  F14D: TS;
  Pad4: array[0..1] of Byte;
  F150: Integer;
  F154: TBig;
  F1D4: TV3;
  F1E0: TV3;
  F1EC: TV3;
  F1F8: TV3;
  F204: TV3;
  function dep_00743ED8(var I: Integer; var B: TBig; var A0, A1, A2, A3: TV3): Boolean;
  function dep_007444F4(const A, B: TV3): TV3;
  function dep_007446FC(const A: TV3; R: TV3): Boolean;
  function dep_0074452C(const A, B: TV3): TV3;
  function dep_0074476C(const A: TV3; R: TV3): Boolean;
  function dep_00744904(const A, B, C: TV3; var R: TV3): Boolean;
  function dep_007449B0(const A: TV3; var R: TV3): Boolean;
  function dep_00744564(const A: TV3): TV3;
  function dep_007447C8(const A, B, C: TV3; D: TV3): Boolean;
  function dep_00743E24(I: Integer): Integer;
  procedure sub_00742EC8;
end;
function dep_004A3950(const A, B: TV3): Single;
function dep_004A59E8(const P, A, B: TV3): Single;

implementation
function TX.dep_00743ED8(var I: Integer; var B: TBig; var A0, A1, A2, A3: TV3): Boolean; begin Result := False; end;
function TX.dep_007444F4(const A, B: TV3): TV3; begin end;
function TX.dep_007446FC(const A: TV3; R: TV3): Boolean; begin Result := False; end;
function TX.dep_0074452C(const A, B: TV3): TV3; begin end;
function TX.dep_0074476C(const A: TV3; R: TV3): Boolean; begin Result := False; end;
function TX.dep_00744904(const A, B, C: TV3; var R: TV3): Boolean; begin Result := False; end;
function TX.dep_007449B0(const A: TV3; var R: TV3): Boolean; begin Result := False; end;
function TX.dep_00744564(const A: TV3): TV3; begin end;
function TX.dep_007447C8(const A, B, C: TV3; D: TV3): Boolean; begin Result := False; end;
function TX.dep_00743E24(I: Integer): Integer; begin Result := 0; end;
function dep_004A3950(const A, B: TV3): Single; begin Result := 0; end;
function dep_004A59E8(const P, A, B: TV3): Single; begin Result := 0; end;
procedure TX.sub_00742EC8;
var
  I: Integer;
  D: Single;
  Best: Single;
  V0: TV3;
  V1: TV3;
  V3: TV3;
  V4: TV3;
  V2: TV3;
  Big: TBig;
begin
  F14C := 0;
  F14D := [];
  F150 := 0;
  Best := 3.4E38;
  I := 0;
  while dep_00743ED8(I, Big, V0, V1, V3, V4) do
  begin
    if dep_004A59E8(V0, F134, F140) <= 1.01 * F10C then
    begin
      if F130 = 3 then
      begin
        if dep_007446FC(dep_007444F4(V0, V1), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 3;
            F14D := [0];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_007446FC(dep_007444F4(V0, V3), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 3;
            F14D := [1];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_007446FC(dep_007444F4(V0, V4), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 3;
            F14D := [2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
      end
      else if F130 = 1 then
      begin
        if dep_0074476C(dep_0074452C(V0, V1), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [0];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_0074476C(dep_0074452C(V0, V3), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [1];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_0074476C(dep_0074452C(V0, V4), V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_00744904(V0, V1, V3, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [0, 1];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_00744904(V0, V3, V4, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [1, 2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_00744904(V0, V4, V1, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [0, 2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_007449B0(V0, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 1;
            F14D := [0, 1, 2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
      end
      else if F130 = 2 then
      begin
        if dep_007447C8(dep_00744564(V1), V1, V0, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 2;
            F14D := [0];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_007447C8(dep_00744564(V3), V3, V0, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 2;
            F14D := [1];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
        if dep_007447C8(dep_00744564(V4), V4, V0, V2) then
        begin
          D := dep_004A3950(V0, V2);
          if Best > D then
          begin
            Best := D;
            F150 := dep_00743E24(I - 1);
            F14C := 2;
            F14D := [2];
            F154 := Big;
            F1D4 := V0;
            F1E0.X := V1.X;
            F1E0.Y := V1.Y;
            F1E0.Z := V1.Z;
            F1EC := V3;
            F1F8 := V4;
            F204 := V2;
          end;
        end;
      end;
    end;
  end;
  if F131 then
    F150 := 0;
end;
end.

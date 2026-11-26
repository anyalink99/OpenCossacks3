unit GB007C5368;
interface
type
TA4 = class(TObject)
  procedure dep_00568C48(I: Integer);
  procedure dep_00568C20(V: Integer);
end;
TC8 = class(TObject)
  Pad0: array[0..$20-$4-1] of Byte;
  F20: Integer;
  function dep_00846754(V: Integer): Boolean;
end;
TP = class(TObject)
  Pad0: array[0..$C-$4-1] of Byte;
  FC: Integer;
  F10: Boolean;
  Pad1: array[0..$14-$11-1] of Byte;
  F14: Integer;
  function dep_0083E2E0: Integer;
  function dep_0083E290(I: Integer): Boolean;
end;
TV007C5368 = class(TObject)
  Pad0: array[0..$A4-$4-1] of Byte;
  FA4: TA4;
  Pad1: array[0..$C8-$A8-1] of Byte;
  FC8: TC8;
  procedure dep_007C74E8(V: Integer);
  procedure sub_007C5368(P: TP);
end;
function dep_00403A0C(N: Integer): Integer;
implementation
procedure TA4.dep_00568C48(I: Integer); begin end;
procedure TA4.dep_00568C20(V: Integer); begin end;
function TC8.dep_00846754(V: Integer): Boolean; begin Result := False; end;
function TP.dep_0083E2E0: Integer; begin Result := 0; end;
function TP.dep_0083E290(I: Integer): Boolean; begin Result := False; end;
procedure TV007C5368.dep_007C74E8(V: Integer); begin end;
function dep_00403A0C(N: Integer): Integer; begin Result := 0; end;
procedure TV007C5368.sub_007C5368(P: TP);
var N, R, K, I: Integer;
begin
  if (P <> nil) and FC8.dep_00846754(FC8.F20) then
  begin
    dep_007C74E8(P.FC);
    FA4.dep_00568C48(0);
    FA4.dep_00568C20(P.F14);
    if P.F10 then
    begin
      N := 0;
      for I := 0 to P.dep_0083E2E0 - 1 do
        if P.dep_0083E290(I) then Inc(N);
      R := dep_00403A0C(N);
      K := 0;
      for I := 0 to P.dep_0083E2E0 - 1 do
      begin
        if K = R then
        begin
          FA4.dep_00568C48(I);
          Break;
        end;
        if P.dep_0083E290(I) then Inc(K);
      end;
    end;
  end;
end;
end.

unit GB004EC3F0;
{$G+}
interface
uses GC004EC3F0;
type
TPl = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: array[0..3] of Single;
end;
TP = class(TObject)
  Pad0: array[0..$64-5] of Byte;
  F64: Pointer;
end;
TProc = procedure of object;
TX = class(TObject)
  Pad0: array[0..$34-5] of Byte;
  F34: Byte;
  Pad1: array[0..$78-$35-1] of Byte;
  F78: TProc;
  function dep_004EC2A0: TPl;
  function dep_004EC2E0: TPl;
  function dep_004EC320: TPl;
  function dep_004EC360: TPl;
  procedure sub_004EC3F0(P: TP; Mode: Integer);
end;
procedure dep_0088FACC(A: Pointer; B: Integer);
procedure dep_004AFE5C(C, N, V: Cardinal); stdcall;
procedure dep_004AFE54(C, N: Cardinal; V: Pointer); stdcall;
procedure dep_004AFB8C(C: Cardinal); stdcall;
implementation
procedure dep_0088FACC(A: Pointer; B: Integer); begin end;
procedure dep_004AFE5C(C, N, V: Cardinal); stdcall; begin end;
procedure dep_004AFE54(C, N: Cardinal; V: Pointer); stdcall; begin end;
procedure dep_004AFB8C(C: Cardinal); stdcall; begin end;
function TX.dep_004EC2A0: TPl; begin Result := nil; end;
function TX.dep_004EC2E0: TPl; begin Result := nil; end;
function TX.dep_004EC320: TPl; begin Result := nil; end;
function TX.dep_004EC360: TPl; begin Result := nil; end;
procedure TX.sub_004EC3F0(P: TP; Mode: Integer);
begin
  if Mode = 0 then dep_0088FACC(P.F64, F34);
  if Assigned(F78) then F78
  else
  case F34 of
    0: ;
    1: begin
      dep_004AFE5C($2000, $2500, $2401);
      dep_004AFE5C($2001, $2500, $2401);
      dep_004AFE54($2000, $2501, @dep_004EC2A0.F1C);
      dep_004AFE54($2001, $2501, @dep_004EC2E0.F1C);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
    end;
    2: begin
      dep_004AFE5C($2000, $2500, $2400);
      dep_004AFE5C($2001, $2500, $2400);
      dep_004AFE54($2000, $2502, @dep_004EC2A0.F1C);
      dep_004AFE54($2001, $2502, @dep_004EC2E0.F1C);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
    end;
    3: begin
      dep_004AFE5C($2000, $2500, $2402);
      dep_004AFE5C($2001, $2500, $2402);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
    end;
    4, 8: if dep_00901B51 then begin
      dep_004AFE5C($2000, $2500, $8512);
      dep_004AFE5C($2001, $2500, $8512);
      dep_004AFE5C($2002, $2500, $8512);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
      dep_004AFB8C($C62);
    end;
    5, 6: if dep_00901B51 then begin
      dep_004AFE5C($2000, $2500, $8511);
      dep_004AFE5C($2001, $2500, $8511);
      dep_004AFE5C($2002, $2500, $8511);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
      dep_004AFB8C($C62);
    end;
    7: begin
      dep_004AFE5C($2000, $2500, $2400);
      dep_004AFE5C($2001, $2500, $2400);
      dep_004AFE5C($2002, $2500, $2400);
      dep_004AFE5C($2003, $2500, $2400);
      dep_004AFE54($2000, $2502, @dep_004EC2A0.F1C);
      dep_004AFE54($2001, $2502, @dep_004EC2E0.F1C);
      dep_004AFE54($2002, $2502, @dep_004EC320.F1C);
      dep_004AFE54($2003, $2502, @dep_004EC360.F1C);
      dep_004AFB8C($C60);
      dep_004AFB8C($C61);
      dep_004AFB8C($C62);
      dep_004AFB8C($C63);
    end;
  end;
end;
end.

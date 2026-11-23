unit GB0053464C;
interface
type
TW0053464C_0 = class;
TW0053464C_1 = class;
TV0053464C = class;
TW0053464C_0 = class(TObject)
  function dep_0051F3F4: Boolean;
  function dep_0051F3C8: Boolean;
end;
TW0053464C_1 = class(TObject)
  function dep_0051F3F4: Boolean;
  function dep_0051F3C8: Boolean;
end;
TV0053464C = class(TObject)
  procedure dep_00534818(P0: TObject; P1: TObject);
  procedure dep_005339C0(P0: TObject; P1: TObject);
  procedure dep_005346AC(P0: TObject; P1: TObject);
  procedure sub_0053464C(A: TW0053464C_0; B: TW0053464C_1);
end;
implementation
function TW0053464C_0.dep_0051F3F4: Boolean;
begin Result := False; end;
function TW0053464C_0.dep_0051F3C8: Boolean;
begin Result := False; end;
function TW0053464C_1.dep_0051F3F4: Boolean;
begin Result := False; end;
function TW0053464C_1.dep_0051F3C8: Boolean;
begin Result := False; end;
procedure TV0053464C.dep_00534818(P0: TObject; P1: TObject);
begin end;
procedure TV0053464C.dep_005339C0(P0: TObject; P1: TObject);
begin end;
procedure TV0053464C.dep_005346AC(P0: TObject; P1: TObject);
begin end;
procedure TV0053464C.sub_0053464C(A: TW0053464C_0; B: TW0053464C_1);
begin
  if (A.dep_0051F3F4) and (B.dep_0051F3F4) then begin
dep_00534818(A, B);
end else begin
if (A.dep_0051F3C8) and (B.dep_0051F3C8) then begin
dep_005339C0(A, B);
end else begin
dep_005346AC(A, B);
end;
end;
end;
end.

unit GB0064BB60;
interface
type
TRF = (rfReplaceAll, rfIgnoreCase);
TReplaceFlags = set of TRF;
TG = class(TObject)
  function dep_007C74C8: string;
  procedure dep_007C74E8(const S: string);
  function dep_007CCC18: Integer;
  function dep_007CCE00(I: Integer): TG;
end;
TX = class(TObject)
  procedure Outer(const Old, New: string); stdcall;
end;
function dep_0064BAF4(A, B: string): Boolean; stdcall;
function dep_00412404(const S, OldPattern, NewPattern: string; Flags: TReplaceFlags): string;
implementation
function TG.dep_007C74C8: string; begin Result := ''; end;
procedure TG.dep_007C74E8(const S: string); begin end;
function TG.dep_007CCC18: Integer; begin Result := 0; end;
function TG.dep_007CCE00(I: Integer): TG; begin Result := nil; end;
function dep_0064BAF4(A, B: string): Boolean; stdcall; begin Result := False; end;
function dep_00412404(const S, OldPattern, NewPattern: string; Flags: TReplaceFlags): string; begin Result := ''; end;
procedure TX.Outer(const Old, New: string);
  procedure sub_0064BB60(O: TG);
  var I: Integer;
  begin
    if O <> nil then
      if dep_0064BAF4(O.dep_007C74C8, Old) then begin
        O.dep_007C74E8(dep_00412404(O.dep_007C74C8, Old, New, [rfReplaceAll, rfIgnoreCase]));
        for I := O.dep_007CCC18 - 1 downto 0 do sub_0064BB60(O.dep_007CCE00(I));
      end;
  end;
begin
  sub_0064BB60(nil);
end;
end.

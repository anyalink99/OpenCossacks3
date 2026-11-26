unit GB008EED3C;
interface
type
TB = class(TObject)
  function dep_0057C964: Byte;
  procedure dep_0057D2C0;
  procedure dep_0057D3E4(W, H: Integer);
  procedure dep_0057D2F4;
end;
TA = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: TB;
  procedure dep_00717384(Sender: TObject);
end;
TX = class(TObject)
  Pad0: array[0..$2FC-5] of Byte;
  F2FC: TA;
  function dep_0048B57C: Integer;
  function dep_0048B538: Integer;
  function dep_00492324: Integer;
  procedure sub_008EED3C(Sender: TObject);
end;
implementation
function TB.dep_0057C964: Byte; begin Result := 0; end;
procedure TB.dep_0057D2C0; begin end;
procedure TB.dep_0057D3E4(W, H: Integer); begin end;
procedure TB.dep_0057D2F4; begin end;
procedure TA.dep_00717384(Sender: TObject); begin end;
function TX.dep_0048B57C: Integer; begin Result := 0; end;
function TX.dep_0048B538: Integer; begin Result := 0; end;
function TX.dep_00492324: Integer; begin Result := 0; end;
function dep_00408EAC(H, Id: Integer): Integer; stdcall; begin Result := 0; end;
function dep_00408CE4(H, Id, A, B: Integer): Integer; stdcall; begin Result := 0; end;
procedure TX.sub_008EED3C(Sender: TObject);
begin
  if F2FC <> nil then begin
    if (F2FC.F54 <> nil) and (F2FC.F54.dep_0057C964 = 1) then begin
      F2FC.F54.dep_0057D2C0;
      F2FC.F54.dep_0057D3E4(dep_0048B538, dep_0048B57C);
      F2FC.F54.dep_0057D2F4;
      F2FC.dep_00717384(Sender);
    end;
    dep_00408EAC(dep_00492324, 101);
    dep_00408EAC(dep_00492324, 102);
    dep_00408EAC(dep_00492324, 103);
    dep_00408CE4(dep_00492324, 101, 0, 44);
    dep_00408CE4(dep_00492324, 102, 1, 44);
    dep_00408CE4(dep_00492324, 103, 1, 115);
  end;
end;
end.
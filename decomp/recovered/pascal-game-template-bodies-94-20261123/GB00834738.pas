unit GB00834738;
interface
type
TB = class(TObject)
  function dep_004C9D90: Integer;
  function dep_004C9D70(I: Integer): TObject;
end;
TV = class(TObject)
  procedure v0; virtual;
  procedure v1; virtual;
  procedure Assign(Source: TObject); virtual;
  procedure dep_00833A58(P: TObject);
end;
TX = class(TB)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Boolean; FA5: Boolean; FA6: Boolean;
  procedure dep_004CAB18(Source: TB);
  procedure dep_00834890;
  function dep_00834564: TObject;
  procedure dep_0083456C(P: TObject);
  function dep_00834800: TV;
  procedure Assign(Source: TB);
end;
TXC = class of TX;
TVC = class of TV;
var
  dep_00833040: TXC;
  dep_00832BEC: TVC;
implementation
function TB.dep_004C9D90: Integer; begin Result := 0; end;
function TB.dep_004C9D70(I: Integer): TObject; begin Result := nil; end;
procedure TV.v0; begin end;
procedure TV.v1; begin end;
procedure TV.Assign(Source: TObject); begin end;
procedure TV.dep_00833A58(P: TObject); begin end;
procedure TX.dep_004CAB18(Source: TB); begin end;
procedure TX.dep_00834890; begin end;
function TX.dep_00834564: TObject; begin Result := nil; end;
procedure TX.dep_0083456C(P: TObject); begin end;
function TX.dep_00834800: TV; begin Result := nil; end;
procedure TX.Assign(Source: TB);
var I: Integer; V: TV;
begin
  dep_004CAB18(Source);
  if Source is dep_00833040 then begin
    dep_00834890;
    dep_0083456C(TX(Source).dep_00834564);
    for I := 0 to TX(Source).dep_004C9D90 - 1 do
      if Source.dep_004C9D70(I) is dep_00832BEC then begin
        V := dep_00834800;
        V.Assign(Source.dep_004C9D70(I));
        V.dep_00833A58(dep_00834564);
      end;
    with TX(Source) do begin
      Self.FA4 := FA4;
      Self.FA5 := FA5;
      Self.FA6 := FA6;
    end;
  end;
end;
end.

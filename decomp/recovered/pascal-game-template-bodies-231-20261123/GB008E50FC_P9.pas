unit GB008E50FC_P9;

{ Restores the System/SysUtils/Forms routines this unit patched with a 6-byte
  `push <hook>; ret` redirection: each saved record holds the patched address and
  its original first bytes. }

interface

type
  TCodePatch = record
    Address: Pointer;
    Code: array[0..5] of Byte;
  end;

var
  dep_00905EF4: TCodePatch;
  dep_00905F00: TCodePatch;
  dep_00905F0C: TCodePatch;
  dep_00905F18: TCodePatch;
  dep_00905F24: TCodePatch;
  dep_00905F30: TCodePatch;
  dep_00905F3C: TCodePatch;
  dep_00905F48: TCodePatch;
  dep_00905F54: TCodePatch;
  dep_00905F60: TCodePatch;
  dep_00905F6C: Pointer;
  dep_00905CDC: Pointer;

{ address getters of compiler-magic System routines }
function dep_008E50C4: Pointer;
function dep_008E50CC: Pointer;
function dep_008E50D4: Pointer;
function dep_008E50DC: Pointer;
function dep_008E50E4: Pointer;
function dep_008E50EC: Pointer;
function dep_008E50F4: Pointer;
{ writes Saved.Code back over Saved.Address }
procedure dep_008E5060(Routine: Pointer; Saved: TCodePatch);
procedure dep_0040E330;
procedure dep_0047CB7C;
procedure dep_00412540;

procedure sub_008E50FC;

implementation

function dep_008E50C4: Pointer;
begin
  Result := nil;
end;

function dep_008E50CC: Pointer;
begin
  Result := nil;
end;

function dep_008E50D4: Pointer;
begin
  Result := nil;
end;

function dep_008E50DC: Pointer;
begin
  Result := nil;
end;

function dep_008E50E4: Pointer;
begin
  Result := nil;
end;

function dep_008E50EC: Pointer;
begin
  Result := nil;
end;

function dep_008E50F4: Pointer;
begin
  Result := nil;
end;

procedure dep_008E5060(Routine: Pointer; Saved: TCodePatch);
begin
end;

procedure dep_0040E330;
begin
end;

procedure dep_0047CB7C;
begin
end;

procedure dep_00412540;
begin
end;

procedure sub_008E50FC;
begin
  dep_008E5060(dep_008E50C4, dep_00905EF4);
  dep_008E5060(dep_008E50D4, dep_00905F0C);
  dep_008E5060(dep_008E50DC, dep_00905F18);
  dep_008E5060(dep_008E50E4, dep_00905F24);
  dep_00905CDC := dep_00905F6C;
  dep_008E5060(dep_008E50CC, dep_00905F00);
  dep_008E5060(dep_008E50EC, dep_00905F30);
  dep_008E5060(dep_008E50F4, dep_00905F3C);
  dep_008E5060(@dep_0040E330, dep_00905F48);
  dep_008E5060(@dep_0047CB7C, dep_00905F54);
  dep_008E5060(@dep_00412540, dep_00905F60);
end;

end.

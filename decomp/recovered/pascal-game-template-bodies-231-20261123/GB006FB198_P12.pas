unit GB006FB198_P12;
//VA 006FB198
//SYM sub_006FB198
//NOTE hand-written Pascal: UInt64 Steam counter of the callbacks manager scaled by 1/1024 and rounded by the Single helper 004A6A5C

interface

type
  TSteamCallbacksManager = class(TObject)
  private
    FFields04: array[$04..$2B7] of Byte;
    FBytes: UInt64;
  end;

function dep_00703BFC: TSteamCallbacksManager;
function dep_004A6A5C(Value: Single): Integer;
function sub_006FB198: Integer;

implementation

function dep_00703BFC: TSteamCallbacksManager;
begin
  Result := nil;
end;

function dep_004A6A5C(Value: Single): Integer;
begin
  Result := 0;
end;

function sub_006FB198: Integer;
begin
  if dep_00703BFC <> nil then
    Result := dep_004A6A5C(dep_00703BFC.FBytes / 1024)
  else
    Result := 0;
end;

end.

unit OSWEffectCollections;

interface

type
  TEffects = class
    function IndexOfClass(Kind: TClass): Integer;
    function IndexOfName(const Name: AnsiString; Kind: TClass): Integer;
    function Item(Index: Integer): TObject;
  end;
  TSceneObject = class
    function Effects: TEffects;
  end;
  TNamedEffect = class
    procedure Reserved00; virtual; abstract;
    procedure Reserved04; virtual; abstract;
    procedure Reserved08; virtual; abstract;
    procedure SetName(const Name: AnsiString); virtual; abstract;
  end;
  { TOSWBAnimatedSpriteFX }
  TC007ECB68 = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;
  { TOSWBSpriteFX }
  TC007F8A14 = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;
  { TOSWBAtmosphereFX }
  TC007FEB9C = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;
  { TOSWBTrailFX }
  TC00801F54 = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;
  { TOSWBFountainFX }
  TC008795F4 = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;
  { TOSWBFireFX }
  TC00885104 = class(TNamedEffect)
    constructor Create(Owner: TEffects);
  end;

function EnsureOSWBAnimatedSpriteFX(List: TEffects; const Name: AnsiString): TC007ECB68;
function FindOSWBAnimatedSpriteFX(Scene: TSceneObject; const Name: AnsiString): TC007ECB68;
function EnsureOSWBSpriteFX(List: TEffects; const Name: AnsiString): TC007F8A14;
function FindOSWBSpriteFX(Scene: TSceneObject; const Name: AnsiString): TC007F8A14;
function EnsureOSWBAtmosphereFX(List: TEffects; const Name: AnsiString): TC007FEB9C;
function FindOSWBAtmosphereFX(Scene: TSceneObject; const Name: AnsiString): TC007FEB9C;
function EnsureOSWBTrailFX(List: TEffects; const Name: AnsiString): TC00801F54;
function FindOSWBTrailFX(Scene: TSceneObject; const Name: AnsiString): TC00801F54;
function EnsureOSWBFountainFX(List: TEffects; const Name: AnsiString): TC008795F4;
function FindOSWBFountainFX(Scene: TSceneObject; const Name: AnsiString): TC008795F4;
function EnsureOSWBFireFX(List: TEffects; const Name: AnsiString): TC00885104;
function FindOSWBFireFX(Scene: TSceneObject; const Name: AnsiString): TC00885104;

implementation

{ Carrier declarations for native call boundaries. }
function TEffects.IndexOfClass(Kind: TClass): Integer; begin Result := -1 end;
function TEffects.IndexOfName(const Name: AnsiString; Kind: TClass): Integer; begin Result := -1 end;
function TEffects.Item(Index: Integer): TObject; begin Result := nil end;
function TSceneObject.Effects: TEffects; begin Result := nil end;
constructor TC007ECB68.Create(Owner: TEffects); begin inherited Create end;
constructor TC007F8A14.Create(Owner: TEffects); begin inherited Create end;
constructor TC007FEB9C.Create(Owner: TEffects); begin inherited Create end;
constructor TC00801F54.Create(Owner: TEffects); begin inherited Create end;
constructor TC008795F4.Create(Owner: TEffects); begin inherited Create end;
constructor TC00885104.Create(Owner: TEffects); begin inherited Create end;

function EnsureOSWBAnimatedSpriteFX(List: TEffects; const Name: AnsiString): TC007ECB68;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC007ECB68);
    if Index >= 0 then
      Result := TC007ECB68(List.Item(Index))
    else
      Result := TC007ECB68.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC007ECB68);
    if Index >= 0 then
      Result := List.Item(Index) as TC007ECB68
    else begin
      Result := TC007ECB68.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBAnimatedSpriteFX(Scene: TSceneObject; const Name: AnsiString): TC007ECB68;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC007ECB68);
    if Index >= 0 then
      Result := TC007ECB68(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC007ECB68);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC007ECB68
    else
      Result := nil;
  end;
end;

function EnsureOSWBSpriteFX(List: TEffects; const Name: AnsiString): TC007F8A14;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC007F8A14);
    if Index >= 0 then
      Result := TC007F8A14(List.Item(Index))
    else
      Result := TC007F8A14.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC007F8A14);
    if Index >= 0 then
      Result := List.Item(Index) as TC007F8A14
    else begin
      Result := TC007F8A14.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBSpriteFX(Scene: TSceneObject; const Name: AnsiString): TC007F8A14;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC007F8A14);
    if Index >= 0 then
      Result := TC007F8A14(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC007F8A14);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC007F8A14
    else
      Result := nil;
  end;
end;

function EnsureOSWBAtmosphereFX(List: TEffects; const Name: AnsiString): TC007FEB9C;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC007FEB9C);
    if Index >= 0 then
      Result := TC007FEB9C(List.Item(Index))
    else
      Result := TC007FEB9C.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC007FEB9C);
    if Index >= 0 then
      Result := List.Item(Index) as TC007FEB9C
    else begin
      Result := TC007FEB9C.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBAtmosphereFX(Scene: TSceneObject; const Name: AnsiString): TC007FEB9C;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC007FEB9C);
    if Index >= 0 then
      Result := TC007FEB9C(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC007FEB9C);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC007FEB9C
    else
      Result := nil;
  end;
end;

function EnsureOSWBTrailFX(List: TEffects; const Name: AnsiString): TC00801F54;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC00801F54);
    if Index >= 0 then
      Result := TC00801F54(List.Item(Index))
    else
      Result := TC00801F54.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC00801F54);
    if Index >= 0 then
      Result := List.Item(Index) as TC00801F54
    else begin
      Result := TC00801F54.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBTrailFX(Scene: TSceneObject; const Name: AnsiString): TC00801F54;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC00801F54);
    if Index >= 0 then
      Result := TC00801F54(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC00801F54);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC00801F54
    else
      Result := nil;
  end;
end;

function EnsureOSWBFountainFX(List: TEffects; const Name: AnsiString): TC008795F4;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC008795F4);
    if Index >= 0 then
      Result := TC008795F4(List.Item(Index))
    else
      Result := TC008795F4.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC008795F4);
    if Index >= 0 then
      Result := List.Item(Index) as TC008795F4
    else begin
      Result := TC008795F4.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBFountainFX(Scene: TSceneObject; const Name: AnsiString): TC008795F4;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC008795F4);
    if Index >= 0 then
      Result := TC008795F4(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC008795F4);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC008795F4
    else
      Result := nil;
  end;
end;

function EnsureOSWBFireFX(List: TEffects; const Name: AnsiString): TC00885104;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := List.IndexOfClass(TC00885104);
    if Index >= 0 then
      Result := TC00885104(List.Item(Index))
    else
      Result := TC00885104.Create(List);
  end else begin
    Index := List.IndexOfName(Name, TC00885104);
    if Index >= 0 then
      Result := List.Item(Index) as TC00885104
    else begin
      Result := TC00885104.Create(List);
      Result.SetName(Name);
    end;
  end;
end;

function FindOSWBFireFX(Scene: TSceneObject; const Name: AnsiString): TC00885104;
var
  Index: Integer;
begin
  if Name = '' then begin
    Index := Scene.Effects.IndexOfClass(TC00885104);
    if Index >= 0 then
      Result := TC00885104(Scene.Effects.Item(Index))
    else
      Result := nil;
  end else begin
    Index := Scene.Effects.IndexOfName(Name, TC00885104);
    if Index >= 0 then
      Result := Scene.Effects.Item(Index) as TC00885104
    else
      Result := nil;
  end;
end;

end.

unit OSWAnimatedSprite;

{ Source revision of OSWAnimatedSprite (wave 13, ANONM): the animated sprite effect's frame list parser in its real
  unit, so that the compile numbers the unit's anonymous types like the native unit. It is the accepted body of round
  120 (game-template-bodies-120-20261123): GB007F16C8.TX.sub_007F16C8 (0x7F16C8, 736 B), a method of
  TOSWBAnimatedSpriteFX (called with their Self from ten sites in seven of the effect's routines 0x7F254C .. 0x7F4D2C;
  it does not read Self): it splits an animation name of the form `Name["a, b", "c"]` into the plain name and the
  frame numbers (a local `array of Integer`), returns the first number and the normalized name `Name[b,c]`.

  Native unit (first VMT 0x7EB7B8, first routine 0x7ECF4C, initialization 0x7F8800): Delphi 7 numbers a unit's
  anonymous types in declaration order; every class declaration takes one number, a typed constant of an anonymous
  managed array type takes one number and emits no TypeInfo record (its finalization passes the element TypeInfo and
  the element count), and the implementation section starts with a number of its own (DCC32 7.0/7.1 oracle, wave 13
  TERRAIN and ANONM labs). Native evidence, in declaration order:
  * the classes TSpriteAnimFrame (.1, VMT 0x7EB7B8), TSpriteAnimFrameList (.2, 0x7EB908), TSpriteAnimMargins (.3,
    0x7EBA10), TSpriteAnimation (.4, 0x7EBB30), TSpriteAnimationList (.5, 0x7EBE10), TOSWAnimatedSprite (.6,
    0x7EBF50), TOSWAnimatedSpriteFXManager (.7, 0x7EC910), TOSWBAnimatedSpriteFX (.8, 0x7ECBB4) and
    TOSWAnimatedSpriteFXRenderer (.9, 0x7ECD28) in VMT order, with the enumerations TSpriteFrameDimensions,
    TSpriteAnimationMode and TAnimatedSpriteFXSorting at their TypeInfo places (named, no number);
  * three typed constants of the enumerations' value names (.10, .11, .12): their AnsiString literals ('sfdAuto',
    'sfdManual'; 'samNone' .. 'samLoopBackward'; 'assBackward' .. 'assMaterial') lie, in this order, after the last
    class's RTTI and before the unit's first routine 0x7ECF4C (0x7ECE40 .. 0x7ECF10); their cells are DATA 0x8FA5F0
    (2), 0x8FA5F8 (6) and 0x8FA610 (3); the unit's routines index them (0x7F0118 .., 0x7F329A .., 0x7F3415 ..); the
    unit finalization 0x7F8784 finalizes exactly them (FinalizeArray(@0x8FA610, TypeInfo(String), 3), (@0x8FA5F8, 6),
    (@0x8FA5F0, 2)). The oracle places typed constants' literals there for constants declared after the classes (in
    the interface after the types or at the start of the implementation: identical numbers and bytes); declared
    before the classes their literals precede the first VMT (not native). Identifiers not evidenced (descriptive
    names, owner decision Q-DATA9-1); values, types and placement are proved by the compile;
  * the implementation section (.13) and the parser's local `array of Integer` (.41 = 14, 0x7F16A0).
  Without the typed constants the oracle numbers the local .11.

  TOSWBAnimatedSpriteFX (InstanceSize 0x54; parent TOSWObjectPostEffect, 0x10): complete layout. The class has no
  published field; offsets and widths from its constructor 0x7F1A00 (10 := 0, the effect's own sprite 14 created
  from TOSWAnimatedSprite with the effect as its owner, the Booleans 18..1F := False, the strings 20..2C and 38
  cleared, 30 := True, 31..34 := False, 35 := True, 3C/40/44 := -1, 48 := 0.5, 4C := 0) and the accepted views of
  its other bodies (rounds 23, 33, 47, 72, 73, 77, 80, 87, 96, 142, 143, 146, 158, 160, 179: the manager 10 whose
  ShaderID 6C they read, the sprite 14, the Booleans, the strings, the integers 3C..44, the Single 48, the object 4C
  and the Boolean 50); the field names are by offset (not evidenced). The object at 4C is typed TObject (owner
  decision B2). The other eight classes are type stubs (owner decision Q-META6-1 A). Behavior and source-edit tests:
  pending. }

interface

uses
  Classes, OSWCollection, OSWMisc, OSWScene, GB007F16C8;

type
  TSpriteAnimFrame = class(TOSWCollectionItem)
  end;

  TSpriteAnimFrameList = class(TOSWCollection)
  end;

  TSpriteFrameDimensions = (sfdAuto, sfdManual);

  TSpriteAnimMargins = class(TPersistent)
  end;

  TSpriteAnimation = class(TOSWCollectionItem)
  end;

  TSpriteAnimationList = class(TOSWCollection)
  end;

  TSpriteAnimationMode = (samNone, samPlayOnce, samLoop, samBounceForward, samBounceBackward, samLoopBackward);

  TOSWAnimatedSprite = class(TOSWBaseSceneObject)
  end;

  TAnimatedSpriteFXSorting = (assBackward, assForward, assMaterial);

  TOSWAnimatedSpriteFXManager = class(TOSWCadenceAbleComponent)
  end;

  TOSWBAnimatedSpriteFX = class(TOSWObjectPostEffect)
  private
    FManager: TOSWAnimatedSpriteFXManager;       { 10 }
    FSprite: TOSWAnimatedSprite;                 { 14 }
    F18: Boolean;
    F19: Boolean;
    F1A: Boolean;
    F1B: Boolean;
    F1C: Boolean;
    F1D: Boolean;
    F1E: Boolean;
    F1F: Boolean;
    F20: string;
    F24: string;
    F28: string;
    F2C: string;
    F30: Boolean;
    F31: Boolean;
    F32: Boolean;
    F33: Boolean;
    F34: Boolean;
    F35: Boolean;
    F38: string;
    F3C: Integer;
    F40: Integer;
    F44: Integer;
    F48: Single;
    F4C: TObject;                                { 4C }
    F50: Boolean;
  public
    function sub_007F16C8(const S: string; var Name: string; var Res: string): Integer;
  end;

  TOSWAnimatedSpriteFXRenderer = class(TOSWBaseSceneObject)
  end;

const
  { the value names of the three enumerations (identifiers not evidenced; values, types and placement proved by the
    compile, owner decision Q-DATA9-1) }
  SpriteFrameDimensionsNames: array[TSpriteFrameDimensions] of string = ('sfdAuto', 'sfdManual');
  SpriteAnimationModeNames: array[TSpriteAnimationMode] of string = ('samNone', 'samPlayOnce', 'samLoop',
    'samBounceForward', 'samBounceBackward', 'samLoopBackward');
  AnimatedSpriteFXSortingNames: array[TAnimatedSpriteFXSorting] of string = ('assBackward', 'assForward',
    'assMaterial');

implementation

function TOSWBAnimatedSpriteFX.sub_007F16C8(const S: string; var Name: string; var Res: string): Integer;
var W, W2: string; I, J: Integer; A: array of Integer; K, N, M: Integer;
begin
  if dep_0089AF80(S, '[') and (dep_0089AFC0(S, '[', '"') > 1) then begin
    Name := dep_0089B0B8(S, '[', '"', 0);
    N := dep_0089AFC0(S, '[', '"');
    SetLength(A, N - 1);
    K := 0;
    for I := 1 to N - 1 do begin
      W := dep_0089B0B8(S, '[', '"', I);
      W := dep_00412404(W, ']', '', [rfA]);
      W := dep_0040C138(W);
      if dep_0089AF80(W, ',') then begin
        M := dep_0089AFC0(W, ',', '"');
        if M > 1 then SetLength(A, Length(A) + M - 1);
        for J := 0 to M - 1 do begin
          W2 := dep_0089B0B8(W, ',', '"', J);
          W2 := dep_0040C138(W2);
          A[K] := dep_0040C9B4(W2, 0);
          Inc(K);
        end;
      end else begin
        A[K] := dep_0040C9B4(W, 0);
        Inc(K);
      end;
    end;
  end else begin
    Name := S;
    SetLength(A, 1);
    A[0] := 0;
  end;
  if Length(A) > 1 then begin
    Res := '';
    for I := 1 to Length(A) - 1 do
      if Res = '' then Res := dep_0040C758(A[I])
      else Res := Res + ',' + dep_0040C758(A[I]);
    Res := Name + '[' + Res + ']';
  end else
    Res := Name;
  Result := A[0];
  A := nil;
end;

end.

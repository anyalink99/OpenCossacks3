unit GameUnit352;
{$I oc3.inc}

{ Enumeration name tables (typed constants 0x008F5D20..0x008F5EB7, finalized by 0x5126EC): the text names of
  the enumerations read and written by the value reader / serializer (game data files). Values read from
  decomp/game-g/cossacks.exe. }

interface

const
  G008F5D20: array[0..1] of AnsiString = ('cbmAABB', 'cbmSphere');
  G008F5D28: array[0..1] of AnsiString = ('cbdGeometry', 'cbdCustom');
  G008F5D30: array[0..1] of AnsiString = ('cbsProj', 'cbsAbs');
  G008F5D38: array[0..2] of AnsiString = ('cmNone', 'cmPC', 'cmPlayer');
  G008F5D44: array[0..6] of AnsiString = ('aamNone', 'aamPlayOnce', 'aamLoop', 'aamBounceForward', 'aamBounceBackward', 'aamLoopBackward', 'aamExternal');
  G008F5D60: array[0..2] of AnsiString = ('acmNone', 'acmPlayOnce', 'acmLoop');
  G008F5D6C: array[0..5] of AnsiString = ('mmNone', 'mmDoTrackOnce', 'mmDoTrackListLoop', 'mmDoTrackListBounceForward', 'mmDoTrackListBounceBackward', 'mmDoTrackPosition');
  G008F5D84: array[0..3] of AnsiString = ('trmNone', 'trmToTargetObject', 'trmToTargetCoordinates', 'trmToTargetDirectionVector');
  G008F5D94: array[0..4] of AnsiString = ('gfNone', 'gfWedge', 'gfLine', 'gfChess', 'gfStatic');
  G008F5DA8: array[0..2] of AnsiString = ('rpNone', 'rpLeft', 'rpRight');
  G008F5DB4: array[0..3] of AnsiString = ('rqBack', 'rqLeft', 'rqFront', 'rqRight');
  G008F5DC4: array[0..1] of AnsiString = ('ccmNone', 'ccmRTS');
  G008F5DCC: array[0..3] of AnsiString = ('ocoTerrain', 'ocoWater', 'ocoTerrainWater', 'ocoNone');
  G008F5DDC: array[0..3] of AnsiString = ('aarMorph', 'aarSkeleton', 'aarNone', 'aarTransform');
  G008F5DEC: array[0..1] of AnsiString = ('mnoDefault', 'mnoInvert');
  G008F5DF4: array[0..3] of AnsiString = ('afpNone', 'afpLinear', 'afpSkin', 'afpLSkin');
  G008F5E04: array[0..3] of AnsiString = ('macCenterX', 'macCenterY', 'macCenterZ', 'macUseBarycenter');
  G008F5E14: array[0..2] of AnsiString = ('stoCircle', 'stoRectangle', 'stoBox');
  G008F5E20: array[0..2] of AnsiString = ('achildRequered', 'achildAdditional', 'achildDisabled');
  G008F5E2C: array[0..3] of AnsiString = ('fasoInherited', 'fasoFrame', 'fasoAnimation', 'fasoNone');
  G008F5E3C: array[0..3] of AnsiString = ('masoInherited', 'masoMaterial', 'masoAnimation', 'masoNone');
  G008F5E4C: array[0..3] of AnsiString = ('smpoVisible', 'smpoAlways', 'smpoActive', 'smpoNever');
  G008F5E5C: array[0..3] of AnsiString = ('smpcoHigherPriority', 'smpcoLowerPriority', 'smpcoAnyPriority', 'smpcoNever');
  G008F5E6C: array[0..6] of AnsiString = ('spmNone', 'spmClear', 'spmXor', 'spmNot', 'spmRunTime', 'spmAdd', 'spmRemove');
  G008F5E88: array[0..1] of AnsiString = ('htNone', 'htPseudoHDR');
  G008F5E90: array[0..3] of AnsiString = ('dmUndef', 'dmWindow', 'dmWindowFullScreen', 'dmFullScreen');
  G008F5EA0: array[0..5] of AnsiString = ('cerqBack', 'cerqLeft', 'cerqFront', 'cerqRight', 'cerqNone', 'cerqFull');

implementation

end.

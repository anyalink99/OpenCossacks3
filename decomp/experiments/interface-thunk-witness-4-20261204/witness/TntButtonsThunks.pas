unit TntButtonsThunks;

{ Interface thunk witness (interface-thunk-witness-4-20261204, owner decision V1 + Q-THUNK2-3): TntButtons.TTntSpeedButton
  as declared by the accepted pascal-fast-tnt-112 TntButtons.pas (parent TSpeedButton, field FPaintInherited, the
  dynamic methods UpdateInternalGlyphList and PaintButton in their order, ITntGlyphButton with its GUID and methods),
  with the statically dispatched interface methods resolved to the dep_<VA> boundaries of the installed bodies the
  native thunks jump to: GetButtonGlyph (0x8E63BC, installed by a template round under a stub name) and TComponent's
  _AddRef/_Release (0x42EBA4, 0x42EBC4). UpdateInternalGlyphList is dynamic, so its thunk dispatches through
  System.@FindDynaInst; QueryInterface is TComponent's virtual method (VMT dispatch body). The other members of the
  real class do not take part in the interface implementation and are omitted. }

interface

uses Buttons;

type
  ITntGlyphButton = interface
    ['{15D7E501-1E33-4293-8B45-716FB3B14504}']
    function GetButtonGlyph: Pointer;
    procedure UpdateInternalGlyphList;
  end;

  TTntSpeedButton = class(TSpeedButton, ITntGlyphButton)
  private
    FPaintInherited: Boolean;
  protected
    function ITntGlyphButton._AddRef = dep_0042EBA4;
    function ITntGlyphButton._Release = dep_0042EBC4;
    function ITntGlyphButton.GetButtonGlyph = dep_008E63BC;
    function dep_0042EBA4: Integer; stdcall;
    function dep_0042EBC4: Integer; stdcall;
    function dep_008E63BC: Pointer;
    procedure UpdateInternalGlyphList; dynamic;
    procedure PaintButton; dynamic;
  end;

implementation

function TTntSpeedButton.dep_0042EBA4: Integer; begin end;
function TTntSpeedButton.dep_0042EBC4: Integer; begin end;
function TTntSpeedButton.dep_008E63BC: Pointer; begin end;
procedure TTntSpeedButton.UpdateInternalGlyphList; begin end;
procedure TTntSpeedButton.PaintButton; begin end;

end.

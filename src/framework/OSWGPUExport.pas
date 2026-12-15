unit OSWGPUExport;

interface

var
  NvOptimusEnablement: Cardinal; // @addr $905C3C
  AmdPowerXpressRequestHighPerformance: Cardinal; // @addr $905C40

implementation

// @unit-initialization $8D0254
// @unit-finalization $8D0224
initialization
  NvOptimusEnablement := 1;
  AmdPowerXpressRequestHighPerformance := 1;
end.

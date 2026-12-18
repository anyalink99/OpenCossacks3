## What's New in v0.4.5

### Smooth Unit Animation
Units of every army could animate in visible jerks, most noticeably after loading a saved game.

**Cause:** render-sim decoupling ran the simulation at 30 Hz and gave each tick a render window twice its length. Simulation cost grows with the simulated time step, so longer windows made the next tick longer, and the loop settled at ~30 ms ticks every ~90 ms with frozen frames in between. Far LODs also snapped animation to whole frames.

**Fix:** the simulation now ticks at up to 60 Hz with short, frequent steps, and sub-frame animation interpolation is kept at every zoom level (far LODs use coarser steps to keep the bone atlas cache efficient).

### Mine Flags No Longer Change Color at Far Zoom
Flags on mines (and other thin double-sided cloth such as banners) switched to a different color past a certain camera distance.

**Cause:** far-LOD mesh simplification merged the front and back faces of thin parts, which share position and UV, so one face used the other face's normal and was lit from the wrong side.

**Fix:** vertices are now also grouped by normal direction during simplification, so both faces keep their own lighting.

### Shadow Fixes
- **Shadows vanishing at some camera heights:** at certain heights and terrain, shadows disappeared from part of the objects. The shadow map projection is now guarded against degenerate slice edges and near-singular warps, the light depth range is fitted to the visible casters (with depth clamping), and the shadow area extends far enough to cover buildings at close zoom.
- **Shadows of objects just outside the screen:** trees and buildings slightly outside the view no longer lose their shadows abruptly when their shadow still falls into the view. Shadow casters are now collected from an area stretched toward the sun.

### Window Mode Fixes
- **No more flashing when switching from windowed to fullscreen:** a stale deactivation event was handled after the switch, which minimized the window and restored the desktop mode in a loop.
- **Leaving fullscreen fits the window to the screen:** the window no longer keeps the full screen size with its caption and frame sticking out past the screen edges; it is centered in the work area and maximized, like the windowed-mode startup.

### Project
Releases are now built and published automatically by GitHub Actions from the tagged source.

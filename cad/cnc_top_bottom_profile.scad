// CNC Through-Cut Profile: Top & Bottom Panels (16 mm MDF, Qty: 2 — Identical)
// Target Endmill: 6.35 mm (1/4") upcut/compression
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = carcass_t, export_2d = export_2d)
    top_bottom_profile_2d();

// CNC Through-Cut Profile: Side Panel (16 mm MDF, Qty: 2 — Left & Right are identical)
// Target Endmill: 6.35 mm (1/4") upcut/compression
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = carcass_t, export_2d = export_2d)
    side_panel_profile_2d();

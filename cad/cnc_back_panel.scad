// CNC Through-Cut Profile: Back Panel (6 mm Plywood/MDF, Qty: 1)
// Target Endmill: 3.175 mm (1/8") or 6.35 mm (1/4")
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = back_t, export_2d = export_2d)
    back_panel_2d();

// CNC 2.5D Pocket Layer (Depth: 6.0 mm): Top & Bottom Rear Rabbet (Qty: 2)
// Target Endmill: 3.175 mm (1/8") or 6.35 mm (1/4") — zeroed to same origin as cnc_top_bottom_profile.dxf
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = dado_depth, export_2d = export_2d)
    top_bottom_rabbet_2d();

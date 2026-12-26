// CNC 2.5D Pocket Layer (Depth: 6.0 mm): Side Panel Shelf Dados & Rear Rabbet (Qty: 2)
// Target Endmill: 3.175 mm (1/8") upcut/downcut — zeroed to same origin as cnc_side_panel_profile.dxf
include <parts.scad>
export_2d = false;
sheet_panel_extrude(thickness = dado_depth, export_2d = export_2d)
    side_panel_dados_2d();

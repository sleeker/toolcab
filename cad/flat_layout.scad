// ============================================================================
// toolcab — Mandatory View 3: All Fabricated CNC Parts Laid Flat (z = 0)
// Shows two grouped LowRider v4 CNC cutting sheets:
//   Sheet A (Left):  16 mm MDF Carcass (2x Sides + Top + Bottom)
//   Sheet B (Right): 6 mm Plywood/MDF Thin Shelves (11x) + Back Panel (1x)
// All part spacing >= 25 mm (> 20 mm LowRider v4 minimum).
// ============================================================================

include <parts.scad>

gap       = 25.0;  // Safe LowRider v4 nesting gap (>= 20 mm)
sheet_gap = 120.0; // Visual separation between Sheet A (16 mm) and Sheet B (6 mm)

// ----------------------------------------------------------------------------
// SHEET A: 16 mm MDF Carcass Parts (521 x 1167 mm — fits one 600 x 1200 mm panel!)
// ----------------------------------------------------------------------------
sheet_a_w = 2 * cab_d + gap;                           // 521 mm
sheet_a_h = cab_h + gap + cab_w;                       // 1167 mm
assert_fits_lowrider_v4([sheet_a_w, sheet_a_h, carcass_t], "Sheet A (16mm MDF)", enforce_margin = true);

// Left Side Panel (inside/dado face UP)
color(col_mdf)
translate([0, 0, 0])
    side_panel_3d();

// Right Side Panel (inside/dado face UP — identical part, flipped at assembly)
color(col_mdf)
translate([cab_d + gap, 0, 0])
    side_panel_3d();

// Bottom Panel (rotated 90 deg for compact 600 x 1200 mm nesting, rabbet face UP)
color(col_mdf_alt)
translate([cab_d, cab_h + gap, 0])
rotate([0, 0, 90])
    top_bottom_panel_3d();

// Top Panel (rotated 90 deg for compact 600 x 1200 mm nesting, rabbet face UP)
color(col_mdf_alt)
translate([2 * cab_d + gap, cab_h + gap, 0])
rotate([0, 0, 90])
    top_bottom_panel_3d();

// ----------------------------------------------------------------------------
// SHEET B: 6 mm Plywood/MDF Thin Shelves (11x) + Back Panel (1x)
//          Laid out in a 3-column grid, fits easily on one 1200 x 2400 mm sheet
// ----------------------------------------------------------------------------
ox_b = sheet_a_w + sheet_gap;

// 11 Thin Shelves (3 columns x 4 rows, last slot empty)
color(col_ply)
for (i = [0 : num_shelves - 1]) {
    col = i % 3;
    row = floor(i / 3);
    translate([
        ox_b + col * (shelf_cut_w + gap),
        row * (shelf_cut_d + gap),
        0
    ])
        thin_shelf_3d();
}

// Back Panel (placed cleanly above the 4 shelf rows, rotated 90 deg for compact height)
back_y0 = 4 * (shelf_cut_d + gap);
color(col_back)
translate([ox_b + back_cut_h, back_y0, 0])
rotate([0, 0, 90])
    back_panel_3d();

// Assert Sheet B total nested footprint fits LowRider v4 safe area
sheet_b_w = max(3 * shelf_cut_w + 2 * gap, back_cut_h);
sheet_b_h = back_y0 + back_cut_w;
assert_fits_lowrider_v4([sheet_b_w, sheet_b_h, shelf_t], "Sheet B (6mm ply/MDF)", enforce_margin = true);

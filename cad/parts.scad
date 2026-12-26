// ============================================================================
// toolcab — Modular CNC Part Definitions & Visual Tactix Box Reference
// Every CNC panel asserts LowRider v4 envelope compliance and includes
// dogbone/T-bone reliefs for 6.35 mm (1/4") and 3.175 mm (1/8") endmills.
// ============================================================================

include <params.scad>

// ----------------------------------------------------------------------------
// 1. SIDE PANEL (16 mm MDF, Qty: 2 — Left & Right)
//    Local 2D coordinates (flat on CNC bed):
//      X = Cabinet Depth (0 = front edge, cab_d = rear edge)
//      Y = Cabinet Height (0 = bottom, cab_h = top)
//    Inside face (with dados & rabbet) faces +Z on the CNC table.
// ----------------------------------------------------------------------------
module side_panel_profile_2d() {
    assert_fits_lowrider_v4([cab_d, cab_h, carcass_t], "side_panel (16mm MDF)");
    difference() {
        square([cab_d, cab_h]);

        // Open finger-joint slots at Bottom (y = 0) and Top (y = cab_h) with
        // T-bone corner reliefs at the inner seat (clean flush exterior)
        for (x_tab = tab_y_centers) {
            // Bottom edge slots opening at y = 0, extending +carcass_t
            translate([x_tab, 0])
                tbone_edge_slot_2d(
                    width    = tab_len + joint_clear,
                    depth    = carcass_t,
                    tool_dia = bit_carcass
                );
            // Top edge slots opening at y = cab_h, extending -carcass_t
            translate([x_tab, cab_h])
                mirror([0, 1])
                tbone_edge_slot_2d(
                    width    = tab_len + joint_clear,
                    depth    = carcass_t,
                    tool_dia = bit_carcass
                );
        }
    }
}

// 2.5D Pocket layer (depth = dado_depth = 6.0 mm) for Side Panel inside face
module side_panel_dados_2d() {
    assert_fits_lowrider_v4([cab_d, cab_h, carcass_t], "side_panel_dados (6mm deep)");
    dado_w   = shelf_t + shelf_dado_clear;
    rabbet_w = back_t + back_rabbet_clear;
    overcut  = 3.0; // Clean tool entry/exit past panel edges

    // 11 horizontal shelf dados (open at front X=0 and into rear rabbet)
    for (i = [0 : num_shelves - 1]) {
        z0 = shelf_z(i) - shelf_dado_clear / 2;
        translate([-overcut, z0])
            square([cab_inner_d + overcut + 2.0, dado_w]);
    }

    // Rear rabbet for 6 mm back panel (between bottom and top panels)
    translate([cab_d - rabbet_w, carcass_t - dado_depth])
        square([rabbet_w + overcut, inner_h + 2 * dado_depth]);
}

module side_panel_3d(mirror_for_right = false) {
    // 3D panel with flat profile + 6 mm deep dados on the +Z face
    // When mirror_for_right = false (Left side): inside face is +X in assembly
    // When mirror_for_right = true  (Right side): mirrored so inside face is -X
    difference() {
        linear_extrude(height = carcass_t, convexity = 10)
            side_panel_profile_2d();
        translate([0, 0, carcass_t - dado_depth])
            linear_extrude(height = dado_depth + 0.2, convexity = 10)
                side_panel_dados_2d();
    }
}

// ----------------------------------------------------------------------------
// 2. TOP & BOTTOM PANELS (16 mm MDF, Qty: 2 — Identical)
//    Local 2D coordinates (flat on CNC bed):
//      X = Cabinet Width (0 = left outer face, cab_w = right outer face)
//      Y = Cabinet Depth (0 = front edge, cab_d = rear edge)
//    Inside face (with rear rabbet) faces +Z on the CNC table.
// ----------------------------------------------------------------------------
module top_bottom_profile_2d() {
    assert_fits_lowrider_v4([cab_w, cab_d, carcass_t], "top_bottom_panel (16mm MDF)");
    r_relief = dogbone_radius(bit_carcass);

    difference() {
        union() {
            // Main span between the two side panels
            translate([carcass_t, 0])
                square([inner_w, cab_d]);

            // Tenon tabs extending through Left (0..carcass_t) and Right (cab_w-carcass_t..cab_w)
            for (y_tab = tab_y_centers) {
                translate([0, y_tab - tab_len / 2])
                    square([cab_w, tab_len]);
            }
        }

        // Shoulder T-bone reliefs tucked along the inside shoulder (hidden inside joint)
        // so the 6.35 mm bit leaves a dead-flat seat against the inside of the side panels
        for (y_tab = tab_y_centers) {
            for (dy = [-tab_len / 2 - r_relief, tab_len / 2 + r_relief]) {
                // Left shoulder reliefs
                translate([carcass_t, y_tab + dy])
                    circle(r = r_relief);
                // Right shoulder reliefs
                translate([carcass_t + inner_w, y_tab + dy])
                    circle(r = r_relief);
            }
        }
    }
}

// 2.5D Pocket layer (depth = dado_depth = 6.0 mm) for Top & Bottom rear rabbet
module top_bottom_rabbet_2d() {
    assert_fits_lowrider_v4([cab_w, cab_d, carcass_t], "top_bottom_rabbet (6mm deep)");
    rabbet_w = back_t + back_rabbet_clear;
    overcut  = 3.0;

    translate([carcass_t - dado_depth, cab_d - rabbet_w])
        square([inner_w + 2 * dado_depth, rabbet_w + overcut]);
}

module top_bottom_panel_3d() {
    difference() {
        linear_extrude(height = carcass_t, convexity = 10)
            top_bottom_profile_2d();
        translate([0, 0, carcass_t - dado_depth])
            linear_extrude(height = dado_depth + 0.2, convexity = 10)
                top_bottom_rabbet_2d();
    }
}

// ----------------------------------------------------------------------------
// 3. THIN SHELF DIVIDER (6 mm Plywood / MDF, Qty: 11)
//    Local 2D coordinates:
//      X = Shelf Width (0..shelf_cut_w)
//      Y = Shelf Depth (0 = front edge with finger scoop, shelf_cut_d = rear)
// ----------------------------------------------------------------------------
module thin_shelf_2d() {
    assert_fits_lowrider_v4([shelf_cut_w, shelf_cut_d, shelf_t], "thin_shelf (6mm ply/MDF)");
    difference() {
        square([shelf_cut_w, shelf_cut_d]);

        // Smooth front finger-scoop notch for easy box removal
        hull() {
            translate([shelf_cut_w / 2 - scoop_w / 2 + scoop_r, scoop_d - scoop_r])
                circle(r = scoop_r);
            translate([shelf_cut_w / 2 + scoop_w / 2 - scoop_r, scoop_d - scoop_r])
                circle(r = scoop_r);
            translate([shelf_cut_w / 2 - scoop_w / 2 - 4, -2])
                square([scoop_w + 8, 2]);
        }
    }
}

module thin_shelf_3d() {
    linear_extrude(height = shelf_t, convexity = 10)
        thin_shelf_2d();
}

// ----------------------------------------------------------------------------
// 4. BACK PANEL (6 mm Plywood / MDF, Qty: 1)
//    Local 2D coordinates:
//      X = Back Width (0..back_cut_w)
//      Y = Back Height (0..back_cut_h)
// ----------------------------------------------------------------------------
module back_panel_2d() {
    assert_fits_lowrider_v4([back_cut_w, back_cut_h, back_t], "back_panel (6mm ply/MDF)");
    square([back_cut_w, back_cut_h]);
}

module back_panel_3d() {
    linear_extrude(height = back_t, convexity = 10)
        back_panel_2d();
}

// ----------------------------------------------------------------------------
// 5. VISUAL REFERENCE: Tactix 310mm 22-Compartment Organiser Box (I/N 2580701)
//    NOT a fabricated part — used for fit verification in assembled/exploded views.
//    Origin: front-left-bottom corner [0, 0, 0], X = width (310), Y = depth (240), Z = height (50)
// ----------------------------------------------------------------------------
module tactix_box_reference() {
    body_h = 36.0;
    lid_h  = box_h - body_h;
    handle_w = 116.0;
    handle_d = 26.0;

    // Main charcoal polypropylene body with front handle cutout
    color(col_box_body)
    difference() {
        cube([box_w, box_d, body_h]);
        // Recessed grip cutout around the carry handle
        translate([(box_w - handle_w) / 2, -1, -1])
            cube([handle_w, handle_d + 1, body_h + 2]);
    }

    // Carry handle bar across front recess
    color(col_box_body)
    translate([(box_w - handle_w) / 2 - 4, 4, 10])
        cube([handle_w + 8, 12, 18]);

    // Translucent clear lid
    color(col_box_lid)
    translate([2, 2, body_h])
        difference() {
            cube([box_w - 4, box_d - 4, lid_h]);
            translate([(box_w - 4 - handle_w) / 2, -3, -1])
                cube([handle_w, handle_d + 1, lid_h + 2]);
        }

    // Two signature Tactix orange front latches
    color(col_latch)
    for (lx = [34, box_w - 34 - 38]) {
        translate([lx, -3, 14])
            cube([38, 7, 28]);
    }
}

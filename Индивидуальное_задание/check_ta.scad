// ============================================================
//  check_ta.scad — проверка стыка T (сверху) → A (снизу)
// ============================================================
$fn = 96;

use <thymine_model.scad>
use <adenine_model.scad>

scale   = 1.5;

w       = 11.0 * scale;
t       = 6.0  * scale;
body_h  = 14.0 * scale;
v_depth = 5.0  * scale;
v_cut   = v_depth + 0.5;

module assembly() {
    adenine();
    translate([0, body_h, 0]) thymine();
}

module overlap_check() {
    intersection() {
        linear_extrude(height = t) {
            difference() {
                square([w, body_h]);
                polygon([[0, body_h], [w, body_h], [w/2, body_h - v_cut]]);
            }
        }
        translate([0, body_h, 0])
            linear_extrude(height = t) {
                square([w, body_h]);
                polygon([[0, 0], [w, 0], [w/2, -v_depth]]);
            }
    }
}

MODE = 1;
if (MODE == 1) assembly();
else           overlap_check();
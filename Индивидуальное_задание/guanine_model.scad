$fn = 96;

w       = 11.0;
t       = 6.0;
body_h  = 11.5;
bowl_r  = 4.0;
fit     = 0.25;
// параметры магнитов
mag_d    = 4.9;
mag_h    = 4.6;
clear_m  = 0.2;
hole_m_d = mag_d + clear_m;   // 5.1
hole_m_h = mag_h + clear_m;   // 4.8
r_h      = hole_m_d / 2;      // 2.55

gap_arc  = 0.2;
mag_y    = r_h + gap_arc;     // 2.75
mag_z    = t / 2;             // 3.0

module guanine_2d() {
    square([w, body_h]);
    translate([w/2, 0]) circle(r = bowl_r);
}

module guanine_body() {
    linear_extrude(height = t) guanine_2d();
}

module magnet_holes() {
    translate([-0.1, mag_y, mag_z])
        rotate([0, 90, 0]) cylinder(d = hole_m_d, h = hole_m_h + 0.1);
    translate([w - hole_m_h, mag_y, mag_z])
        rotate([0, 90, 0]) cylinder(d = hole_m_d, h = hole_m_h + 0.1);
}

module guanine() {
    difference() {
        guanine_body();
        magnet_holes();
    }
}

guanine();
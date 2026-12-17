$fn = 96;

w       = 11.0;
t       = 6.0;
body_h  = 11.5;
bowl_r  = 4.0;
fit     = 0.25;

module guanine_2d() {
    square([w, body_h]);
    translate([w/2, 0]) circle(r = bowl_r);
}
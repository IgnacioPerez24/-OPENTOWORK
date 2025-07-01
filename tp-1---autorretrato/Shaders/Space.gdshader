shader_type canvas_item;

uniform float alpha : hint_range(0.0, 2.0, 0.2) = 1.0;
uniform float rotation_speed : hint_range(0.0, 2.0, 0.01) = 1.0;
uniform float modulo_repetitions : hint_range(1.0, 12.0, 1.0) = 5.0;
uniform float intensity : hint_range(0.0, 5.0, 0.1) = 1.0;
uniform int detail : hint_range(10, 200) = 99;
uniform float fade_distance : hint_range(0.0, 0.2, 0.01) = 0.03;
uniform vec3 color_base : source_color = vec3(0.01, 0.011, 0.012);

// Nuevo: forzar pixel art snapping
vec2 pixel_snap(vec2 coord, vec2 resolution) {
    return floor(coord * resolution) / resolution;
}

const float pi = acos(-1.0);
const float pi2 = pi*2.0;

mat2 rot(float a) {
    float c = cos(a), s = sin(a);
    return mat2(vec2(c,s), vec2(-s,c));
}

vec2 pmod(vec2 p, float r) {
    float a = atan(p.x, p.y) + pi/r;
    float n = pi2 / r;
    a = floor(a/n)*n;
    return p * rot(-a);
}

float box(vec3 p, vec3 b) {
    vec3 d = abs(p) - b;
    return min(max(d.x, max(d.y, d.z)), 0.0) + length(max(d, 0.0));
}

float ifsBox(vec3 p, float iTime) {
    for (int i = 0; i < 5; i++) {
        p = abs(p) - 1.0;
        p.xy *= rot(iTime * 0.3 * rotation_speed);
        p.xz *= rot(iTime * 0.1 * rotation_speed);
    }
    p.xz *= rot(iTime * rotation_speed);
    return box(p, vec3(0.4, 0.8, 0.3));
}

float map(vec3 p, vec3 cPos, float time) {
    vec3 p1 = p;
    p1.x = mod(p1.x - 5., 10.) - 5.;
    p1.y = mod(p1.y - 5., 10.) - 5.;
    p1.z = mod(p1.z, 16.) - 8.;

    p1.xy = pmod(p1.xy, modulo_repetitions);
    return ifsBox(p1, time);
}

void fragment() {
    vec2 resolution = 1.0 / SCREEN_PIXEL_SIZE;

    // Aplica snapping a píxeles para pixel art
    vec2 snappedCoord = pixel_snap(FRAGCOORD.xy, resolution);

    // Luego usás esas coords como siempre
    vec2 p = (snappedCoord * 2.0 - resolution.xy) / min(resolution.x, resolution.y);

    vec3 cPos = vec3(0.0, 0.0, -3.0 * TIME);
    vec3 cDir = normalize(vec3(0.0, 0.0, -1.0));
    vec3 cUp = vec3(sin(TIME), 1.0, 0.0);
    vec3 cSide = cross(cDir, cUp);

    vec3 ray = normalize(cSide * p.x + cUp * p.y + cDir);

    float acc = 0.0;
    float acc2 = 0.0;
    float t = 0.0;
    for (int i = 0; i < detail; i++) {
        vec3 pos = cPos + ray * t;
        float dist = map(pos, cPos, TIME);
        dist = max(abs(dist), 0.02);
        float a = exp(-dist * 3.0);
        if (mod(length(pos) + 24.0 * TIME, 30.0) < 3.0) {
            a *= 2.0;
            acc2 += a;
        }
        acc += a;
        t += dist * 0.5;
    }

    vec3 col = color_base * acc * intensity + acc2 * color_base * intensity * 0.5;

    COLOR = vec4(col, (1.0 - t * fade_distance) * alpha);
}

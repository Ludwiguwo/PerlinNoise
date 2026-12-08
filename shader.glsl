// 2D Perlin Noise - Grey Camo
// ~7 cells over height, one octave
// Interpolation: 6t^5 - 15t^4 + 10t^3

vec2 hash2(vec2 p) {
    vec2 r = sin(vec2(dot(p, vec2(127.1,311.7)), dot(p, vec2(269.5,183.3)))) * 43758.5453;
    return normalize(fract(r) * 2.0 - 1.0);
}

vec2 fade(vec2 t) { return t*t*t*(t*(t*6.0-15.0)+10.0); }

float perlin(vec2 p) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    vec2 u = fade(f);

    vec2 g00 = hash2(i);
    vec2 g10 = hash2(i + vec2(1.0, 0.0));
    vec2 g01 = hash2(i + vec2(0.0, 1.0));
    vec2 g11 = hash2(i + vec2(1.0, 1.0));

    float n00 = dot(g00, f);
    float n10 = dot(g10, f - vec2(1.0, 0.0));
    float n01 = dot(g01, f - vec2(0.0, 1.0));
    float n11 = dot(g11, f - vec2(1.0, 1.0));

    return mix(mix(n00, n10, u.x), mix(n01, n11, u.x), u.y);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.y;
    float n = perlin(uv * 7.0);
    n = clamp(n * 0.6 + 0.5, 0.0, 0.999);
    float grey = (floor(n * 4.0) + 1.0) / 5.0;
    fragColor = vec4(vec3(grey), 1.0);
}

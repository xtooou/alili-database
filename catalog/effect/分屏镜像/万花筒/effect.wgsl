struct Params { segments: f32, rotate: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let p = uv - vec2<f32>(0.5);
    let r = length(p);
    let a = atan2(p.y, p.x) + params.rotate * 0.01745;

    let seg = 6.2831853 / max(params.segments, 3.0);
    let wedge = a - seg * floor(a / seg);
    let mirrored = abs(wedge - seg * 0.5);
    let ang = mirrored;

    let q = vec2<f32>(cos(ang), sin(ang)) * r + vec2<f32>(0.5);
    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}

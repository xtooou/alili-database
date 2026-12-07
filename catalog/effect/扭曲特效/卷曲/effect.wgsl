struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let p = uv - vec2<f32>(0.5);
    let r = length(p);
    let ang = params.amount * pow(max(r, 0.0), 1.6);

    let cs = cos(ang);
    let sn = sin(ang);
    let q = vec2<f32>(p.x * cs - p.y * sn, p.x * sn + p.y * cs) + vec2<f32>(0.5);

    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}

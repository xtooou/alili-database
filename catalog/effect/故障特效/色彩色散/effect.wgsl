struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = params.amount * 12.0 / max(frame.size.x, 1.0);

    let r = sample(vec2<f32>(clamp(uv.x + d, 0.0, 1.0), uv.y));
    let b = sample(vec2<f32>(clamp(uv.x - d, 0.0, 1.0), uv.y));

    return vec4<f32>(r.r, c.g, b.b, c.a);
}

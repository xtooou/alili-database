struct Params { amount: f32, levels: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let n = max(params.levels, 2.0);
    let flat = floor(c.rgb * n) / n;

    let d = 2.0 / max(frame.size.x, 1.0);
    let gx = luma(sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);
    let gy = luma(sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);

    let edge = clamp(sqrt(gx * gx + gy * gy) * 12.0, 0.0, 1.0);
    let lined = flat * (1.0 - edge * 0.9);

    return vec4<f32>(mix(c.rgb, lined, params.amount), c.a);
}

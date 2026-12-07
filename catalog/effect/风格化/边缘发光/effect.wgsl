struct Params { amount: f32, hue: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = 2.0 / max(frame.size.x, 1.0);

    let gx = luma(sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);
    let gy = luma(sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);

    let tint = vec3<f32>(
        0.5 + 0.5 * sin(params.hue * 6.2832),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 2.094),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 4.188),
    );

    let edge = clamp(sqrt(gx * gx + gy * gy) * 14.0, 0.0, 1.0);
    return vec4<f32>(c.rgb + tint * edge * params.amount, c.a);
}

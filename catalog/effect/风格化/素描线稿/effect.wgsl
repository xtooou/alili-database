struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = 2.0 / max(frame.size.x, 1.0);

    let gx = luma(sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);
    let gy = luma(sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);

    let edge = clamp(sqrt(gx * gx + gy * gy) * 10.0, 0.0, 1.0);
    let paper = vec3<f32>(0.97, 0.96, 0.93);
    let ink = paper * (1.0 - edge);

    return vec4<f32>(mix(c.rgb, ink, params.amount), c.a);
}

struct Params { amount: f32, bias: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = 2.0 / max(frame.size.x, 1.0);

    let gx = luma(sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);
    let gy = luma(sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb)
           - luma(sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).rgb);

    let relief = clamp((gx + gy) * 6.0 + params.bias, 0.0, 1.0);
    return vec4<f32>(mix(c.rgb, vec3<f32>(relief), params.amount), c.a);
}

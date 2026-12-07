struct Params { amount: f32, width: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = params.width / max(frame.size.x, 1.0);

    var edge = 0.0;
    edge = max(edge, c.a - sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).a);

    let glow = clamp(edge * 2.0, 0.0, 1.0) * params.amount;
    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.86, 0.45) * glow, c.a);
}

struct Params { width: f32, hue: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let d = params.width / max(frame.size.x, 1.0);

    var edge = 0.0;
    edge = max(edge, c.a - sample(clamp(uv + vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv - vec2<f32>(d, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv + vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).a);
    edge = max(edge, c.a - sample(clamp(uv - vec2<f32>(0.0, d), vec2<f32>(0.0), vec2<f32>(1.0))).a);

    let tint = vec3<f32>(
        0.5 + 0.5 * sin(params.hue * 6.2832),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 2.094),
        0.5 + 0.5 * sin(params.hue * 6.2832 + 4.188),
    );

    let line = clamp(edge * 3.0, 0.0, 1.0);
    return vec4<f32>(mix(c.rgb, tint, line), max(c.a, line));
}

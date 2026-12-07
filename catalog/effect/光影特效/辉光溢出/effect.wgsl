struct Params { amount: f32, radius: f32, threshold: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let step_px = params.radius / max(frame.size.x, 1.0);

    var glow = vec3<f32>(0.0);
    for (var i = 0; i < 12; i = i + 1) {
        let a = f32(i) * 0.5236;
        let off = vec2<f32>(cos(a), sin(a)) * step_px;
        let s = sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
        let bright = max(max(s.r, s.g), s.b);
        glow = glow + s.rgb * max(bright - params.threshold, 0.0) * s.a;
    }

    return vec4<f32>(c.rgb + glow * (params.amount / 12.0), c.a);
}

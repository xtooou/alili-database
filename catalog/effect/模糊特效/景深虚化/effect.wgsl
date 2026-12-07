struct Params { amount: f32, focus: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let r = length(uv - vec2<f32>(0.5));

    let px = 3.0 / max(frame.size.x, 1.0);
    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 8; i = i + 1) {
        let a = f32(i) * 0.7854;
        let off = vec2<f32>(cos(a), sin(a)) * px;
        let s = sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
        acc = acc + s.rgb * s.a;
        acc_a = acc_a + s.a;
    }

    let soft = acc / 8.0;
    let amount = clamp((r - params.focus) * 2.2, 0.0, 1.0) * params.amount;

    return vec4<f32>(mix(c.rgb, soft, amount), c.a);
}

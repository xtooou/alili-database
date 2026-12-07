struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let p = uv - vec2<f32>(0.5);
    let r = length(p);
    let base = atan2(p.y, p.x);

    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 10; i = i + 1) {
        let t = f32(i) / 9.0;
        let ang = base + (t - 0.5) * params.amount * 2.6 * clamp(r * 2.0, 0.0, 1.0);
        let q = vec2<f32>(cos(ang), sin(ang)) * r + vec2<f32>(0.5);
        let s = sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
        acc = acc + s.rgb * s.a;
        acc_a = acc_a + s.a;
    }

    return vec4<f32>(acc / 10.0, acc_a / 10.0);
}

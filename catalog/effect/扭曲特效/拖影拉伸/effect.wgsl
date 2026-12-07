struct Params { amount: f32, angle: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let a = params.angle * 0.01745;
    let dir = vec2<f32>(cos(a), sin(a));

    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 8; i = i + 1) {
        let t = f32(i) / 7.0;
        let s = sample(clamp(uv - dir * params.amount * t, vec2<f32>(0.0), vec2<f32>(1.0)));
        let w = 1.0 - t * 0.7;
        acc = acc + s.rgb * s.a * w;
        acc_a = acc_a + s.a * w;
    }

    return vec4<f32>(acc / max(acc_a, 0.0001), c.a);
}

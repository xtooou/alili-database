struct Params { amount: f32, angle: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let a = params.angle * 0.01745;
    let dir = vec2<f32>(cos(a), sin(a)) * params.amount * 26.0 / max(frame.size.x, 1.0);

    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 10; i = i + 1) {
        let t = (f32(i) / 9.0) - 0.5;
        let s = sample(clamp(uv + dir * t, vec2<f32>(0.0), vec2<f32>(1.0)));
        acc = acc + s.rgb * s.a;
        acc_a = acc_a + s.a;
    }

    let c = sample(uv);
    return vec4<f32>(acc / 10.0, max(acc_a / 10.0, c.a * 0.5));
}

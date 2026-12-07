struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let center = vec2<f32>(0.5);
    let dir = uv - center;

    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 10; i = i + 1) {
        let t = f32(i) / 9.0;
        let s = sample(center + dir * (1.0 - t * params.amount));
        acc = acc + s.rgb * s.a;
        acc_a = acc_a + s.a;
    }

    return vec4<f32>(acc / 10.0, acc_a / 10.0);
}

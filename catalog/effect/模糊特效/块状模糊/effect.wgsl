struct Params { size: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let px = params.size / max(frame.size.x, 1.0);
    let base = floor(uv / px) * px;

    var acc = vec3<f32>(0.0);
    var acc_a = 0.0;

    for (var i = 0; i < 9; i = i + 1) {
        let fi = f32(i);
        let off = vec2<f32>(fi % 3.0, floor(fi / 3.0)) * px / 3.0;
        let s = sample(clamp(base + off + px * 0.5, vec2<f32>(0.0), vec2<f32>(1.0)));
        acc = acc + s.rgb * s.a;
        acc_a = acc_a + s.a;
    }

    return vec4<f32>(acc / 9.0, acc_a / 9.0);
}

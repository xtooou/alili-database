struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let px = 3.0 / max(frame.size.x, 1.0);

    var acc = vec3<f32>(0.0);
    for (var i = 0; i < 8; i = i + 1) {
        let a = f32(i) * 0.7854;
        let off = vec2<f32>(cos(a), sin(a)) * px;
        acc = acc + sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
    }

    let soft = acc / 8.0;
    let mean = (soft.r + soft.g + soft.b) / 3.0;
    let boosted = soft + (soft - vec3<f32>(mean)) * 0.55;

    return vec4<f32>(mix(c.rgb, clamp(boosted, vec3<f32>(0.0), vec3<f32>(1.0)), params.amount), c.a);
}

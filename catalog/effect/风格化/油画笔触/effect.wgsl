struct Params { amount: f32, radius: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let px = params.radius / max(frame.size.x, 1.0);

    var acc = vec3<f32>(0.0);
    for (var i = 0; i < 12; i = i + 1) {
        let a = f32(i) * 0.5236;
        let off = vec2<f32>(cos(a), sin(a)) * px;
        acc = acc + sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0))).rgb;
    }

    let brush = acc / 12.0;
    let contrasted = clamp((brush - vec3<f32>(0.5)) * 1.25 + vec3<f32>(0.5), vec3<f32>(0.0), vec3<f32>(1.0));

    return vec4<f32>(mix(c.rgb, contrasted, params.amount), c.a);
}

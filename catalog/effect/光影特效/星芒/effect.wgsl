struct Params { amount: f32, rays: f32, sharp: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let aspect = frame.size.x / max(frame.size.y, 1.0);
    let p = (uv - vec2<f32>(0.5)) * vec2<f32>(aspect, 1.0);

    let r = length(p);
    let a = atan2(p.y, p.x);

    let spike = pow(abs(cos(a * params.rays * 0.5)), params.sharp);
    let fall = exp(-r * 5.0);

    let light = spike * fall * params.amount;
    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.96, 0.88) * light, c.a);
}

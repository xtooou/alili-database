struct Params { amount: f32, distance: f32, soft: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);

    let px = params.distance / max(frame.size.x, 1.0);
    let at = clamp(uv - vec2<f32>(px, -px), vec2<f32>(0.0), vec2<f32>(1.0));
    let under = sample(at).a;

    let blur_amt = params.soft * 0.02;
    let near = sample(clamp(at + vec2<f32>(blur_amt, 0.0), vec2<f32>(0.0), vec2<f32>(1.0))).a;
    let shadow = max(under, near * params.soft) * params.amount;

    let out_a = max(c.a, shadow * 0.55);
    let lit = c.rgb * c.a + vec3<f32>(0.0) * shadow * (1.0 - c.a);
    return vec4<f32>(lit / max(out_a, 0.0001), out_a);
}

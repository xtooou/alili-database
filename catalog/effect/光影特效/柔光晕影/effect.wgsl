struct Params { amount: f32, vignette: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let r = length(uv - vec2<f32>(0.5));

    let soft = smoothstep(0.62, 0.0, r);
    let edge = smoothstep(0.30, 0.82, r);

    let lit = c.rgb * (1.0 - edge * params.vignette) + c.rgb * soft * params.amount;
    return vec4<f32>(lit, c.a);
}

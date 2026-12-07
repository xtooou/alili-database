struct Params { amount: f32, height: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let from_bottom = smoothstep(params.height, 0.0, uv.y);
    let glow = from_bottom * from_bottom * params.amount;

    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.86, 0.66) * glow, c.a);
}

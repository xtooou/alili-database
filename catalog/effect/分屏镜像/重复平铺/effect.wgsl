struct Params { count: f32, amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let q = fract(uv * params.count);

    return vec4<f32>(mix(c.rgb, sample(q).rgb, params.amount), c.a);
}

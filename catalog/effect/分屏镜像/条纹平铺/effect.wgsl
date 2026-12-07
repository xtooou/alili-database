struct Params { count: f32, amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let stripe = fract(uv.y * params.count);
    let band = smoothstep(0.0, 0.5, stripe) * smoothstep(1.0, 0.5, stripe);
    let q = vec2<f32>(uv.x, stripe);

    return vec4<f32>(mix(c.rgb, sample(q).rgb * band, params.amount), c.a);
}

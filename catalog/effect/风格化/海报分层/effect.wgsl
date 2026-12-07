struct Params { levels: f32, amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let n = max(params.levels, 2.0);
    let flat = floor(c.rgb * n) / n;

    return vec4<f32>(mix(c.rgb, flat, params.amount), c.a);
}

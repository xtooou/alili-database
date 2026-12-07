struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let p = (uv - vec2<f32>(0.5)) * 2.0;
    let r2 = dot(p, p);
    let k = 1.0 + params.amount * r2 * 0.7;
    let q = p / k * 0.5 + vec2<f32>(0.5);

    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}

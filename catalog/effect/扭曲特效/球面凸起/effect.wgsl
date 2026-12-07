struct Params { amount: f32, radius: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let p = uv - vec2<f32>(0.5);
    let r = length(p);
    let t = r / max(params.radius, 0.05);

    let k = 1.0 - params.amount * 0.7 * exp(-t * t);
    let q = p * k + vec2<f32>(0.5);

    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}

struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let k = 1.0 + params.amount * (uv.y - 0.5) * 1.2;
    let x = (uv.x - 0.5) / max(k, 0.2) + 0.5;

    return sample(clamp(vec2<f32>(x, uv.y), vec2<f32>(0.0), vec2<f32>(1.0)));
}

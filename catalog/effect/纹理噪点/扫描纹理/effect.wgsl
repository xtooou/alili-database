struct Params { amount: f32, scale: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let band = sin(uv.y * params.scale) * 0.5 + 0.5;
    let shade = 1.0 - band * params.amount * 0.18;

    return vec4<f32>(c.rgb * shade, c.a);
}

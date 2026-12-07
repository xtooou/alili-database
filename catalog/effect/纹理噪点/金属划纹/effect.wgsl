struct Params { amount: f32, scale: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let s = sin((uv.x + uv.y * 0.35) * params.scale) * 0.5 + 0.5;
    let groove = pow(s, 12.0) * params.amount * 0.45;

    return vec4<f32>(c.rgb + vec3<f32>(groove * 0.9), c.a);
}

struct Params { amount: f32, axis: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let folded = vec2<f32>(
        1.0 - abs(1.0 - 2.0 * uv.x),
        1.0 - abs(1.0 - 2.0 * uv.y),
    );
    let both = mix(folded, vec2<f32>(folded.x, uv.y), params.axis);
    let q = mix(uv, both, params.amount);

    return sample(clamp(q, vec2<f32>(0.0), vec2<f32>(1.0)));
}

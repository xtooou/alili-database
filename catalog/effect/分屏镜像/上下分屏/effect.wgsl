struct Params { amount: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let top = uv.y < 0.5;
    let hy = select(uv.y * 2.0, (uv.y - 0.5) * 2.0, top);
    let c = sample(clamp(vec2<f32>(uv.x, hy), vec2<f32>(0.0), vec2<f32>(1.0)));

    let gap = select(0.0, 1.0, abs(uv.y - 0.5) < 0.006);
    return vec4<f32>(c.rgb * mix(1.0, gap, params.amount), c.a);
}

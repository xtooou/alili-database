struct Params { amount: f32, center: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let my = abs(uv.y - params.center);
    let mirrored = sample(clamp(vec2<f32>(uv.x, params.center - my), vec2<f32>(0.0), vec2<f32>(1.0)));

    return vec4<f32>(mix(c.rgb, mirrored.rgb, params.amount), c.a);
}

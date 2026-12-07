struct Params { amount: f32, center: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let mx = abs(uv.x - params.center);
    let mirrored = sample(clamp(vec2<f32>(params.center - mx, uv.y), vec2<f32>(0.0), vec2<f32>(1.0)));
    return vec4<f32>(mix(c.rgb, mirrored.rgb, params.amount), c.a);
}

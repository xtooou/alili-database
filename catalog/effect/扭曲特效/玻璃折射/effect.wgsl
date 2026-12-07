struct Params { amount: f32, scale: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let cell = floor(uv * params.scale);
    let n = vec2<f32>(hash21(cell), hash21(cell + vec2<f32>(31.0, 7.0))) - vec2<f32>(0.5);

    return sample(clamp(uv + n * params.amount, vec2<f32>(0.0), vec2<f32>(1.0)));
}

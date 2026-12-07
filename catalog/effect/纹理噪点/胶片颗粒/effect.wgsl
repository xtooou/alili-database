struct Params { amount: f32, size: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let px = max(params.size, 1.0);
    let n = hash21(floor(uv * frame.size / px)) - 0.5;

    return vec4<f32>(c.rgb + vec3<f32>(n * params.amount * 0.25), c.a);
}

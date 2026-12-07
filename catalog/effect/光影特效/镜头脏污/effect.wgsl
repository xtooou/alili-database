struct Params { amount: f32, count: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let cell = floor(uv * params.count);
    let n = hash21(cell);
    let spot = step(0.95, n);

    let d = length(fract(uv * params.count) - vec2<f32>(0.5));
    let mask = smoothstep(0.25, 0.5, d) * spot * params.amount;

    return vec4<f32>(c.rgb * (1.0 - mask * 0.55), c.a);
}

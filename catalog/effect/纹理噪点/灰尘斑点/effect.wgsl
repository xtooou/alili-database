struct Params { amount: f32, count: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let g = floor(uv * params.count);
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(g + vec2<f32>(t, t * 3.0));
    let spot = step(0.96, n) * params.amount;

    return vec4<f32>(c.rgb - vec3<f32>(spot * 0.5) + vec3<f32>(step(0.985, n) * spot), c.a);
}

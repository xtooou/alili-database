struct Params { amount: f32, count: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let cell = floor(uv * params.count);
    let n = hash21(cell);
    let twinkle = pow(hash21(cell + vec2<f32>(floor(frame.clip_time * params.speed), 0.0)), 6.0);

    let on = step(0.92, n);
    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.95, 0.85) * on * twinkle * params.amount, c.a);
}

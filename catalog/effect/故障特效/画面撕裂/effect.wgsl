struct Params { amount: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(vec2<f32>(floor(uv.y * 18.0), t));
    let on = step(0.72, n);
    let shift = (hash21(vec2<f32>(floor(uv.y * 18.0), t + 5.0)) - 0.5) * params.amount * 0.3 * on;

    return sample(vec2<f32>(clamp(uv.x + shift, 0.0, 1.0), uv.y));
}

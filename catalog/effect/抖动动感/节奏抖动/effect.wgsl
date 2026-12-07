struct Params { amount: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(vec2<f32>(t, 1.0)) - 0.5;
    let m = hash21(vec2<f32>(t, 9.0)) - 0.5;
    let off = vec2<f32>(n, m) * params.amount * 0.04;

    return sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
}

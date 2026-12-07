struct Params { amount: f32, speed: f32, count: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let p = uv - vec2<f32>(0.5);

    let a = atan2(p.y, p.x);
    let r = length(p);

    let slot = floor(a * params.count);
    let n = hash21(vec2<f32>(slot, floor(frame.clip_time * params.speed)));

    let ray = pow(n, 4.0) * exp(-r * 3.2);
    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.9, 0.72) * ray * params.amount, c.a);
}

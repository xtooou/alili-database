struct Params { amount: f32, count: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let col = floor(uv.x * params.count);
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(vec2<f32>(col, t));
    let on = step(0.93, n);

    return vec4<f32>(c.rgb + vec3<f32>(1.0, 0.96, 0.9) * on * params.amount * 0.6, c.a);
}

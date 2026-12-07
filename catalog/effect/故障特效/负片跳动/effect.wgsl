struct Params { amount: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let c = sample(uv);
    let t = floor(frame.clip_time * params.speed);
    let on = step(0.8, hash21(vec2<f32>(t, 5.0))) * params.amount;

    return vec4<f32>(mix(c.rgb, vec3<f32>(1.0) - c.rgb, on), c.a);
}

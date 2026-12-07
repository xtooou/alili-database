struct Params { amount: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let t = frame.clip_time * params.speed;
    let off = vec2<f32>(sin(t * 2.7), cos(t * 3.4)) * params.amount * 0.0035;

    return sample(clamp(uv + off, vec2<f32>(0.0), vec2<f32>(1.0)));
}

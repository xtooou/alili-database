struct Params { amount: f32, scale: f32, speed: f32 }

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let t = frame.clip_time * params.speed;

    let n = vec2<f32>(
        sin(uv.y * params.scale + t) + sin((uv.x + uv.y) * params.scale * 0.7 - t),
        cos(uv.x * params.scale - t) + cos((uv.x - uv.y) * params.scale * 0.6 + t),
    ) * 0.5;

    return sample(clamp(uv + n * params.amount, vec2<f32>(0.0), vec2<f32>(1.0)));
}

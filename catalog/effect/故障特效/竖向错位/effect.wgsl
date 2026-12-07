struct Params { amount: f32, columns: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let colx = floor(uv.x * params.columns);
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(vec2<f32>(colx, t));

    var shift = 0.0;
    if (n > 0.7) {
        shift = (hash21(vec2<f32>(colx, t + 13.0)) - 0.5) * 0.25 * params.amount;
    }

    return sample(vec2<f32>(uv.x, clamp(uv.y + shift, 0.0, 1.0)));
}

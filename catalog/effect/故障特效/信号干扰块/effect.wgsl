struct Params { amount: f32, rows: f32, speed: f32 }

fn hash21(p: vec2<f32>) -> f32 {
    return fract(sin(dot(p, vec2<f32>(127.1, 311.7))) * 43758.5453);
}

fn effect(uv: vec2<f32>) -> vec4<f32> {
    let row = floor(uv.y * params.rows);
    let t = floor(frame.clip_time * params.speed);
    let n = hash21(vec2<f32>(row, t));

    var shift = 0.0;
    if (n > 0.7) {
        shift = (hash21(vec2<f32>(row, t + 17.0)) - 0.5) * 0.22 * params.amount;
    }

    let src = vec2<f32>(clamp(uv.x + shift, 0.0, 1.0), uv.y);
    return sample(src);
}

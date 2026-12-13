#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;
uniform float time;
// Output
out vec4 FragColor;

float rand(vec2 co);
void main() {
    vec2 new_uv = model_uv;

    float t = floor(time * 4.0);
    int num_glitches = 1 + int(floor(rand(vec2(t, 0.0)) * 10.0));

    for (int i = 0; i < 10; i++) {
        if (i >= num_glitches) break;

        float float_i = float(i);
        float center = rand(vec2(t, float_i + 1.0));
        float size = rand(vec2(t, float_i + 100.0)) / 10.0;

        if (abs(model_uv.y - center) < size * 0.5) {
            new_uv.x += 0.025;
        }
    }

    FragColor = texture(image, new_uv);
}

//used to calculate a random number
float rand(vec2 co) {
    return fract(sin(dot(co, vec2(12.9898, 78.233))) * 43758.5453);
}
#version 300 es
precision mediump float;

// Input
in vec2 model_uv;

// Uniforms
uniform sampler2D image;

// Output
out vec4 FragColor;

void main() {
    // Color
    vec2 new_uv = model_uv * 2.0 - 1.0;
    float theta = atan(new_uv[1], new_uv[0]);
    float radius = pow(length(new_uv), 1.5);
    vec2 new_cord = vec2(radius * cos(theta), radius * sin(theta));
    FragColor = texture(image, 0.5 * (new_cord + 1.0));
}

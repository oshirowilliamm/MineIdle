varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    //tamanho de um pixel (tela 1280x720) vezes a força
    vec2 passo = vec2(1.0 / 1280.0, 1.0 / 720.0) * 1.5;
    
    vec3 soma = vec3(0.0);
    
    for (int x = -2; x <= 2; x++)
    {
        for (int y = -2; y <= 2; y++)
        {
            soma += texture2D(gm_BaseTexture, v_vTexcoord + vec2(float(x), float(y)) * passo).rgb;
        }
    }
    
    gl_FragColor = vec4(soma / 25.0, 1.0);
}
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_vPos;

//tempo em segundos
uniform float u_tempo;

void main()
{
    //cor normal da sprite
    vec4 cor = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
    
    //onde o pixel está na diagonal (velocidade 150, um reflexo a cada 300)
    float faixa = mod(v_vPos.x + v_vPos.y - u_tempo * 150.0, 300.0);
    
    //dentro da faixa (largura 6), soma branco (força 0.4)
    if (faixa < 6.0)
    {
        cor.rgb += 0.4;
    }
    
    gl_FragColor = cor;
}

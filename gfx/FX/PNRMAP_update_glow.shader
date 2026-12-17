Includes = { "buttonstate.fxh" }
PixelShader = {
	Samplers = {
		MapTexture = {
			Index = 0
			MagFilter = "Linear"
			MinFilter = "Linear"
			MipFilter = "None"
			AddressU = "Clamp"
			AddressV = "Clamp"
		}
	}
}
VertexStruct VS_OUTPUT {
	float4 vPosition : PDX_POSITION;
	float2 vTexCoord : TEXCOORD0;
};
VertexShader = {
	MainCode VertexShader [[
		VS_OUTPUT main(const VS_INPUT v) {
			VS_OUTPUT Out;
			Out.vPosition = mul(WorldViewProjectionMatrix, float4(v.vPosition.xyz, 1));
			Out.vTexCoord = v.vTexCoord + Offset;
			return Out;
		}
	]]
}
PixelShader = {
	MainCode Glow [[
		float4 main(VS_OUTPUT v) : PDX_COLOR {
			const float PULSE_PERIOD = 3.0;
			const float PULSE_MIN = 0.45;
			float4 sample = tex2D(MapTexture, v.vTexCoord);
			float phase = 0.5 + 0.5 * sin(6.2831853 * Time / PULSE_PERIOD);
			float pulse = PULSE_MIN + (1.0 - PULSE_MIN) * phase;
			return float4(sample.rgb, sample.a * pulse);
		}
	]]
}
BlendState BlendState {
	BlendEnable = yes
	SourceBlend = "src_alpha"
	DestBlend = "inv_src_alpha"
}
Effect Up { VertexShader = "VertexShader" PixelShader = "Glow" }
Effect Down { VertexShader = "VertexShader" PixelShader = "Glow" }
Effect Over { VertexShader = "VertexShader" PixelShader = "Glow" }
Effect Disable { VertexShader = "VertexShader" PixelShader = "Glow" }

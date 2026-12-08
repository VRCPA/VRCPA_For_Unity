Shader "VRCPA/CameraMarker"
{
    Properties
    {
        _MainTex ("HUD Texture", 2D) = "white" {}
        _TintColor ("Tint Color", Color) = (1.0, 1.0, 1.0, 1.0)
        _Scale ("Marker Scale", Range(0.5, 2.0)) = 1.0
        _Brightness ("Brightness", Range(0.5, 2.0)) = 1.08
        _Opacity ("Opacity", Range(0.1, 1.0)) = 1.0
        _PulseSpeed ("Pulse Speed", Range(0.0, 6.0)) = 2.2
        _PulseAmount ("Pulse Amount", Range(0.0, 0.2)) = 0.05
    }

    SubShader
    {
        Tags
        {
            "Queue" = "Transparent"
            "RenderType" = "Transparent"
            "IgnoreProjector" = "True"
            "DisableBatching" = "True"
        }

        Pass
        {
            Name "HUD_BILLBOARD"
            Cull Off
            ZWrite Off
            ZTest LEqual
            Blend SrcAlpha OneMinusSrcAlpha

            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma target 3.0
            #include "UnityCG.cginc"

            // VRChat built-in shader globals:
            // _VRChatMirrorMode: 0 = normal, 1 = VR mirror, 2 = Desktop mirror
            // _VRChatCameraMode: 0 = normal, 1 = VR camera, 2 = Desktop camera, 3 = Screenshot
            uniform float _VRChatMirrorMode;
            uniform float _VRChatCameraMode;

            sampler2D _MainTex;
            float4 _MainTex_ST;
            fixed4 _TintColor;
            float _Scale;
            float _Brightness;
            float _Opacity;
            float _PulseSpeed;
            float _PulseAmount;

            struct appdata
            {
                float4 vertex : POSITION;
                float2 uv : TEXCOORD0;
                UNITY_VERTEX_INPUT_INSTANCE_ID
            };

            struct v2f
            {
                float4 pos : SV_POSITION;
                float2 uv : TEXCOORD0;
                float hidden : TEXCOORD1;
                UNITY_VERTEX_OUTPUT_STEREO
            };

            v2f vert(appdata v)
            {
                v2f o;
                UNITY_SETUP_INSTANCE_ID(v);
                UNITY_INITIALIZE_OUTPUT(v2f, o);
                UNITY_INITIALIZE_VERTEX_OUTPUT_STEREO(o);

                // Hide completely in all VRChat mirrors and VRChat built-in cameras
                if (_VRChatMirrorMode != 0.0 || _VRChatCameraMode != 0.0)
                {
                    o.pos = float4(0.0, 0.0, 0.0, 0.0);
                    o.hidden = 1.0;
                    return o;
                }

                // Always face viewer, anchored at exact ExternalPose origin (0, 0, 0)
                float3 centerWorld = mul(unity_ObjectToWorld, float4(0.0, 0.0, 0.0, 1.0)).xyz;
                float objScale = length(float3(unity_ObjectToWorld._m00, unity_ObjectToWorld._m10, unity_ObjectToWorld._m20));
                float finalScale = objScale * _Scale;

                float3 camRight = UNITY_MATRIX_V[0].xyz;
                float3 camUp = UNITY_MATRIX_V[1].xyz;
                float3 worldPos = centerWorld + (camRight * v.vertex.x + camUp * v.vertex.y) * finalScale;

                o.pos = mul(UNITY_MATRIX_VP, float4(worldPos, 1.0));
                o.uv = TRANSFORM_TEX(v.uv, _MainTex);
                o.hidden = 0.0;
                return o;
            }

            fixed4 frag(v2f i) : SV_Target
            {
                if (_VRChatMirrorMode != 0.0 || _VRChatCameraMode != 0.0 || i.hidden > 0.5)
                {
                    discard;
                }

                fixed4 tex = tex2D(_MainTex, i.uv);
                float alpha = tex.a * _TintColor.a * _Opacity;
                if (alpha < 0.01) discard;

                float pulse = 1.0 - _PulseAmount + _PulseAmount * sin(_Time.y * _PulseSpeed);
                float3 col = tex.rgb * _TintColor.rgb * (_Brightness * pulse);
                return fixed4(col, alpha);
            }
            ENDCG
        }
    }

    // Explicitly no Fallback so no ShadowCaster pass is inherited
    Fallback Off
}

/*
 * Author: m_sef (https://github.com/m-sef)
 * Brief: Smear effect + Squish and Stretch shader. Intended to be used on a
 * MeshInstance2D with a Quad mesh that has been subdivided.
 */
shader_type canvas_item;

uniform sampler2D noise;
instance uniform vec2 previous_position;
instance uniform vec2 current_position;
instance uniform float max_fill = 10.0;
instance uniform float fill = 10.0;
instance uniform vec4 color : source_color;
instance uniform bool is_outline = false;
uniform float frames_per_second = 12.0;
uniform float smear_intensity = 1.0;
uniform float squish_intensity = 0.025;
uniform float stretch_intensity = 0.025;

void vertex()
{
	float t = floor(TIME * frames_per_second);
	vec2 displacement = previous_position - current_position;
	vec2 direction = normalize(displacement);
	vec2 perpendicular_direction = vec2(-direction.y, direction.x);
	float speed = length(displacement);
	float magnitude = clamp(dot(VERTEX, displacement), 0.0, 1.0);

	float along_value = dot(VERTEX, direction);
	float perpendicular_value = dot(VERTEX, perpendicular_direction);

	along_value *= 1.0 + stretch_intensity * pow(speed, 1.0 / 3.0);
	perpendicular_value *= 1.0 - squish_intensity * pow(speed, 1.0 / 3.0);

	if (speed > 0.0)
	{
		VERTEX = along_value * direction + perpendicular_value * perpendicular_direction;
		VERTEX += texture(noise, fract(UV * t)).rg * displacement * pow(magnitude, 1.0 / 4.0) * smear_intensity;
	}
}

void fragment()
{
	if (!is_outline)
	{
		float progress = clamp(fill / max_fill, 0.0, 1.0);

		if (UV.y > progress)
		{
			COLOR = texture(TEXTURE, UV);
		}
		else
		{
			COLOR = texture(TEXTURE, UV) * color;
		}
	}
}
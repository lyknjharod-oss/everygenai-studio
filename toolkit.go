// Package everygenaistudio provides capability descriptors, aspect-ratio clamping,
// and jittered exponential backoff helpers for multi-model AI video and image workflows.
//
// Reference workspace: https://everygenai.studio/
package everygenaistudio

import "math"

// EngineSpec describes supported ratios, reference counts, and clip durations for a model.
type EngineSpec struct {
	ID         string
	Modality   string
	Ratios     []string
	MaxRefs    int
	DurationsS []int
}

// Registry maps common generative engines to their input constraints.
var Registry = map[string]EngineSpec{
	"gpt-image-2":     {ID: "gpt-image-2", Modality: "image", Ratios: []string{"1:1", "16:9", "9:16", "4:3", "3:4"}, MaxRefs: 4},
	"nano-banana-pro": {ID: "nano-banana-pro", Modality: "image", Ratios: []string{"1:1", "16:9", "9:16", "4:3", "3:4"}, MaxRefs: 4},
	"veo-3-1":         {ID: "veo-3-1", Modality: "video", Ratios: []string{"16:9", "9:16"}, MaxRefs: 2, DurationsS: []int{5, 8}},
	"kling-4-5":       {ID: "kling-4-5", Modality: "video", Ratios: []string{"16:9", "9:16", "1:1"}, MaxRefs: 1, DurationsS: []int{5, 10}},
}

// ClampRatio returns aspectRatio if supported by engineID, or the engine's primary ratio.
func ClampRatio(engineID, aspectRatio string) string {
	spec, ok := Registry[engineID]
	if !ok || len(spec.Ratios) == 0 {
		return "16:9"
	}
	for _, r := range spec.Ratios {
		if r == aspectRatio {
			return aspectRatio
		}
	}
	return spec.Ratios[0]
}

// BackoffDelayMs calculates capped exponential polling delay in milliseconds.
func BackoffDelayMs(attempt int) int {
	if attempt < 0 {
		attempt = 0
	}
	raw := int(math.Round(1400.0 * math.Pow(1.42, float64(attempt))))
	if raw > 10000 {
		return 10000
	}
	return raw
}
